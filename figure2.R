library(ggplot2)
source("utils.R")

survey <- readRDS("derived_data/survey.rds")

fig2 <- ggplot(survey, aes(x=obesity, y=Age, fill = Gender)) + geom_boxplot() +
  scale_x_discrete(labels = c("Insufficient_Weight" = "Underweight",
                              "Normal_Weight" = "Normal",
                              "Obesity_Type_I" = "Obesity Class 1",
                              "Obesity_Type_II" = "Obesity Class 2",
                              "Obesity_Type_III" = "Obesity Class 3")) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  labs(x = "BMI Categories", y = "Age (years)", title = "Body Mass Index (BMI) Categories and Age by Gender from Survey Data")

ensure_directory("figures")
ggsave("figures/figure_2.png", fig2, width = 8, height = 5, dpi = 300)
