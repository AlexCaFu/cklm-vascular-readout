## R confirmation of Analysis C4 (single-cell detection, GSE164268), compared with the Python table.
## Run: Rscript V_C4_GSE164268_in_R.R <folder with the GSE164268 10x files> <C2/C4_GSE164268_singlecell_detection.csv> <out csv>
suppressPackageStartupMessages(library(Matrix)); a <- commandArgs(trailingOnly = TRUE); dir <- a[1]; py <- read.csv(a[2])
stems <- unique(sub("_matrix\\.mtx\\.gz$", "", list.files(dir, pattern = "_matrix\\.mtx\\.gz$")))
genes <- unique(py$gene); out <- NULL
for (s in stems) { m <- as(readMM(file.path(dir, paste0(s, "_matrix.mtx.gz"))), "CsparseMatrix"); sym <- read.delim(file.path(dir, paste0(s, "_features.tsv.gz")), header = FALSE)$V2
  gv <- function(g) { i <- which(sym == g); if (!length(i)) return(rep(NA_real_, ncol(m))); as.numeric(colSums(m[i, , drop = FALSE])) }
  ec <- gv("PECAM1") > 0 & gv("CDH5") > 0
  for (g in genes) { v <- gv(g); out <- rbind(out, data.frame(sample = s, population = "endothelial", gene = g, n_cells_R = sum(ec), pct_detected_R = round(100 * mean(v[ec] > 0), 1), mean_counts_R = round(mean(v[ec]), 3))) } }
x <- merge(py[py$population == "endothelial", c("sample", "gene", "n_cells", "pct_detected", "mean_counts")], out, by = c("sample", "gene"))
x$agrees <- x$n_cells == x$n_cells_R & abs(x$pct_detected - x$pct_detected_R) <= 0.05 & abs(x$mean_counts - x$mean_counts_R) <= 0.0015
write.csv(x, a[3], row.names = FALSE); cat("rows", nrow(x), "agree", sum(x$agrees), "\n"); print(x[x$gene == "GPIHBP1", ])
