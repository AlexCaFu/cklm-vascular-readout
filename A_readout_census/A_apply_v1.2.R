## Coding v1.2 (21 November 2026): v1.1 plus check/changes_v1.1_to_v1.2.csv (three duplicate reports removed, two readout
## codes changed from S to M after the pre-submission review). Writes A_census_final_extraction.csv. Run from A_readout_census/.
x <- read.csv("superseded/A_census_final_extraction_v1.1.csv", colClasses = "character", check.names = FALSE)
ch <- read.csv("check/changes_v1.1_to_v1.2.csv", colClasses = "character")
for (i in seq_len(nrow(ch))) { r <- which(x$pmid == ch$pmid[i]); stopifnot(length(r) == 1, x[r, ch$field[i]] == ch$v1_1[i]); x[r, ch$field[i]] <- ch$v1_2[i] }
dup <- ch$pmid[ch$field == "include"]; x$exclusion_reason[x$pmid %in% dup] <- "R5 duplicate report of an included study"
codef <- c("organoid_model", "readout_primary", "non_image_readouts", "blinding_reported", "exposure_type", "patient_derived_lines", "patient_fluid_or_EV", "n_lines", "n_differentiations", "n_organoids_per_group", "n_images_or_fields")
x[x$pmid %in% dup, codef] <- ""
write.csv(x, "A_census_final_extraction.csv", row.names = FALSE, na = "")
cat("included:", sum(x$include == "yes"), " with full text:", sum(x$include == "yes" & x$fulltext_used == "yes"), "\n")
