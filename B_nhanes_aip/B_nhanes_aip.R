## Analysis B: AIP across CKM stages and steatotic liver disease, NHANES 2017 to March 2020 pre-pandemic
## Version 1, 17 November 2026. Run in R. Set the folder that holds the P_*.xpt files below.
suppressPackageStartupMessages({library(haven); library(survey); library(dplyr)})
options(survey.lonely.psu = "adjust")
args <- commandArgs(trailingOnly = TRUE)
rawdir <- if (length(args) >= 1) args[1] else "raw"
outdir <- if (length(args) >= 2) args[2] else "out"
cycle <- if (length(args) >= 3) args[3] else "P"   ## "P" = 2017-March 2020; "L" = August 2021-August 2023 (v1.1 replication)
## file names and the variables renamed in the 2021-2023 cycle are mapped to the 2017-2020 names
rd <- function(f) {
  fn <- if (cycle == "P") paste0(f, ".xpt") else paste0(sub("^P_", "", f), "_L.xpt")
  d <- read_xpt(file.path(rawdir, fn))
  ren <- c(LBXTLG = "LBXTR", WTSAF2YR = "WTSAFPRP", BPQ150 = "BPQ050A", WTMEC2YR = "WTMECPRP", WTINT2YR = "WTINTPRP")
  for (o in names(ren)) if (o %in% names(d)) names(d)[names(d) == o] <- ren[[o]]
  d <- d[, !(names(d) %in% "WTPH2YR"), drop = FALSE]
  d }

d <- rd("P_DEMO") |>
  left_join(rd("P_TRIGLY"), by = "SEQN") |> left_join(rd("P_HDL"), by = "SEQN") |>
  left_join(rd("P_TCHOL"), by = "SEQN") |> left_join(rd("P_GHB"), by = "SEQN") |>
  left_join(dplyr::select(rd("P_GLU"), -WTSAFPRP), by = "SEQN") |> left_join(rd("P_BIOPRO"), by = "SEQN") |>
  left_join(rd("P_ALB_CR"), by = "SEQN") |> left_join(rd("P_LUX"), by = "SEQN") |>
  left_join(rd("P_BMX"), by = "SEQN") |> left_join(rd("P_BPXO"), by = "SEQN") |>
  left_join(rd("P_BPQ"), by = "SEQN") |> left_join(rd("P_DIQ"), by = "SEQN") |>
  left_join(rd("P_MCQ"), by = "SEQN") |> left_join(rd("P_ALQ"), by = "SEQN") |>
  left_join(rd("P_HEPBD"), by = "SEQN") |> left_join(rd("P_HEPC"), by = "SEQN")

