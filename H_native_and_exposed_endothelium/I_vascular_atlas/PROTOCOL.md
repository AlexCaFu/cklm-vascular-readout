# PROTOCOL, Analysis I: native human endothelium in the organotypic vascular atlas
Version 1.0, 5 December 2026.

Question. In which native human endothelial states and organs is GPIHBP1 detected, and where do the organoid values of Analysis C lie relative to them?
Data. Endothelial object of the atlas of Barnett et al., Nat Med 2024 (doi:10.1038/s41591-024-03376-x): final_ec_oct2024_cxg.h5ad from vascularcellatlas.org, 34,433 cells, 30,021 genes, 62 donors, 19 organs, raw counts in layers/counts, cell states as annotated by the atlas authors (obs/ann_ec_states).
Genes. The panel of Analysis C (fixed on 17 November 2026).
Method. Per state, organ and library kit: number of cells and donors, median counts per cell, percentage of cells with at least one count (Wilson 95% interval, cells as units), and pseudobulk counts per 10,000. Groups with fewer than 50 cells are omitted. Python (h5py) and R (rhdf5) implementations; both gave identical tables on 5 December 2026.
Falsification. [AUTHOR TO FIX THRESHOLD]. Reading rule used: an organoid value below the lowest native capillary state is reported as below the native range.
Sentence rung. Detection in native cells, descriptive. Cells are not independent units, so the intervals describe sampling of cells and understate donor variation; per-donor values are in I1_by_state_organ_donor.csv. Detection differs by library kit (4.0% to 49.1% for GPIHBP1), so comparisons with organoid datasets are of order of magnitude.
Second candidate. The single-cell data of the diabetic donor-derived vascular organoids (Naderi-Meshkin et al., Stem Cells 2024, doi:10.1093/stmcls/sxae043) are stated by the article to be available from the corresponding author on reasonable request; no public accession was found in GEO on 5 December 2026, so the dataset was not analyzed.
