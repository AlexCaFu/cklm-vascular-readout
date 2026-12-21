## Pools the B2 estimates of the two independent NHANES cycles (fixed-effect inverse variance with the model standard errors;
## version 1.1, 21 November 2026) and draws Figure 3. Run: Rscript B2_pool_and_figure3.R <B2 folder>
suppressPackageStartupMessages({library(metafor); library(ggplot2); library(patchwork)})
d <- commandArgs(trailingOnly = TRUE)[1]
pool <- function(f, extra = NULL) { P <- read.csv(file.path(d, "out", f)); L <- read.csv(file.path(d, "out_L", f))
  do.call(rbind, lapply(seq_len(nrow(P)), function(i) { l <- L[L$model == P$model[i] & L$term == P$term[i], ]
    m <- rma(yi = c(P$beta[i], l$beta), sei = c(P$se[i], l$se), method = "FE")
    data.frame(model = P$model[i], term = P$term[i], beta_2017_2020 = P$beta[i], lo_2017_2020 = P$lo[i], hi_2017_2020 = P$hi[i], n_2017_2020 = P$n[i],
               beta_2021_2023 = l$beta, lo_2021_2023 = l$lo, hi_2021_2023 = l$hi, n_2021_2023 = l$n,
               pooled = as.numeric(m$b), pooled_lo = m$ci.lb, pooled_hi = m$ci.ub, Q_p = m$QEp) })) }
mk <- pool("B2_marker_comparison.csv"); co <- pool("B2_continuous_organ_measures.csv"); em <- pool("B2_effect_modification.csv"); nc <- pool("B2_no_cholesterol_medicine.csv")
P <- read.csv(file.path(d, "out", "B2_effect_modification.csv")); L <- read.csv(file.path(d, "out_L", "B2_effect_modification.csv"))
stopifnot(identical(P$model, em$model)); em$p_interaction_2017_2020 <- P$p_interaction; em$p_interaction_2021_2023 <- L$p_interaction[match(paste(em$model, em$term), paste(L$model, L$term))]
write.csv(mk, file.path(d, "B2_pooled_marker_comparison.csv"), row.names = FALSE); write.csv(co, file.path(d, "B2_pooled_continuous_organ_measures.csv"), row.names = FALSE)
write.csv(em, file.path(d, "B2_pooled_effect_modification.csv"), row.names = FALSE); write.csv(nc, file.path(d, "B2_pooled_no_cholesterol_medicine.csv"), row.names = FALSE)
BLUE <- "#2a78d6"; ORANGE <- "#c8571b"; INK <- "#0b0b0b"
th <- theme_classic(base_size = 8.5, base_family = "sans") + theme(panel.grid.major.x = element_line(colour = "#d9d8d4", linewidth = 0.25), legend.position = "bottom", legend.title = element_blank(),
        legend.key.size = unit(3, "mm"), plot.tag = element_text(face = "bold", size = 11), axis.ticks.y = element_blank(), legend.margin = margin(0, 0, 0, 0))
long <- function(x) rbind(data.frame(lab = x$lab, grp = x$grp, src = "2017 to 2020", b = x$beta_2017_2020, lo = x$lo_2017_2020, hi = x$hi_2017_2020),
                          data.frame(lab = x$lab, grp = x$grp, src = "2021 to 2023", b = x$beta_2021_2023, lo = x$lo_2021_2023, hi = x$hi_2021_2023),
                          data.frame(lab = x$lab, grp = x$grp, src = "Pooled", b = x$pooled, lo = x$pooled_lo, hi = x$pooled_hi))
sc <- list(scale_colour_manual(values = c("2017 to 2020" = BLUE, "2021 to 2023" = ORANGE, "Pooled" = INK)), scale_shape_manual(values = c("2017 to 2020" = 16, "2021 to 2023" = 16, "Pooled" = 18)))
fp <- function(x, xl) ggplot(x, aes(b, lab, colour = src, shape = src)) + geom_vline(xintercept = 0, linewidth = 0.3, colour = "#52514e") +
  geom_pointrange(aes(xmin = lo, xmax = hi), position = position_dodge(width = 0.65), size = 0.3, linewidth = 0.7) + sc + labs(x = xl, y = NULL) + th
nm <- c(AIP = "AIP", logTG = "Triglycerides (log)", remnant = "Remnant cholesterol", nonHDL = "Non-HDL cholesterol", LDL = "LDL cholesterol", HDL = "HDL cholesterol")
mk$marker <- sub(" .*", "", mk$model); mk$lab <- factor(nm[mk$marker], levels = rev(nm)); mk$grp <- ifelse(mk$term == "masldTRUE", "MASLD vs no SLD", "CKD vs none")
a <- long(mk); a$grp <- factor(a$grp, levels = c("MASLD vs no SLD", "CKD vs none"))
pA <- fp(a, "Difference in marker, SD units (95% CI)") + facet_wrap(~grp) + theme(strip.background = element_blank(), strip.text = element_text(size = 8.5))
j <- co[grepl("joint", co$model), ]; on <- c(z_CAP = "CAP (liver fat)", z_log2LSM = "Liver stiffness (log)", z_egfr = "eGFR", z_log2ACR = "Albuminuria (log)")
j$lab <- factor(on[j$term], levels = rev(on)); j$grp <- ""; pB <- fp(long(j), "AIP per SD,\njoint model")
e <- em[grepl("^AIP, masld", em$model), ]; e$lab <- c("Men", "Women", "Not Mexican American", "Mexican American", "No diabetes", "Diabetes"); e$lab <- factor(e$lab, levels = rev(e$lab)); e$grp <- ""
pC <- fp(long(e), "AIP difference,\nMASLD vs no SLD")
k <- em[grepl("^AIP, ckd", em$model), ]; k$lab <- e$lab; k$grp <- ""; pD <- fp(long(k), "AIP difference,\nCKD vs none")
g <- (pA / (pB | pC | pD)) + plot_layout(heights = c(1, 0.8), guides = "collect") + plot_annotation(tag_levels = "A") & theme(legend.position = "bottom")
ggsave(file.path(d, "Figure3.png"), g, width = 7.09, height = 6.6, dpi = 300, bg = "white"); ggsave(file.path(d, "Figure3.pdf"), g, width = 7.09, height = 6.6, bg = "white")
ggsave(file.path(d, "Figure3.tiff"), g, width = 7.09, height = 6.6, dpi = 600, bg = "white", compression = "lzw")
for (f in c("B2_pooled_marker_comparison.csv", "B2_pooled_continuous_organ_measures.csv", "B2_pooled_effect_modification.csv", "B2_pooled_no_cholesterol_medicine.csv")) { x <- read.csv(file.path(d, f)); cat("==", f, "\n"); print(cbind(x[, c("model")], round(x[, c("pooled", "pooled_lo", "pooled_hi", "Q_p")], 3)), row.names = FALSE) }
