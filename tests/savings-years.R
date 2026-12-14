library(firemath)

# Accumulate the annual saving at year end until the portfolio funds 25x expenses.
for (expenses in c(0, 48000, 68000)) {
  years <- fire_savings_rate(80000, expenses)$years_to_fi_at_4pct
  balance <- 0
  periods <- 0L
  while (balance < 25 * expenses) {
    balance <- balance * 1.04 + (80000 - expenses)
    periods <- periods + 1L
  }
  stopifnot(ceiling(years) == periods)
}
stopifnot(fire_savings_rate(80000, 48000)$years_to_fi_at_4pct == 23.4)
