## Analysis B4 (21 November 2026, after the statistical review): pooled estimates from ONE combined survey design of the two
## NHANES cycles instead of an inverse-variance (z) pooling of per-cycle estimates. Strata are cycle-specific, a cycle term
## is in every model, and fasting weights are rescaled by the share of the 5.2 years each cycle covers (3.2 and 2.0), as the
## NCHS analytic guidance describes for combining cycles. Confidence limits use the design degrees of freedom of the combined design.
## Also: stage as a factor with a test of linearity, mutually adjusted axis effects with a test of equal effects, paired
## contrasts between lipid markers, weighted retention of the fasting subsample, and corrected counts of missing alcohol data.
## Run from the folder B/:  Rscript ../B4/B4_combined_design.R ../B4
out <- commandArgs(trailingOnly = TRUE)[1]; suppressPackageStartupMessages({library(survey); library(dplyr)})
get <- function(rawdir, cyc) { e <- new.env(); assign("commandArgs", function(...) c(rawdir, file.path(tempdir(), paste0("B_", cyc)), cyc), envir = e); dir.create(file.path(tempdir(), paste0("B_", cyc)), showWarnings = FALSE)
  sink(tempfile()); sys.source("B_nhanes_aip.R", envir = e); sink(); d <- as.data.frame(e$d); d$cycle <- cyc; d }
dP <- get("raw", "P"); dL <- get("raw_L", "L")
prep <- function(d) { d$axis_cm_core <- with(d, cvd | (!is.na(htn) & htn) | ms_noLip | dm); d$ckd <- d$axis_k; d$masld_all <- d$liver == "MASLD"
  d$masld <- ifelse(d$liver == "Other SLD", NA, d$liver == "MASLD"); d$logTG <- log(d$LBXTR); d$CAP <- d$LUXCAPM; d$log2LSM <- log2(d$LUXSMED); d$log2ACR <- log2(d$acr)
  s <- subset(svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTSAFPRP, nest = TRUE, data = d), an)
  for (v in c("AIP", "logTG", "remnant", "CAP", "log2LSM", "egfr", "log2ACR")) { f <- as.formula(paste0("~", v)); d[[paste0("z_", v)]] <- (d[[v]] - coef(svymean(f, s, na.rm = TRUE))[1]) / sqrt(as.numeric(svyvar(f, s, na.rm = TRUE))[1]) }
  d$alc_abstainer <- if ("ALQ111" %in% names(d)) d$ALQ111 %in% 2 else NA; d }
dP <- prep(dP); dL <- prep(dL); cm <- intersect(names(dP), names(dL)); B <- rbind(dP[, cm], dL[, cm])
B$strat <- paste(B$cycle, B$SDMVSTRA); B$cyL <- B$cycle == "L"; B$w <- ifelse(B$cycle == "P", B$WTSAFPRP * 3.2 / 5.2, B$WTSAFPRP * 2 / 5.2)
B$stage_f <- factor(B$stage_noTG_num); B$axes_core <- B$axis_cm_core + B$ckd + B$masld_all; B$d_tg <- B$z_AIP - B$z_logTG; B$d_rem <- B$z_AIP - B$z_remnant
des <- svydesign(ids = ~SDMVPSU, strata = ~strat, weights = ~w, nest = TRUE, data = B); s <- subset(des, an); cat("design df:", degf(s), " n:", sum(B$an), "\n")
row <- function(m, term, label) { co <- summary(m)$coefficients; ci <- confint(m); data.frame(estimate = label, beta = co[term, 1], lo = ci[term, 1], hi = ci[term, 2], p = co[term, 4], n = nrow(m$model), df = m$df.residual, row.names = NULL) }
m_st <- svyglm(AIP ~ stage_f + age + female + cyL, s); m_lin <- svyglm(AIP ~ stage_noTG_num + age + female + cyL, s)
m3 <- svyglm(AIP ~ masld + axis_cm_core + ckd + age + female + cyL, s)
r <- rbind(row(svyglm(AIP ~ ckd + age + female + axis_cm_core + cyL, s), "ckdTRUE", "CKD vs none, adjusted age, sex, cardiometabolic axis"),
  row(svyglm(AIP ~ ckd + age + female + cyL, s), "ckdTRUE", "CKD vs none, adjusted age and sex"), row(m3, "ckdTRUE", "CKD vs none, mutually adjusted (three axes)"),
  row(svyglm(AIP ~ masld + age + female + axis_cm_core + cyL, s), "masldTRUE", "MASLD vs no SLD, adjusted age, sex, cardiometabolic axis"), row(m3, "masldTRUE", "MASLD vs no SLD, mutually adjusted (three axes)"),
  row(m3, "axis_cm_coreTRUE", "Cardiometabolic axis, mutually adjusted (three axes)"), row(svyglm(AIP ~ sld + age + female + axis_cm_core + cyL, s), "sldTRUE", "Steatosis by CAP alone vs none"),
  row(m_st, "stage_f1", "Lipid-free stage 1 vs 0"), row(m_st, "stage_f2", "Lipid-free stage 2 vs 0"), row(m_st, "stage_f3", "Lipid-free stage 3 to 4 vs 0"), row(m_lin, "stage_noTG_num", "Per lipid-free stage (linear score)"),
  row(svyglm(AIP ~ axes_core + age + female + cyL, s), "axes_core", "Per additional axis (linear score)"),
  row(svyglm(d_tg ~ masld + ckd + age + female + axis_cm_core + cyL, s), "masldTRUE", "MASLD: z(AIP) minus z(log triglycerides), SD"), row(svyglm(d_rem ~ masld + ckd + age + female + axis_cm_core + cyL, s), "masldTRUE", "MASLD: z(AIP) minus z(remnant cholesterol), SD"),
  row(svyglm(z_AIP ~ masld + ckd + age + female + axis_cm_core + cyL, s), "masldTRUE", "MASLD vs no SLD, AIP in SD units"), row(svyglm(z_logTG ~ masld + ckd + age + female + axis_cm_core + cyL, s), "masldTRUE", "MASLD vs no SLD, log triglycerides in SD units"),
  row(svyglm(z_remnant ~ masld + ckd + age + female + axis_cm_core + cyL, s), "masldTRUE", "MASLD vs no SLD, remnant cholesterol in SD units"))
