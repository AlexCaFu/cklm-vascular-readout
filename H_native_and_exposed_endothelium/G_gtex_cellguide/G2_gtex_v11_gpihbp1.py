# G2 version 2 (20 December 2026). Median expression of GPIHBP1, LPL and PECAM1 across 54 tissues, GTEx Portal, release gtex_v11 (GENCODE v47).
# Uses the GTEx calls of the sci-bio-single-cell skill kernel (gtex_median_expression). Gene identifiers of release v11:
# GPIHBP1 ENSG00000277494.2, LPL ENSG00000175445.17, PECAM1 ENSG00000261371.6.
import csv
ids = {"GPIHBP1": "ENSG00000277494.2", "LPL": "ENSG00000175445.17", "PECAM1": "ENSG00000261371.6"}
out = []
for g, i in ids.items():
    m = gtex_median_expression([i], dataset_id="gtex_v11")
    for r in m["medians"]:
        out.append({"gene": g, "median": r["median"], "tissueSiteDetailId": r["tissueSiteDetailId"], "gencodeId": r["gencodeId"], "unit": r["unit"], "datasetId": r["datasetId"]})
out.sort(key=lambda o: (o["gene"], -o["median"]))
w = csv.DictWriter(open("G2_gtex_v11_median_tpm.csv", "w", newline=""), fieldnames=list(out[0].keys())); w.writeheader(); w.writerows(out)
