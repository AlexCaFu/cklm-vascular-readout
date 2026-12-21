## F2. Three codings of the included census studies: deposited (adjudicated v1.1), claude-sonnet-5-5 and claude-opus-5-5
## (both through the Message Batches API, same codebook, no access to the deposited coding). Opus 5.5 declined 15 of the
## 93 requests (stop reason "refusal"), so it coded 78 studies.
## Run: Rscript F2_three_way_agreement.R <A_census_final_extraction.csv> <extraction_B.jsonl> <extraction_A.jsonl> <out dir>
suppressPackageStartupMessages({library(jsonlite); library(psych)}); a <- commandArgs(trailingOnly = TRUE)
dep <- read.csv(a[1], colClasses = "character"); dep <- dep[dep$include == "yes", ]
rd <- function(f, tag) { L <- lapply(readLines(f), fromJSON, simplifyVector = FALSE); L <- L[sapply(L, function(x) isTRUE(x$ok))]
  val <- function(x, k) { v <- x$fields[[k]]$value; if (is.null(v)) NA_character_ else as.character(v) }
  d <- data.frame(pmid = sapply(L, `[[`, "doc_id"), readout = sapply(L, val, "readout_primary"), fluid = sapply(L, val, "patient_fluid_or_EV"), blinding = sapply(L, val, "blinding_reported"), stringsAsFactors = FALSE)
  d$fluid[is.na(d$fluid)] <- "no"; d$blinding[is.na(d$blinding)] <- "no"; names(d)[-1] <- paste0(names(d)[-1], "_", tag); d }
x <- merge(merge(dep, rd(a[2], "S"), by = "pmid", all.x = TRUE), rd(a[3], "O"), by = "pmid", all.x = TRUE)
ft <- x$fulltext_used == "yes"; au <- function(v) ifelse(is.na(v), NA, v %in% c("S", "P"))
kap <- function(u, v, lab) { ok <- !is.na(u) & !is.na(v); u <- as.character(u[ok]); v <- as.character(v[ok]); lv <- sort(unique(c(u, v))); k <- suppressWarnings(cohen.kappa(table(factor(u, lv), factor(v, lv))))
  data.frame(comparison = lab, n = sum(ok), agree = sum(u == v), pct_agree = round(100 * mean(u == v), 1), kappa = round(k$kappa, 3), lo = round(k$confid[1, 1], 3), hi = round(k$confid[1, 3], 3)) }
res <- rbind(kap(x$readout_primary[ft], x$readout_S[ft], "readout category: deposited vs Sonnet 5.5"), kap(x$readout_primary[ft], x$readout_O[ft], "readout category: deposited vs Opus 5.5"),
  kap(x$readout_S[ft], x$readout_O[ft], "readout category: Sonnet 5.5 vs Opus 5.5"), kap(au(x$readout_primary)[ft], au(x$readout_O)[ft], "automated vs other: deposited vs Opus 5.5"),
  kap(au(x$readout_S)[ft], au(x$readout_O)[ft], "automated vs other: Sonnet 5.5 vs Opus 5.5"), kap(x$patient_fluid_or_EV, x$fluid_O, "patient material: deposited vs Opus 5.5 (all coded)"))
all3 <- ft & !is.na(x$readout_S) & !is.na(x$readout_O); y <- x[all3, ]
maj <- apply(cbind(y$readout_primary, y$readout_S, y$readout_O), 1, function(r) { t <- table(r); if (max(t) >= 2) names(t)[which.max(t)] else NA })
y$majority <- maj; y$unanimous <- y$readout_primary == y$readout_S & y$readout_S == y$readout_O
w <- function(k, n) { ci <- prop.test(k, n, correct = FALSE)$conf.int; sprintf("%d/%d (%.1f%%, %.1f to %.1f)", k, n, 100 * k / n, 100 * ci[1], 100 * ci[2]) }
est <- data.frame(quantity = c("full-text studies coded by all three", "unanimous readout category", "no majority (three different codes)", "automated, deposited coding, these studies", "automated, majority coding, these studies",
    "automated, Sonnet 5.5, all full-text studies", "automated, Opus 5.5, the full-text studies it coded", "patient material, Opus 5.5, all studies it coded"),
  value = c(nrow(y), w(sum(y$unanimous), nrow(y)), sum(is.na(y$majority)), w(sum(y$readout_primary %in% c("S", "P")), nrow(y)), w(sum(y$majority %in% c("S", "P")), nrow(y)),
    w(sum(x$readout_S[ft] %in% c("S", "P")), sum(ft)), w(sum(x$readout_O[ft] %in% c("S", "P"), na.rm = TRUE), sum(ft & !is.na(x$readout_O))), w(sum(x$fluid_O == "yes", na.rm = TRUE), sum(!is.na(x$fluid_O)))))
write.csv(res, file.path(a[4], "F2_pairwise_agreement.csv"), row.names = FALSE); write.csv(est, file.path(a[4], "F2_three_way_estimates.csv"), row.names = FALSE)
write.csv(x[, c("pmid", "fulltext_used", "readout_primary", "readout_S", "readout_O", "patient_fluid_or_EV", "fluid_S", "fluid_O", "blinding_reported", "blinding_S", "blinding_O")], file.path(a[4], "F2_three_codings_by_study.csv"), row.names = FALSE)
print(res, row.names = FALSE); print(est, row.names = FALSE); cat("patient material by Opus: ", x$pmid[which(x$fluid_O == "yes")], " deposited: ", x$pmid[x$patient_fluid_or_EV == "yes"], "\n")
cat("three disputed codes (deposited, Sonnet, Opus):\n"); print(x[x$pmid %in% c("36458540", "35709328", "41787093", "40391105"), c("pmid", "readout_primary", "readout_S", "readout_O", "blinding_reported", "blinding_S", "blinding_O")], row.names = FALSE)
