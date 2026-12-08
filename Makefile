IMAGE = jamilataffe/final_project

.PHONY: report clean install docker-report docker-report-windows

report: 
	Rscript -e "rmarkdown::render('rmd/final_report.Rmd', output_file='final_report.html', output_dir='.', knit_root_dir='.')"

clean: 
	rm -f final_report.html

install:
	Rscript -e "renv::restore(prompt = FALSE)"

docker-report:
	mkdir -p report && docker run --rm --platform linux/amd64 -v "$$(pwd)/report":/home/rstudio/final_project/report $(IMAGE)

docker-report-windows:
	mkdir -p report && docker run --rm --platform linux/amd64 -v "/$$(pwd)/report":/home/rstudio/final_project/report $(IMAGE)