#Decision tree
install.packages("rpart.plot")

library(rpart.plot)
source("utils.R")

tree_final <- readRDS("models/tree_final.rds") 

ensure_directory("figures")

png("figures/decision_tree_final.png", width = 1800, height = 1000, res = 150)
rpart.plot(tree_final, type = 4, extra = 104, fallen.leaves = TRUE,
           box.palette = "auto", tweak = 1.1, roundint = FALSE,
           main = "Final decision tree (fitted on all data)")
dev.off()
