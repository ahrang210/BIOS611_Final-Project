FROM rocker/rstudio

RUN R -e "install.packages(c('tidyverse','dplyr', 'ggplot2', 'readr', 'stringr', 'rpart', 'rpart.plot', 'randomForest'))"
