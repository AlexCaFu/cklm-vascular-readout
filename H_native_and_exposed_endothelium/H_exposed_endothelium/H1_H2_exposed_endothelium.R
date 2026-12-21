## Analysis H (5 December 2026). Endothelial cells exposed to patient serum (GSE125898) or uremic toxins (GSE155969).
## Run: Rscript H1_H2_exposed_endothelium.R <raw_dir> <out_dir>
args <- commandArgs(trailingOnly = TRUE); raw <- args[1]; out <- args[2]; dir.create(out, showWarnings = FALSE)
suppressPackageStartupMessages({library(oligo); library(limma); library(pd.hugene.1.0.st.v1); library(hugene10sttranscriptcluster.db); library(DBI)})
panel <- c("LPL","GPIHBP1","CD36","LDLR","VLDLR","LRP1","SCARB1","OLR1","ANGPTL4","PECAM1","CDH5","VWF")

## ---------- H1: GSE125898 ----------
cel_dir <- file.path(raw, "GSE125898_cel"); dir.create(cel_dir, showWarnings = FALSE)
untar(file.path(raw, "GSE125898_RAW.tar"), exdir = cel_dir)
cels <- sort(list.files(cel_dir, pattern = "CEL.gz$", full.names = TRUE)); stopifnot(length(cels) == 6)
gsm <- sub("_.*", "", basename(cels))
grp <- factor(c(GSM3584445 = "CKD_without_MI", GSM3584446 = "CKD_without_MI", GSM3584447 = "CKD_without_MI",
                GSM3584448 = "CKD_with_MI", GSM3584449 = "CKD_with_MI", GSM3584450 = "CKD_with_MI")[gsm], levels = c("CKD_without_MI", "CKD_with_MI"))
rawd <- read.celfiles(cels); eset <- rma(rawd, target = "core"); x <- exprs(eset); colnames(x) <- gsm
con <- db(pd.hugene.1.0.st.v1)
ty <- dbGetQuery(con, "select f.fsetid as id, t.type_id as type from featureSet f join type_dict t on f.type = t.type where t.type_id in ('control->bgp->antigenomic', 'normgene->intron')")
bg_ids <- intersect(rownames(x), as.character(ty$id[ty$type == "control->bgp->antigenomic"]))   ## 45 GC-binned antigenomic background probe sets
intron_ids <- intersect(rownames(x), as.character(ty$id[ty$type == "normgene->intron"]))
sym <- AnnotationDbi::select(hugene10sttranscriptcluster.db, keys = rownames(x), columns = "SYMBOL", keytype = "PROBEID")
sym <- sym[!is.na(sym$SYMBOL), ]; sym <- sym[!duplicated(sym$PROBEID) & !(sym$PROBEID %in% sym$PROBEID[duplicated(sym$PROBEID)]), ]  ## clusters mapping to one symbol only
sym$mean <- rowMeans(x[sym$PROBEID, ]); sym <- sym[order(-sym$mean), ]; sym <- sym[!duplicated(sym$SYMBOL), ]
g <- x[sym$PROBEID, ]; rownames(g) <- sym$SYMBOL
cat("H1 arrays:", ncol(g), " genes:", nrow(g), " antigenomic background sets:", length(bg_ids), " intron control sets:", length(intron_ids), "\n"); stopifnot(length(bg_ids) > 0)
intron95 <- apply(x[intron_ids, , drop = FALSE], 2, quantile, 0.95)
## note: the background block below uses g, so it is evaluated after g exists
bg95 <- apply(x[bg_ids, , drop = FALSE], 2, quantile, 0.95); bg50 <- apply(x[bg_ids, , drop = FALSE], 2, median)
write.csv(data.frame(sample = colnames(x), antigenomic_min = round(apply(x[bg_ids, ], 2, min), 3), antigenomic_median = round(bg50, 3), antigenomic_p95 = round(bg95, 3), antigenomic_max = round(apply(x[bg_ids, ], 2, max), 3),
  intron_control_median = round(apply(x[intron_ids, ], 2, median), 3), share_of_genes_above_antigenomic_p95 = round(colMeans(sweep(g, 2, bg95, ">")), 3), share_of_genes_above_antigenomic_median = round(colMeans(sweep(g, 2, bg50, ">")), 3)),
  file.path(out, "H1_GSE125898_background_reference.csv"), row.names = FALSE)
