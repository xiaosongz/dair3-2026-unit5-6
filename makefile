## Pipeline entry point. Each target wraps an `rmarkdown::render` call so
## the html/pdf artifact is the witness that the stage ran cleanly.
##
## Stage convention (rebarLoop):  01..04 Rmd notebooks chained by make.
## Function convention (owl):     all reusable logic lives in R/ or src/,
##                                notebooks only orchestrate and narrate.

.PHONY: all data analysis outputs clean

all: data analysis outputs

## ---- 01: ingest + clean raw inputs into data/processed/ ----
data:
	cd analysis && R -e 'rmarkdown::render("01_data_prep.Rmd")'

## ---- 02-03: descriptives + main analysis ----
analysis:
	cd analysis && R -e 'rmarkdown::render("02_descriptives.Rmd")'
	cd analysis && R -e 'rmarkdown::render("03_main_analysis.Rmd")'

## ---- 04: write figures/tables to output/ ----
outputs:
	cd analysis && R -e 'rmarkdown::render("04_outputs.Rmd")'

## Wipe processed data + outputs but preserve .gitkeep markers so the
## directory structure stays tracked.
clean:
	@echo "Wiping processed data and outputs..."
	find data/processed data/derived -type f ! -name .gitkeep -delete
	find output -type f ! -name .gitkeep -delete
	rm -f analysis/*.html analysis/*.pdf analysis/*.ipynb
	rm -f analysis/*.log analysis/*-tikzDictionary
