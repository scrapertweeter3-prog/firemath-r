library(firemath)

zero <- fire_math(1000000, 40000, years = 0)
stopifnot(
  zero$years_survived == 0, zero$survives_full_horizon, is.na(zero$first_failed_year),
  fire_math(1000000, 40000, years = 1)$years_survived == 1
)
for (invalid in list(-1, 1.5, Inf, NA_real_)) {
  stopifnot(inherits(try(fire_math(1000000, 40000, years = invalid), silent = TRUE), "try-error"))
}
