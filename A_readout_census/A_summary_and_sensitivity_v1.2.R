## Summary table, year counts, trend and sensitivity analyses under coding v1.2 (21 November 2026). Run from A_readout_census/.
x <- read.csv("A_census_final_extraction.csv", colClasses = "character", check.names = FALSE); inc <- x[x$include == "yes", ]; ft <- inc[inc$fulltext_used == "yes", ]
stopifnot(identical(sort(inc$pmid[inc$fulltext_available == "yes"]), sort(ft$pmid)))
w <- function(q, k, n, note = "") { ci <- prop.test(k, n, correct = FALSE)$conf.int; data.frame(quantity = q, k = k, n = n, pct = round(100 * k / n, 1), lo = round(100 * ci[1], 1), hi = round(100 * ci[2], 1), note = note) }
lab <- c(Q = "images only, no quantification", M = "manual or semi-manual morphometry", S = "automated segmentation, few features", P = "high-content profiling or machine learning", NR = "method not reported or not assessable")
rd <- ft$readout_primary; ra <- inc$readout_primary; num <- function(v) suppressWarnings(as.integer(ifelse(grepl("^\\s*\\d+\\s*$", v), v, NA))); nl <- num(ft$n_lines)
ex <- function(k) grepl(k, inc$exposure_type)
s <- rbind(do.call(rbind, lapply(names(lab), function(k) w(paste0("Readout ", k, " (", lab[[k]], "), full-text studies"), sum(rd == k), nrow(ft)))),
  do.call(rbind, lapply(names(lab), function(k) w(paste0("Readout ", k, ", all included"), sum(ra == k), nrow(inc)))),
  w("Automated (S or P), full-text studies", sum(rd %in% c("S", "P")), nrow(ft)), w("Manual or none (Q or M), full-text studies", sum(rd %in% c("Q", "M")), nrow(ft)),
  w("Patient-derived iPSC lines, all included", sum(inc$patient_derived_lines == "yes"), nrow(inc)), w("Patient serum, plasma or EVs applied, all included", sum(inc$patient_fluid_or_EV == "yes"), nrow(inc)),
  w("Blinding reported, full-text studies", sum(ft$blinding_reported == "yes"), nrow(ft)), w("Number of PSC lines stated, full-text studies", sum(!is.na(nl)), nrow(ft)),
  w("Organoids per group stated, full-text studies", sum(!is.na(num(ft$n_organoids_per_group))), nrow(ft)), w("One PSC line only, among full-text studies stating lines", sum(nl == 1, na.rm = TRUE), sum(!is.na(nl))),
  w("Exposure includes synthetic, all included", sum(ex("synthetic")), nrow(inc)), w("Exposure includes none, all included", sum(ex("none")), nrow(inc)),
  w("Exposure includes genetic, all included", sum(ex("genetic")), nrow(inc)), w("Exposure includes patient_material, all included", sum(ex("patient_material")), nrow(inc)))
write.csv(s, "A_census_summary.csv", row.names = FALSE)
pre <- c("37333196", "38328122", "40950033", "42523355")   # records coded from a bioRxiv preprint text after removal of duplicate reports (37333196 has since appeared in a journal)
auto <- rd %in% c("S", "P"); org_blind <- c("38754427", "39940638")
sens <- rbind(w("automated image analysis, all full-text studies", sum(auto), nrow(ft)),
  w("automated image analysis, full-text studies not coded from a preprint", sum(auto & !ft$pmid %in% pre), sum(!ft$pmid %in% pre), paste("preprint records among full-text studies:", sum(ft$pmid %in% pre))),
  w("automated image analysis if PMID 36458540 (colocalization plugin, coded Q by both other models) were not automated", sum(auto & ft$pmid != "36458540"), nrow(ft)),
  w("blinding reported, any experiment", sum(ft$blinding_reported == "yes"), nrow(ft)),
  w("blinding reported for an organoid readout", sum(ft$pmid %in% org_blind & ft$blinding_reported == "yes"), nrow(ft), "PMID 40391105 and 39346547 state blinding for animal or clinical experiments only"),
  w("patient serum, plasma or vesicles applied, full-text studies", sum(ft$patient_fluid_or_EV == "yes"), nrow(ft), "both studies with patient material were coded from the abstract"),
  w("patient serum, plasma or vesicles applied, abstract-only studies", sum(inc$patient_fluid_or_EV == "yes" & inc$fulltext_used != "yes"), sum(inc$fulltext_used != "yes")))
write.csv(sens, "A_census_sensitivity_v1.2.csv", row.names = FALSE)
yr <- as.data.frame(table(year = inc$year)); names(yr)[2] <- "included"; yr$fulltext <- as.vector(table(factor(ft$year, yr$year))); yr$automated <- as.vector(table(factor(ft$year[auto], yr$year)))
write.csv(yr, "A_census_by_year_v1.2.csv", row.names = FALSE)
ft$auto <- as.integer(auto); ft$y <- as.integer(ft$year); m <- glm(auto ~ y, binomial, ft); ci <- confint.default(m)
tr <- data.frame(outcome = "automated readout (S or P), full-text studies", n = nrow(ft), events = sum(auto), odds_ratio_per_year = exp(coef(m)[2]), lo = exp(ci[2, 1]), hi = exp(ci[2, 2]), p = summary(m)$coefficients[2, 4])
write.csv(tr, "A_census_trend_v1.2.csv", row.names = FALSE); print(s[c(1:5, 11:20), ], row.names = FALSE); print(sens, row.names = FALSE); print(yr, row.names = FALSE); print(tr, row.names = FALSE)
