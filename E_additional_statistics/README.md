# E. Additional statistics (20 November 2026)

Computed in Python from the result tables of analyses A to C only; no raw data are used. Specified after the main results were known; descriptive.

- `E_additional_statistics.py`: the script. Paths at the top point to the result tables (A_census_final_extraction.csv, B out and out_L, C6 and C7 panels); adjust `R` to the repository root before running.
- `E1_census_automated_by_year.csv`: full-text studies and those using automated image analysis, by publication year, with Wilson 95% limits.
- `E1_census_trend_tests.csv`: permutation Cochran-Armitage trend test and logistic regression odds ratio per year.
- `E2_nhanes_pooled_two_cycles.csv`: contrasts in each NHANES cycle and pooled by fixed-effect inverse-variance weighting, Cochran Q, and comparison with the 0.07 threshold. Standard errors are recovered from the 95% limits with 1.96, which is conservative.
- `E3_gpihbp1_by_sample.csv`: per-sample GPIHBP1 detection in endothelial cells; counts are reconstructed from the deposited percentage and cell number.
- `E3_gpihbp1_sample_level_test.csv`: exact Wilcoxon rank-sum test with samples as units (samples with at least 100 endothelial cells).
- `E4_new_reference_crossref_check_20261120.json`: Crossref records read on 20 November 2026 for references added in the final literature update.

Path note: `E_additional_statistics.py`, `figures/fig2.py` and `figures/fig1_v2.py` were run in a working directory laid out as `A/`, `B/out`, `B/out_L`, `C3/`, `C4/`, `D/`, `E/` under one root (`R`). In this repository the same tables are under `A_readout_census/`, `B_nhanes_aip/`, `C_organoid_transcriptome/C3` and `C4`, `D_power/` and `E_additional_statistics/`; edit the paths at the top of each script accordingly.

Note of 21 November 2026: `E2_nhanes_pooled_two_cycles.csv` pools estimates whose kidney contrast and per-axis slope were later corrected; it is superseded by `B_nhanes_aip/B3_audit_corrections/B3_pooled_corrected_models.csv`.
