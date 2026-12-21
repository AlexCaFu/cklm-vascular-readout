## F. Cross-model recheck of the deposited census coding (20 November 2026).
## Compares the deposited adjudicated coding (A_census_final_extraction.csv, v1.1) with an independent coding of the
## 94 included studies by claude-sonnet-5-5 through the Message Batches API (pipeline pass B; extraction_B.jsonl).
## Run: Rscript F_cross_model_agreement.R <A_census_final_extraction.csv> <extraction_B.jsonl> <out dir>
suppressPackageStartupMessages({library(jsonlite); library(psych)}); a <- commandArgs(trailingOnly = TRUE); set.seed(20261120)
dep <- read.csv(a[1], colClasses = "character"); dep <- dep[dep$include == "yes", ]
L <- lapply(readLines(a[2]), fromJSON, simplifyVector = FALSE)
val <- function(x, f) { v <- x$fields[[f]]$value; if (is.null(v)) NA_character_ else as.character(v) }
B <- data.frame(pmid = sapply(L, `[[`, "doc_id"), source = sapply(L, `[[`, "source"), model = sapply(L, `[[`, "model"),
  include_B = sapply(L, val, "include"), readout_B = sapply(L, val, "readout_primary"), blinding_B = sapply(L, val, "blinding_reported"),
  exposure_B = sapply(L, val, "exposure_type"), fluid_B = sapply(L, val, "patient_fluid_or_EV"), ptlines_B = sapply(L, val, "patient_derived_lines"),
  nlines_B = sapply(L, val, "n_lines"), stringsAsFactors = FALSE)
x <- merge(dep, B, by = "pmid", all.x = TRUE); x$coded_B <- !is.na(x$model)
x$blinding_B[is.na(x$blinding_B) & x$coded_B] <- "no"; x$fluid_B[is.na(x$fluid_B) & x$coded_B] <- "no"; x$ptlines_B[is.na(x$ptlines_B) & x$coded_B] <- "no"
x$auto_dep <- x$readout_primary %in% c("S", "P"); x$auto_B <- x$readout_B %in% c("S", "P")
x$syn_dep <- grepl("synthetic", x$exposure_type); x$syn_B <- grepl("synthetic", x$exposure_B)
write.csv(x[, c("pmid", "year", "fulltext_used", "coded_B", "include_B", "readout_primary", "readout_B", "blinding_reported", "blinding_B", "exposure_type", "exposure_B",
                "patient_fluid_or_EV", "fluid_B", "patient_derived_lines", "ptlines_B", "n_lines", "nlines_B")], file.path(a[3], "F_deposited_vs_sonnet55_by_study.csv"), row.names = FALSE)
kap <- function(u, v, lab, set) { ok <- !is.na(u) & !is.na(v); u <- as.character(u[ok]); v <- as.character(v[ok]); lv <- sort(unique(c(u, v)))
  k <- if (length(lv) > 1) suppressWarnings(cohen.kappa(table(factor(u, lv), factor(v, lv)))) else NULL
  data.frame(field = lab, set = set, n = sum(ok), agree = sum(u == v), pct_agree = round(100 * mean(u == v), 1),
             kappa = if (is.null(k)) NA else round(k$kappa, 3), kappa_lo = if (is.null(k)) NA else round(k$confid[1, 1], 3), kappa_hi = if (is.null(k)) NA else round(k$confid[1, 3], 3)) }
ft <- x$fulltext_used == "yes" & x$coded_B; al <- x$coded_B
res <- rbind(kap(x$readout_primary[ft], x$readout_B[ft], "readout category (Q, M, S, P, NR)", "full-text studies"),
  kap(x$auto_dep[ft], x$auto_B[ft], "automated image analysis (S or P) vs other", "full-text studies"),
  kap(x$blinding_reported[ft], x$blinding_B[ft], "blinding reported", "full-text studies"),
  kap(x$patient_fluid_or_EV[al], x$fluid_B[al], "patient serum, plasma or vesicles applied", "all coded studies"),
  kap(x$syn_dep[al], x$syn_B[al], "synthetic exposure", "all coded studies"),
  kap(x$patient_derived_lines[al], x$ptlines_B[al], "patient-derived lines", "all coded studies"))
write.csv(res, file.path(a[3], "F_agreement.csv"), row.names = FALSE)
wil <- function(k, n) { p <- prop.test(k, n, correct = FALSE)$conf.int; sprintf("%d/%d (%.1f%%, %.1f to %.1f)", k, n, 100 * k / n, 100 * p[1], 100 * p[2]) }
est <- data.frame(quantity = c("automated image analysis, full-text studies", "blinding reported, full-text studies", "patient serum, plasma or vesicles applied", "synthetic exposure", "studies the second model would exclude"),
  deposited = c(wil(sum(x$auto_dep[ft]), sum(ft)), wil(sum(x$blinding_reported[ft] == "yes"), sum(ft)), wil(sum(x$patient_fluid_or_EV[al] == "yes"), sum(al)), wil(sum(x$syn_dep[al]), sum(al)), "0"),
  sonnet55 = c(wil(sum(x$auto_B[ft]), sum(ft)), wil(sum(x$blinding_B[ft] == "yes"), sum(ft)), wil(sum(x$fluid_B[al] == "yes"), sum(al)), wil(sum(x$syn_B[al]), sum(al)), as.character(sum(x$include_B[al] == "no", na.rm = TRUE))))
write.csv(est, file.path(a[3], "F_estimates_under_each_coding.csv"), row.names = FALSE)
cat("coded by B:", sum(al), "of", nrow(x), "; not coded:", paste(x$pmid[!al], collapse = " "), "\n"); print(res, row.names = FALSE); print(est, row.names = FALSE)
cat("\nreadout cross-table (rows deposited, columns Sonnet 5.5), full text:\n"); print(table(x$readout_primary[ft], x$readout_B[ft], useNA = "ifany"))
cat("\npatient fluid disagreements:\n"); print(x[al & x$patient_fluid_or_EV != x$fluid_B, c("pmid", "patient_fluid_or_EV", "fluid_B", "exposure_type", "exposure_B")], row.names = FALSE)
cat("\ninclusion by B (deposited: all included):\n"); print(table(x$include_B[al], useNA = "ifany")); print(x[which(al & x$include_B == "no"), c("pmid", "title")], row.names = FALSE)
cat("\nquotations: "); q <- unlist(lapply(L, function(d) sapply(d$fields, function(f) f$quote_verified))); print(table(unlist(q), useNA = "ifany"))
