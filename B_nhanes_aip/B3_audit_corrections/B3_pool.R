## Pools B3 estimates of the two NHANES cycles (fixed effect, inverse variance) using the model standard errors.
suppressPackageStartupMessages(library(metafor)); d <- commandArgs(trailingOnly = TRUE)[1]
P <- read.csv(file.path(d, "out/B3_corrected_models.csv")); L <- read.csv(file.path(d, "out_L/B3_corrected_models.csv")); stopifnot(identical(P$model, L$model), identical(P$term, L$term))
o <- do.call(rbind, lapply(seq_len(nrow(P)), function(i) { m <- rma(yi = c(P$beta[i], L$beta[i]), sei = c(P$se[i], L$se[i]), method = "FE")
  data.frame(model = P$model[i], beta_2017_2020 = P$beta[i], lo_2017_2020 = P$lo[i], hi_2017_2020 = P$hi[i], n_2017_2020 = P$n[i], beta_2021_2023 = L$beta[i], lo_2021_2023 = L$lo[i], hi_2021_2023 = L$hi[i], n_2021_2023 = L$n[i],
             pooled = as.numeric(m$b), pooled_lo = m$ci.lb, pooled_hi = m$ci.ub, pooled_p = m$pval, Q_p = m$QEp, pooled_hi_below_0.07 = m$ci.ub < 0.07) }))
write.csv(o, file.path(d, "B3_pooled_corrected_models.csv"), row.names = FALSE); print(cbind(substr(o$model, 1, 70), round(o[, c("pooled", "pooled_lo", "pooled_hi", "pooled_p", "Q_p")], 4)), row.names = FALSE)
