"""Analysis C4 (18 November 2026). Detection of the lipid-uptake panel in endothelial cells of
human blood vessel organoids, single-cell RNA sequencing, GEO GSE164268 (iN-VO, 10x Genomics).
Python implementation (labeled as such); an equivalent R block is provided for confirmation.
Rule: endothelial cell = PECAM1 > 0 and CDH5 > 0 counts; mural cell = (PDGFRB > 0 or CSPG4 > 0) and PECAM1 == 0.
No cell is assigned by inference; a zero count is reported as not detected, not as absent."""
import gzip, sys, numpy as np, scipy.io as sio, scipy.sparse as sp, pandas as pd, os

RAW = sys.argv[1] if len(sys.argv) > 1 else "raw"
OUT = sys.argv[2] if len(sys.argv) > 2 else "."
PANEL = ["LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4"]
IDENT = ["PECAM1", "CDH5", "VWF", "PDGFRB", "CSPG4", "ACTA2"]

samples = sorted({f.split("_matrix.mtx.gz")[0] for f in os.listdir(RAW) if f.endswith("_matrix.mtx.gz")})
rows = []
for s in samples:
    m = sio.mmread(os.path.join(RAW, s + "_matrix.mtx.gz")).tocsr()          # genes x cells
    with gzip.open(os.path.join(RAW, s + "_features.tsv.gz"), "rt") as fh:
        feats = [l.rstrip("\n").split("\t") for l in fh]
    sym = np.array([f[1] for f in feats])
    def vec(g):
        idx = np.where(sym == g)[0]
        if len(idx) == 0: return None
        return np.asarray(m[idx, :].sum(axis=0)).ravel()
    pe, cd, pd_, cs = vec("PECAM1"), vec("CDH5"), vec("PDGFRB"), vec("CSPG4")
    ec = (pe > 0) & (cd > 0)
    mu = ((pd_ > 0) | (cs > 0)) & (pe == 0)
    umi = np.asarray(m.sum(axis=0)).ravel()
    for pop, mask in (("endothelial", ec), ("mural", mu), ("all cells", np.ones_like(ec, dtype=bool))):
        n = int(mask.sum())
        for g in IDENT + PANEL:
            v = vec(g)
            if v is None:
                rows.append(dict(series="GSE164268", sample=s, population=pop, n_cells=n, gene=g,
                                 pct_detected=np.nan, mean_counts=np.nan, note="gene absent from reference"))
                continue
            sub = v[mask]
            rows.append(dict(series="GSE164268", sample=s, population=pop, n_cells=n, gene=g,
                             pct_detected=round(100 * float((sub > 0).mean()), 1) if n else np.nan,
                             mean_counts=round(float(sub.mean()), 3) if n else np.nan,
                             note=""))
        rows.append(dict(series="GSE164268", sample=s, population=pop, n_cells=n, gene="(median UMI per cell)",
                         pct_detected=np.nan, mean_counts=float(np.median(umi[mask])) if n else np.nan, note=""))
pd.DataFrame(rows).to_csv(os.path.join(OUT, "C4_GSE164268_singlecell_detection.csv"), index=False)
d = pd.DataFrame(rows)
keep = IDENT[:3] + PANEL
print(d[(d.population == "endothelial") & (d.gene.isin(keep))]
      .pivot_table(index="gene", columns="sample", values="pct_detected").to_string())
print(d[d.gene == "(median UMI per cell)"][["sample", "population", "n_cells", "mean_counts"]].to_string(index=False))
