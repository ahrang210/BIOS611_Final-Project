library(ggplot2)
source("utils.R")

survey <- readRDS("derived_data/survey.rds")

fig <- ggplot(survey, aes(x = obesity)) +
  geom_bar(aes(fill = Gender), position = position_dodge(width = 0.9)) +
  geom_text(stat = "count",
            aes(group = Gender, label = after_stat(count)),
            position = position_dodge(width = 0.9),
            vjust = -0.5, size = 3.5) +
  scale_x_discrete(labels = c("Insufficient_Weight" = "Underweight",
                              "Normal_Weight" = "Normal",
                              "Obesity_Type_I" = "Obesity Class 1",
                              "Obesity_Type_II" = "Obesity Class 2",
                              "Obesity_Type_III" = "Obesity Class 3")) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1))) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  labs(x = "BMI Categories", y = "Count", title = "Frequency of Body Mass Index (BMI) Categories by Gender from Survey Data")

ensure_directory("figures")
ggsave("figures/figure_1.png", fig, width = 8, height = 5, dpi = 300)


