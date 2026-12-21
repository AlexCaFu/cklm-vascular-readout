# H3 version 2 (20 December 2026). Figure 4, four panels; panel A from GTEx release v11, panel B native states as one dot per donor (at least 30 cells) with the median. Reads result tables only (analyses C, E, G and H).
# Run: python3 H3_figure4.py <G_dir> <H_results_dir> <deposit_dir> <out_dir> <I_results_dir>
import csv, sys, collections, matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt; from matplotlib.lines import Line2D; from matplotlib.patches import Patch; from matplotlib.colors import LinearSegmentedColormap
G, H, D, OUT, I = sys.argv[1:6]
INK, MUTED = "#0b0b0b", "#52514e"
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 8, "axes.spines.top": False, "axes.spines.right": False, "axes.linewidth": 0.7, "pdf.fonttype": 42,
                     "text.color": INK, "axes.labelcolor": INK, "xtick.color": INK, "ytick.color": INK, "axes.edgecolor": MUTED})
YELLOW, MAGENTA, GREEN, GRAY = "#eda100", "#e87ba4", "#008300", "#8a8985"
AQUA, ORANGE, BLUE, RED, VIOLET = "#1baf7a", "#eb6834", "#2a78d6", "#e34948", "#6250d6"
fig = plt.figure(figsize=(7.09, 8.4)); gs = fig.add_gridspec(2, 2, width_ratios=[1.0, 1.0], height_ratios=[1.0, 1.05], wspace=1.15, hspace=0.42, left=0.25, right=0.985, top=0.965, bottom=0.175)
a, b, c, d = [fig.add_subplot(gs[i, j]) for i in (0, 1) for j in (0, 1)]
def title(ax, letter, text): ax.text(0.0, 1.035, letter, transform=ax.transAxes, fontsize=10, fontweight="bold", va="bottom"); ax.text(0.09, 1.04, text, transform=ax.transAxes, fontsize=8, color=MUTED, va="bottom")

# ---- A: GTEx bulk tissue (release v11, named in the legend and the Results)
g = [r for r in csv.DictReader(open(G + "/G2_gtex_v11_median_tpm.csv")) if r["gene"] == "GPIHBP1"]; g.sort(key=lambda r: -float(r["median"]))
extra = ("Heart_Left_Ventricle", "Muscle_Skeletal", "Kidney_Cortex", "Liver", "Whole_Blood", "Cells_Cultured_fibroblasts")
keep, seen = [], set()
for r in g[:10] + [r for r in g if r["tissueSiteDetailId"] in extra]:
    if r["tissueSiteDetailId"] not in seen: seen.add(r["tissueSiteDetailId"]); keep.append(r)
keep.sort(key=lambda r: float(r["median"]))
def cls(t): return YELLOW if t.startswith(("Adipose", "Breast")) else GREEN if t.startswith(("Brain", "Nerve")) else MAGENTA if t.startswith(("Heart", "Muscle")) else GRAY
names = [r["tissueSiteDetailId"].replace("_", " ").replace("Brain Spinal cord cervical c-1", "Spinal cord (cervical)").replace("Cells Cultured fibroblasts", "Cultured fibroblasts").replace("Breast Mammary Tissue", "Breast") for r in keep]
a.barh(names, [float(r["median"]) for r in keep], color=[cls(r["tissueSiteDetailId"]) for r in keep], height=0.72)
a.set_xlabel("GPIHBP1, median TPM"); a.grid(axis="x", color="#e3e2de", linewidth=0.6); a.set_axisbelow(True); a.tick_params(axis="y", length=0)
a.legend(handles=[Patch(color=YELLOW, label="Adipose, breast"), Patch(color=GREEN, label="Nervous system"), Patch(color=MAGENTA, label="Heart, muscle"), Patch(color=GRAY, label="Other")], loc="lower right", frameon=False, fontsize=8, handlelength=1.0, borderaxespad=0.2)
title(a, "A", "Bulk tissue, GTEx")

# ---- B: endothelial cells with GPIHBP1 detected: native states (vascular atlas, analysis I) and organoids
st = {r["ann_ec_states"]: r for r in csv.DictReader(open(I + "/I1_by_ec_state.csv"))}
show = [("adip_cap_ec", "Adipose capillary"), ("myo_cap_ec", "Myocardial capillary"), ("cap_ec", "Capillary, other organs"), ("pul_cap_ec", "Pulmonary capillary"), ("glomeruli_ec", "Glomerular"),
        ("periportal_cap_ec", "Liver periportal"), ("art_ec_1", "Arterial"), ("aorta_coronary_ec", "Aorta and coronary")]