yes <- function(x) !is.na(x) & x == 1
d <- d |> mutate(
  WTSAFPRP = ifelse(is.na(WTSAFPRP), 0, WTSAFPRP),
  female = RIAGENDR == 2, age = RIDAGEYR,
  asian = RIDRETH3 == 6, mexam = RIDRETH1 == 1,
  ## AIP: log10(TG/HDL), both mmol/L
  AIP = log10(LBDTRSI / LBDHDDSI),
  remnant = LBXTC - LBDHDD - LBDLDLN,  ## mg/dL; LDL by NIH (Sampson) equation as released
  sbp = rowMeans(cbind(BPXOSY1, BPXOSY2, BPXOSY3), na.rm = TRUE),
  dbp = rowMeans(cbind(BPXODI1, BPXODI2, BPXODI3), na.rm = TRUE),
  bpmed = yes(BPQ050A),
  htn = (sbp >= 130 | dbp >= 80 | bpmed),
  dm = yes(DIQ010) | yes(DIQ050) | yes(DIQ070) | (!is.na(LBXGH) & LBXGH >= 6.5) | (!is.na(LBXGLU) & LBXGLU >= 126),
  prediab = !dm & ((!is.na(LBXGLU) & LBXGLU >= 100 & LBXGLU <= 124) | (!is.na(LBXGH) & LBXGH >= 5.7 & LBXGH <= 6.4)),
  adip = (!is.na(BMXBMI) & BMXBMI >= ifelse(asian, 23, 25)) |
         (!is.na(BMXWAIST) & BMXWAIST >= ifelse(female, ifelse(asian, 80, 88), ifelse(asian, 90, 102))),
  hiTG = !is.na(LBXTR) & LBXTR >= 135,
  ## metabolic syndrome, 3 of 5 (AHA 2023 advisory wording)
  ms_w = !is.na(BMXWAIST) & BMXWAIST >= ifelse(female, 88, 102),
  ms_h = !is.na(LBDHDD) & LBDHDD < ifelse(female, 50, 40),
  ms_t = !is.na(LBXTR) & LBXTR >= 150,
  ms_b = (!is.na(sbp) & sbp >= 130) | (!is.na(dbp) & dbp >= 85) | bpmed,
  ms_g = (!is.na(LBXGLU) & LBXGLU >= 100) | dm,
  mets = (ms_w + ms_h + ms_t + ms_b + ms_g) >= 3,
  ## eGFR, CKD-EPI 2021 race-free
  k = ifelse(female, 0.7, 0.9), a = ifelse(female, -0.241, -0.302),
  egfr = 142 * pmin(LBXSCR / k, 1)^a * pmax(LBXSCR / k, 1)^(-1.200) * 0.9938^age * ifelse(female, 1.012, 1),
  acr = URDACT,
  Gc = cut(egfr, c(-Inf, 15, 30, 45, 60, 90, Inf), right = FALSE, labels = c("G5","G4","G3b","G3a","G2","G1")),
  Ac = cut(acr, c(-Inf, 30, 300.0001, Inf), right = FALSE, labels = c("A1","A2","A3")),
  kdigo = case_when(
    is.na(Gc) | is.na(Ac) ~ NA_character_,
    Gc %in% c("G4","G5") ~ "very_high",
    Gc == "G3b" & Ac %in% c("A2","A3") ~ "very_high",
    Gc == "G3a" & Ac == "A3" ~ "very_high",
    Gc == "G3b" & Ac == "A1" ~ "high",
    Gc == "G3a" & Ac == "A2" ~ "high",
    Gc %in% c("G1","G2") & Ac == "A3" ~ "high",
    Gc == "G3a" & Ac == "A1" ~ "moderate",
    Gc %in% c("G1","G2") & Ac == "A2" ~ "moderate",
    TRUE ~ "low"),
  ckd_any = kdigo %in% c("moderate","high","very_high"),
  cvd = yes(MCQ160B) | yes(MCQ160C) | yes(MCQ160D) | yes(MCQ160E) | yes(MCQ160F),
  ckm = case_when(
    cvd ~ "3-4", kdigo == "very_high" ~ "3-4",
    hiTG | htn | mets | dm | kdigo %in% c("moderate","high") ~ "2",
    adip | prediab ~ "1", TRUE ~ "0"),
  ## sensitivity staging without any triglyceride or HDL criterion (removes mechanical overlap with AIP)
  ms_noLip = (ms_w + ms_b + ms_g) >= 3,
  ckm_noTG = case_when(
    cvd ~ "3-4", kdigo == "very_high" ~ "3-4",
    htn | ms_noLip | dm | kdigo %in% c("moderate","high") ~ "2",
    adip | prediab ~ "1", TRUE ~ "0"),
  ## alcohol, grams per week (14 g per US standard drink)
  dpw = case_when(ALQ121 == 0 ~ 0, ALQ121 == 1 ~ 7, ALQ121 == 2 ~ 5.5, ALQ121 == 3 ~ 3.5, ALQ121 == 4 ~ 2,
                  ALQ121 == 5 ~ 1, ALQ121 == 6 ~ 2.5 / 4.345, ALQ121 == 7 ~ 1 / 4.345, ALQ121 == 8 ~ 9 / 52,
                  ALQ121 == 9 ~ 4.5 / 52, ALQ121 == 10 ~ 1.5 / 52, TRUE ~ NA_real_),
  drinks = ifelse(ALQ130 %in% c(777, 999), NA, ALQ130),
  gwk = ifelse(!is.na(dpw) & dpw == 0, 0, dpw * drinks * 14),
  heavy = !is.na(gwk) & gwk >= ifelse(female, 140, 210),
  viral = yes(LBDHBG) | yes(LBXHCR),
  lux_ok = !is.na(LUAXSTAT) & LUAXSTAT == 1 & !is.na(LUXCAPM),
  sld = lux_ok & LUXCAPM >= 302,
  cmrf = adip | prediab | dm | htn | ms_t | ms_h,
  liver = case_when(!lux_ok ~ NA_character_, !sld ~ "No SLD",
                    sld & cmrf & !heavy & !viral ~ "MASLD", TRUE ~ "Other SLD"),
  fib = lux_ok & !is.na(LUXSMED) & LUXSMED >= 8.2,
  axis_cm = ckm %in% c("2","3-4"),
  axis_cm_noLip = ckm_noTG %in% c("2","3-4"),
  axis_k = ckd_any, axis_l = liver == "MASLD",
  axes = axis_cm + axis_k + axis_l,
  ## version 1.1 (verifier finding): lipid-free cardiometabolic axis, so the axis count is not defined by triglycerides
  axes_noLip = axis_cm_noLip + axis_k + axis_l
)

