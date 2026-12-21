# cklm-vascular-readout

Analysis code, protocols and result tables for the Hypothesis and Theory article:

Nájera-Segura NS, Serrano-Ortega MM, Pérez-Campos E, Núñez Moreno R, Núñez Durán S, Moreno-Cabral S, Hernández-Huerta MT, Cabrera-Fuentes HA. Human vascular organoids to test serum effects on pericyte coverage in cardiovascular-kidney-liver-metabolic (CKLM) syndrome. Submitted to Frontiers in Cell and Developmental Biology, Research Topic "Novel Advances in Cardiovascular Diseases: Mechanisms, Mediators, and Investigation Models" (2026).

Nahui Samanta Nájera-Segura and María Magdalena Serrano-Ortega share first authorship. María Teresa Hernández-Huerta and Hector A. Cabrera-Fuentes share senior authorship and are the corresponding authors. Corresponding author of this deposit: Hector A. Cabrera-Fuentes, ORCID 0000-0002-8502-7098.

## Contents

| Folder | Analysis | Entry point |
|---|---|---|
| A_readout_census | PubMed census of human vascular organoid studies (search 17 November 2026, updated 21 December 2026): codebook, extraction passes, blind recheck, adjudication logs, final table, PRISMA-ScR flow | census.R |
| B_nhanes_aip | Atherogenic index of plasma across cardiovascular-kidney-liver-metabolic components, NHANES 2017 to March 2020 and August 2021 to August 2023, survey-weighted | B_nhanes_aip.R |
| C_organoid_transcriptome/C | Lipid-uptake gene panel, GEO GSE117469 | C_lipid_genes.R |
| C_organoid_transcriptome/C2 | Replication in GSE108726, GSE263425 and single-cell GSE164268; values read from published supplementary tables | C2_bulk_replication.R, C4_singlecell_GSE164268.py |
| C_organoid_transcriptome/C3 | Control, inflammatory and diabetic organoids, Zenodo 10.5281/zenodo.14002044 | C6_nikolova_diabetes_bvo.R |
| C_organoid_transcriptome/C4 | Transplanted organoids; classifier with samples held out | C7_tBVO_panel.R, C8_classifier_attribution.py |
| D_power | Donors per exposure class, nested simulation and exact power | D_power_sim.R, D_power_batch_sensitivity.R |
| figures | Figure 1, Figure 2, Supplementary Figure S1 and the graphical abstract, generated from the result tables | fig1_v4.py, fig2_v2.py, graphical_abstract_v2.py |
| manuscript_tables | Supplementary Material as text, with every table | |

Each analysis folder holds a PROTOCOL.md that states the question, the estimate, the result that would falsify the claim, and what the analysis cannot support.

## Update of 20 December 2026: census coding verified by the authors (version 1.4.0)

The authors compared the coding of the 61 full-text studies with the papers and resolved disagreements by consensus. The consensus file is A_readout_census/author_verified_20261220/Census_recheck_8Dec2026_validated.xlsx. Three readout codes changed to S (PMID 39682704 from Q, 40478324 from M, 41787093 from M). On 20 December 2026 full texts for ten further studies were obtained and coded under the same codebook, raising the number of studies with full text from 61 to 71 (PMID 36480964, 37468661, 39471724, 40250419, 41045457, 41270660, 41866288, 42420230, 42523355, 42887499; four automated: 41270660 Angiogenesis Analyzer in ImageJ, 41866288 AngioTool and VesselVio, 42523355 FastTrack AI, 42887499 Imaris filament tracer). These ten codings, and the three studies for which only supporting information was available, were made by a language model from the files obtained and confirmed by all authors on 21 December 2026 (A_readout_census/author_verified_20261220/Census_13_new_codings_author_confirmed_21Dec2026.xlsx); the note column of the extraction table records this for each study. On 21 December 2026 the search string was run again and four further primary studies were included, three of them with full text (A_readout_census/update_20261221). The article reports the current coding: automated measurement in 25 of 74 full-text studies (33.8%, Wilson 95% CI 24.0 to 45.1); odds ratio per publication year 1.08 (0.80 to 1.47). The coding by the language model before verification (18 of 61) stays in A_readout_census/A_census_final_extraction.csv and is the one compared with the recodings in F_cross_model_recheck.