e3 = [r for r in csv.DictReader(open(D + "/E_additional_statistics/E3_gpihbp1_by_sample.csv")) if int(r["n_endothelial_cells"]) >= 100]
g164 = [float(r["pct_detected"]) for r in csv.DictReader(open(D + "/C_organoid_transcriptome/C2/C4_GSE164268_singlecell_detection.csv")) if r["gene"] == "GPIHBP1" and r["population"] == "endothelial"]
org = [("Transplanted (Nikolova)", [float(r["pct"]) for r in e3 if r["setting"] != "cultured"], BLUE, "D"), ("Cultured (GSE164268)", g164, ORANGE, "s"), ("Cultured (Nikolova)", [float(r["pct"]) for r in e3 if r["setting"] == "cultured"], ORANGE, "o")]
labels, y = [], 0
for lab, pts, colr, mk in org[::-1]:
    ys = [y + (k - (len(pts) - 1) / 2) * (0.09 if len(pts) > 3 else 0.2) for k in range(len(pts))]
    b.scatter(pts, ys, s=30, color=colr, marker=mk, edgecolor="white", linewidth=0.7, zorder=3); labels.append(lab); y += 1
b.axhline(y - 0.4, color=MUTED, linewidth=0.6, linestyle=(0, (2, 2))); y += 0.2; sep = y
don = collections.defaultdict(list)
for r in csv.DictReader(open(I + "/I2_gpihbp1_by_state_and_donor.csv")):
    if int(r["n_cells"]) >= 30: don[r["ann_ec_states"]].append(float(r["GPIHBP1_pct_detected"]))
for key, lab in show[::-1]:
    v = sorted(don[key]); n = len(v); med = (v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2)
    ys = [y + ((k * 0.37) % 1 - 0.5) * 0.5 for k in range(n)] if n > 1 else [y]
    b.scatter(v, ys, s=16, color=AQUA, alpha=0.75, edgecolor="white", linewidth=0.4, zorder=3); b.plot([med, med], [y - 0.36, y + 0.36], color=INK, linewidth=1.3, zorder=4)
    labels.append("%s (%d)" % (lab, n)); y += 1
pos = [0, 1, 2] + [sep + k for k in range(len(show))]
b.set_yticks(pos); b.set_yticklabels(labels, fontsize=8); b.set_xlim(-3, 88); b.set_ylim(-0.7, pos[-1] + 0.7); b.tick_params(axis="y", length=0)
b.text(86, sep, "Native human EC\n(vascular atlas)", ha="right", va="center", fontsize=8, color=MUTED); b.text(86, 0, "Organoid EC", ha="right", va="center", fontsize=8, color=MUTED)
b.set_xlabel("Endothelial cells with\nGPIHBP1 detected (%)"); b.grid(axis="x", color="#e3e2de", linewidth=0.6); b.set_axisbelow(True)
title(b, "B", "Single-cell data")

# ---- C: percentile of the panel genes in exposed endothelial cells
genes = ["PECAM1", "CDH5", "VWF", "LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4"]
cols = [("GSE125898", "CKD_without_MI", "Without\nMI"), ("GSE125898", "CKD_with_MI", "With\nMI"), ("GSE155969", "vehicle", "Vehicle"), ("GSE155969", "uremic_toxins", "Toxins")]
val, low = collections.defaultdict(list), collections.defaultdict(int)
for r in csv.DictReader(open(H + "/H_panel_percentile_common_genes.csv")):
    k = (r["dataset"], r["group"], r["gene"]); val[k].append(float(r["percentile_common_genes"])); low[k] += r["class"] in ("below antigenomic median", "at floor of transformation")
cmap = LinearSegmentedColormap.from_list("blue", ["#eef4fd", "#cde2fb", "#86b6ef", "#3987e5", "#1c5cab", "#0d366b"])
M = [[sum(val[(ds, gr, ge)]) / len(val[(ds, gr, ge)]) for ds, gr, _ in cols] for ge in genes]
im = c.imshow(M, cmap=cmap, vmin=0, vmax=100, aspect="auto")
for i, ge in enumerate(genes):
    for j, (ds, gr, _) in enumerate(cols):
        c.text(j, i, "%.0f%s" % (M[i][j], "†" if low[(ds, gr, ge)] >= 2 else ""), ha="center", va="center", fontsize=8, color="white" if M[i][j] > 62 else INK)