d$an <- with(d, age >= 20 & WTSAFPRP > 0 & !is.na(AIP) & lux_ok & !is.na(kdigo) &
               !is.na(BMXBMI) & !(yes(RIDEXPRG)))
des <- svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTSAFPRP, nest = TRUE, data = d)
sub <- subset(des, an)
cat("Analytic n (unweighted):", sum(d$an), "\n")

est <- function(var, by, design, label) {
  f <- as.formula(paste0("~", var)); g <- as.formula(paste0("~", by))
  m <- svyby(f, g, design, svymean, na.rm = TRUE, vartype = "ci")
  q <- svyby(f, g, design, svyquantile, quantiles = 0.5, na.rm = TRUE, ci = TRUE, vartype = "ci")
  n <- aggregate(as.formula(paste0(var, "~", by)), data = design$variables[design$variables$an | is.na(design$variables$an), ], FUN = length)
  n <- table(design$variables[[by]])
  data.frame(table = label, group = m[[by]], n_unweighted = as.integer(n[as.character(m[[by]])]),
             mean = m[[var]], mean_lo = m$ci_l, mean_hi = m$ci_u,
             median = q[[var]], median_lo = q[[paste0("ci_l")]], median_hi = q[[paste0("ci_u")]], row.names = NULL)
}
res <- rbind(
  est("AIP", "ckm", sub, "AIP_by_CKM_stage"),
  est("AIP", "ckm_noTG", sub, "AIP_by_CKM_stage_without_lipid_criteria"),
  est("AIP", "liver", sub, "AIP_by_liver_status"),
  est("AIP", "axes", sub, "AIP_by_number_of_CKLM_axes"),
  est("AIP", "axes_noLip", sub, "AIP_by_number_of_CKLM_axes_lipid_free"),
  est("remnant", "ckm", sub, "Remnant_cholesterol_by_CKM_stage"),
  est("AIP", "ckm", subset(sub, mexam), "AIP_by_CKM_stage_MexicanAmerican")
)
write.csv(res, file.path(outdir, "B_AIP_by_group.csv"), row.names = FALSE)

prev <- function(var, design, label) {
  m <- svymean(as.formula(paste0("~I(", var, ")")), design, na.rm = TRUE)
  ci <- confint(m)
  data.frame(quantity = label, estimate = coef(m)[2], lo = ci[2, 1], hi = ci[2, 2], row.names = NULL)
}
pv <- rbind(
  prev("ckm == '0'", sub, "CKM stage 0"), prev("ckm == '1'", sub, "CKM stage 1"),
  prev("ckm == '2'", sub, "CKM stage 2"), prev("ckm == '3-4'", sub, "CKM stage 3-4 (operational)"),
  prev("liver == 'MASLD'", sub, "MASLD (CAP >= 302 dB/m)"),
  prev("axis_k", sub, "CKD, KDIGO moderate or higher"),
  prev("axes == 3", sub, "All three CKLM axes"),
  prev("axes >= 2", sub, "At least two CKLM axes"),
  prev("axes_noLip == 3", sub, "All three CKLM axes, lipid-free cardiometabolic axis"),
  prev("axes_noLip >= 2", sub, "At least two CKLM axes, lipid-free cardiometabolic axis"),
  prev("fib", sub, "LSM >= 8.2 kPa")
)
write.csv(pv, file.path(outdir, "B_prevalence.csv"), row.names = FALSE)

