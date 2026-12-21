# PROTOCOL, Analysis C: lipid-handling genes in blood vessel organoid cells
Version 1.1, 17 November 2026.

Question. Do endothelial cells and pericytes of blood vessel organoids express the genes that let them respond to triglyceride-rich lipoproteins?
Data. GEO GSE117469 (Wimmer et al. 2019): bulk RNA-seq per-gene counts of sorted organoid endothelial cells and pericytes (control, diabetic medium, DAPT), HUVEC, iPSC-derived endothelial cells, placental pericytes and iPSCs; three samples per group; all organoid samples from iPSC line NC8.
Genes (chosen before analysis). LPL, GPIHBP1, CD36, LDLR, VLDLR, LRP1, SCARB1, OLR1, ANGPTL4; identity markers PECAM1, CDH5, PDGFRB, CSPG4.
Method. edgeR TMM, limma-voom contrasts with genome-wide FDR; raw counts reported for low-abundance genes.
Falsification. Absence of the lipolysis-anchoring program in organoid endothelium means stage 3 needs luminal delivery under flow or an engineered arm; the text states which.
Sentence rung. Expression in one line, three samples per group; no function.
Deviations from cklm-perspective-bioinformatics-reanalysis. (1) Bulk sorted-cell RNA-seq instead of single-cell pseudobulk; the comparator (HUVEC, placental pericytes) comes from the same study and platform instead of a single-cell atlas. (2) Vesicle-uptake mediators were not included, because no cited source defining that gene set was read; the manuscript makes no vesicle-uptake expression claim. (3) Only one organoid dataset was analyzed; accessions for refs 8, 19, 20 were not reanalyzed.
