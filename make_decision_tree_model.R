#Decision tree
install.packages("rpart")
install.packages("randomForest")

library(dplyr)
library(rpart)
library(randomForest)
source("utils.R")

ensure_directory("logs")
log <- make_logger("logs/tree_models_notes.txt")

df <- readRDS("derived_data/modeling.rds") %>% distinct()
df$obesity <- factor(df$obesity, ordered = FALSE)

set.seed(42)

top_n <- 5
max_depth <- 4

# Split data: train and test data
train_idx <- df %>%
  mutate(row_id = row_number()) %>%
  group_by(obesity) %>%
  slice_sample(prop = 0.7) %>%
  pull(row_id)

train <- df[train_idx, ]
test  <- df[-train_idx, ]

# Rank variables using the TRAIN set only
rf  <- randomForest(obesity ~ ., data = train, ntree = 500, importance = TRUE)
imp <- sort(importance(rf, type = 1)[, 1], decreasing = TRUE)   # MeanDecreaseAccuracy

log("Variable importance (permutation, train only):")
log("- %s: %.2f", names(imp), imp)

selected <- names(imp)[1:top_n]
log("\nSelected variables: %s", paste(selected, collapse = ", "))

# Grow a tree, then prune with the 1-SE rule
fit_pruned <- function(formula, data, depth = 30) {
  big <- rpart(formula, data = data, method = "class",
               control = rpart.control(cp = 0, minsplit = 20, minbucket = 20,
                                       maxdepth = depth, xval = 10))
  tab <- as.data.frame(big$cptable)
  i   <- which.min(tab$xerror)
  cp  <- tab$CP[min(which(tab$xerror <= tab$xerror[i] + tab$xstd[i]))]
  prune(big, cp = cp)
}

tree_full   <- fit_pruned(obesity ~ ., train)                                   # all variables
tree_simple <- fit_pruned(reformulate(selected, "obesity"), train, max_depth)   # selected only

# Compare on the test set
eval_tree <- function(model, data) {
  pred   <- predict(model, data, type = "class")
  cm     <- table(Actual = data$obesity, Predicted = pred)
  recall <- diag(cm) / rowSums(cm)
  c(accuracy = sum(diag(cm)) / sum(cm), balanced_acc = mean(recall))
}

majority <- names(which.max(table(train$obesity)))
result <- rbind(
  baseline_majority = c(accuracy = mean(test$obesity == majority), balanced_acc = 1 / nlevels(df$obesity)),
  full_tree         = eval_tree(tree_full, test),
  simple_tree       = eval_tree(tree_simple, test)
)

log("\nTest-set comparison:")
log_print(round(result, 3))

train_acc <- rbind(full_tree = eval_tree(tree_full, train), 
                   simple_tree = eval_tree(tree_simple, train))
log("\nTrain-set accuracy:")
log_print(round(train_acc, 3))

# Final tree: same settings, refit on ALL data (for the figure only)
rf_all   <- randomForest(obesity ~ ., data = df, ntree = 500, importance = TRUE)
imp_all  <- sort(importance(rf_all, type = 1)[, 1], decreasing = TRUE)
sel_all  <- names(imp_all)[1:top_n]
tree_final <- fit_pruned(reformulate(sel_all, "obesity"), df, max_depth)

ensure_directory("models")
saveRDS(tree_final, "models/tree_final.rds")
