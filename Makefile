SHELL := /bin/bash -l

.PHONY: clean 
.PHONY: figures

figures: figures/figure_1.png\
         figures/figure_2.png\
         figures/figure_3.png\
         figures/decision_tree_final.png

clean:
	rm -rf derived_data/*
	rm -rf logs/*
	rm -rf figures/*
	rm -rf models/*
	rm -rf reports/*

	
# This creates clean datasets for making figures.	
derived_data/obesity_clean.csv derived_data/survey.csv derived_data/survey.rds derived_data/modeling.csv derived_data/modeling.rds:\
 source_data/ObesityDataSet.csv\
 data_cleaning_obesity.R\
 utils.R
	Rscript data_cleaning_obesity.R

# This creates a bar chart of Frequency of BMI Categories by Gender from survey data (Figure 1).
figures/figure_1.png:\
 derived_data/survey.rds\
 figure1.R\
 utils.R
	Rscript figure1.R

# This creates a box plot of BMI Categories and Age by Gender from survey data (Figure 2).
figures/figure_2.png:\
 derived_data/survey.rds\
 figure2.R\
 utils.R
	Rscript figure2.R

# This creates a scatter plot with line graph of Age and BMI Levels by Gender from survey data (Figure 3).
figures/figure_3.png:\
 derived_data/survey.rds\
 figure3.R\
 utils.R
	Rscript figure3.R

# This makes decision tree models on train and test data, 
# evaluate accuracy of the decision tree models to check for overfitting, and
# make a final decision tree model using the same setting (from the train & test) and fitting on all data.
models/tree_final.rds:\
 derived_data/modeling.rds\
 make_decision_tree_model.R\
 utils.R
	Rscript make_decision_tree_model.R

# This creates a final decision tree Final decision tree for the six obesity categories, 
# fitted on the full dataset using five predictors (family history of overweight, gender, age, 
# vegetable consumption frequency, and alcohol consumption) with a maximum depth of 4 
# (Figure 4: decision_tree_final).
figures/decision_tree_final.png:\
 models/tree_final.rds\
 figure4.R\
 utils.R
	Rscript figure4.R

# This creates a final report.
reports/report_final_project.html:\
 report_final_project.Rmd\
 figures/figure_1.png\
 figures/figure_2.png\
 figures/figure_3.png\
 figures/decision_tree_final.png
	R -e "rmarkdown::render('report_final_project.Rmd', output_format = 'html_document', output_dir='reports')"
 