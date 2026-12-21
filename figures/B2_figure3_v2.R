## Figure 3, version 2 (6 December 2026). Reads the pooled result tables only. Colour encodes the organ axis (liver, kidney), shape the NHANES cycle.
## Run: Rscript B2_figure3_v2.R <folder with the B2_pooled_*.csv files> <output folder>
args <- commandArgs(trailingOnly = TRUE); d <- args[1]; out <- args[2]; suppressPackageStartupMessages({library(ggplot2); library(patchwork)})
mk <- read.csv(file.path(d, "B2_pooled_marker_comparison.csv")); co <- read.csv(file.path(d, "B2_pooled_continuous_organ_measures.csv")); em <- read.csv(file.path(d, "B2_pooled_effect_modification.csv"))
LIVER <- "#eb6834"; KIDNEY <- "#2a78d6"; INK <- "#0b0b0b"; MUTED <- "#52514e"
th <- theme_classic(base_size = 8.5, base_family = "sans") + theme(panel.grid.major.x = element_line(colour = "#e3e2de", linewidth = 0.25), legend.title = element_blank(), legend.key.size = unit(3.5, "mm"),
  plot.tag = element_text(face = "bold", size = 11), axis.ticks.y = element_blank(), strip.background = element_blank(), strip.text = element_text(size = 8.5, colour = MUTED), axis.text = element_text(colour = INK), plot.subtitle = element_text(size = 8.5, colour = MUTED))
long <- function(x) rbind(data.frame(lab = x$lab, axis = x$axis, src = "2017 to 2020", b = x$beta_2017_2020, lo = x$lo_2017_2020, hi = x$hi_2017_2020),
                          data.frame(lab = x$lab, axis = x$axis, src = "2021 to 2023", b = x$beta_2021_2023, lo = x$lo_2021_2023, hi = x$hi_2021_2023),
                          data.frame(lab = x$lab, axis = x$axis, src = "Pooled", b = x$pooled, lo = x$pooled_lo, hi = x$pooled_hi))
fp <- function(x, xl) { x$src <- factor(x$src, levels = c("Pooled", "2021 to 2023", "2017 to 2020")); x$axis <- factor(x$axis, levels = c("Liver", "Kidney"))
  ggplot(x, aes(b, lab, colour = axis, shape = src, group = src)) + geom_vline(xintercept = 0, linewidth = 0.3, colour = MUTED) +
    geom_linerange(aes(xmin = lo, xmax = hi, linewidth = src), position = position_dodge(width = 0.7)) + geom_point(aes(size = src), position = position_dodge(width = 0.7), fill = "white", stroke = 0.8) +
    scale_colour_manual(values = c(Liver = LIVER, Kidney = KIDNEY), drop = FALSE) + scale_shape_manual(values = c("2017 to 2020" = 21, "2021 to 2023" = 22, "Pooled" = 18), breaks = c("2017 to 2020", "2021 to 2023", "Pooled")) +
    scale_size_manual(values = c("2017 to 2020" = 1.5, "2021 to 2023" = 1.5, "Pooled" = 3), guide = "none") + scale_linewidth_manual(values = c("2017 to 2020" = 0.5, "2021 to 2023" = 0.5, "Pooled" = 1.1), guide = "none") +
    labs(x = xl, y = NULL) + th + guides(colour = guide_legend(order = 1, override.aes = list(shape = 18, size = 3)), shape = guide_legend(order = 2, override.aes = list(colour = MUTED, size = 2))) }
## A: the four organ measures in one model
j <- co[grepl("joint", co$model), ]; on <- c(z_CAP = "Liver fat (CAP)", z_log2LSM = "Liver stiffness (log)", z_log2ACR = "Albuminuria (log)", z_egfr = "Filtration (eGFR)")
j$lab <- factor(on[j$term], levels = rev(on)); j$axis <- ifelse(j$term %in% c("z_CAP", "z_log2LSM"), "Liver", "Kidney")
pA <- fp(long(j), "Difference in AIP per SD of the organ measure (95% CI)") + labs(subtitle = "Four organ measures in one model")
## B: lipid markers with MASLD and with CKD
nm <- c(AIP = "AIP", logTG = "Triglycerides (log)", remnant = "Remnant cholesterol", nonHDL = "Non-HDL cholesterol", LDL = "LDL cholesterol", HDL = "HDL cholesterol")
mk$lab <- factor(nm[sub(" .*", "", mk$model)], levels = rev(nm)); mk$axis <- ifelse(mk$term == "masldTRUE", "Liver", "Kidney"); b <- long(mk)
b$facet <- factor(ifelse(b$axis == "Liver", "MASLD vs no SLD", "CKD vs none"), levels = c("MASLD vs no SLD", "CKD vs none"))
pB <- fp(b, "Difference in marker, SD units (95% CI)") + facet_wrap(~facet) + labs(subtitle = "Lipid markers")
## C and D: strata
sl <- c("Men", "Women", "Not Mexican American", "Mexican American", "No diabetes", "Diabetes")
e <- em[grepl("^AIP, masld", em$model), ]; e$lab <- factor(sl, levels = rev(sl)); e$axis <- "Liver"; pC <- fp(long(e), "Difference in AIP (95% CI)") + labs(subtitle = "MASLD vs no SLD, within strata")
k <- em[grepl("^AIP, ckd", em$model), ]; k$lab <- factor(sl, levels = rev(sl)); k$axis <- "Kidney"; pD <- fp(long(k), "Difference in AIP (95% CI)") + labs(subtitle = "CKD vs none, within strata")
g <- (pA / pB / (pC | pD)) + plot_layout(heights = c(0.75, 1, 0.95), guides = "collect") + plot_annotation(tag_levels = "A") & theme(legend.position = "bottom", legend.box = "horizontal", legend.margin = margin(0, 0, 0, 0))
ggsave(file.path(out, "Figure3.png"), g, width = 7.09, height = 8.2, dpi = 300, bg = "white"); ggsave(file.path(out, "Figure3.pdf"), g, width = 7.09, height = 8.2, bg = "white")
ggsave(file.path(out, "Figure3.tiff"), g, width = 7.09, height = 8.2, dpi = 600, bg = "white", compression = "lzw")
print(cbind(as.character(j$lab), round(j[, c("pooled", "pooled_lo", "pooled_hi")], 3)))
