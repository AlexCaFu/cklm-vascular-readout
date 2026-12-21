## Analysis D v1.3 (17 November 2026): exact power with a larger between-batch share.
## Anchors (read 17 Nov 2026): donor effects 5-46% of iPSC phenotype variance (Kilpinen 2017, doi:10.1038/nature22403);
## differentiation batch the largest source of transcriptional variation in kidney organoids (Phipson 2018, doi:10.1038/s41592-018-0253-2).
args <- commandArgs(trailingOnly = TRUE); outdir <- if (length(args) >= 1) args[1] else "."
exact <- function(k, b, m, d, s_don, s_bat) { v <- s_don + s_bat / b + (1 - s_don - s_bat) / (b * m)
  se <- sqrt(2 * v / k); df <- 2 * k - 2; tc <- qt(0.975, df); ncp <- d / se; 1 - pt(tc, df, ncp) + pt(-tc, df, ncp) }
ex <- expand.grid(d = 0.8, s_don = c(0.1, 0.3, 0.5), s_bat = c(0.1, 0.2, 0.3), b = c(2, 3), m = c(5, 15), k = 4:40)
ex$power_exact <- mapply(exact, ex$k, ex$b, ex$m, ex$d, ex$s_don, ex$s_bat)
write.csv(ex, file.path(outdir, "D_power_exact_batch_sensitivity.csv"), row.names = FALSE)
mink <- aggregate(k ~ s_don + s_bat + b + m, data = ex[ex$power_exact >= 0.80, ], FUN = min)
write.csv(mink, file.path(outdir, "D_min_donors_80_exact_batch_sensitivity.csv"), row.names = FALSE)
print(mink[order(mink$b, mink$m, mink$s_bat, mink$s_don), ], row.names = FALSE)
