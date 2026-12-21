"""Figure 1 v2 (20 November 2026): panel A is the author-supplied image PHOTO-2026-11-19-19-47-37.jpg, panels B and C from result files.
Figure 1, generated from result files only. Version 1, 17 November 2026.
A: loop schematic. B: readout of the main vascular phenotype (census, full-text studies).
C: design and reporting features (census), proportions with Wilson 95% CI."""
import csv, sys, matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
sys.path.insert(0, "/path/to/working-tree/fig")
from PIL import Image as _I
plt.rcParams.update({"font.family": "Liberation Sans", "font.size": 7.5, "axes.spines.top": False, "axes.spines.right": False})
INK, MUTED, GRID, BLUE = "#0b0b0b", "#52514e", "#d9d8d4", "#2a78d6"
S = {r["quantity"]: r for r in csv.DictReader(open(sys.argv[1]))}
fig = plt.figure(figsize=(7.2, 7.0))
axA = fig.add_axes([0.0, 0.47, 1.0, 0.53]); axA.imshow(_I.open(sys.argv[3]), interpolation="lanczos"); axA.axis("off")
# B
axB = fig.add_axes([0.20, 0.07, 0.28, 0.36])
cats = [("Q", "Images only,\nno quantification"), ("M", "Manual or semi-manual\nmorphometry"),
        ("S", "Automated segmentation,\nfew features"), ("P", "High-content profiling\nor machine learning"),
        ("NR", "Method not described")]
vals = []; labs = []
for c, l in cats:
    r = [v for k, v in S.items() if k.startswith(f"Readout {c} (") and k.endswith("full-text studies")][0]
    vals.append((int(r["k"]), int(r["n"]), float(r["pct"]))); labs.append(l)
y = list(range(len(cats)))[::-1]
axB.barh(y, [v[2] for v in vals], color=BLUE, height=0.62)
for yi, v in zip(y, vals):
    axB.text(v[2] + 1, yi, f"{v[0]} ({v[2]:.1f}%)", va="center", fontsize=7, color=INK)
axB.set_yticks(y); axB.set_yticklabels(labs, fontsize=6.8)
axB.set_xlim(0, 50); axB.set_xlabel(f"Studies with full text (%), n = {vals[0][1]}", fontsize=7)
axB.xaxis.grid(True, color=GRID, lw=0.6); axB.set_axisbelow(True); axB.tick_params(axis="y", length=0)
fig.text(0.03, 0.445, "B", weight="bold", fontsize=11)
# C
axC = fig.add_axes([0.71, 0.07, 0.21, 0.36])
items = [("Automated (S or P), full-text studies", "Automated readout"),
         ("Organoids per group stated, full-text studies", "Organoids per group stated"),
         ("Blinding reported, full-text studies", "Blinding reported"),
         ("One PSC line only, among full-text studies stating lines", "One donor's lines only"),
         ("Patient-derived iPSC lines, all included", "Patient-derived lines"),
         ("Patient serum, plasma or EVs applied, all included", "Patient serum, plasma\nor vesicles applied")]
y = list(range(len(items)))[::-1]
for yi, (k, l) in zip(y, items):
    r = S[k]; p, lo, hi = float(r["pct"]), float(r["lo"]), float(r["hi"])
    axC.plot([lo, hi], [yi, yi], color=MUTED, lw=1.4, solid_capstyle="round")
    axC.plot([p], [yi], "o", ms=5, color=BLUE, mec="white", mew=1.2)
    axC.text(103, yi, f"{r['k']}/{r['n']}", va="center", fontsize=6.6, color=MUTED, clip_on=False)
axC.set_yticks(y); axC.set_yticklabels([l for _, l in items], fontsize=6.8)
axC.set_xlim(0, 100); axC.set_xlabel("Percent of studies (95% CI)", fontsize=7)
axC.xaxis.grid(True, color=GRID, lw=0.6); axC.set_axisbelow(True); axC.tick_params(axis="y", length=0)
fig.text(0.53, 0.445, "C", weight="bold", fontsize=11)
out = sys.argv[2]
fig.savefig(out + ".png", dpi=300, facecolor="white")
fig.savefig(out + ".pdf", facecolor="white")
fig.savefig(out + ".tif", dpi=600, facecolor="white", pil_kwargs={"compression": "tiff_lzw"})
from PIL import Image; Image.MAX_IMAGE_PIXELS = None
im = Image.open(out + ".tif").convert("RGB"); im.save(out + ".tif", compression="tiff_lzw", dpi=(600, 600))
print("saved")
