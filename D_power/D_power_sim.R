## Analysis D v1.1: power by simulation for a nested design (projection). 17 November 2026.
## Organoid within differentiation batch within serum donor within exposure class.
## Primary endpoint: basement membrane thickness, standardized (total variance 1).
## Variance shares are SCENARIOS, not estimates: no published decomposition for blood vessel organoid
## morphometry was found (see PROTOCOL.md). Analysis of donor means is exact for a balanced nested design.
args <- commandArgs(trailingOnly = TRUE); outdir <- if (length(args) >= 1) args[1] else "."
set.seed(20261117)
nsim <- 1000; alpha <- 0.05
sim_power <- function(k, b, m, d, s_don, s_bat, nsim) {
  s_org <- 1 - s_don - s_bat
  hits <- replicate(nsim, {
    dm <- sapply(0:1, function(cl) sapply(seq_len(k), function(i) {
      u <- rnorm(1, 0, sqrt(s_don)); v <- rnorm(b, 0, sqrt(s_bat))
      mean(cl * d + u + rep(v, each = m) + rnorm(b * m, 0, sqrt(s_org))) }))
    t.test(dm[, 2], dm[, 1], var.equal = TRUE)$p.value < alpha })
  p <- mean(hits); se <- sqrt(p * (1 - p) / nsim)
  c(power = p, mc_lo = max(0, p - 1.96 * se), mc_hi = min(1, p + 1.96 * se)) }
grid <- expand.grid(d = 0.8, s_don = c(0.1, 0.3, 0.5), s_bat = 0.1, b = 2, m = c(5, 15), k = c(4, 6, 8, 10, 12, 15, 20))
res <- cbind(grid, t(mapply(function(k, b, m, d, s_don, s_bat) sim_power(k, b, m, d, s_don, s_bat, nsim),
                            grid$k, grid$b, grid$m, grid$d, grid$s_don, grid$s_bat)))
res$organoids_per_donor <- res$b * res$m
write.csv(res, file.path(outdir, "D_power_simulation.csv"), row.names = FALSE)
## smallest k with simulated power >= 0.80, per scenario
first80 <- aggregate(k ~ s_don + m, data = res[res$power >= 0.80, ], FUN = min)
write.csv(first80, file.path(outdir, "D_min_donors_80.csv"), row.names = FALSE)
## halved and doubled variance shares around the central scenario (donor 0.3, batch 0.1, m 5, b 2)
sens <- expand.grid(factor = c(0.5, 1, 2), k = c(8, 10, 12, 15))
sens <- cbind(sens, t(mapply(function(f, k) sim_power(k, 2, 5, 0.8, 0.3 * f, 0.1 * f, nsim), sens$factor, sens$k)))
write.csv(sens, file.path(outdir, "D_power_sensitivity_halved_doubled.csv"), row.names = FALSE)
writeLines(capture.output(sessionInfo()), file.path(outdir, "D_sessionInfo.txt"))
print(first80); print(sens)
## v1.2: exact power (noncentral t on donor means) for the same scenarios, to accompany the simulation
exact <- function(k, b, m, d, s_don, s_bat) { v <- s_don + s_bat / b + (1 - s_don - s_bat) / (b * m)
  se <- sqrt(2 * v / k); df <- 2 * k - 2; tc <- qt(0.975, df); ncp <- d / se; 1 - pt(tc, df, ncp) + pt(-tc, df, ncp) }
ex <- expand.grid(d = 0.8, s_don = c(0.1, 0.3, 0.5), s_bat = 0.1, b = 2, m = c(5, 15), k = 4:25)
ex$power_exact <- mapply(exact, ex$k, ex$b, ex$m, ex$d, ex$s_don, ex$s_bat)
write.csv(ex, file.path(outdir, "D_power_exact.csv"), row.names = FALSE)
mink <- aggregate(k ~ s_don + m, data = ex[ex$power_exact >= 0.80, ], FUN = min)
write.csv(mink, file.path(outdir, "D_min_donors_80_exact.csv"), row.names = FALSE)
print(mink); print(ex[ex$s_don == 0.3 & ex$m == 5 & ex$k %in% c(11, 12), ])
