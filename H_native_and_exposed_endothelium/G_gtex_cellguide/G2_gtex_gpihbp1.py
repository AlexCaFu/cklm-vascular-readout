# G2 (5 December 2026). Median expression of GPIHBP1 and LPL across human tissues, GTEx Portal, release gtex_v8.
SKILL_DIR = "/root/.claude/plugins/synced/88a24ce0-92a4-4157-b874-0f56bcdcd4d6_3416166d-13b7-405b-a26c-e3afb174234d/sci-bio-single-cell~g2/skills/sci-bio-single-cell"
exec(open(SKILL_DIR + "/kernel.py").read())
import csv
out = []
for g in ("GPIHBP1", "LPL", "PECAM1"):
    r = gtex_expression_summary(g, dataset_id="gtex_v8")
    pass
    rows = r["tissues_ranked"]
    for t in rows: out.append({"gene": g, **t})
if out:
    w = csv.DictWriter(open("G2_gtex_v8_median_tpm.csv", "w", newline=""), fieldnames=sorted({k for o in out for k in o})); w.writeheader(); w.writerows(out)
print(len(out))
src = get_source_data("CL:0002144")
print("capillary EC source collections:", src["num_collections"])
import json
json.dump([{k: c[k] for k in ("collection_name", "publication_title", "tissues", "organisms")} for c in src["source_collections"]], open("G1_capillary_ec_source_collections.json", "w"), indent=1)
