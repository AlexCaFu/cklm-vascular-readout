## Analysis C2 and C3 (18 November 2026). Lipid-uptake panel in two further public series of human
## pluripotent-stem-cell-derived vascular organoids: GSE108726 (sorted CD31 endothelial and CD140
## mural fractions, gene symbols) and GSE263425 (whole vascular organoids and blood-brain-barrier
## organoid fractions, versioned Ensembl identifiers). Counts as deposited; CPM without further
## normalization across series, because the series are not compared to each other.
suppressPackageStartupMessages(library(edgeR))
args <- commandArgs(trailingOnly = TRUE)
raw <- if (length(args) >= 1) args[1] else "raw"; out <- if (length(args) >= 2) args[2] else "."
panel <- c("LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4")
ident <- c("PECAM1", "CDH5", "VWF", "PDGFRB", "CSPG4")
ens <- c(LPL = "ENSG00000175445", GPIHBP1 = "ENSG00000277494", CD36 = "ENSG00000135218",
         LDLR = "ENSG00000130164", VLDLR = "ENSG00000147852", LRP1 = "ENSG00000123384",
         SCARB1 = "ENSG00000073060", OLR1 = "ENSG00000173391", ANGPTL4 = "ENSG00000167772",
         PECAM1 = "ENSG00000261371", CDH5 = "ENSG00000179776", VWF = "ENSG00000110799",
         PDGFRB = "ENSG00000113721", CSPG4 = "ENSG00000173546")

## GSE108726: one file per sample, two columns (symbol, count), no header name for the symbol
fs <- list.files(file.path(raw, "x108"), pattern = "count.txt.gz$", full.names = TRUE)
lab <- sub("_[0-9]+_[A-Z0-9]+_1\\.count\\.txt\\.gz$", "", sub("^GSM[0-9]+_", "", basename(fs)))
cnt <- NULL
for (i in seq_along(fs)) {
  x <- read.table(fs[i], header = FALSE, stringsAsFactors = FALSE, col.names = c("gene", "n"))
  ## corrected 21 November 2026 (code audit): these files end with five htseq-count summary rows without the usual "__"
  ## prefix; they were being counted in the library size, which lowered every CPM value
  x <- x[!x$gene %in% c("no_feature", "ambiguous", "too_low_aQual", "not_aligned", "alignment_not_unique") & !grepl("^__", x$gene), ]
  v <- tapply(x$n, x$gene, sum)
  cnt <- if (is.null(cnt)) cbind(v) else cbind(cnt, v[rownames(cnt)])
}
colnames(cnt) <- lab
cp <- cpm(DGEList(cnt))
g1 <- do.call(rbind, lapply(c(ident, panel), function(g) {
  if (!g %in% rownames(cp)) return(data.frame(series = "GSE108726", gene = g, sample = NA, counts = NA, cpm = NA))
  data.frame(series = "GSE108726", gene = g, sample = colnames(cp), counts = as.integer(cnt[g, ]), cpm = round(cp[g, ], 2))
}))

## GSE263425: featureCounts matrix, versioned Ensembl identifiers
z <- read.delim(file.path(raw, "GSE263425_raw_counts.txt.gz"), skip = 1, check.names = FALSE)
id0 <- sub("\\..*$", "", z$Geneid)
m0 <- as.matrix(z[, 7:ncol(z)])
## pseudoautosomal and duplicated identifiers appear twice in the annotation; sum their rows
m <- rowsum(m0, group = id0)
colnames(m) <- sub("\\.bam$", "", colnames(m))
cp2 <- cpm(DGEList(m))
g2 <- do.call(rbind, lapply(c(ident, panel), function(g) {
  id <- ens[[g]]
  if (!id %in% rownames(cp2)) return(data.frame(series = "GSE263425", gene = g, sample = NA, counts = NA, cpm = NA))
  data.frame(series = "GSE263425", gene = g, sample = colnames(cp2), counts = as.integer(m[id, ]), cpm = round(cp2[id, ], 2))
}))
res <- rbind(g1, g2)
write.csv(res, file.path(out, "C2_C3_bulk_panel_two_series.csv"), row.names = FALSE)
ec <- subset(res, (series == "GSE108726" & grepl("CD31", sample)) | (series == "GSE263425" & grepl("^VO_", sample)))
print(reshape(ec[, c("gene", "sample", "cpm")], idvar = "gene", timevar = "sample", direction = "wide"), row.names = FALSE)
writeLines(capture.output(sessionInfo()), file.path(out, "C2_sessionInfo.txt"))
