FROM rocker/tidyverse:4.6.1
WORKDIR /home/rstudio/final_project
COPY renv.lock .Rprofile ./
COPY renv/activate.R renv/settings.json renv/
RUN Rscript -e "renv::restore(prompt = FALSE)"
COPY Makefile ./
COPY R R
COPY data data
COPY rmd rmd
RUN mkdir report
CMD make report && cp final_report.html report/