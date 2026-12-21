# Analysis I1 (5 December 2026). GPIHBP1 and the lipid-handling panel in native human endothelial cells of the organotypic vascular atlas
# (Barnett et al., Nat Med 2024, doi 10.1038/s41591-024-03376-x; file final_ec_oct2024_cxg.h5ad from vascularcellatlas.org).
# Run: python3 -I I1_vascular_atlas_gpihbp1.py <h5ad> <out_dir>    Reads the HDF5 file with h5py only (counts layer).
import sys, csv, collections, h5py, numpy as np
f = h5py.File(sys.argv[1], "r"); out = sys.argv[2]
def col(g, k):
    x = g[k]
    if isinstance(x, h5py.Group): cats = [c.decode() if isinstance(c, bytes) else str(c) for c in x["categories"][:]]; return np.array(cats, dtype=object)[x["codes"][:]]
    v = x[:]; return np.array([c.decode() if isinstance(c, bytes) else c for c in v], dtype=object) if v.dtype.kind in "SO" else v
obs = {k: col(f["obs"], k) for k in ("ann_ec_states", "organ_uni", "donor", "kit", "study", "total_counts", "cap", "art_ven", "age_groups")}
genes = col(f["var"], "_index"); n, p = f["layers/counts"].attrs["shape"]
L = f["layers/counts"]; data, ind, ptr = L["data"][:], L["indices"][:], L["indptr"][:]
enc = L.attrs["encoding-type"]; assert enc == "csr_matrix", enc
rows = np.repeat(np.arange(n), np.diff(ptr))
panel = ["LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4", "PECAM1", "CDH5", "VWF"]
gi = {g: int(np.where(genes == g)[0][0]) for g in panel if (genes == g).any()}; print("cells", n, "genes", p, "panel found", sorted(gi), "integer counts", bool(np.all(data[:100000] == np.round(data[:100000]))))
cnt = {}
for g, j in gi.items():
    m = ind == j; v = np.zeros(n); v[rows[m]] = data[m]; cnt[g] = v
tot = np.asarray(obs["total_counts"], float)
def wilson(k, m, z=1.959964):
    if m == 0: return (float("nan"),) * 2
    ph = k / m; d = 1 + z * z / m; c = ph + z * z / (2 * m); h = z * ((ph * (1 - ph) + z * z / (4 * m)) / m) ** 0.5; return (100 * (c - h) / d, 100 * (c + h) / d)
def table(keys, fn, min_cells):
    grp = collections.defaultdict(list)
    for i in range(n): grp[tuple(obs[k][i] for k in keys)].append(i)
    with open(out + "/" + fn, "w", newline="") as fh:
        w = csv.writer(fh); w.writerow(list(keys) + ["n_cells", "n_donors", "median_total_counts"] + [x for g in panel if g in gi for x in (g + "_pct_detected", g + "_lo", g + "_hi", g + "_CP10K_pseudobulk")])
        for k in sorted(grp):
            idx = np.array(grp[k])
            if len(idx) < min_cells: continue
            r = list(k) + [len(idx), len(set(obs["donor"][idx])), int(np.median(tot[idx]))]
            for g in panel:
                if g not in gi: continue
                kk = int((cnt[g][idx] > 0).sum()); lo, hi = wilson(kk, len(idx)); r += [round(100 * kk / len(idx), 2), round(lo, 2), round(hi, 2), round(1e4 * cnt[g][idx].sum() / tot[idx].sum(), 3)]
            w.writerow(r)
    return grp
table(("ann_ec_states",), "I1_by_ec_state.csv", 50); table(("organ_uni",), "I1_by_organ.csv", 50); table(("organ_uni", "ann_ec_states"), "I1_by_organ_and_state.csv", 50)
table(("ann_ec_states", "organ_uni", "donor"), "I1_by_state_organ_donor.csv", 30); table(("kit",), "I1_by_kit.csv", 50); table(("cap",), "I1_by_cap_flag.csv", 1); table(("art_ven",), "I1_by_art_ven_flag.csv", 1)
for k in ("ann_ec_states", "organ_uni", "kit", "cap", "art_ven", "study", "age_groups"): print(k, collections.Counter(obs[k]).most_common(40))
print("donors", len(set(obs["donor"])))
