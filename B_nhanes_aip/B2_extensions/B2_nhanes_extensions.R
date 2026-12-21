## Analysis B2: extensions of Analysis B in the same analytic samples (specified 20 November 2026, after the
## main results were known; reported as secondary). Run in R from the folder B/:
##   Rscript ../B2/B2_nhanes_extensions.R raw   ../B2/out   P
##   Rscript ../B2/B2_nhanes_extensions.R raw_L ../B2/out_L L
## It sources B_nhanes_aip.R (data preparation, staging and survey design are unchanged) and adds:
##  (1) lipid marker comparison: standardized difference of each marker with MASLD and with CKD, mutually adjusted
##  (2) continuous organ measures: AIP per SD of CAP, liver stiffness, eGFR and albuminuria, singly and jointly
##  (3) effect modification of the MASLD and CKD contrasts by sex, Mexican American ethnicity and diabetes
##  (4) sensitivity: participants not taking prescribed cholesterol medicine
a0 <- commandArgs(trailingOnly = TRUE); rawdir0 <- a0[1]; out2 <- a0[2]; cyc <- a0[3]
tmp <- file.path(tempdir(), "B_main"); dir.create(tmp, showWarnings = FALSE); dir.create(out2, showWarnings = FALSE, recursive = TRUE)
commandArgs <- function(...) c(rawdir0, tmp, cyc)
source("B_nhanes_aip.R", local = FALSE)
rm(commandArgs)
suppressPackageStartupMessages({library(survey); library(dplyr)})
## version 1.1 (21 November 2026, after the code audit): (i) the cardiometabolic covariate excludes kidney as well as lipid
## criteria, because the earlier covariate was TRUE for every participant with CKD by construction; (ii) the MASLD
## contrast compares MASLD with no steatotic liver disease, as in Analysis B (participants with other steatotic liver
## disease are set to missing); (iii) standard errors are written out so that cycles are pooled with the model errors.
d$axis_cm_noLip <- with(d, cvd | (!is.na(htn) & htn) | ms_noLip | dm)   # overrides the definition of B_nhanes_aip.R
d$masld <- ifelse(d$liver == "Other SLD", NA, d$liver == "MASLD"); d$ckd <- d$axis_k
d$logTG <- log(d$LBXTR); d$nonHDL <- d$LBXTC - d$LBDHDD; d$LDL <- d$LBDLDLN; d$HDL <- d$LBDHDD
d$log2LSM <- log2(d$LUXSMED); d$log2ACR <- log2(d$acr); d$CAP <- d$LUXCAPM
chol <- intersect(c("BPQ100D", "BPQ101D"), names(d)); cat("cholesterol medicine variable:", chol, "\n")
d$cholmed <- if (length(chol)) yes(d[[chol[1]]]) else NA
mk <- function() subset(svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTSAFPRP, nest = TRUE, data = d), an)
s0 <- mk()
z <- function(v) { m <- svymean(as.formula(paste0("~", v)), s0, na.rm = TRUE); s <- sqrt(svyvar(as.formula(paste0("~", v)), s0, na.rm = TRUE)); (d[[v]] - coef(m)[1]) / as.numeric(s)[1] }
for (v in c("AIP", "logTG", "remnant", "nonHDL", "LDL", "HDL", "CAP", "log2LSM", "egfr", "log2ACR")) d[[paste0("z_", v)]] <- z(v)
s <- mk()
row <- function(m, term, label, extra = "") { co <- summary(m)$coefficients; ci <- confint(m)
  data.frame(model = label, term = term, beta = co[term, 1], lo = ci[term, 1], hi = ci[term, 2], se = co[term, 2], p = co[term, 4],
             n = nrow(m$model), note = extra, row.names = NULL) }
## (1)
r1 <- do.call(rbind, lapply(c("AIP", "logTG", "remnant", "nonHDL", "LDL", "HDL"), function(v) {
  m <- svyglm(as.formula(paste0("z_", v, " ~ masld + ckd + age + female + axis_cm_noLip")), s)
  rbind(row(m, "masldTRUE", paste0(v, " (SD units), MASLD vs not"), "mutually adjusted for CKD, age, sex, cardiometabolic axis without lipid or kidney criteria"),
        row(m, "ckdTRUE", paste0(v, " (SD units), CKD vs not"), "mutually adjusted for MASLD, age, sex, cardiometabolic axis without lipid or kidney criteria")) }))
