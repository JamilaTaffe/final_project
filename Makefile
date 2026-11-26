.PHONY: report clean

report: 
	Rscript -e "rmarkdown::render('report/final_report.Rmd', output_file='final_report.html', output_dir='.', knit_root_dir='.')"

clean:
	rm -f final_report.html

install:
	Rscript -e "renv::restore(prompt = FALSE)"