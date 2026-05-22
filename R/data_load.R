## data_load.R — read derived analytic tables.
##
## Convention: every loader returns a tibble that is ready for analysis —
## filtered to ANALYTIC_YEARS, with factor columns attached. Notebooks
## should never call `read_parquet()` / `read.csv()` directly; they
## should call a loader here so filter + factor logic is single-sourced.

suppressPackageStartupMessages({
  library(arrow)
  library(dplyr)
  library(here)
})

DERIVED <- here("data", "derived")

## ---- Primary analytic table -------------------------------------------

## Template: replace `cases.parquet` with the actual file produced by
## 01_data_prep.Rmd (or by `src/` Python helpers).
load_cases <- function() {
  read_parquet(file.path(DERIVED, "cases.parquet")) %>%
    filter(year %in% ANALYTIC_YEARS) %>%
    mutate(
      ## Replace `example_raw` with the actual raw column name when the
      ## upstream parquet is finalized in 01_data_prep.Rmd.
      example = example_factor(example_raw)
    )
}

## ---- Aggregated panels ------------------------------------------------

load_year_panel <- function() {
  read_parquet(file.path(DERIVED, "year_panel.parquet")) %>%
    filter(year %in% ANALYTIC_YEARS)
}
