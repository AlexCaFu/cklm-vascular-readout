"""Figure 1A: clinic-to-dish loop schematic. Vector drawing, no generative imagery.
Version 1, 17 November 2026."""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

plt.rcParams.update({"font.family": "Liberation Sans", "font.size": 7.5})
INK, MUTED, SURF = "#0b0b0b", "#52514e", "#fcfcfb"
C1, C2, C3 = "#2a78d6", "#eb6834", "#1baf7a"

def box(ax, x, y, w, h, title, lines, edge):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.012,rounding_size=0.02",
                                fc="white", ec=edge, lw=1.4))
    ax.text(x + 0.015, y + h - 0.045, title, weight="bold", color=INK, va="top", fontsize=8)
    ax.text(x + 0.015, y + h - 0.12, "\n".join(lines), color=INK, va="top", fontsize=7.2, linespacing=1.45)

def arrow(ax, p, q, rad=0.0):
    ax.add_patch(FancyArrowPatch(p, q, arrowstyle="-|>", mutation_scale=10, lw=1.3, color=MUTED,
                                 connectionstyle=f"arc3,rad={rad}"))

def tag(ax, x, y, s):
    ax.text(x, y, s, fontsize=6.2, color=INK, ha="center", va="center",
            bbox=dict(boxstyle="round,pad=0.25", fc="#f1f0ec", ec=MUTED, lw=0.6))

def draw(ax):
    ax.set_xlim(0, 1); ax.set_ylim(0, 1); ax.axis("off")
    w, h = 0.44, 0.36
    box(ax, 0.03, 0.58, w, h, "1  Exposure, from routine records",
        ["AIP = log10(TG/HDL-C) trajectory as lipid axis",
         "eGFR and albuminuria (kidney axis)",
         "CAP and liver stiffness (liver axis)",
         "Unsupervised classes, stability under resampling"], C1)
    box(ax, 0.53, 0.58, w, h, "2  Carrier, in plasma and urine",
        ["Extracellular vesicles from liver, adipose,",
         "kidney and endothelium",
         "microRNA and circRNA cargo, MISEV reporting",
         "Reference microRNAs chosen in the population"], C1)
    box(ax, 0.53, 0.06, w, h, "3  Human in vitro, automated readout",
        ["Serum and vesicle fractions per class on",
         "endothelial monolayers (flow) and vessel organoids",
         "Image-based profiling of every organoid",
         "Anchors: NO, ROS, basement membrane, pericytes",
         "Washout arm: epigenetic persistence"], C2)
    box(ax, 0.03, 0.06, w, h, "4  Attribution, read as hypothesis",
        ["Features that separate classes point to a",
         "structure (membrane, pericyte, junction)",
         "and to cargo species",
         "Next cycle: targeted stain, cargo depletion"], C3)
    arrow(ax, (0.475, 0.76), (0.525, 0.76))
    arrow(ax, (0.75, 0.575), (0.75, 0.425))
    arrow(ax, (0.525, 0.24), (0.475, 0.24))
    arrow(ax, (0.25, 0.425), (0.25, 0.575))
    ax.text(0.5, 0.5, "next\nexperiment", ha="center", va="center", fontsize=7, color=MUTED, style="italic")
    tag(ax, 0.50, 0.985, "Node: triglyceride-rich lipoprotein lowering (APOC3, ANGPTL3)")
    tag(ax, 0.75, 0.015, "Node: redox and nitric oxide pathway")
    tag(ax, 0.25, 0.015, "Node: delivery of oligonucleotide or vesicle mimetic")

if __name__ == "__main__":
    fig, ax = plt.subplots(figsize=(7.0, 4.6), dpi=150)
    draw(ax); fig.savefig("/path/to/working-tree/fig/fig1A_preview.png", dpi=150, bbox_inches="tight", facecolor="white")
