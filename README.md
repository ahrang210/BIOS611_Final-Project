# BIOS 611 Final Project: Exploring Obesity Levels, Eating Habits, and Health Behaviors Data

This repository contains an analysis of obesity levels, eating habits, and health behaviors data.

### About Dataset

For this project, I used publicly available data from <https://archive.ics.uci.edu/dataset/544/estimation+of+obesity+levels+based+on+eating+habits+and+physical+condition>. The dataset includes obesity levels, eating habits, and health behaviors of individuals in Mexico, Peru, and Colombia. The data contains 2111 records. Of those, 498 records were collected from a web survey, and 1613 records were generated synthetically using the Weka tool and the SMOTE filter (to balance the distribution of obesity level categories).

### Using this repository

- **How to build your Docker image:** In the terminal on your machine, navigate to the project directory where you downloaded the files from this repository. Then, run the following command to build a Docker image that contains all the software packages required for this project.

  ```         
  docker build . -t ahrangjung
  ```

  I use `rocker/rstudio` as the base Docker image on my MacBook (M3). If you are using a different machine, you may want to use `rocker/verse` instead. You can change the base image by replacing `FROM rocker/rstudio` with `FROM rocker/verse` in the Dockerfile.

- **How to run your Docker container:** After building the Docker image, run the following command to start an RStudio server instance.

  ```         
  docker run --rm -it \
  -p 8787:8787 \
  -e PASSWORD=password \
  -v $(pwd):/home/rstudio/work \
  ahrangjung
  ```

  You can set your own password for the `rstudio` user in the Docker container by replacing `password` after `PASSWORD=` with your preferred password. Otherwise, the default password is `password`.

- **How to build and run the Docker container using the start script:** Instead of running the commands above separately, you can simply run the `start.sh` script in your terminal. Make sure to run the `start.sh` script from the project's root directory (the directory containing the Dockerfile). This script builds the Docker image and runs the container.

  ```         
  bash start.sh
  ```

- **How to connect to the running RStudio:** Open a web browser on your machine and visit [http://localhost:8787](http://localhost:8787/).

  After logging in to RStudio Server, navigate to the `work` folder and select **Set As Working Directory** to set it as your working directory.

### Project organization

The project is organized around a Makefile, which defines how each artifact is created and how the artifacts depend on one another. The best way to understand the workflow of this project is to examine the Makefile.

I have organized the project as a series of artifacts, including cleaned datasets, figures, statistical models, and the final report. The Makefile specifies the files and scripts required to create each artifact and automatically manages their dependencies.

The Makefile allows you to reproduce an artifact and all the artifacts it depends on simply by running the corresponding `make` command. It also automatically rebuilds artifacts when their source files or dependencies have been updated.

### What to look at

This analysis produces five final outputs:

1.  Figure 1: Distribution of Body mass index (BMI) category by gender among survey respondents.

2.  Figure 2: Age distribution by BMI category and gender among survey respondents.

3.  Figure 3: Relationship between age and BMI by gender among survey respondents.

4.  Figure 4: Final decision tree for the six obesity categories, fitted on the full dataset using five predictors (family history of overweight, gender, age, vegetable consumption frequency, and alcohol consumption) with a maximum depth of 4.

5.  Report: Final report presenting the details of the results

To generate all four figures, run the following command in your terminal:

```         
make figures
```

To generate the final report (along with all the figures and other artifacts it depends on), run:

```         
make reports/report_final_project.html
```

To remove all generated files, run:

```         
make clean
```

### Results

This analysis shows obesity levels and related eating and behavioral factors. Build the report to find out the details.
