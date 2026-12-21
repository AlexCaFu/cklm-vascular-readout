"""C8b: the same classifier with cells, not samples, held out (5-fold stratified), to show what treating
cells as replicates would report. Same data and preprocessing as C8; seed 20261118."""
import sys, numpy as np, pandas as pd, scipy.io as sio, scipy.sparse as sp
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
from sklearn.model_selection import StratifiedKFold
d, out = sys.argv[1], sys.argv[2]
X = sio.mmread(f"{d}/diab_ec_counts.mtx").tocsc().T.tocsr().astype(np.float32)
genes = np.array(open(f"{d}/diab_ec_genes.txt").read().split("\n")[:X.shape[1]])
md = pd.read_csv(f"{d}/diab_ec_meta.csv", index_col=0)
tot = np.asarray(X.sum(1)).ravel(); X = sp.diags(1e4 / tot) @ X; X.data = np.log1p(X.data); X = X.tocsr()
keep = ~pd.Series(genes).str.match(r"^(MT-|RPL|RPS|MALAT1$)").values
y = (md["condition"].values == "Diabetic").astype(int); pred = np.zeros(len(y))
for tr, te in StratifiedKFold(5, shuffle=True, random_state=20261118).split(np.zeros(len(y)), y):
    Xt = X[tr]; mu = np.asarray(Xt.mean(0)).ravel(); var = np.asarray(Xt.multiply(Xt).mean(0)).ravel() - mu**2
    disp = np.where(mu > 0.01, var / np.maximum(mu, 1e-9), 0) * keep; idx = np.argsort(-disp)[:2000]
    sd = np.sqrt(np.maximum(var[idx], 1e-8))
    m = LogisticRegression(C=0.01, max_iter=300, class_weight="balanced").fit((Xt[:, idx].toarray() - mu[idx]) / sd, y[tr])
    pred[te] = m.predict_proba((X[te][:, idx].toarray() - mu[idx]) / sd)[:, 1]
a = roc_auc_score(y, pred); pd.DataFrame([dict(cell_level_5fold_auc=round(a, 3), n_cells=len(y))]).to_csv(f"{out}/C8b_cell_level_cv.csv", index=False); print("cell-level AUC", round(a, 3))
