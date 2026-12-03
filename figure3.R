library(ggplot2)
source("utils.R")

survey <- readRDS("derived_data/survey.rds")

fig3 <- ggplot(survey, aes(x = Age, y = BMI)) +
  geom_point(alpha = 0.5, color = "steelblue") +
  geom_smooth(method = "loess", color = "firebrick") +
  geom_hline(yintercept = c(18.5, 25, 30), linetype = "dashed")+
  facet_wrap(~ Gender)+
  labs(x = "Age (years)", y = "BMI (kg/m2)", title = "Age and BMI Levels by Gender from Survey Data")

ensure_directory("figures")
ggsave("figures/figure_3.png", fig3, width = 8, height = 5, dpi = 300)
