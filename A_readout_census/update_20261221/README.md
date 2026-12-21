# Census update search, 21 December 2026

The deposited search string (A_readout_census/search_string.txt) was run again on
21 December 2026 at 10:10 UTC through the NCBI E-utilities, with the publication
window extended to 2026/12/21 and with the entry date from 2026/11/17, so that
records added to PubMed after the first search were retrieved.

Eight records were returned that the search of 17 November 2026 had not
retrieved. Four are reviews or narrative syntheses and were excluded under R1
(PMID 43158319, 43176602, 43061223, 42829072). Four are primary studies using
human pluripotent-stem-cell-derived vascular organoids and are included:

| PMID | Journal | Readout | Basis |
|---|---|---|---|
| 43130575 | Adv Sci (Weinh) | M | Sprout length measured manually in ImageJ |
| 43046807 | Aging Cell | M | Sprout length measured manually with the ImageJ segmented line tool |
| 43108201 | Cell Mol Life Sci | Q | Vascular structures shown without quantification; markers by RT-qPCR |
| 43076769 | Environ Sci Technol | NR | Coded from the abstract; no open-access full text |

A repeat sensitivity search in Consensus on the same date (100 top-ranked
records) found one further primary study that the query terms do not match
because it uses the term arterial organoid (Nat Commun 2026,
doi 10.1038/s41467-026-77553-6). It was not added, in keeping with the fixed
search string. The 96-well platform study, listed as possibly eligible in
sensitivity_sources.csv, is now indexed in PubMed, was retrieved by the updated
search and is included.

## Census after the update

| Quantity | 20 December 2026 | 21 December 2026 |
|---|---|---|
| Records screened | 168 | 176 |
| Included studies | 91 | 95 |
| Studies with full text | 71 | 74 |
| Images only, no quantification | 24 (33.8%) | 25 (33.8%, 24.0 to 45.1) |
| Manual or semi-manual morphometry | 11 (15.5%) | 13 (17.6%, 10.6 to 27.8) |
| Automated segmentation | 24 (33.8%) | 24 (32.4%, 22.9 to 43.7) |
| High-content profiling or machine learning | 1 (1.4%) | 1 (1.4%, 0.2 to 7.3) |
| Method not described | 11 | 11 (14.9%, 8.5 to 24.7) |
| Automated measurement | 25 of 71 (35.2%, 25.1 to 46.8) | 25 of 74 (33.8%, 24.0 to 45.1) |
| Automated, studies not coded from a preprint | 22 of 67 (32.8%, 22.8 to 44.7) | 22 of 70 (31.4%, 21.8 to 43.0) |
| Blinding reported | 4 (5.6%) | 4 (5.4%, 2.1 to 13.1) |
| Organoids per group stated | 21 (29.6%; median 6, range 1 to 75) | 22 (29.7%; median 5.5, range 1 to 75) |
| One donor's lines only | 35 of 48 (72.9%) | 37 of 51 (72.5%) |
| Odds ratio per publication year | 1.13 (0.83 to 1.55) | 1.08 (0.80 to 1.47) |

## Files

- A_census_final_extraction_update_20261221.csv: the extraction table of 172 records (95 included), the four new rows appended with the field definitions of codebook.md version 1 and codebook_clarification_v1.1.md.
- A_census_summary_update_20261221.csv: proportions with Wilson 95% confidence intervals, recomputed from the extraction table.
- E1_census_automated_by_year_update_20261221.csv and E1_census_trend_tests_update_20261221.csv: counts by publication year and the logistic trend, which Figure 2C reports.
- Census_4_new_codings_update_search_20261221.xlsx: the four codings as sent to the authors for verification.
- add4.py, recompute.py, summary.py: the scripts that appended the rows and recomputed the tables.

The counts and intervals were computed in Python (Wilson intervals and a
logistic regression fitted by Newton-Raphson) and are to be rerun in R by an
author, as the earlier census tables were.
