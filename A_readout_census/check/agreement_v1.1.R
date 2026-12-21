## Agreement between the v1.0 final coding and the blind third pass (17 Nov 2026)
suppressMessages(library(psych))
v1 <- read.csv("superseded/A_census_final_extraction_v1.0.csv", colClasses = "character")
p3 <- do.call(rbind, lapply(list.files("check", "^pass3_(batch|group).*\\.csv$", full.names = TRUE), read.csv, colClasses = "character"))
m <- merge(v1[, c("pmid", "include", "readout_primary")], p3[, c("pmid", "include", "readout_primary")], by = "pmid", suffixes = c("_v1", "_p3"))
inc <- m[m$include_v1 == "yes" & m$include_p3 == "yes", ]
k <- cohen.kappa(cbind(inc$readout_primary_v1, inc$readout_primary_p3))
auto <- function(x) ifelse(x %in% c("S", "P"), "auto", "other")
k2 <- cohen.kappa(cbind(auto(inc$readout_primary_v1), auto(inc$readout_primary_p3)))
out <- data.frame(field = c("inclusion", "readout category", "automated vs other"),
  n = c(nrow(m), nrow(inc), nrow(inc)),
  percent_agreement = round(100 * c(mean(m$include_v1 == m$include_p3), mean(inc$readout_primary_v1 == inc$readout_primary_p3), mean(auto(inc$readout_primary_v1) == auto(inc$readout_primary_p3))), 1),
  kappa = round(c(NA, k$kappa, k2$kappa), 3),
  lo = round(c(NA, k$confid[1, 1], k2$confid[1, 1]), 3), hi = round(c(NA, k$confid[1, 3], k2$confid[1, 3]), 3))
write.csv(out, "results/results_agreement_v1_vs_pass3.csv", row.names = FALSE); print(out)
