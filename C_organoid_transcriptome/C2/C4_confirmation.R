## Paste-ready confirmation of Analysis C4 in R (untested in this session; the reported values come
## from the Python implementation C4_singlecell_GSE164268.py).
## Set raw to the folder holding the GSE164268 10x files.
suppressPackageStartupMessages(library(Matrix))
raw <- file.choose()                      # pick any GSE164268 *_matrix.mtx.gz file
dir <- dirname(raw)
stems <- unique(sub("_matrix\\.mtx\\.gz$", "", list.files(dir, pattern = "_matrix\\.mtx\\.gz$")))
panel <- c("LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4")
for (s in stems) {
  m <- readMM(file.path(dir, paste0(s, "_matrix.mtx.gz")))
  f <- read.delim(file.path(dir, paste0(s, "_features.tsv.gz")), header = FALSE)
  sym <- f$V2
  gv <- function(g) { i <- which(sym == g); if (!length(i)) return(NULL); as.numeric(colSums(m[i, , drop = FALSE])) }
  ec <- gv("PECAM1") > 0 & gv("CDH5") > 0
  mu <- (gv("PDGFRB") > 0 | gv("CSPG4") > 0) & gv("PECAM1") == 0
  cat("\n", s, " endothelial n =", sum(ec), " mural n =", sum(mu), "\n")
  for (g in c("VWF", panel)) {
    v <- gv(g)
    cat(sprintf("  %-8s EC %5.1f%%   mural %5.1f%%\n", g, 100 * mean(v[ec] > 0), 100 * mean(v[mu] > 0)))
  }
}
