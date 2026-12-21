## Analysis D: donors per exposure class needed for a two-class organoid comparison (projection)
## Version 1, 17 November 2026. Balanced nested design: donors within class, organoids within donor.
## Analysis on donor means (equivalent to a balanced linear mixed model with donor random intercept).
## Inputs are a grid, not estimates: no published variance decomposition for blood vessel organoid
## morphometry was found; the grid is reported as a projection.
args <- commandArgs(trailingOnly = TRUE)
outdir <- if (length(args) >= 1) args[1] else "."
power_fn <- function(k, m, d, icc, alpha = 0.05) {
  ## total SD = 1; between-donor variance = icc; within-donor variance = 1 - icc
  v_mean <- icc + (1 - icc) / m          # variance of one donor mean
  se <- sqrt(2 * v_mean / k)              # SE of difference between class means
  df <- 2 * k - 2
  ncp <- d / se
  tc <- qt(1 - alpha / 2, df)
  1 - pt(tc, df, ncp) + pt(-tc, df, ncp)
}
grid <- expand.grid(d = c(0.5, 0.8, 1.0), icc = c(0.1, 0.3, 0.5), m = c(3, 10, 30))
grid$donors_per_class_80 <- mapply(function(d, icc, m) {
  for (k in 2:200) if (power_fn(k, m, d, icc) >= 0.80) return(k); NA }, grid$d, grid$icc, grid$m)
grid$total_organoids <- grid$donors_per_class_80 * 2 * grid$m
## sensitivity: halve and double between-donor share
sens <- expand.grid(d = 0.8, icc_base = 0.3, factor = c(0.5, 1, 2), m = 10)
sens$icc <- pmin(sens$icc_base * sens$factor, 0.95)
sens$donors_per_class_80 <- mapply(function(d, icc, m) {
  for (k in 2:200) if (power_fn(k, m, d, icc) >= 0.80) return(k); NA }, sens$d, sens$icc, sens$m)
## Monte Carlo check of one cell with lme4 if available
mc <- NA
if (requireNamespace("lme4", quietly = TRUE)) {
  set.seed(20261117); k <- grid$donors_per_class_80[grid$d == 0.8 & grid$icc == 0.3 & grid$m == 10]; m <- 10
  hits <- replicate(1000, {
    cls <- rep(0:1, each = k * m); don <- rep(1:(2 * k), each = m)
    y <- 0.8 * cls + rnorm(2 * k, 0, sqrt(0.3))[don] + rnorm(2 * k * m, 0, sqrt(0.7))
    dm <- tapply(y, don, mean); cm <- tapply(cls, don, mean)
    t.test(dm[cm == 1], dm[cm == 0], var.equal = TRUE)$p.value < 0.05 })
  mc <- mean(hits)
}
write.csv(grid, file.path(outdir, "D_power_grid.csv"), row.names = FALSE)
write.csv(sens, file.path(outdir, "D_power_sensitivity.csv"), row.names = FALSE)
writeLines(paste("Monte Carlo power at d=0.8, ICC=0.3, m=10, k from grid:", mc), file.path(outdir, "D_montecarlo_check.txt"))
print(grid); print(sens); cat("MC check:", mc, "\n")
