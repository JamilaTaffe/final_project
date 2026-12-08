This project examines the relationship between work
arrangements and employee well-being using the 
Post-Pandemic Remote Work Health Impact 2025 dataset.

# Repository Structure 

* data: contains dataset used for analysis
* R: R script used to import, clean and analyze the data as
well as create the table and figure
* rmd: contains R Markdown files used to generate the 
final HTML report
* Makefile: contains the command for generating the final
report
*Report:contains the report created by docker
* final_report.html: generated final HTML report
* Dockerfile: builds the docker image

# How to generate the report
1. Open terminal
2. Go to the main project folder
3. Run: `make install` to restore packages
4. Run: `make report`

# Where to find analysis code
* Table 1: Located in R folder then file called analysis. R,
it groups the data by work arrangement and burnout level
and calculates counts and percentages
* Figure 1: Located in R folder then file called analysis.R,
this creates a boxplot comparing work-life balance
across burnout levels

# Building the docker image
* Dockerhub image: https://hub.docker.com/r/jamilataffe/final_project
* With docker running in the background, in the project folder, run: 
  docker build --platform linux/amd64 -t jamilataffe/final_project .

# Creating the report with Docker
 In the project folder run either:
  `make docker-report` or `make docker-report-windows`
The final report will be located in report/final_report.html