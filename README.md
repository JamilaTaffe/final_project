This project examines the relationship between work
arrangements and employee well-being using the 
Post-Pandemic Remote Work Health Impact 2025 dataset.

# Repository Structure 

* data: contains dataset used for analysis
* R: R script used to import, clean and analyze the data as
well as create the table and figure
* report: contains R Markdown files used to generate the 
final HTML report
* Makefile: contains the command for generating the final
report
* final_report.html: generated final HTML report

# How to generate the report
1. Open terminal
2. Go to the main project folder
3. Run: make report

# Where to find analysis code
* Table 1: Located in R folder then file called analysis. R,
it groups the data by work arrangement and burnout level
and calculates counts and percentages
* Figure 1: Located in R folder then file called analysis.R,
this creates a boxplot comparing work-life balance
across burnout levels

## Restoring Package environment 
After cloning the repository, in the folder containing the Makefile, open a terminal and run: 
```bash
make install
```