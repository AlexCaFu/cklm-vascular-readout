# Analysis C2 to C4: replication of the lipid-uptake panel in three further public series

Version 1, 18 November 2026. Written after the analysis was run, in response to the editorial finding that Analysis C rested on one series, one stem cell line and three samples per group.

## Question

Do human pluripotent-stem-cell-derived vascular organoids express the machinery needed to sense triglyceride-rich lipoproteins at the endothelial surface, in series other than GSE117469?

## Primary estimates

Detection of LPL, GPIHBP1, CD36, LDLR, VLDLR, LRP1, SCARB1, OLR1 and ANGPTL4 in organoid endothelial cells, reported as counts per million in bulk series and as the percentage of cells with at least one count in single-cell data. Endothelial and mural identity genes (PECAM1, CDH5, VWF, PDGFRB, CSPG4) are reported beside the panel so that the detection floor of each assay is visible.

## Falsification

The statement that the luminal anchoring machinery is incompletely present would fail if GPIHBP1 were detected in organoid endothelium at a level comparable to the endothelial identity genes in the same samples, in the majority of samples or cells. It would equally fail if GPIHBP1 were detected as widely in mural cells as in endothelial cells, which would indicate ambient contamination rather than endothelial expression.

## Sources, read on 18 November 2026

- GSE108726. Vascular organoids from induced pluripotent stem cell line NC8; CD31-positive endothelial and CD140b-positive mural fractions sorted at day 10 and day 14; one sample per fraction and day. Platform GPL16791.
- GSE263425. Blood vessel organoids and blood-brain-barrier assembloids from H9 embryonic stem cells, PubMed 38754427; whole vascular organoids in triplicate (VO_1 to VO_3), with cerebral organoid and sorted assembloid samples in the same matrix. Platform GPL24676, featureCounts against GENCODE v42, versioned Ensembl identifiers.
- GSE164268. Blood vessel organoids from H1 embryonic stem cells carrying a doxycycline-inducible NEUROD1 cassette, PubMed 34559998; single-cell RNA sequencing of three samples, 45 days of induction, 15 days and none. Platform GPL24676, 10x Genomics, GRCh38-3.0.0 reference.

File sizes, URLs and SHA-256 checksums are in inputs_manifest.csv.

## Methods

Bulk series (C2 and C3, C2_bulk_replication.R). Counts as deposited. Counts per million from edgeR without further filtering, so that a gene absent from a sample is reported as zero rather than removed. For GSE108726 the deposited rows carry gene symbols; duplicated symbols are summed. For GSE263425 the rows carry versioned Ensembl gene identifiers; the version suffix is removed and duplicated identifiers, which arise for pseudoautosomal and duplicated annotation entries, are summed. Symbol to identifier mapping for the panel was taken from Ensembl (rest.ensembl.org, 18 November 2026) and is written out in the script. No normalization is applied across series, and the series are not compared with each other.

Single-cell series (C4, C4_singlecell_GSE164268.py, Python implementation labeled as such). Counts as deposited, with no filtering of cells or genes. Endothelial cells are those with at least one count of both PECAM1 and CDH5; mural cells are those with at least one count of PDGFRB or CSPG4 and no count of PECAM1. The rule is a gate, not a clustering result, so PECAM1 and CDH5 are 100% detected in the endothelial population by construction and are not evidence. VWF serves as the detection floor for an endothelial gene that is not part of the gate. Percentages are the proportion of cells in the population with at least one count; mean counts per cell are reported beside them. Median total counts per cell are reported per population.

## What these analyses can and cannot support

They support detection statements for each series and population with the stated n. They do not support a differential claim between series, because chemistry, annotation and protocol differ; they do not establish protein abundance, localization or function; and a zero count in a sparse single-cell assay is not evidence of absence, which is why the identity genes are reported alongside.

## Outputs

- C2_C3_bulk_panel_two_series.csv: counts and counts per million for every panel and identity gene in every sample of GSE108726 and GSE263425.
- C4_GSE164268_singlecell_detection.csv: percentage detected, mean counts and median total counts per cell, for every panel and identity gene in the endothelial, mural and all-cell populations of each GSE164268 sample.
- C2_sessionInfo.txt: R session.

## C5: values read from the published supplementary tables of Nikolova et al. (2025)

Added 18 November 2026. The author supplied the supplementary workbooks of Nikolova et al., Cell 2025 (doi:10.1016/j.cell.2025.03.037). No raw data from that study were reanalyzed, and none were available to this session; the values below were read from the authors' own result tables and are reported as theirs.

- mmc1, sheet Timecourse_EC_pt-dep-genes. Pseudotime dependence along endothelial differentiation in human blood vessel organoids, 15,828 genes tested. LPL adjusted p 6.25e-80; LRP1 4.23e-24; VWF 1.23e-28; PECAM1, CDH5 and APOE adjusted p 0; CD36, VLDLR, SCARB1, ANGPTL4, FABP4 and AQP1 adjusted p 1; LDLR adjusted p 0.232. GPIHBP1 and OLR1 do not appear among the tested genes, which is consistent with the detection rates measured in C4 and is reported as such rather than as evidence of absence.
- mmc6, sheets PCC Cao to organotypic hBVO ECs (12 conditions) and PCC Cao to TF OE hBVO ECs (5 conditions). Pearson correlation of organoid endothelial transcriptomes with fetal organ endothelium of the Cao reference, 14 organs. Liver is the lowest in both tables (median 0.115 and 0.096); pancreas the highest (0.428 and 0.480).

Falsification for the use made of these values: the statement that the liver axis is the least well represented would fail if liver were not the lowest-ranked organ in both tables. Limitation: these are whole-transcriptome correlations between datasets of different origin, so only the ranking within each table is interpretable, not the absolute values.

Outputs: C5_nikolova2025_supplementary_values.csv, inputs_manifest_nikolova.csv.