## trend: AIP on ordinal stage, adjusted for age and sex; and AIP on number of axes
d$stage_num <- c("0" = 0, "1" = 1, "2" = 2, "3-4" = 3)[d$ckm]
d$stage_noTG_num <- c("0" = 0, "1" = 1, "2" = 2, "3-4" = 3)[d$ckm_noTG]
des <- svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~WTSAFPRP, nest = TRUE, data = d)
sub <- subset(des, an)
tr <- function(f, label, design = sub) {
  m <- svyglm(f, design); s <- summary(m)$coefficients; ci <- confint(m)
  data.frame(model = label, term = rownames(s)[2], beta = s[2, 1], lo = ci[2, 1], hi = ci[2, 2], p = s[2, 4], row.names = NULL)
}
trd <- rbind(
  tr(AIP ~ stage_num + age + female, "AIP per CKM stage step, adjusted age and sex"),
  tr(AIP ~ stage_noTG_num + age + female, "AIP per stage step, staging without lipid criteria"),
  tr(AIP ~ axes + age + female, "AIP per additional CKLM axis"),
  tr(AIP ~ I(liver == "MASLD") + age + female + I(ckm %in% c("2","3-4")), "AIP, MASLD vs not, adjusted stage>=2", subset(sub, liver != "Other SLD")),
  tr(AIP ~ axis_k + age + female + I(ckm %in% c("2","3-4")), "AIP, CKD vs not, adjusted stage>=2 (lipid-inclusive; superseded)"),
  tr(AIP ~ axis_k + age + female, "AIP, CKD vs not, adjusted age and sex only"),
  tr(AIP ~ axis_k + age + female + axis_cm_noLip, "AIP, CKD vs not, adjusted lipid-free stage>=2"),
  tr(AIP ~ I(liver == "MASLD") + age + female + axis_cm_noLip, "AIP, MASLD vs not, adjusted lipid-free stage>=2", subset(sub, liver != "Other SLD")),
  tr(AIP ~ axes_noLip + age + female, "AIP per additional CKLM axis, lipid-free cardiometabolic axis")
)
write.csv(trd, file.path(outdir, "B_trend_models.csv"), row.names = FALSE)
## version 1.2 (17 Nov 2026, editorial review): the MASLD definition uses triglyceride and HDL criteria, so the MASLD contrast is partly lipid-defined.
## Sensitivity: steatosis by CAP alone, and MASLD with a lipid-free cardiometabolic criterion.
sub <- update(sub, cmrf_noLip = adip | prediab | dm | htn,
  masld_noLip = ifelse(is.na(liver), NA, sld & cmrf_noLip & !heavy & !viral),
  sld_any = sld)
trs <- rbind(
  tr(AIP ~ sld_any + age + female + axis_cm_noLip, "AIP, steatosis (CAP >= 302) vs none, adjusted lipid-free stage>=2", subset(sub, lux_ok)),
  tr(AIP ~ masld_noLip + age + female + axis_cm_noLip, "AIP, MASLD with lipid-free cardiometabolic criterion vs not, adjusted lipid-free stage>=2", subset(sub, lux_ok & (masld_noLip | !sld)))
)
write.csv(trs, file.path(outdir, "B_masld_lipidfree_sensitivity.csv"), row.names = FALSE)
print(trs)

## unweighted counts per cell for the Mexican American stratum
mx <- as.data.frame(table(stage = d$ckm[d$an & d$mexam]))
write.csv(mx, file.path(outdir, "B_MexicanAmerican_cell_counts.csv"), row.names = FALSE)
writeLines(capture.output(sessionInfo()), file.path(outdir, "B_sessionInfo.txt"))
print(res); print(pv); print(trd); print(mx)
