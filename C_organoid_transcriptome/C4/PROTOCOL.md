# Analyses C7 and C8: transplanted organoids and a held-out-sample classifier

Version 1, 18 November 2026. Source for both: processed single-cell objects of Nikolova et al., Cell 2025 (doi:10.1016/j.cell.2025.03.037), Zenodo doi:10.5281/zenodo.14002044. Files tBVO.seurat.rds (657,540,319 bytes, md5 dd397c0800a09791c0b733c81053cca8) and diabetes_bvo.seurat.rds (1,857,190,433 bytes, md5 50e1884fe84abb8b66f4b260c3107d26); both checksums match the Zenodo record. Objects were read with base R readRDS and slot access; cell type labels are the authors'.

## C7. Transplanted organoids

Question: is the lipid-uptake panel, GPIHBP1 in particular, detected in organoid endothelium after transplantation into mice? Method: percentage of cells with at least one count, authors' labels (major_celltype), overall, by stem cell line (H9, NC8) and by sample. Result: 16,410 cells, 2,140 endothelial. GPIHBP1 58.1% overall (H9 72.1%, NC8 39.3%; 55.0% to 61.0% in the three large samples); LPL 3.1%; CD36 38.9%; OLR1 0%; VWF 87.6%. Falsification of the statement that the host environment is associated with GPIHBP1 detection: a transplanted rate not above the cultured rate. Limits: cultured and transplanted organoids are separate experiments with different depth (VWF 41% against 88%), so the contrast is descriptive; the object's gene names carry no second-species prefix, and species assignment of reads is the authors'; detection is not protein, localization or function.

## C8. Held-out-sample classifier

Question: on public organoid data, does a classifier separate diabetic from control endothelial cells when whole samples are held out, as stage 4 of the proposed loop would require of donors? Design fixed before the result was seen: leave-one-sample-out, feature selection and scaling inside each training fold, pooled held-out AUC, exact null over all ten labelings of five samples; a cell-level five-fold scheme for contrast (C8b). Result: AUC 0.992 with cells held out, 0.753 with samples held out, rank 2 of 10 labelings, exact p 0.2. Interpretation: the apparent separation is mostly between-sample structure; five samples cannot support attribution, and the coefficients are deposited without interpretation. Falsification of the design argument: a held-out-sample AUC equal to the cell-level AUC with the true labeling ranked first would have shown that cells can stand in for samples here.

Python implementation (scikit-learn), labeled as such. Scripts: C7_tBVO_and_export.R, C7_tBVO_panel.R, C8_export.R, C8_classifier_attribution.py, C8b_cell_level_cv.py.
