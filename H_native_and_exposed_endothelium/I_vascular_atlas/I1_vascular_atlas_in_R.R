## Analysis I1 in R (5 December 2026): GPIHBP1 and the lipid panel in native endothelial cells of the organotypic vascular atlas.
## Run: Rscript I1_vascular_atlas_in_R.R <final_ec_oct2024_cxg.h5ad> <out_dir>
args <- commandArgs(trailingOnly = TRUE); f <- args[1]; out <- args[2]; dir.create(out, showWarnings = FALSE); suppressPackageStartupMessages(library(rhdf5))
catcol <- function(k) { x <- h5read(f, paste0("obs/", k)); if (is.list(x)) as.character(x$categories)[x$codes + 1] else as.vector(x) }
state <- catcol("ann_ec_states"); organ <- catcol("organ_uni"); donor <- catcol("donor"); kit <- catcol("kit"); tot <- as.numeric(catcol("total_counts")); genes <- as.character(h5read(f, "var/_index"))
ptr <- as.numeric(h5read(f, "layers/counts/indptr", bit64conversion = "double")); ind <- as.integer(h5read(f, "layers/counts/indices")); dat <- as.numeric(h5read(f, "layers/counts/data")); n <- length(ptr) - 1
rows <- rep.int(seq_len(n), diff(ptr)); panel <- c("LPL","GPIHBP1","CD36","LDLR","VLDLR","LRP1","SCARB1","OLR1","ANGPTL4","PECAM1","CDH5","VWF")
cnt <- sapply(panel, function(g) { j <- match(g, genes) - 1; m <- ind == j; v <- numeric(n); v[rows[m]] <- dat[m]; v })
wil <- function(k, m, z = qnorm(0.975)) { p <- k / m; d <- 1 + z^2 / m; c0 <- p + z^2 / (2 * m); h <- z * sqrt((p * (1 - p) + z^2 / (4 * m)) / m); 100 * c((c0 - h) / d, (c0 + h) / d) }
tab <- function(key, name, file, min_cells = 50) { r <- do.call(rbind, lapply(sort(unique(key), method = "radix"), function(k) { i <- which(key == k); if (length(i) < min_cells) return(NULL)
    o <- data.frame(k, n_cells = length(i), n_donors = length(unique(donor[i])), median_total_counts = floor(median(tot[i])))
    for (g in panel) { kk <- sum(cnt[i, g] > 0); ci <- wil(kk, length(i)); o[[paste0(g, "_pct_detected")]] <- round(100 * kk / length(i), 2); o[[paste0(g, "_lo")]] <- round(ci[1], 2); o[[paste0(g, "_hi")]] <- round(ci[2], 2); o[[paste0(g, "_CP10K_pseudobulk")]] <- round(1e4 * sum(cnt[i, g]) / sum(tot[i]), 3) }
    o })); names(r)[1] <- name; write.csv(r, file.path(out, file), row.names = FALSE); r }
a <- tab(state, "ann_ec_states", "I1_by_ec_state.csv"); b <- tab(organ, "organ_uni", "I1_by_organ.csv"); k <- tab(kit, "kit", "I1_by_kit.csv")
cat("cells", n, "genes", length(genes), "donors", length(unique(donor)), "\n"); print(a[, c("ann_ec_states", "n_cells", "n_donors", "GPIHBP1_pct_detected", "GPIHBP1_lo", "GPIHBP1_hi")])