- A_readout_census/author_verified_20261220/: current extraction table, summary with Wilson intervals, automated share by year and the logistic trend, the consensus file of the author verification and the list of studies whose full text was not available on 17 November 2026. These four tables were computed in Python on 20 December 2026 and have not yet been rerun in R by an author.
- figures/fig1_v4.py, Figure1_v4.*, fig2_v2.py, Figure2_v2.*: Figures 1 and 2 as submitted, drawn from the verified tables. In Figure 2 the kidney rows are labeled "Elevated kidney risk" and the sample-level p value of panel D is no longer shown, because the cultured and transplanted samples come from separate experiments.
- J_effect_sizes/: standardized effect sizes from the published source data of Romeo et al., Nat Commun 2023 (doi:10.1038/s41467-023-41326-2) and the power values derived from them. The source workbook is not redistributed; supp_manifest.csv gives its origin and checksum. This analysis was run by the language model and has not been rerun by an author.
- H_native_and_exposed_endothelium/I_vascular_atlas/I2_gpihbp1_*.csv: donor-level detection tables behind Figure 4B.
- H_native_and_exposed_endothelium/G_gtex_cellguide/G2_gtex_v11_gpihbp1.py and G2_gtex_v11_median_tpm.csv: GTEx Portal release v11, queried on 20 December 2026; the release v8 table of 5 December 2026 is kept beside it. The data used for the analyses described in this deposit were obtained from: the GTEx Portal on 12/20/26.
- H_native_and_exposed_endothelium/figure4/H3_figure4_v2.py and Figure4_v2.*: Figure 4 as submitted (panel A from release v11, panel B one dot per donor with at least 30 cells and the median).
- The Gene Expression Omnibus searches of 5 and 6 December 2026 described in Supplementary Methods S13 have no deposited log.
- figures/graphical_abstract_v2.py, Graphical_abstract_v2.*: graphical abstract as submitted.
- CITATION.cff and .zenodo.json list the eight authors of the article.

## Update of 20 November 2026

- `E_additional_statistics/`: census time trend, pooling of the two NHANES cycles, and a sample-level comparison of GPIHBP1 detection, all computed from the result tables in this repository (see its README).
- `figures/fig2.py`, `Figure2.png`, `Figure2.pdf`: Figure 2, drawn from the result tables.
- `figures/fig1_v2.py`, `Figure1_v2.png`, `Figure1_v2.pdf`: Figure 1 as submitted. Panels B and C are drawn from the census summary; panel A is an author-supplied image file (`Figure1_panelA_author_supplied.jpg`). `Figure1.png` and `fig1.py` are the earlier version with a script-drawn panel A.
- `figures/Graphical_abstract.*` and `graphical_abstract.py` are the script-drawn graphical abstract of 18 November 2026; the graphical abstract submitted with the article is a separate author-supplied image and is not part of this repository.

- `B_nhanes_aip/B2_extensions/`: secondary NHANES analyses in R (lipid marker comparison, continuous organ measures, effect modification, exclusion of participants on cholesterol medicine), per cycle (`out`, `out_L`) and pooled, and the script that draws Figure 3. `B2_nhanes_extensions.R` is run from the folder that holds `B_nhanes_aip.R`, which it sources unchanged.
- `V_verification_in_R/`: independent recomputation in R of every value first computed in Python (additional statistics, classifier, GSE164268 single-cell detection), with the comparison tables. `V_verify_in_R.R` needs the exported endothelial count matrix produced by `C8_export.R` from the Zenodo object of Nikolova et al.
- `figures/Figure3.png`, `Figure3.pdf`: Figure 3.

- `F_cross_model_recheck/`: independent recoding of the 94 included census studies by a second model (claude-sonnet-5-5, Anthropic Message Batches API, 20 November 2026) and its agreement with the deposited coding, computed in R. It holds the agreement tables, the study-by-study comparison, the model's values without the verbatim quotations (the quotations are text of the source articles and are not redistributed), the prompt, the configuration with the codebook fields, and the provenance log (model returned, prompt hash, request hashes, batch and message identifiers, token counts). The deposited coding in `A_readout_census/` was not changed.

## Update of 6 December 2026: author runs in R and three new analyses (version 1.3.0)

Every analysis of this deposit was rerun by the corresponding author in the R console on macOS between 4 and 6 December 2026 (R 4.6.1, aarch64; package versions in author_runs/). The census, NHANES, power, agreement and single-cell results were equal to the deposited files (numbers within 1e-6). The bulk transcriptome contrasts (C_organoid_transcriptome/C) changed slightly with limma 3.68.4 and edgeR 4.10.7: 21 and 123 genes at a false discovery rate below 0.2 instead of 22 and 113, largest difference in log2 fold change 0.029, no panel gene crossing a threshold. The author-run files are now the current ones, and the first-run files are in C/superseded_first_run_limma_3.58.

New folder H_native_and_exposed_endothelium (analyses specified after the main results were known; Figure 4, Supplementary Methods S13, Tables S11 and S12):

