# package/ — stabilized methods

When a function in `R/` settles and is reused across stages (or across
projects), promote it to a proper R package here so it becomes citable
and version-pinnable.

The `exampleMethods/` subdirectory is a minimal skeleton. To enable:

1. Edit `exampleMethods/DESCRIPTION` (Package name, Title, Authors).
2. Write functions in `exampleMethods/R/`, with roxygen `#'` headers.
3. From this directory: `R -e 'roxygen2::roxygenise("exampleMethods")'`
   to regenerate `man/` and `NAMESPACE`. The skeleton ships with `man/`
   empty so `R CMD check` will not pass until roxygenise has been run
   at least once.
4. Install for local use: `R -e 'devtools::install("exampleMethods")'`.

This mirrors the `loop.estimator/` package from rebarLoop — same idea,
empty until you have a method worth packaging.
