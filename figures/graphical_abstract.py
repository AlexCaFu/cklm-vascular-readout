"""Graphical abstract, CKLM Perspective v2.7. Every number is read from the result files at build time."""
import csv, matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch, Circle
R = "/path/to/working-tree"
prop = {r["quantity"]: r for r in csv.DictReader(open(f"{R}/A/A_census_summary.csv"))}
auto = prop["Automated (S or P), full-text studies"]; pat = prop["Patient serum, plasma or EVs applied, all included"]
dia = {(r["gene"], r["cell_type"], r["condition"]): r for r in csv.DictReader(open(f"{R}/C3/C6_nikolova_diabetes_panel_by_condition.csv"))}
tb = {(r["gene"], r["cell_type"], r["line"]): r for r in csv.DictReader(open(f"{R}/C4/C7_tBVO_panel.csv"))}
g_cult = dia[("GPIHBP1", "Endothelial", "Control")]["pct_detected"]; g_tx = tb[("GPIHBP1", "endothelial", "all")]["pct_detected"]
c8 = next(csv.DictReader(open(f"{R}/C4/C8_summary.csv"))); c8b = next(csv.DictReader(open(f"{R}/C4/C8b_cell_level_cv.csv")))
INK, MUT, LINE = "#1f2a37", "#5b6675", "#c9d1db"
COL = ["#2a6f97", "#7a5195", "#c0563b", "#2f855a"]
plt.rcParams.update({"font.family": "DejaVu Sans"})
fig = plt.figure(figsize=(13.33, 7.5), dpi=300); ax = fig.add_axes([0, 0, 1, 1]); ax.set_xlim(0, 100); ax.set_ylim(0, 56.25); ax.axis("off")
ax.text(50, 52.6, "From patient serum to vascular phenotype in CKLM syndrome", ha="center", va="center", fontsize=19, fontweight="bold", color=INK)
ax.text(50, 49.2, "What limits human vascular organoid models today, measured in public data, and the loop proposed to close it", ha="center", va="center", fontsize=11.5, color=MUT)
stages = [
 ("1  Exposure", "AIP trajectories from\nroutine records", ["NHANES, two cycles:", "AIP tracks stage and", "steatotic liver disease,", "not kidney disease"]),
 ("2  Carrier", "Extracellular vesicles,\nnon-coding RNA cargo", ["Candidate inter-organ", "signal; cargo depletion", "tests whether it is", "driver or passenger"]),
 ("3  Human model", "Patient serum on blood\nvessel organoids", [f"Patient material used in", f"{pat['k']} of {pat['n']} published studies", f"GPIHBP1: {g_cult}% of cultured,", f"{g_tx}% of transplanted EC"]),
 ("4  Readout", "Automated image\nprofiling and attribution", [f"Automated readout in", f"{auto['k']} of {auto['n']} studies ({auto['pct']}%)", f"Classifier AUC {float(c8b['cell_level_5fold_auc']):.2f} by cell,", f"{float(c8['pooled_heldout_auc']):.2f} by held-out sample"]),
]
w, h, y0, gap, x0 = 20.5, 27.5, 14.5, 3.5, 4.5
for i, (t, sub, lines) in enumerate(stages):
    x = x0 + i * (w + gap)
    ax.add_patch(FancyBboxPatch((x, y0), w, h, boxstyle="round,pad=0.2,rounding_size=1.4", fc="white", ec=COL[i], lw=2.2))
    ax.add_patch(FancyBboxPatch((x, y0 + h - 5.6), w, 5.6, boxstyle="round,pad=0.2,rounding_size=1.4", fc=COL[i], ec=COL[i], lw=0))
    ax.text(x + w / 2, y0 + h - 2.8, t, ha="center", va="center", fontsize=14.5, fontweight="bold", color="white")
    ax.text(x + w / 2, y0 + h - 9.6, sub, ha="center", va="center", fontsize=11.2, color=INK, fontweight="bold", linespacing=1.25)
    ax.plot([x + 2, x + w - 2], [y0 + h - 13.4, y0 + h - 13.4], color=LINE, lw=1)
    for k, ln in enumerate(lines):
        ax.text(x + w / 2, y0 + h - 16.3 - k * 2.75, ln, ha="center", va="center", fontsize=10.2, color=INK if k % 2 else MUT)
    if i < 3:
        ax.add_patch(FancyArrowPatch((x + w + 0.5, y0 + h / 2), (x + w + gap - 0.5, y0 + h / 2), arrowstyle="-|>", mutation_scale=20, lw=2, color=MUT))
xa, xb = x0 + w / 2, x0 + 3 * (w + gap) + w / 2
ax.add_patch(FancyArrowPatch((xb, y0 - 0.6), (xa, y0 - 0.6), connectionstyle="bar,fraction=-0.055", arrowstyle="-|>", mutation_scale=20, lw=2, color=MUT))
ax.text(50, 7.4, "Attribution is read as a hypothesis and decides the next experiment", ha="center", va="center", fontsize=11.5, color=INK, style="italic",
        bbox=dict(boxstyle="round,pad=0.35", fc="white", ec="none"))
ax.text(50, 2.6, "First experiment: serum from at least 14 adults per AIP class, one reference stem cell line, donors as the unit of replication", ha="center", va="center", fontsize=11, color=MUT)
ax.text(99, 0.7, "AIP, atherogenic index of plasma; CKLM, cardiovascular-kidney-liver-metabolic; EC, endothelial cells", ha="right", va="bottom", fontsize=7.5, color=MUT)
for ext, kw in (("png", {}), ("pdf", {}), ("tif", {"pil_kwargs": {"compression": "tiff_lzw"}})):
    fig.savefig(f"Graphical_abstract.{ext}", dpi=300 if ext != "tif" else 600, facecolor="white", **kw)
print(pat["k"], pat["n"], auto["k"], auto["n"], auto["pct"], g_cult, g_tx, c8["pooled_heldout_auc"], c8b["cell_level_5fold_auc"])