c.set_xticks(range(4)); c.set_xticklabels([x[2] for x in cols], fontsize=8); c.set_yticks(range(len(genes))); c.set_yticklabels(genes, fontsize=8, fontstyle="italic"); c.tick_params(length=0)
for s in c.spines.values(): s.set_visible(False)
c.set_xticks([x - 0.5 for x in range(1, 4)], minor=True); c.set_yticks([y - 0.5 for y in range(1, len(genes))], minor=True); c.grid(which="minor", color="white", linewidth=2); c.tick_params(which="minor", length=0)
c.axhline(2.5, color=INK, linewidth=0.8); c.axvline(1.5, color=INK, linewidth=0.8)
c.text(0.5, -0.115, "Coronary EC", ha="center", va="top", fontsize=8, color=MUTED, transform=c.get_xaxis_transform()); c.text(2.5, -0.115, "iPSC-EC", ha="center", va="top", fontsize=8, color=MUTED, transform=c.get_xaxis_transform())
cb = fig.colorbar(im, ax=c, fraction=0.05, pad=0.03); cb.set_label("Percentile among shared genes", fontsize=8); cb.outline.set_visible(False); cb.ax.tick_params(labelsize=8, length=2)
title(c, "C", "Expression rank, mean of 3 samples")

# ---- D: contrasts for the lipid-handling genes
lip = ["LPL", "GPIHBP1", "CD36", "LDLR", "VLDLR", "LRP1", "SCARB1", "OLR1", "ANGPTL4"]
con = {(r["dataset"], r["gene"]): r for r in csv.DictReader(open(H + "/H_panel_contrasts.csv"))}
for ds, col, mk, off in (("GSE125898", RED, "o", 0.17), ("GSE155969", VIOLET, "D", -0.17)):
    for i, ge in enumerate(lip):
        r = con[(ds, ge)]; y = len(lip) - 1 - i + off; sig = float(r["FDR_genomewide"]) < 0.05
        d.plot([float(r["CI.L"]), float(r["CI.R"])], [y, y], color=col, linewidth=1.6, solid_capstyle="round", zorder=2)
        d.scatter([float(r["logFC"])], [y], s=34, marker=mk, facecolor=col if sig else "white", edgecolor=col, linewidth=1.3, zorder=3)
d.axvline(0, color=MUTED, linewidth=0.8, zorder=1); d.set_yticks(range(len(lip))); d.set_yticklabels(lip[::-1], fontsize=8, fontstyle="italic"); d.tick_params(axis="y", length=0)
d.set_xlabel("log2 fold change (95% CI)"); d.grid(axis="x", color="#e3e2de", linewidth=0.6); d.set_axisbelow(True); d.set_ylim(-0.6, len(lip) - 0.4)
d.legend(handles=[Line2D([], [], color=RED, marker="o", markersize=5, linewidth=1.6, label="CKD serum: infarction vs none\n(coronary EC, 3 vs 3 patients)"),
                  Line2D([], [], color=VIOLET, marker="D", markersize=4.5, linewidth=1.6, label="Uremic toxins vs vehicle\n(iPSC-derived EC, 3 lines, paired)"),
                  Line2D([], [], color=MUTED, marker="o", markersize=5, linewidth=0, markerfacecolor=MUTED, label="Filled: genome-wide FDR < 0.05")],
         loc="upper center", bbox_to_anchor=(0.30, -0.13), frameon=False, fontsize=8, handlelength=1.6, labelspacing=0.5)
title(d, "D", "Effect of exposure")
for ext, kw in (("png", {"dpi": 300}), ("pdf", {}), ("tif", {"dpi": 600, "pil_kwargs": {"compression": "tiff_lzw"}})):
    fig.savefig(OUT + "/Figure4." + ext, facecolor="white", **kw)
# flatten onto white and drop the alpha channel: the journal asks for RGB TIFF without alpha
from PIL import Image
for ext, kw in (("png", {"dpi": (300, 300)}), ("tif", {"compression": "tiff_lzw", "dpi": (600, 600)})):
    im = Image.open(OUT + "/Figure4." + ext); im.load()
    bg = Image.new("RGB", im.size, "white")
    bg.paste(im, mask=im.split()[-1] if im.mode in ("RGBA", "LA") else None)
    bg.save(OUT + "/Figure4." + ext, **kw)
print("ok")