- G_gtex_cellguide: median TPM of GPIHBP1, LPL and PECAM1 in 54 tissues (GTEx Portal, release v8) and CellGuide marker rows for human endothelial cell types (CZ CELLxGENE, CC BY 4.0). The two Python scripts call a plugin kernel of the Claude application and are kept as a record of the queries; they were run by claude-fable-5-2 only. The data used for the analyses described in this manuscript were obtained from: the GTEx Portal on 12/05/26. Release v8 was used; this deposit does not reflect the most current data available from the GTEx Portal.
- H_exposed_endothelium: GSE125898 (coronary artery endothelial cells with serum of patients with chronic kidney disease) and GSE155969 (iPSC-derived endothelial cells with uremic toxins). results/ holds the author run (oligo 1.76.0, limma 3.68.4, org.Hs.eg.db 3.23.1); first_run_linux_R4.3.3/ holds the first run, which differs through the annotation release (18,866 instead of 18,865 genes; 17,434 instead of 17,337 shared symbols). PROTOCOL.md records four deviations, among them a tie-handling defect found by the author run and corrected.
- I_vascular_atlas: GPIHBP1 and the panel in the 34,433 endothelial cells of the organotypic vascular atlas (Barnett et al. 2024). Python and R implementations give identical tables; results/ are from the author run. Groups are now sorted in a fixed order (method "radix"), because the default order differed between macOS and Linux.
- figure4: script and figure.

Other changes: census.R stops with a message when the package psych is missing. R packages needed for the new analyses: oligo, pd.hugene.1.0.st.v1, hugene10sttranscriptcluster.db, limma, rhdf5 (Bioconductor).

## Update of 4 December 2026: agreement files made runnable (version 1.2.1)

The two files F_cross_model_recheck/F_*_values_without_quotations.jsonl of versions 1.1.0 and 1.2.0 used field names that the scripts F_cross_model_agreement.R and F2_three_way_agreement.R do not read, so the agreement tables could not be recomputed from the deposit. They were regenerated from the batch output with the original structure (doc_id, source, ok, error, model, fields) with the quoted evidence text and the model's free-text notes removed. The values are unchanged, and the six agreement tables recompute from them exactly. Run from F_cross_model_recheck: Rscript F_cross_model_agreement.R ../A_readout_census/A_census_final_extraction.csv F_sonnet55_values_without_quotations.jsonl . and Rscript F2_three_way_agreement.R ../A_readout_census/A_census_final_extraction.csv F_sonnet55_values_without_quotations.jsonl F_opus55_values_without_quotations.jsonl .

## Update of 4 December 2026: revised CDC file (version 1.2.0)

When the NHANES analyses were rerun from fresh downloads on 4 December 2026, one of the 35 input files no longer matched its recorded checksum: ALB_CR_L.xpt (urine albumin and creatinine, August 2021 to August 2023). In the file downloaded on 17 November 2026 (SHA-256 fc011a80...ba3c41), the 488 urine albumin results below the limit of detection held 0.21; in the file served on 4 December 2026 (SHA-256 6f34b5fe...146815f) they hold 0.01, and the albumin-to-creatinine ratio is changed for the same 488 participants. No other variable differs, and the number of participants with a ratio of 30 mg/g or more is 1,009 in both files, so chronic kidney disease status and every analysis that uses it are unchanged.

Four result files change, all in the continuous albuminuria analyses of the second cycle: B2_extensions/out_L/B2_continuous_organ_measures.csv, B2_extensions/out_L/B2_weighted_sd.csv, B2_extensions/B2_pooled_continuous_organ_measures.csv and B4_combined_design/B4_combined_design_estimates.csv (joint organ model rows). The pooled joint estimate for AIP per standard deviation of log albuminuria is 0.023 (0.013 to 0.033), previously 0.026 (0.014 to 0.038). The earlier files are kept in B_nhanes_aip/superseded_ALB_CR_L_20261117. inputs_manifest.csv records the current checksum and access date. Figure 3 was redrawn.

## Update of 21 November 2026: code audit and corrections

