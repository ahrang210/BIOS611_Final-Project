library(tidyverse)
source("utils.R")

raw <- read_csv("source_data/ObesityDataSet.csv")

yes_no <- c("no", "yes")
freq4  <- c("no", "Sometimes", "Frequently", "Always")

df <- raw %>% mutate(
  Gender = factor(Gender, levels = c("Female", "Male")),
  family_history_with_overweight = factor(family_history_with_overweight, levels = yes_no),
  FAVC = factor(FAVC, levels = yes_no),
  CAEC = factor(CAEC, levels = freq4, ordered = TRUE),
  SMOKE = factor(SMOKE, levels = yes_no),
  SCC = factor(SCC, levels = yes_no),
  CALC = factor(CALC, levels = freq4, ordered = TRUE),
  MTRANS = factor(MTRANS, levels = c("Public_Transportation", "Automobile", "Walking", "Motorbike", "Bike")),
  NObeyesdad = factor(NObeyesdad,
                      levels = c("Insufficient_Weight", "Normal_Weight",
                                 "Overweight_Level_I", "Overweight_Level_II",
                                 "Obesity_Type_I", "Obesity_Type_II", "Obesity_Type_III"),
                      ordered = TRUE)
) # %>% rename_with(tolower)


# Create new variables with correctly labeled factors for categorical variables
df <- df %>% mutate(
  FCVC_raw = FCVC, NCP_raw = NCP, CH2O_raw = CH2O, FAF_raw = FAF, TUE_raw = TUE,
  FCVC = factor(round(FCVC_raw), levels = 1:3,
                labels = c("Never", "Sometimes", "Always"), ordered = TRUE),
  
  # NCP: the original answers are coded 1 / 3 / 4 (code 2 never occurs in the real responses), so snap each value to the nearest original answer.
  NCP = cut(NCP_raw, breaks = c(-Inf, 2.5, 3.5, Inf), right = FALSE,
            labels = c("1-2 meals", "3 meals", ">3 meals"), ordered_result = TRUE),
  CH2O = factor(round(CH2O_raw), levels = 1:3,
                labels = c("<1L", "1-2L", ">2L"), ordered = TRUE),
  FAF = factor(round(FAF_raw), levels = 0:3,
               labels = c("None", "1-2 days", "3-4 days", "5-6 days"), ordered = TRUE),
  TUE = factor(round(TUE_raw), levels = 0:2,
               labels = c("0-2h", "3-5h", ">5h"), ordered = TRUE),
  BMI = Weight / Height^2,
  
  # Overweight_Level_I and Overweight_Level_II are merged into "Overweight", 
  # Change Obesity_type_ labels to Obesity_Class_
  obesity = case_when(NObeyesdad %in% c("Overweight_Level_I", "Overweight_Level_II") ~ "Overweight", 
                      NObeyesdad == "Insufficient_Weight" ~ "Underweight",
                      NObeyesdad == "Obesity_Type_I" ~ "Obesity_Class_1",
                      NObeyesdad == "Obesity_Type_II" ~ "Obesity_Class_2",
                      NObeyesdad == "Obesity_Type_III" ~ "Obesity_Class_3",
                      TRUE ~ NObeyesdad),
  obesity = factor(obesity, levels = c("Underweight", "Normal_Weight", "Overweight",
                                 "Obesity_Class_1", "Obesity_Class_2", "Obesity_Class_3"),
                      ordered = TRUE)
)

ensure_directory("derived_data")
write_csv(df, "derived_data/obesity_clean.csv")

survey <- df %>% slice(1:498)
write_csv(survey, "derived_data/survey.csv")
write_rds(survey, "derived_data/survey.rds")

modeling <- df %>% select(-c(Height, Weight, BMI, NObeyesdad, ends_with("_raw")))
write_csv(modeling, "derived_data/modeling.csv")
write_rds(modeling, "derived_data/modeling.rds")