pct <- apply(g, 2, function(v) rank(v) / length(v) * 100)
h1 <- do.call(rbind, lapply(panel, function(p) if (!p %in% rownames(g)) data.frame(gene = p, sample = NA, group = NA, rma_log2 = NA, percentile_among_genes = NA, background_p95 = NA, above_background_p95 = NA, intron_control_p95 = NA, above_intron_control_p95 = NA) else
  data.frame(gene = p, sample = colnames(g), group = as.character(grp), rma_log2 = round(g[p, ], 3), percentile_among_genes = round(pct[p, ], 1), background_p95 = round(bg95, 3), above_background_p95 = g[p, ] > bg95, intron_control_p95 = round(intron95, 3), above_intron_control_p95 = g[p, ] > intron95)))
write.csv(h1, file.path(out, "H1_GSE125898_panel_by_array.csv"), row.names = FALSE)
des <- model.matrix(~ grp); fit <- eBayes(lmFit(g, des)); tt <- topTable(fit, coef = 2, number = Inf, confint = TRUE, sort.by = "none")
h1c <- data.frame(dataset = "GSE125898", contrast = "serum_CKD_with_MI_minus_without_MI", n = "3 vs 3", gene = panel, tt[panel, c("logFC","CI.L","CI.R","AveExpr","P.Value","adj.P.Val")]); names(h1c)[10] <- "FDR_genomewide"
gw1 <- c(n_genes = nrow(tt), fdr_below_0.05 = sum(tt$adj.P.Val < 0.05), fdr_below_0.2 = sum(tt$adj.P.Val < 0.2), p_below_0.001 = sum(tt$P.Value < 0.001))
write.csv(tt[order(tt$P.Value), ][1:100, ], file.path(out, "H1_GSE125898_top100_by_p.csv"))

## ---------- H2: GSE155969 ----------
v <- read.delim(gzfile(file.path(raw, "GSE155969_DESeq2_vsd_exp.txt.gz")), check.names = FALSE); stopifnot(!any(duplicated(v$id)))
m <- as.matrix(v[, -1]); rownames(m) <- v$id
trt <- factor(ifelse(grepl("^UTH", colnames(m)), "uremic_toxins", "vehicle"), levels = c("vehicle", "uremic_toxins")); line <- factor(sub("^(CTL|UTH)", "", colnames(m)))
stopifnot(all(table(line, trt) == 1))
keep <- rowMeans(m) > quantile(rowMeans(m), 0.25)   ## drop the lowest quarter by mean value (values near the floor of the transformation)
cat("H2 samples:", ncol(m), " genes:", nrow(m), " kept:", sum(keep), " lines:", levels(line), "\n")
pct2 <- apply(m, 2, function(z) rank(z) / length(z) * 100); floor2 <- apply(m, 2, min)
h2 <- do.call(rbind, lapply(panel, function(p) if (!p %in% rownames(m)) data.frame(gene = p, sample = NA, line = NA, treatment = NA, vsd = NA, percentile_among_genes = NA, at_floor = NA) else
  data.frame(gene = p, sample = colnames(m), line = as.character(line), treatment = as.character(trt), vsd = round(m[p, ], 3), percentile_among_genes = round(pct2[p, ], 1), at_floor = m[p, ] <= floor2 + 1e-9)))
write.csv(h2, file.path(out, "H2_GSE155969_panel_by_sample.csv"), row.names = FALSE)
des2 <- model.matrix(~ line + trt); fit2 <- eBayes(lmFit(m[keep, ], des2), trend = TRUE); t2 <- topTable(fit2, coef = "trturemic_toxins", number = Inf, confint = TRUE, sort.by = "none")
h2c <- data.frame(dataset = "GSE155969", contrast = "uremic_toxins_minus_vehicle_paired_by_line", n = "3 lines, paired", gene = panel, t2[match(panel, rownames(t2)), c("logFC","CI.L","CI.R","AveExpr","P.Value","adj.P.Val")]); names(h2c)[10] <- "FDR_genomewide"
gw2 <- c(n_genes = nrow(t2), fdr_below_0.05 = sum(t2$adj.P.Val < 0.05), fdr_below_0.2 = sum(t2$adj.P.Val < 0.2), p_below_0.001 = sum(t2$P.Value < 0.001))
write.csv(t2[order(t2$P.Value), ][1:100, ], file.path(out, "H2_GSE155969_top100_by_p.csv"))
h1c$samples_at_floor_or_below_background_median <- sapply(panel, function(p) sum(g[p, ] < bg50)); h2c$samples_at_floor_or_below_background_median <- sapply(panel, function(p) sum(m[p, ] <= floor2 + 1e-9))
write.csv(rbind(h1c, h2c), file.path(out, "H_panel_contrasts.csv"), row.names = FALSE)
## percentile on a common scale: gene symbols present in both datasets
common <- intersect(rownames(g), rownames(m)); pc1 <- apply(g[common, ], 2, function(z) rank(z) / length(z) * 100); pc2 <- apply(m[common, ], 2, function(z) rank(z) / length(z) * 100)
hp <- rbind(do.call(rbind, lapply(panel, function(p) data.frame(dataset = "GSE125898", gene = p, sample = colnames(g), group = as.character(grp), percentile_common_genes = round(pc1[p, ], 1),
        class = ifelse(g[p, ] > bg95, "above antigenomic p95", ifelse(g[p, ] < bg50, "below antigenomic median", "indeterminate"))))),
      do.call(rbind, lapply(panel, function(p) data.frame(dataset = "GSE155969", gene = p, sample = colnames(m), group = as.character(trt), percentile_common_genes = round(pc2[p, ], 1),
        class = ifelse(m[p, ] <= floor2 + 1e-9, "at floor of transformation", "above floor")))))