- `G_code_audit/`: the two defect registers returned by an adversarial audit of this repository by two language models (claude-opus-5-5 and claude-fable-5-2), unedited; the audit prompt and claims list; the provenance log; and `audit_disposition.csv`, which records for each finding the test made, its result and the action taken. The audit is not a review by a person.
- `B_nhanes_aip/B3_audit_corrections/`: corrected NHANES models. The covariate used earlier to adjust the chronic kidney disease contrast (`axis_cm_noLip` in `B_nhanes_aip.R`) includes chronic kidney disease by construction; B3 uses a cardiometabolic axis without lipid or kidney criteria and counts the three axes without overlap. The values in the article are those of B3. The rows of `B_nhanes_aip/out*/B_trend_models.csv` that adjust for the lipid-free stage, the axis tables, and `E_additional_statistics/E2_nhanes_pooled_two_cycles.csv` are superseded for the kidney contrast, the per-axis slope and the three-axis prevalence.
- `B_nhanes_aip/B2_extensions/`: version 1.1 with the same covariate and with MASLD compared with no steatotic liver disease; version 1.0 outputs are in `superseded_v1.0/`.
- `A_readout_census/A_apply_v1.1_and_sensitivity.R`: rebuilds coding v1.1 from v1.0 and the change log, checks it equals the deposited file, and writes the sensitivity table `A_census_sensitivity_v1.1.csv`. `final_census.py` produces v1.0 only.
- `C_organoid_transcriptome/C2/C2_bulk_replication.R`: library sizes of GSE108726 no longer include five htseq-count summary rows; the earlier table is kept as `C2_C3_bulk_panel_two_series_before_audit_fix.csv`.
- `F_cross_model_recheck/`: adds a third coding by claude-opus-5-5 (78 of 93 requests answered) and the three-way agreement and majority coding (`F2_*`).

## Update of 21 November 2026: pre-submission review (version 1.1.0)

Five reviewing agents (language models) read the manuscript and supplement; each finding was tested against the files before any change. The register is in review/findings_register_v7.csv.

- Census coding v1.2: three duplicate reports removed and two readout codes changed (A_readout_census/check/changes_v1.1_to_v1.2.csv; A_apply_v1.2.R; census.R version 1.3; A_summary_and_sensitivity_v1.2.R). The census held 91 included studies, 61 with full text, at coding v1.2; after the ten full texts of 20 December 2026 and the update search of 21 December 2026 it holds 95 included studies, 74 with full text. Files for v1.0 and v1.1 are in A_readout_census/superseded. PubMed abstracts are not redistributed; records_index.csv lists the PMIDs.
- B_nhanes_aip/B4_combined_design: both NHANES cycles in one survey design (stage as factor, mutually adjusted axes, paired marker contrasts, tests of linearity and equal axis effects, sample flow). Run from the folder holding the raw files as: Rscript B4_combined_design.R <output folder>.
- B_nhanes_aip/B_nhanes_aip.R still contains the first cardiometabolic covariate, which includes chronic kidney disease by construction; its chronic kidney disease and axis-count outputs are superseded by B3_audit_corrections and B4_combined_design.
- D_power/D2_effect_size_sensitivity.R: donors per class at standardized differences of 0.5, 0.8 and 1.0.
- F_cross_model_recheck: agreement recomputed on coding v1.2. claude-opus-5-5 also produced the deposited coding, so only claude-sonnet-5-5 is a different model.
- figures: Figures 1 to 3 redrawn (fig1_v3.py, fig2.py, B2_pool_and_figure3.R).
- Paths: several scripts were run in a working tree with folders A, B, B2, B3, B4, C, C2, C3, C4, D, E, F, V under one root and name that root as /path/to/working-tree. To rerun them, set the root to your copy and map A to A_readout_census, B to B_nhanes_aip, C to C_organoid_transcriptome, D to D_power, E to E_additional_statistics, F to F_cross_model_recheck and V to V_verification_in_R. Before deposit, the absolute path of the machine that ran them was replaced by the placeholder /path/to/working-tree, so no script carries a local user path. The scripts are the record of what was run and still do not execute unmodified against this folder layout.
- A_readout_census/check/author_check_10_studies.csv has an empty verdict column: no person has yet verified the coding.

## Data sources

No third-party data are redistributed. Each folder has an inputs manifest with URL, size and checksum.

- PubMed, through NCBI E-utilities; search string in A_readout_census/search_string.txt. Article full texts and abstracts are not included.
- NHANES, National Center for Health Statistics: https://wwwn.cdc.gov/nchs/nhanes/
- Gene Expression Omnibus: GSE117469, GSE108726, GSE263425, GSE164268.
- Nikolova MT, et al. Cell 2025, doi:10.1016/j.cell.2025.03.037; processed objects at doi:10.5281/zenodo.14002044.

## Reproducing

R 4.x with survey, edgeR, limma, Matrix, psych; Python 3 with numpy, scipy, pandas, scikit-learn, matplotlib. Scripts take the input folder and the output folder as arguments; some figure and table scripts carry the paths of the original working directory at the top and need those two lines edited. Seeds are fixed in the scripts. MANIFEST.sha256 lists every file.

## Use of generative AI

As declared in the article, a large language model (Claude, Anthropic) was used to code the published studies in the census, to write and run analysis code, to draw the figures and to edit text. The authors verified the census coding of the 74 full-text studies against the papers, the corresponding author reran the deposited analyses in R, and the authors are responsible for the content. No language model is an author of the article or of this deposit; the models are tools, named here and in the article so that each step can be checked.

## License

Code: MIT. Tables, protocols and figures: CC BY 4.0.
