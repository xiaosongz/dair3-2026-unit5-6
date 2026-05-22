## viz.R — figure builders.
##
## One function per figure. Each function takes the tibble produced by a
## function in metrics.R (NOT raw data) and returns a ggplot object.
## Notebooks render and save; they should not build plot layers inline.

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(here)
})

FIG_DIR <- here("output", "figures")

## ---- Forest plot of stratum rates with Wilson CIs ---------------------
##
## Input: output of `stratum_rates()`. Expects columns `<group>`, `p`,
## `lower`, `upper`, and integer `n`.
fig_stratum_rates <- function(rates, group_col, title = NULL, x_label = NULL) {
  group_sym <- rlang::ensym(group_col)
  ggplot(rates, aes(x = !!group_sym, y = p, ymin = lower, ymax = upper)) +
    geom_pointrange(size = 0.4) +
    geom_text(aes(label = paste0("n=", n)),
              vjust = -1.5, size = 3, color = "gray40") +
    scale_y_continuous(labels = scales::percent_format(accuracy = 0.1)) +
    labs(
      x        = x_label %||% rlang::as_string(group_sym),
      y        = "Rate (95% Wilson CI)",
      title    = title
    ) +
    theme_project()
}

## ggplot save helper — writes both png (for slides) and pdf (for vector
## inclusion in TeX), at a consistent size, into output/figures/.
save_fig <- function(plot, name, width = 6.5, height = 4, dpi = 300) {
  ggsave(file.path(FIG_DIR, paste0(name, ".png")),
         plot, width = width, height = height, dpi = dpi)
  ggsave(file.path(FIG_DIR, paste0(name, ".pdf")),
         plot, width = width, height = height)
  invisible(plot)
}
