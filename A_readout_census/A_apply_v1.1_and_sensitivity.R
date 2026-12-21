## Added 21 November 2026 after the code audit (findings on reproducibility of coding v1.1).
## (1) Rebuilds the v1.1 extraction from the superseded v1.0 file and the change log, and checks that it equals the
##     deposited superseded/A_census_final_extraction_v1.1.csv. final_census.py produces v1.0 only and must not be rerun over the v1.1 file.
## (2) Recomputes the sensitivity analyses under coding v1.1 (peer-reviewed studies only; three disputed readout codes).
## Run from A_readout_census/:  Rscript A_apply_v1.1_and_sensitivity.R
v0 <- read.csv("superseded/A_census_final_extraction_v1.0.csv", colClasses = "character", check.names = FALSE)
v1 <- read.csv("superseded/A_census_final_extraction_v1.1.csv", colClasses = "character", check.names = FALSE)
ch <- read.csv("check/changes_v1.0_to_v1.1.csv", colClasses = "character")
x <- v0; stopifnot(all(ch$pmid %in% x$pmid), all(ch$field %in% names(x)))
for (i in seq_len(nrow(ch))) { r <- which(x$pmid == ch$pmid[i]); stopifnot(length(r) == 1); x[r, ch$field[i]] <- ch$v1_1[i] }
## records excluded in v1.1 carry no coding: their coding fields are blank in the deposited file
excl <- unique(ch$pmid[ch$field == "include" & ch$v1_1 == "no"]); codef <- c("organoid_model", "readout_primary", "non_image_readouts", "blinding_reported", "exposure_type",
  "patient_derived_lines", "patient_fluid_or_EV", "n_lines", "n_differentiations", "n_organoids_per_group", "n_images_or_fields")
x[x$pmid %in% excl, codef] <- ""
x <- x[match(v1$pmid, x$pmid), names(v1)[names(v1) %in% names(x)]]
cmp <- sapply(names(x), function(f) sum(ifelse(is.na(x[[f]]), "", x[[f]]) != ifelse(is.na(v1[[f]]), "", v1[[f]])))
cat("records:", nrow(v1), " fields compared:", length(cmp), "\ncells that differ between (v1.0 + change log) and the deposited v1.1 file, by field:\n"); print(cmp[cmp > 0]); stopifnot(sum(cmp) == 0); cat("identical: TRUE\n")
cat("fields present only in v1.1:", setdiff(names(v1), names(v0)), "\n")
pre <- c("37333196", "38328122", "40463206", "40909548", "40950033", "42523355")   # preprints indexed by PubMed
inc <- v1[v1$include == "yes", ]; ft <- inc[inc$fulltext_used == "yes", ]
w <- function(k, n) { ci <- prop.test(k, n, correct = FALSE)$conf.int; data.frame(k = k, n = n, pct = round(100 * k / n, 1), lo = round(100 * ci[1], 1), hi = round(100 * ci[2], 1)) }
auto <- ft$readout_primary %in% c("S", "P"); amb <- c("36458540", "35709328", "41787093")
s <- rbind(cbind(analysis = "automated image analysis, all full-text studies", w(sum(auto), nrow(ft))),
  cbind(analysis = "automated image analysis, peer-reviewed full-text studies", w(sum(auto & !ft$pmid %in% pre), sum(!ft$pmid %in% pre))),
  cbind(analysis = "automated image analysis if the three disputed S codes (plugin or macro inside investigator-drawn regions) were M", w(sum(auto & !ft$pmid %in% amb), nrow(ft))),
  cbind(analysis = "blinding reported, all full-text studies", w(sum(ft$blinding_reported == "yes"), nrow(ft))),
  cbind(analysis = "blinding reported for an organoid readout (PMID 40391105 states it for mouse experiments only)", w(sum(ft$blinding_reported == "yes" & ft$pmid != "40391105"), nrow(ft))),
  cbind(analysis = "patient serum, plasma or vesicles applied, peer-reviewed included studies", w(sum(inc$patient_fluid_or_EV == "yes" & !inc$pmid %in% pre), sum(!inc$pmid %in% pre))))
write.csv(s, "A_census_sensitivity_v1.1.csv", row.names = FALSE); print(s, row.names = FALSE)
