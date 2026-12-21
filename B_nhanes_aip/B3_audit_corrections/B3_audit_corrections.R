## Analysis B3 (21 November 2026): corrections after the code audit of 20 to 21 November 2026.
## Finding D01/D02: the cardiometabolic covariate axis_cm_noLip and the axis count included chronic kidney disease
## (KDIGO moderate risk or higher is a stage 2 criterion), so every participant with CKD had the covariate TRUE and
## was counted on two axes. Here the cardiometabolic axis excludes both lipid and kidney criteria:
##   axis_cm_core = cardiovascular disease, hypertension, diabetes, or metabolic syndrome by waist, blood pressure and glucose.
## Finding D03/D05/B1: counts of participants affected by missing blood pressure, fasting glucose 125 mg/dL and missing alcohol data,
## and a sensitivity analysis restricted to participants with blood pressure measured.
## Run from the folder B/:  Rscript ../B3/B3_audit_corrections.R raw ../B3/out P ;  Rscript ../B3/B3_audit_corrections.R raw_L ../B3/out_L L
a0 <- commandArgs(trailingOnly = TRUE); rawdir0 <- a0[1]; out3 <- a0[2]; cyc <- a0[3]
tmp <- file.path(tempdir(), "B_main"); dir.create(tmp, showWarnings = FALSE); dir.create(out3, showWarnings = FALSE, recursive = TRUE)
commandArgs <- function(...) c(rawdir0, tmp, cyc); source("B_nhanes_aip.R", local = FALSE); rm(commandArgs)
suppressPackageStartupMessages({library(survey); library(dplyr)})
d$bp_missing <- is.na(d$htn)
d$axis_cm_core <- with(d, cvd | (!is.na(htn) & htn) | ms_noLip | dm)
d$masld <- d$liver == "MASLD"; d$ckd <- d$axis_k
d$axes_core <- d$axis_cm_core + d$ckd + d$masld
d$glu125 <- !is.na(d$LBXGLU) & d$LBXGLU > 124 & d$LBXGLU < 126
d$alc_missing <- is.na(d$gwk)
an <- d$an
cnt <- data.frame(item = c("analytic sample", "no blood pressure reading and not on medication (htn NA)", "fasting glucose above 124 and below 126 mg/dL",
  "of these, classified neither prediabetes nor diabetes", "alcohol intake missing", "alcohol intake missing and classified MASLD",
  "CKD", "CKD with axis_cm_noLip FALSE (must be 0 by construction)", "CKD with axis_cm_core FALSE", "Other SLD"),
  n = c(sum(an), sum(an & d$bp_missing), sum(an & d$glu125), sum(an & d$glu125 & !d$dm & !d$prediab), sum(an & d$alc_missing),
        sum(an & d$alc_missing & d$masld, na.rm = TRUE), sum(an & d$ckd), sum(an & d$ckd & !d$axis_cm_noLip), sum(an & d$ckd & !d$axis_cm_core), sum(an & d$liver == "Other SLD", na.rm = TRUE)))
write.csv(cnt, file.path(out3, "B3_counts.csv"), row.names = FALSE); print(cnt)
des <- svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTSAFPRP, nest = TRUE, data = d); s <- subset(des, an)
row <- function(m, term, label) { co <- summary(m)$coefficients; ci <- confint(m); data.frame(model = label, term = term, beta = co[term, 1], lo = ci[term, 1], hi = ci[term, 2],
  se = co[term, 2], p = co[term, 4], n = nrow(m$model), row.names = NULL) }