write.csv(r1, file.path(out2, "B2_marker_comparison.csv"), row.names = FALSE)
## (2)
r2 <- do.call(rbind, lapply(c("z_CAP", "z_log2LSM", "z_egfr", "z_log2ACR"), function(v) {
  m <- svyglm(as.formula(paste0("AIP ~ ", v, " + age + female + axis_cm_noLip")), s)
  row(m, v, paste0("AIP per SD of ", sub("z_", "", v), ", single organ measure"), "adjusted age, sex, lipid-free cardiometabolic axis") }))
mj <- svyglm(AIP ~ z_CAP + z_log2LSM + z_egfr + z_log2ACR + age + female + axis_cm_noLip, s)
r2 <- rbind(r2, do.call(rbind, lapply(c("z_CAP", "z_log2LSM", "z_egfr", "z_log2ACR"), function(v)
  row(mj, v, paste0("AIP per SD of ", sub("z_", "", v), ", joint model"), "all four organ measures together; adjusted age, sex, lipid-free cardiometabolic axis"))))
sds <- sapply(c("CAP", "log2LSM", "egfr", "log2ACR"), function(v) sqrt(as.numeric(svyvar(as.formula(paste0("~", v)), s0, na.rm = TRUE))[1]))
write.csv(data.frame(measure = names(sds), weighted_sd = sds), file.path(out2, "B2_weighted_sd.csv"), row.names = FALSE)
write.csv(r2, file.path(out2, "B2_continuous_organ_measures.csv"), row.names = FALSE)
## (3)
d$diab <- d$dm; s <- mk()
em <- function(expo, modv, lab) {
  f1 <- as.formula(paste0("AIP ~ ", expo, " * ", modv, " + age + female + axis_cm_noLip"))
  m <- svyglm(f1, s); pint <- regTermTest(m, as.formula(paste0("~", expo, ":", modv)))$p
  out <- do.call(rbind, lapply(c(FALSE, TRUE), function(L) {
    ss <- subset(s, get(modv) == L); mm <- svyglm(as.formula(paste0("AIP ~ ", expo, " + age + female + axis_cm_noLip")), ss)
    r <- row(mm, paste0(expo, "TRUE"), paste0("AIP, ", expo, " vs not, ", lab, " = ", L)); r$n_exposed <- sum(mm$model[[expo]], na.rm = TRUE); r }))
  out$p_interaction <- as.numeric(pint); out }
r3 <- rbind(em("masld", "female", "female"), em("ckd", "female", "female"), em("masld", "mexam", "Mexican American"),
            em("ckd", "mexam", "Mexican American"), em("masld", "diab", "diabetes"), em("ckd", "diab", "diabetes"))
write.csv(r3, file.path(out2, "B2_effect_modification.csv"), row.names = FALSE)
## (4)
if (length(chol)) { ss <- subset(s, !cholmed)
  r4 <- rbind(row(svyglm(AIP ~ masld + age + female + axis_cm_noLip, ss), "masldTRUE", "AIP, MASLD vs not, no prescribed cholesterol medicine"),
              row(svyglm(AIP ~ ckd + age + female + axis_cm_noLip, ss), "ckdTRUE", "AIP, CKD vs not, no prescribed cholesterol medicine"),
              row(svyglm(AIP ~ stage_noTG_num + age + female, ss), "stage_noTG_num", "AIP per lipid-free stage, no prescribed cholesterol medicine"))
  r4$variable <- chol[1]; write.csv(r4, file.path(out2, "B2_no_cholesterol_medicine.csv"), row.names = FALSE) }
writeLines(capture.output(sessionInfo()), file.path(out2, "B2_sessionInfo.txt"))
cat("done", cyc, "analytic n", sum(d$an), "\n")
