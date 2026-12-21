## Analysis C7 (18 November 2026). Lipid-uptake panel in transplanted human blood vessel organoids
## (Nikolova et al. 2025, Zenodo 10.5281/zenodo.14002044, tBVO.seurat.rds), authors' labels, and
## export of the diabetes object's endothelial counts for the classifier analysis C8.
suppressPackageStartupMessages(library(Matrix))
args <- commandArgs(trailingOnly = TRUE); zdir <- args[1]; out <- args[2]
x <- readRDS(file.path(zdir, "tBVO.seurat.rds")); md <- attr(x, "meta.data")
cat("tBVO cells:", nrow(md), "\n"); cat(paste(colnames(md), collapse = ", "), "\n")
for (cl in colnames(md)) if (is.character(md[[cl]]) || is.factor(md[[cl]])) { u <- unique(as.character(md[[cl]])); if (length(u) <= 30) cat("  ", cl, ":", paste(u, collapse = " | "), "\n") }
as_ <- attr(x, "assays"); cat("assays:", names(as_), "\n")
cnt <- attr(as_[["RNA"]], "counts")
genes <- c("PECAM1", "CDH5", "VWF", "PDGFRB", "CSPG4", "LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4")
saveRDS(list(md = md, sub = cnt[intersect(genes, rownames(cnt)), ]), file.path(out, "tbvo_panel_tmp.rds"))
rm(x, cnt); gc()
y <- readRDS(file.path(zdir, "diabetes_bvo.seurat.rds")); m2 <- attr(y, "meta.data")
c2 <- attr(attr(y, "assays")[["RNA"]], "counts")
k <- m2$major_ct == "Endothelial" & m2$condition %in% c("Control", "Diabetic")
writeMM(c2[, k], file.path(out, "diab_ec_counts.mtx"))
writeLines(rownames(c2), file.path(out, "diab_ec_genes.txt"))
write.csv(m2[k, c("sample", "condition", "nCount_RNA")], file.path(out, "diab_ec_meta.csv"))
cat("exported EC cells:", sum(k), "\n")
