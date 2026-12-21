# G1 (5 December 2026). GPIHBP1 and reference genes among the computational marker rows of human endothelial cell types in CZ CELLxGENE CellGuide.
SKILL_DIR = "/root/.claude/plugins/synced/88a24ce0-92a4-4157-b874-0f56bcdcd4d6_3416166d-13b7-405b-a26c-e3afb174234d/sci-bio-single-cell~g2/skills/sci-bio-single-cell"
exec(open(SKILL_DIR + "/kernel.py").read())
import csv, json
hits = search_cell_types("endothelial", limit=60)["result"]
print(len(hits)); print([(h["id"], h["name"]) for h in hits][:60])
want = [h for h in hits if h["name"] in ("capillary endothelial cell", "endothelial cell", "endothelial cell of artery", "vein endothelial cell", "cardiac endothelial cell", "endothelial cell of vascular tree", "blood vessel endothelial cell", "microvascular endothelial cell", "endothelial cell of lymphatic vessel")]
genes = {"GPIHBP1", "LPL", "CD36", "VWF", "PECAM1", "CDH5", "ANGPTL4"}
out = []
for h in want:
    try:
        r = get_marker_genes(h["id"], limit=100000)
    except Exception as e:
        print("ERR", h["id"], repr(e)[:200]); continue
    rows = r["marker_genes"]; hs = [g for g in rows if g.get("organism") == "Homo sapiens"]
    print(h["id"], h["name"], "rows", len(rows), "human", len(hs), "tissues", len(set(g.get("tissue_context") for g in hs)))
    for g in hs:
        if g["symbol"] in genes:
            out.append({"cl_id": h["id"], "cell_type": h["name"], "tissue_context": g.get("tissue_context"), "gene": g["symbol"], "percent_cells": g.get("percent_cells"), "mean_expression": g.get("mean_expression"), "marker_score": g.get("marker_score"), "specificity": g.get("specificity")})
w = csv.DictWriter(open("G1_cellguide_marker_rows.csv", "w", newline=""), fieldnames=list(out[0].keys()) if out else ["x"]); w.writeheader(); w.writerows(out)
print(len(out))
for o in out:
    if o["gene"] == "GPIHBP1": print(o)
