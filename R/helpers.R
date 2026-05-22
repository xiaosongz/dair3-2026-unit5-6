## helpers.R — project-wide constants, factor levels, plot theme.
## Sourced by data_load.R, metrics.R, viz.R, and every Rmd in analysis/.
## Edit this file FIRST when starting a new project — every magic number
## that touches the analysis should live here, not inline.

suppressPackageStartupMessages({
  library(dplyr)
  library(forcats)
  library(ggplot2)
  library(scales)
  library(viridisLite)
})

## NULL-coalescing operator, used in viz.R for optional argument defaults.
`%||%` <- function(a, b) if (is.null(a)) b else a

## ---- Analytic window ---------------------------------------------------

## Replace with the project-specific window. Used everywhere a `year`
## column is filtered so descriptives, main analysis, and plots all
## agree on the cohort.
ANALYTIC_YEARS <- 2009:2022

## ---- Example categorical levels ---------------------------------------

## Template: replace with your project's primary stratifier. The pattern
## is `LEVELS` (the storage representation) + `LABELS` (the display
## representation) + a `*_factor()` helper.
EXAMPLE_LEVELS <- c("low", "mid", "high")
EXAMPLE_LABELS <- c("Low", "Middle", "High")

example_factor <- function(x, labels = EXAMPLE_LABELS) {
  factor(x, levels = EXAMPLE_LEVELS, labels = labels, ordered = TRUE)
}

## ---- Color palette -----------------------------------------------------

## Single source of truth: every figure that splits by `example` should
## read its colors from here so a category is the same color everywhere.
EXAMPLE_PALETTE <- {
  cols <- viridisLite::viridis(length(EXAMPLE_LEVELS), option = "D", end = 0.9)
  names(cols) <- EXAMPLE_LABELS
  cols
}

## ---- ggplot theme ------------------------------------------------------

theme_project <- function(base_size = 11) {
  theme_minimal(base_size = base_size) +
    theme(
      panel.grid.minor   = element_blank(),
      panel.grid.major.x = element_blank(),
      strip.text         = element_text(face = "bold"),
      plot.title         = element_text(face = "bold", size = base_size + 2),
      plot.subtitle      = element_text(color = "gray30"),
      plot.caption       = element_text(color = "gray40", hjust = 0),
      legend.position    = "bottom"
    )
}

## ---- Inline formatters -------------------------------------------------

## p-value formatter for use in figure captions / inline text.
fmt_p <- function(p, threshold = 1e-4) {
  if (is.na(p)) return("p = NA")
  if (p < threshold) sprintf("p < %g", threshold)
  else paste0("p = ", signif(p, 3))
}

## Percent with fixed precision — use instead of `scales::percent()`
## when you need exact control over the decimal places.
fmt_pct <- function(x, digits = 1) {
  sprintf(paste0("%.", digits, "f%%"), 100 * x)
}