mj <- svyglm(AIP ~ z_CAP + z_log2LSM + z_egfr + z_log2ACR + age + female + axis_cm_core + cyL, s)
r <- rbind(r, row(mj, "z_CAP", "Joint organ model: per SD of CAP"), row(mj, "z_log2LSM", "Joint organ model: per SD of log liver stiffness"), row(mj, "z_egfr", "Joint organ model: per SD of eGFR"), row(mj, "z_log2ACR", "Joint organ model: per SD of log albuminuria"))
write.csv(r, file.path(out, "B4_combined_design_estimates.csv"), row.names = FALSE)
wald <- function(m, L) { b <- coef(m); V <- vcov(m); L <- L[, seq_along(b), drop = FALSE]; st <- as.numeric(t(L %*% b) %*% solve(L %*% V %*% t(L)) %*% (L %*% b)) / nrow(L); pf(st, nrow(L), m$df.residual, lower.tail = FALSE) }
z <- function(...) { v <- numeric(12); a <- list(...); for (k in names(a)) v[as.integer(k)] <- a[[k]]; v }
stopifnot(identical(names(coef(m_st))[2:4], c("stage_f1", "stage_f2", "stage_f3")), identical(names(coef(m3))[2:4], c("masldTRUE", "axis_cm_coreTRUE", "ckdTRUE")))
tests <- data.frame(test = c("linearity of the stage score (stage 2 = 2 x stage 1 and stage 3 to 4 = 3 x stage 1)", "equal effects of the three axes (MASLD = cardiometabolic = CKD)"),
  p = c(wald(m_st, rbind(z("2" = -2, "3" = 1), z("2" = -3, "4" = 1))), wald(m3, rbind(z("2" = 1, "3" = -1), z("3" = 1, "4" = -1)))))
write.csv(tests, file.path(out, "B4_tests.csv"), row.names = FALSE)
B$all3 <- B$axis_cm_core & B$ckd & B$masld_all; s <- subset(svydesign(ids = ~SDMVPSU, strata = ~strat, weights = ~w, nest = TRUE, data = B), an)
pm <- svymean(~all3, s); pc <- confint(pm, df = degf(s)); prev <- data.frame(quantity = "all three non-overlapping axes, combined cycles", pct = 100 * coef(pm)[2], lo = 100 * pc[2, 1], hi = 100 * pc[2, 2], n_unweighted = sum(B$all3 & B$an, na.rm = TRUE))
write.csv(prev, file.path(out, "B4_three_axis_prevalence.csv"), row.names = FALSE)
flow <- do.call(rbind, lapply(list(P = dP, L = dL), function(d) { fa <- !is.na(d$WTSAFPRP) & d$WTSAFPRP > 0 & d$age >= 20; data.frame(cycle = d$cycle[1], fasting_adults = sum(fa), analytic = sum(d$an), weighted_retention_pct = 100 * sum(d$WTSAFPRP[d$an]) / sum(d$WTSAFPRP[fa]),
  alcohol_abstainer_lifetime = sum(d$an & d$alc_abstainer, na.rm = TRUE), alcohol_intake_unknown = sum(d$an & is.na(d$gwk) & !(d$alc_abstainer %in% TRUE))) }))
write.csv(flow, file.path(out, "B4_sample_flow.csv"), row.names = FALSE)
print(r, digits = 3, row.names = FALSE); print(tests); print(prev); print(flow); writeLines(capture.output(sessionInfo()), file.path(out, "B4_sessionInfo.txt"))
