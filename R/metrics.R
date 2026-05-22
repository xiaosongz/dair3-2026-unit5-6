## metrics.R — inferential statistics.
##
## Every function here takes a tibble (the output of a `R/data_load.R`
## loader) and returns either (a) a tidy tibble of estimates with CIs,
## or (b) a named list of test statistics for inline reporting.
##
## Functions should NOT call read_*() or print/plot — those belong to
## data_load.R and viz.R respectively. This keeps statistics testable
## in isolation.

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(binom)
  library(broom)
})

## ---- Wilson CIs for a binary outcome by stratum -----------------------
##
## Args
##   df          : tibble with the stratifier `group` and outcome `outcome` (0/1).
##   group_col   : bare name of the stratifier column.
##   outcome_col : bare name of the 0/1 outcome column.
##   conf_level  : confidence level for the Wilson interval.
##
## Returns one row per group: n, n_pos, p, lower, upper.
stratum_rates <- function(df, group_col, outcome_col, conf_level = 0.95) {
  group_sym   <- rlang::ensym(group_col)
  outcome_sym <- rlang::ensym(outcome_col)
  df %>%
    filter(!is.na(!!group_sym)) %>%
    group_by(!!group_sym) %>%
    summarise(
      n     = n(),
      n_pos = sum(!!outcome_sym, na.rm = TRUE),
      .groups = "drop"
    ) %>%
    mutate(
      ci    = binom::binom.confint(n_pos, n, conf.level = conf_level, methods = "wilson"),
      p     = ci$mean,
      lower = ci$lower,
      upper = ci$upper
    ) %>%
    select(-ci)
}

## ---- Cochran-Armitage trend across an ordered stratifier --------------
##
## Use when the stratifier is ordinal (e.g. quintile, distance bucket).
## Returns chi-squared statistic and p-value; equivalent to prop.trend.test
## with linear scores 1..k.
trend_test <- function(df, group_col, outcome_col) {
  rates <- stratum_rates(df, {{ group_col }}, {{ outcome_col }})
  ct <- suppressWarnings(prop.trend.test(rates$n_pos, rates$n))
  list(
    chi2 = unname(ct$statistic),
    df   = unname(ct$parameter),
    p    = ct$p.value
  )
}