nosld <- subset(s, liver != "Other SLD"); bpok <- subset(s, !bp_missing)
r <- rbind(
  row(svyglm(AIP ~ ckd + age + female, s), "ckdTRUE", "AIP, CKD vs not, adjusted age and sex"),
  row(svyglm(AIP ~ ckd + age + female + axis_cm_core, s), "ckdTRUE", "AIP, CKD vs not, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria"),
  row(svyglm(AIP ~ ckd + masld + age + female + axis_cm_core, nosld), "ckdTRUE", "AIP, CKD vs not, mutually adjusted for MASLD (Other SLD excluded)"),
  row(svyglm(AIP ~ masld + age + female + axis_cm_core, nosld), "masldTRUE", "AIP, MASLD vs no SLD, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria"),
  row(svyglm(AIP ~ ckd + masld + age + female + axis_cm_core, nosld), "masldTRUE", "AIP, MASLD vs no SLD, mutually adjusted for CKD"),
  row(svyglm(AIP ~ axis_cm_core + ckd + masld + age + female, nosld), "axis_cm_coreTRUE", "AIP, cardiometabolic axis (no lipid or kidney criteria), mutually adjusted"),
  row(svyglm(AIP ~ axes_core + age + female, s), "axes_core", "AIP per additional axis, three non-overlapping axes"),
  row(svyglm(AIP ~ ckd + age + female + axis_cm_core, bpok), "ckdTRUE", "AIP, CKD vs not, participants with blood pressure assessed"),
  row(svyglm(AIP ~ masld + age + female + axis_cm_core, subset(bpok, liver != "Other SLD")), "masldTRUE", "AIP, MASLD vs no SLD, participants with blood pressure assessed"),
  row(svyglm(AIP ~ stage_noTG_num + age + female, bpok), "stage_noTG_num", "AIP per lipid-free stage, participants with blood pressure assessed"),
  row(svyglm(AIP ~ masld + age + female + axis_cm_core, subset(nosld, !alc_missing)), "masldTRUE", "AIP, MASLD vs no SLD, participants with alcohol intake reported"),
  row(svyglm(AIP ~ stage_noTG_num + age + female, s), "stage_noTG_num", "AIP per lipid-free stage (unchanged from Analysis B)"),
  row(svyglm(AIP ~ sld + age + female + axis_cm_core, s), "sldTRUE", "AIP, steatosis by CAP alone (302 dB/m or more) vs none, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria"))
mn <- svyby(~AIP, ~axes_core, s, svymean); mn <- data.frame(axes_core = mn$axes_core, mean_AIP = mn$AIP, lo = mn$AIP - 1.96 * mn$se, hi = mn$AIP + 1.96 * mn$se, n_unweighted = as.vector(table(s$variables$axes_core)))
write.csv(mn, file.path(out3, "B3_mean_AIP_by_axes_core.csv"), row.names = FALSE); print(mn, digits = 3)
write.csv(r, file.path(out3, "B3_corrected_models.csv"), row.names = FALSE)
s$variables$all3 <- with(s$variables, axis_cm_core & ckd & masld); s$variables$all3_old <- with(s$variables, axes_noLip == 3)
pv <- function(v, lab) { m <- svymean(as.formula(paste0("~", v)), s, na.rm = TRUE); ci <- confint(m); data.frame(quantity = lab, pct = 100 * coef(m)[2], lo = 100 * ci[2, 1], hi = 100 * ci[2, 2], n_unweighted = sum(s$variables[[v]], na.rm = TRUE), row.names = NULL) }
pr <- rbind(pv("all3", "all three non-overlapping axes (cardiometabolic without lipid or kidney criteria, CKD, MASLD)"), pv("all3_old", "all three axes as originally defined (axes_noLip = 3)"))
tb <- as.data.frame(svytable(~axes_core, s)); tb$pct <- 100 * tb$Freq / sum(tb$Freq); write.csv(tb, file.path(out3, "B3_axes_core_distribution.csv"), row.names = FALSE)
write.csv(pr, file.path(out3, "B3_three_axis_prevalence.csv"), row.names = FALSE); print(r[, c(1, 3:5, 7, 8)], digits = 3); print(pr, digits = 3)
writeLines(capture.output(sessionInfo()), file.path(out3, "B3_sessionInfo.txt"))
