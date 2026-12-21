"""PRISMA-ScR flow figure generated from results/prisma_counts.csv."""
import csv, sys, matplotlib
matplotlib.use("Agg"); import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
plt.rcParams.update({"font.family": "Liberation Sans", "font.size": 8})
c = {r["step"]: r["n"] for r in csv.DictReader(open(sys.argv[1]))}
g = lambda k: next(v for s, v in c.items() if s.startswith(k))
fig, ax = plt.subplots(figsize=(6.5, 5.2)); ax.axis("off"); ax.set_xlim(0, 1); ax.set_ylim(0, 1)
def box(x, y, w, h, t):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.01", fc="white", ec="#52514e", lw=1)); ax.text(x + w / 2, y + h / 2, t, ha="center", va="center", fontsize=7.5)
def arr(x1, y1, x2, y2): ax.annotate("", (x2, y2), (x1, y1), arrowprops=dict(arrowstyle="-|>", color="#52514e", lw=1))
box(0.05, 0.83, 0.42, 0.12, f"Records identified in PubMed\n2018 to 17 November 2026\nn = {g('Records identified')}")
box(0.05, 0.62, 0.42, 0.12, f"Records screened (two independent passes)\nn = {g('Records screened')}")
box(0.55, 0.56, 0.42, 0.24, "Excluded\nReview, protocol or nonprimary: " + g("Excluded: review") + "\nNot human PSC vascular organoids: " + g("Excluded: not human") + "\nOrganoids only as cell source: " + g("Excluded: organoids only") + "\nOther: " + g("Excluded: other") + "\nDuplicate report of an included study: " + g("Excluded: duplicate"))
box(0.05, 0.40, 0.42, 0.12, f"Studies included\nn = {g('Studies included')} (preprints: {g('Preprints')})")
box(0.05, 0.16, 0.42, 0.14, f"Full text available,\nreadout assessed\nn = {g('Included with full text')}")
box(0.55, 0.16, 0.42, 0.14, f"Abstract only,\nreadout not assessable\nn = {g('Included, abstract only')}")
box(0.55, 0.83, 0.42, 0.12, "Sensitivity searches\n(Consensus, Scholar Gateway): potentially\neligible studies outside the PubMed set, n = " + g("Sensitivity"))
arr(0.26, 0.83, 0.26, 0.74); arr(0.47, 0.68, 0.55, 0.68); arr(0.26, 0.62, 0.26, 0.52); arr(0.26, 0.40, 0.26, 0.30); arr(0.40, 0.40, 0.70, 0.30)
fig.savefig(sys.argv[2] + ".png", dpi=300, bbox_inches="tight", facecolor="white"); fig.savefig(sys.argv[2] + ".pdf", bbox_inches="tight")
print("ok")
