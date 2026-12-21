# Analysis C6: lipid-uptake panel in control, inflammatory and diabetic blood vessel organoids

Version 1, 18 November 2026. Added after the editorial finding that the organoid-sensing analysis rested on too few cells and too few systems, and after the author supplied the Nikolova et al. (2025) accessions.

## Question

In human blood vessel organoid endothelial cells, how often are the genes of the triglyceride-rich lipoprotein pathway detected, and does a metabolic exposure change that?

## Source

Nikolova MT, et al. Fate and state transitions during human blood vessel organoid development. Cell 2025. doi:10.1016/j.cell.2025.03.037. Processed single-cell objects deposited at Zenodo, doi:10.5281/zenodo.14002044; file diabetes_bvo.seurat.rds, 1,857,190,433 bytes, downloaded 18 November 2026. Raw sequencing data for the same study are at ArrayExpress E-MTAB-14807 and E-MTAB-14839 and were not used, because alignment from FASTQ was out of scope.

## Method

The object was read with base R readRDS and slot access, so Seurat was not required; the counts matrix is the RNA assay counts slot and the cell annotation is the meta.data column major_ct, which holds the authors' own Endothelial and Mural labels. No reclustering, reannotation, integration or normalization was performed. Detection is the percentage of cells with at least one count, reported per sample and pooled per condition, beside the mean counts per cell. PECAM1, CDH5 and VWF are reported as the detection floor for endothelial genes in this object, which is necessary because a zero count in a sparse assay is not evidence of absence.

## Result

40,163 cells in eight samples: control (2), inflammatory (3) and diabetic (3). Endothelial cells 8,336; mural 31,827.

Endothelial cells, pooled by condition: GPIHBP1 0.3% control, 0.6% inflammatory, 0.0% diabetic; LPL 4.4%, 4.5%, 8.3%; CD36 13.9%, 15.6%, 11.3%; OLR1 0.0%, 0.0%, 0.1%; VWF 41.1%, 42.5%, 33.8%; PECAM1 93.5% to 97.4%.

Per sample, endothelial GPIHBP1 was 0.2% and 0.4% in the two control samples, 0.4% to 1.2% in the three inflammatory samples and 0% in each of the three diabetic samples. LPL was 3.8% and 6.2% in control, 2.3% to 7.4% in inflammatory and 5.5% to 12.8% in diabetic samples. In mural cells GPIHBP1 was 0% in all 31,827 cells.

## Interpretation and limits

The result supports two statements and no more. GPIHBP1 is at or near zero in organoid endothelium in this object, which has high detection depth, since VWF reaches 41% in the same cells, and it is zero in every diabetic sample. LPL is detected in a small minority of endothelial cells and was higher in each diabetic sample than the control mean, but the control and diabetic per-sample ranges overlap and eight samples across three conditions cannot support a statistical test, so that difference is reported as descriptive.

This measurement disagrees with the detection rate obtained in GSE164268, where GPIHBP1 reached 13.8% to 23.3% of gated endothelial cells. The GSE164268 feature file carries a single GPIHBP1 entry with the canonical identifier, and the gate there was marker-based rather than author-annotated, so the discrepancy is between organoid systems and annotations and is not a mapping artifact. The manuscript therefore gives the larger, author-annotated dataset primacy and states the range across systems.

## Falsification

The statement that the lumen-anchoring step is missing would fail if GPIHBP1 were detected in organoid endothelium at a frequency approaching VWF in the same cells, or if diabetic culture raised it.

## Outputs

C6_nikolova_diabetes_panel_by_sample.csv, C6_nikolova_diabetes_panel_by_condition.csv, C6_nikolova_diabetes_bvo.R, C6_sessionInfo.txt.