hp$n_common_genes <- length(common); write.csv(hp, file.path(out, "H_panel_percentile_common_genes.csv"), row.names = FALSE)
cat("common gene symbols:", length(common), " share of common genes at floor per GSE155969 sample:", round(colMeans(sweep(m[common, ], 2, floor2, "<=")), 3), "\n")
write.csv(data.frame(dataset = c("GSE125898", "GSE155969"), rbind(gw1, gw2)), file.path(out, "H_genomewide_counts.csv"), row.names = FALSE)
## two-way decomposition per gene (3 lines x 2 treatments, no replication)
mk <- m[keep, ]; gm <- rowMeans(mk)
lm_ <- sapply(levels(line), function(l) rowMeans(mk[, line == l, drop = FALSE])); tm_ <- sapply(levels(trt), function(k) rowMeans(mk[, trt == k, drop = FALSE]))
ss_line <- 2 * rowSums((lm_ - gm)^2); ss_trt <- 3 * rowSums((tm_ - gm)^2); ss_tot <- rowSums((mk - gm)^2); ss_res <- pmax(ss_tot - ss_line - ss_trt, 0)
vc <- data.frame(gene = rownames(mk), frac_line = ss_line / ss_tot, frac_treatment = ss_trt / ss_tot, frac_residual = ss_res / ss_tot,
                 sd_between_lines = sqrt(pmax((ss_line / 2 - ss_res / 2) / 2, 0)), abs_treatment_effect = abs(tm_[, 2] - tm_[, 1]), sd_residual = sqrt(ss_res / 2))
q <- function(z) round(quantile(z, c(0.25, 0.5, 0.75), na.rm = TRUE), 3)
vs <- data.frame(quantity = c("fraction of sum of squares: cell line", "fraction: treatment", "fraction: residual", "SD between lines (variance component)", "absolute treatment effect", "residual SD"),
                 rbind(q(vc$frac_line), q(vc$frac_treatment), q(vc$frac_residual), q(vc$sd_between_lines), q(vc$abs_treatment_effect), q(vc$sd_residual)), n_genes = nrow(vc), check.names = FALSE)
ms_line <- ss_line / 2; ms_trt <- ss_trt / 1
## Genes with one sample off the floor give mean squares that are equal in exact arithmetic, so a strict comparison is decided by floating-point rounding
## and differed between computers (0.728 on Linux R 4.3.3, 0.648 on macOS R 4.6.1). Ties are therefore counted separately, with a relative tolerance.
tie <- abs(ms_line - ms_trt) <= 1e-9 * pmax(ms_line, ms_trt, 1e-300)
vs$share_genes_MS_line_exceeds_MS_treatment <- round(mean(ms_line > ms_trt & !tie), 3); vs$share_genes_MS_tied <- round(mean(tie), 3)
vs$expected_share_if_no_line_and_no_treatment_effect <- round(pf(1, 2, 1, lower.tail = FALSE), 3)   ## P(F(2,1) > 1) = 0.577
vs$expected_fraction_of_sum_of_squares_under_no_effect <- c(0.4, 0.2, 0.4, NA, NA, NA)
write.csv(vs, file.path(out, "H2_GSE155969_variance_decomposition_summary.csv"), row.names = FALSE)
write.csv(vc[vc$gene %in% panel, ], file.path(out, "H2_GSE155969_variance_decomposition_panel.csv"), row.names = FALSE)
options(width = 200); print(format(rbind(h1c, h2c)[, c("dataset","gene","logFC","CI.L","CI.R","AveExpr","P.Value","FDR_genomewide")], digits = 3)); print(rbind(gw1, gw2)); print(vs)
print(aggregate(cbind(rma_log2, percentile_among_genes, above_background_p95, above_intron_control_p95) ~ gene, h1, function(z) round(mean(z), 2))); print(round(rbind(bg95, intron95), 2))
print(aggregate(cbind(vsd, percentile_among_genes, at_floor) ~ gene, h2, function(z) round(mean(z), 2)))
writeLines(capture.output(sessionInfo()), file.path(out, "H_sessionInfo.txt"))
