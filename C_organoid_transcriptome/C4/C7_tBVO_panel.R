## C7 summary: detection in transplanted organoid endothelium, by line and by sample (authors' labels).
suppressPackageStartupMessages(library(Matrix))
args <- commandArgs(trailingOnly = TRUE); t <- readRDS(file.path(args[1], "tbvo_panel_tmp.rds")); out <- args[2]
md <- t$md; s <- t$sub; rows <- list()
for (g in rownames(s)) for (ct in c("endothelial", "mural")) {
  k <- !is.na(md$major_celltype) & md$major_celltype == ct; v <- as.numeric(s[g, ])
  for (lv in c("all", unique(md$line))) { kk <- if (lv == "all") k else k & md$line == lv
    rows[[length(rows) + 1]] <- data.frame(gene = g, cell_type = ct, line = lv, n_cells = sum(kk),
      pct_detected = round(100 * mean(v[kk] > 0), 1), mean_counts = round(mean(v[kk]), 4)) }
  for (sm in unique(md$sample)) { kk <- k & md$sample == sm
    rows[[length(rows) + 1]] <- data.frame(gene = g, cell_type = ct, line = paste0("sample:", sm), n_cells = sum(kk),
      pct_detected = round(100 * mean(v[kk] > 0), 1), mean_counts = round(mean(v[kk]), 4)) }
}
r <- do.call(rbind, rows); write.csv(r, file.path(out, "C7_tBVO_panel.csv"), row.names = FALSE)
print(subset(r, cell_type == "endothelial" & gene %in% c("PECAM1", "VWF", "LPL", "GPIHBP1", "CD36", "OLR1")), row.names = FALSE)
