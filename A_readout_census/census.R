if (!requireNamespace("psych", quietly = TRUE)) stop("census.R needs the package psych: install.packages(\"psych\")")
## Analysis A: census estimates from the final extraction. Version 1.3, 21 November 2026 (reads coding v1.2; adds the duplicate-report step).
## Usage: Rscript census.R <folder holding final_extraction.csv, pass1/pass2 csvs> <output folder>
args <- commandArgs(trailingOnly = TRUE)
indir <- if (length(args) >= 1) args[1] else "."; outdir <- if (length(args) >= 2) args[2] else "results"
dir.create(outdir, showWarnings = FALSE)
fx <- read.csv(file.path(indir, "A_census_final_extraction.csv"), stringsAsFactors = FALSE, colClasses = "character")
yes <- function(v) tolower(trimws(v)) %in% c("yes", "y", "true", "1")
wilson <- function(k, n, z = qnorm(0.975)) {
  p <- k / n; d <- 1 + z^2 / n; c <- (p + z^2 / (2 * n)) / d; h <- z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2)) / d
  c(p = p, lo = c - h, hi = c + h) }
inc <- fx[yes(fx$include), ]; ft <- inc[inc$fulltext_available == "yes", ]
row <- function(q, k, n, denom) { w <- wilson(k, n); data.frame(quantity = q, k = k, n = n, denominator = denom,
  pct = round(100 * w[["p"]], 1), lo = round(100 * w[["lo"]], 1), hi = round(100 * w[["hi"]], 1)) }
rd <- toupper(trimws(ft$readout_primary))
lab <- c(Q = "images only, no quantification", M = "manual or semi-manual morphometry", S = "automated segmentation, few features",
         P = "high-content profiling or machine learning", NR = "method not described")
num <- function(v) suppressWarnings(as.integer(ifelse(grepl("^\\s*\\d+\\s*$", v), v, NA)))
nl_ft <- num(ft$n_lines); no_ft <- num(ft$n_organoids_per_group)
out <- rbind(
  do.call(rbind, lapply(names(lab), function(k) row(paste0("Readout ", k, " (", lab[[k]], ")"), sum(rd == k), nrow(ft), "included studies with full text"))),
  row("Automated readout (S or P)", sum(rd %in% c("S", "P")), nrow(ft), "included studies with full text"),
  row("Blinding reported", sum(yes(ft$blinding_reported)), nrow(ft), "included studies with full text"),
  row("Organoids per group stated", sum(!is.na(no_ft)), nrow(ft), "included studies with full text"),
  row("Number of lines stated", sum(!is.na(nl_ft)), nrow(ft), "included studies with full text"),
  row("One stem cell line only", sum(nl_ft == 1, na.rm = TRUE), sum(!is.na(nl_ft)), "full-text studies stating lines"),
  row("Patient-derived iPSC lines", sum(yes(inc$patient_derived_lines)), nrow(inc), "all included studies"),
  row("Patient serum, plasma or vesicles applied", sum(yes(inc$patient_fluid_or_EV)), nrow(inc), "all included studies"),
  row("Synthetic exposure", sum(grepl("synthetic", tolower(inc$exposure_type))), nrow(inc), "all included studies"))
write.csv(out, file.path(outdir, "results_proportions.csv"), row.names = FALSE)
## counts per readout category (median, IQR, range, number not reporting)
cnt <- do.call(rbind, lapply(c(names(lab), "ALL"), function(k) {
  s <- if (k == "ALL") ft else ft[rd == k, ]
  f <- function(v, nm) { x <- num(v); x <- x[!is.na(x)]
    data.frame(readout = k, count = nm, n_studies = nrow(s), n_reporting = length(x),
      median = if (length(x)) median(x) else NA, q1 = if (length(x)) unname(quantile(x, 0.25)) else NA,
      q3 = if (length(x)) unname(quantile(x, 0.75)) else NA, min = if (length(x)) min(x) else NA, max = if (length(x)) max(x) else NA) }
  rbind(f(s$n_lines, "stem cell lines"), f(s$n_organoids_per_group, "organoids per group"), f(s$n_differentiations, "differentiations"))
}))
write.csv(cnt, file.path(outdir, "results_counts_by_readout.csv"), row.names = FALSE)
## agreement between independent passes, with 95% CI (psych::cohen.kappa)
rd_pass <- function(p) do.call(rbind, lapply(list.files(indir, paste0("^", p, "_chunk[0-9]+\\.csv$"), full.names = TRUE), read.csv, colClasses = "character"))
p1 <- rd_pass("pass1"); p2 <- rd_pass("pass2"); m <- merge(p1, p2, by = "pmid", suffixes = c(".1", ".2"))
kap <- function(a, b, nm) { k <- psych::cohen.kappa(cbind(a, b)); ci <- k$confid["unweighted kappa", ]
  data.frame(field = nm, n = length(a), percent_agreement = round(100 * mean(a == b), 1), kappa = round(ci[["estimate"]], 3), lo = round(ci[["lower"]], 3), hi = round(ci[["upper"]], 3)) }
i1 <- yes(m$include.1); i2 <- yes(m$include.2); both <- i1 & i2
ag <- rbind(kap(as.character(i1), as.character(i2), "inclusion"),
            kap(toupper(trimws(m$readout_primary.1[both])), toupper(trimws(m$readout_primary.2[both])), "readout category (both included)"),
            ## v1.2: restricted to records with full text, since abstract-only records were coded NR by both passes
            {ftids <- fx$pmid[fx$fulltext_available == "yes"]; sel <- both & m$pmid %in% ftids
             kap(toupper(trimws(m$readout_primary.1[sel])), toupper(trimws(m$readout_primary.2[sel])), "readout category (both included, full text)")})
write.csv(ag, file.path(outdir, "results_agreement.csv"), row.names = FALSE)
## PRISMA-ScR counts
ex <- table(substr(fx$exclusion_reason[!yes(fx$include)], 1, 2))
pc <- data.frame(step = c("Records identified, PubMed, 2018 to 17 Nov 2026", "Records screened", "Excluded: review, protocol or nonprimary (R1)",
  "Excluded: not human PSC-derived vascular organoids (R2)", "Excluded: organoids only as cell source (R3)", "Excluded: other (R4)", "Excluded: duplicate report of an included study (R5)",
  "Studies included", "Included with full text (readout denominator)", "Included, abstract only (readout not assessable)", "Preprints among included", "Sensitivity searches: potentially eligible outside PubMed set"),
  n = c(nrow(fx), nrow(fx), ex[["R1"]], ex[["R2"]], ex[["R3"]], ex[["R4"]], if ("R5" %in% names(ex)) ex[["R5"]] else 0, nrow(inc), nrow(ft), nrow(inc) - nrow(ft), sum(inc$pmid %in% c("37333196", "38328122", "40463206", "40909548", "40950033", "42523355")), sum(grepl("^possibly eligible", read.csv(file.path(indir, "sensitivity_sources.csv"))$title_screen))))
write.csv(pc, file.path(outdir, "prisma_counts.csv"), row.names = FALSE)
print(out); print(ag); print(cnt[cnt$readout == "ALL", ]); print(pc)
