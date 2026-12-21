"""Analysis C8 (18 November 2026). Proof of concept for stage 4 of the proposed loop on public data:
can a classifier separate diabetic from control organoid endothelial cells when whole samples are held
out, and which genes carry the separation? Data: endothelial cells (authors' labels) of control and
diabetic samples in diabetes_bvo.seurat.rds, Nikolova et al. 2025, Zenodo 10.5281/zenodo.14002044.
Design: leave-one-sample-out; feature selection and scaling inside each training fold; pooled held-out
AUC; exact sample-level permutation null over all 10 ways to label 2 of 5 samples as control. Seed fixed."""
import sys, itertools, numpy as np, pandas as pd, scipy.io as sio, scipy.sparse as sp
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
d, out = sys.argv[1], sys.argv[2]
X = sio.mmread(f"{d}/diab_ec_counts.mtx").tocsc().T.tocsr().astype(np.float32)   # cells x genes
genes = np.array(open(f"{d}/diab_ec_genes.txt").read().split("\n")[:X.shape[1]])
md = pd.read_csv(f"{d}/diab_ec_meta.csv", index_col=0)
tot = np.asarray(X.sum(1)).ravel(); X = sp.diags(1e4 / tot) @ X; X.data = np.log1p(X.data); X = X.tocsr()
keep = ~pd.Series(genes).str.match(r"^(MT-|RPL|RPS|MALAT1$)").values
samples = md["sample"].values; uniq = sorted(set(samples))
true = {s: md.loc[md["sample"] == s, "condition"].iloc[0] == "Diabetic" for s in uniq}
def loso(lab):
    y = np.array([lab[s] for s in samples]).astype(int); pred = np.zeros(len(y))
    for s in uniq:
        te = samples == s; tr = ~te
        Xt = X[tr]; mu = np.asarray(Xt.mean(0)).ravel(); var = np.asarray(Xt.multiply(Xt).mean(0)).ravel() - mu**2
        disp = np.where(mu > 0.01, var / np.maximum(mu, 1e-9), 0) * keep
        idx = np.argsort(-disp)[:2000]; sd = np.sqrt(np.maximum(var[idx], 1e-8))
        A = (Xt[:, idx].toarray() - mu[idx]) / sd; B = (X[te][:, idx].toarray() - mu[idx]) / sd
        m = LogisticRegression(C=0.01, max_iter=300, class_weight="balanced").fit(A, y[tr])
        pred[te] = m.predict_proba(B)[:, 1]
    return roc_auc_score(y, pred), pred
auc, pred = loso(true)
null = []
for ctrl in itertools.combinations(uniq, 2):
    lab = {s: s not in ctrl for s in uniq}
    null.append((",".join(ctrl), loso(lab)[0]))
nd = pd.DataFrame(null, columns=["samples_labeled_control", "pooled_heldout_auc"])
nd["is_true_labeling"] = nd["samples_labeled_control"] == ",".join(s for s in uniq if not true[s])
nd.to_csv(f"{out}/C8_permutation_null.csv", index=False)
rank = int((nd.pooled_heldout_auc >= auc - 1e-12).sum())
per = pd.DataFrame({"sample": uniq, "condition": ["Diabetic" if true[s] else "Control" for s in uniq],
    "n_cells": [int((samples == s).sum()) for s in uniq],
    "mean_predicted_probability_diabetic": [round(float(pred[samples == s].mean()), 3) for s in uniq]})
per.to_csv(f"{out}/C8_heldout_by_sample.csv", index=False)
## attribution: model on all five samples, same preprocessing
y = np.array([true[s] for s in samples]).astype(int)
mu = np.asarray(X.mean(0)).ravel(); var = np.asarray(X.multiply(X).mean(0)).ravel() - mu**2
disp = np.where(mu > 0.01, var / np.maximum(mu, 1e-9), 0) * keep; idx = np.argsort(-disp)[:2000]
A = (X[:, idx].toarray() - mu[idx]) / np.sqrt(np.maximum(var[idx], 1e-8))
m = LogisticRegression(C=0.01, max_iter=300, class_weight="balanced").fit(A, y)
co = pd.DataFrame({"gene": genes[idx], "coefficient": m.coef_[0]}).sort_values("coefficient")
co["rank_abs"] = co.coefficient.abs().rank(ascending=False).astype(int)
co.to_csv(f"{out}/C8_attribution_coefficients.csv", index=False)
pd.DataFrame([dict(pooled_heldout_auc=round(auc, 3), n_cells=len(y), n_samples=len(uniq),
    rank_among_10_labelings=rank, exact_permutation_p=rank / len(nd))]).to_csv(f"{out}/C8_summary.csv", index=False)
print("AUC", round(auc, 3), "rank", rank, "of", len(nd)); print(per.to_string(index=False)); print(nd.round(3).to_string(index=False))
print("top diabetic:", co.tail(12).gene.tolist()[::-1]); print("top control:", co.head(12).gene.tolist())
print(co[co.gene.isin(["LPL", "GPIHBP1", "CD36", "ANGPTL4", "VWF"])].to_string(index=False))
