## Analysis C6 (18 November 2026). Lipid-uptake panel in endothelial cells of human blood vessel
## organoids under control, inflammatory and diabetic culture, from the processed single-cell object
## deposited by Nikolova et al. (Cell 2025), Zenodo 10.5281/zenodo.14002044, file diabetes_bvo.seurat.rds.
## Cell type labels are the authors' own (meta.data column major_ct); no reclustering is performed.
## The object is read with base readRDS and slot access, so Seurat itself is not required.
suppressPackageStartupMessages(library(Matrix))
args <- commandArgs(trailingOnly = TRUE)
f <- if (length(args) >= 1) args[1] else "diabetes_bvo.seurat.rds"
out <- if (length(args) >= 2) args[2] else "."
x <- readRDS(f)
md <- attr(x, "meta.data")
cnt <- attr(attr(x, "assays")[["RNA"]], "counts")
stopifnot(identical(ncol(cnt), nrow(md)))
panel <- c("LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4")
ident <- c("PECAM1", "CDH5", "VWF", "PDGFRB", "CSPG4")
genes <- c(ident, panel)
present <- genes %in% rownames(cnt)
names(present) <- genes
rows <- list()
for (g in genes) {
  v <- if (present[[g]]) as.numeric(cnt[g, ]) else rep(NA_real_, ncol(cnt))
  for (ct in unique(md$major_ct)) for (s in unique(md$sample)) {
    k <- md$major_ct == ct & md$sample == s
    rows[[length(rows) + 1]] <- data.frame(gene = g, present_in_object = present[[g]], cell_type = ct,
      sample = s, condition = md$condition[k][1], n_cells = sum(k),
      pct_detected = if (present[[g]]) round(100 * mean(v[k] > 0), 1) else NA,
      mean_counts = if (present[[g]]) round(mean(v[k]), 4) else NA)
  }
}
res <- do.call(rbind, rows)
write.csv(res, file.path(out, "C6_nikolova_diabetes_panel_by_sample.csv"), row.names = FALSE)
## condition-level summary, pooling cells within condition
rows2 <- list()
for (g in genes) {
  v <- if (present[[g]]) as.numeric(cnt[g, ]) else rep(NA_real_, ncol(cnt))
  for (ct in unique(md$major_ct)) for (co in unique(md$condition)) {
    k <- md$major_ct == ct & md$condition == co
    rows2[[length(rows2) + 1]] <- data.frame(gene = g, cell_type = ct, condition = co, n_cells = sum(k),
      pct_detected = if (present[[g]]) round(100 * mean(v[k] > 0), 1) else NA,
      mean_counts = if (present[[g]]) round(mean(v[k]), 4) else NA)
  }
}
res2 <- do.call(rbind, rows2)
write.csv(res2, file.path(out, "C6_nikolova_diabetes_panel_by_condition.csv"), row.names = FALSE)
cat("cells total:", ncol(cnt), " endothelial:", sum(md$major_ct == "Endothelial"), "\n")
print(subset(res2, cell_type == "Endothelial" & gene %in% c("PECAM1", "VWF", "LPL", "GPIHBP1", "CD36", "OLR1")),
      row.names = FALSE)
writeLines(capture.output(sessionInfo()), file.path(out, "C6_sessionInfo.txt"))
