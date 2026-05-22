#' Example estimator
#'
#' Placeholder function demonstrating the roxygen header style expected
#' for every export. Replace with a real method when one stabilizes.
#'
#' @param y Numeric vector of outcomes.
#' @param x Numeric vector of covariate values, same length as `y`.
#' @return A length-2 numeric vector: estimate and variance.
#' @export
#' @examples
#' set.seed(1)
#' y <- rnorm(50)
#' x <- rnorm(50)
#' example_estimator(y, x)
example_estimator <- function(y, x) {
  fit <- lm(y ~ x)
  est <- unname(coef(fit)["x"])
  v   <- unname(vcov(fit)["x", "x"])
  c(estimate = est, variance = v)
}
