## Analysis C: lipid-handling genes in blood vessel organoid cells, GSE117469 (Wimmer et al. 2019)
## Version 1, 17 November 2026. Bulk RNA-seq per-gene counts as deposited (htseq-count, hg38 RefSeq).
suppressPackageStartupMessages({library(edgeR); library(limma)})
args <- commandArgs(trailingOnly = TRUE)
rawdir <- if (length(args) >= 1) args[1] else "raw"; outdir <- if (length(args) >= 2) args[2] else "."
fs <- list.files(rawdir, pattern = "_counts.txt.gz$", full.names = TRUE)
lab <- sub("^GSM[0-9]+_", "", sub("\\.[0-9]+_counts.txt.gz$", "", basename(fs)))
grp <- sub("-[0-9]+$", "", lab)
cnt <- NULL
for (i in seq_along(fs)) { x <- read.table(fs[i], header = TRUE, stringsAsFactors = FALSE); x <- x[!grepl("^__", x$gene_id), , drop = FALSE]
  v <- setNames(x$read_counts, x$gene_id); cnt <- if (is.null(cnt)) cbind(v) else cbind(cnt, v[rownames(cnt)]) }
colnames(cnt) <- lab
y <- DGEList(cnt, group = factor(grp)); y <- y[filterByExpr(y), , keep.lib.sizes = FALSE]; y <- normLibSizes(y)
lc <- cpm(y, log = TRUE, prior.count = 1)
genes <- c(LPL="TRL lipolysis", GPIHBP1="LPL transport to endothelial lumen", CD36="fatty acid uptake",
           LDLR="LDL uptake", VLDLR="TRL remnant uptake", LRP1="remnant uptake", SCARB1="HDL receptor SR-BI",
           OLR1="oxidized LDL receptor LOX-1", ANGPTL4="LPL inhibitor",
           PECAM1="endothelial identity", CDH5="endothelial identity", PDGFRB="pericyte identity", CSPG4="pericyte identity")
allc <- cpm(DGEList(cnt), log = TRUE, prior.count = 1)  ## unfiltered, so absent genes are still reported
tab <- do.call(rbind, lapply(names(genes), function(g) {
  if (!g %in% rownames(allc)) return(data.frame(gene = g, role = genes[[g]], group = NA, n = NA, mean_log2CPM = NA, sd = NA))
  do.call(rbind, lapply(unique(grp), function(k) data.frame(gene = g, role = genes[[g]], group = k,
    n = sum(grp == k), mean_log2CPM = mean(allc[g, grp == k]), sd = sd(allc[g, grp == k]))))
}))
write.csv(tab, file.path(outdir, "C_lipid_genes_log2CPM_by_group.csv"), row.names = FALSE)
## contrasts: organoid EC vs HUVEC; organoid pericyte vs placental pericyte; diabetic vs control organoid EC and pericyte
des <- model.matrix(~0 + factor(grp)); colnames(des) <- make.names(levels(factor(grp)))
v <- voom(y, des); fit <- lmFit(v, des)
cm <- makeContrasts(VOEC_vs_HUVEC = VO_Ctrl_EC - HUVEC, VOP_vs_PlacentaP = VO_Ctrl_P - Placenta_P,
                    DiaEC_vs_CtrlEC = VO_Dia_EC - VO_Ctrl_EC, DiaP_vs_CtrlP = VO_Dia_P - VO_Ctrl_P, levels = des)
f2 <- eBayes(contrasts.fit(fit, cm))
de <- do.call(rbind, lapply(colnames(cm), function(cn) { tt <- topTable(f2, coef = cn, number = Inf, confint = TRUE)
  tt <- tt[rownames(tt) %in% names(genes), c("logFC","CI.L","CI.R","AveExpr","P.Value","adj.P.Val")]
  if (nrow(tt)) data.frame(contrast = cn, gene = rownames(tt), tt, row.names = NULL) }))
names(de)[names(de) == "adj.P.Val"] <- "FDR_genomewide"
write.csv(de, file.path(outdir, "C_lipid_genes_contrasts_limma_voom.csv"), row.names = FALSE)
write.csv(data.frame(sample = lab, group = grp, file = basename(fs)), file.path(outdir, "C_samples.csv"), row.names = FALSE)
writeLines(capture.output(sessionInfo()), file.path(outdir, "C_sessionInfo.txt"))
w <- reshape(tab[, c("gene","group","mean_log2CPM")], idvar = "gene", timevar = "group", direction = "wide")
print(format(w, digits = 2)); print(format(de[, c("contrast","gene","logFC","CI.L","CI.R","FDR_genomewide")], digits = 3))
## genome-wide counts at FDR < 0.2 for the diabetic contrasts (added in version 1.1 after independent verification)
gw <- sapply(c("DiaEC_vs_CtrlEC", "DiaP_vs_CtrlP"), function(cn) sum(topTable(f2, coef = cn, number = Inf)$adj.P.Val < 0.2))
write.csv(data.frame(contrast = names(gw), n_genes_FDR_below_0.2 = gw, n_tested = nrow(y)), file.path(outdir, "C_genomewide_diabetic_counts.csv"), row.names = FALSE)
print(gw); cat("tested:", nrow(y), "\n")
raw <- cnt[c("GPIHBP1", "LPL"), grepl("VO_Ctrl_EC|HUVEC", colnames(cnt))]; print(raw)
write.csv(raw, file.path(outdir, "C_raw_counts_GPIHBP1_LPL.csv"))
