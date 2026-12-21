## J3 (8 December 2026). Donors per class for 80% power at the standardized differences observed in published organoid source data (J2),
## with the exact formula of D_power_batch_sensitivity.R. Observed differences are on the within-line scale (fields from three preparations of one line);
## the design standardizes on total variance including donors, so d_total = |g| * sqrt(1 - donor share).
## Run: Rscript J3_power_from_published_effects.R <J2 csv> <out dir>
args <- commandArgs(trailingOnly = TRUE); e <- read.csv(args[1]); out <- args[2]
exact <- function(k, b, m, d, s_don, s_bat) { v <- s_don + s_bat / b + (1 - s_don - s_bat) / (b * m)
  se <- sqrt(2 * v / k); df <- 2 * k - 2; tc <- qt(0.975, df); ncp <- d / se; 1 - pt(tc, df, ncp) + pt(-tc, df, ncp) }
mink <- function(d, s_don, s_bat, b = 2, m = 5) { for (k in 3:400) if (exact(k, b, m, d, s_don, s_bat) >= 0.8) return(k); NA }
g <- expand.grid(row = seq_len(nrow(e)), s_don = c(0.1, 0.3, 0.5), s_bat = c(0.1, 0.3))
g$endpoint <- e$endpoint[g$row]; g$contrast <- e$contrast[g$row]; g$g_obs <- abs(e$hedges_g[g$row]); g$g_lo <- abs(e$g_hi[g$row]); g$d_total <- g$g_obs * sqrt(1 - g$s_don)
g$donors_80 <- mapply(mink, g$d_total, g$s_don, g$s_bat); g$donors_80_at_lower_ci <- mapply(function(x, a, b) mink(x * sqrt(1 - a), a, b), pmax(g$g_lo, 0.05), g$s_don, g$s_bat)
g$power_at_14 <- mapply(function(d, a, b) exact(14, 2, 5, d, a, b), g$d_total, g$s_don, g$s_bat)
write.csv(g[, -1], file.path(out, "J3_donors_80_from_published_effects.csv"), row.names = FALSE)
c0 <- g[g$s_don == 0.3 & g$s_bat == 0.3, ]
cat("Central scenario (donor 0.3, batch 0.3, 2 batches, 5 organoids per batch):\n"); print(c0[, c("endpoint", "contrast", "g_obs", "d_total", "donors_80", "donors_80_at_lower_ci", "power_at_14")], row.names = FALSE, digits = 3)
cat("\nMedian |g| over", nrow(e), "contrasts:", round(median(abs(e$hedges_g)), 2), " range", round(range(abs(e$hedges_g)), 2), "\n")
d_grid <- data.frame(d = seq(0.3, 1.5, 0.1)); for (sd in c(0.1, 0.3, 0.5)) d_grid[[paste0("donors_80_sdon", sd)]] <- sapply(d_grid$d, mink, s_don = sd, s_bat = 0.3)
write.csv(d_grid, file.path(out, "J3_donors_80_by_d_grid.csv"), row.names = FALSE); print(d_grid)
