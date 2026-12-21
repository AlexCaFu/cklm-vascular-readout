# J2 (8 December 2026). Standardized differences in vascular organoid morphometry from the published source data of
# Nat Commun 2023;14:5552 (doi:10.1038/s41467-023-41326-2; PMC10492781; CC BY), file 41467_2023_41326_MOESM10_ESM.xlsx.
# Values in the source data are fields or sections, not organoids: the legends report n = 6 to 7 organoids per group from three preparations,
# with one to two sections per organoid and four areas per image. The organoid of each value is not given, so effects are computed with fields as units.
import openpyxl, warnings, csv, math, statistics as st, sys
warnings.filterwarnings("ignore")
F = sys.argv[1]; wb = openpyxl.load_workbook(F, read_only=True, data_only=True)
def col(sheet, j, start=4):
    v = []
    for r in list(wb[sheet].iter_rows(values_only=True))[start - 1:]:
        c = r[j] if j < len(r) else None
        if isinstance(c, (int, float)): v.append(float(c))
    return v
def g(a, b):
    na, nb = len(a), len(b); ma, mb = st.mean(a), st.mean(b); sa, sb = st.stdev(a), st.stdev(b)
    sp = math.sqrt(((na - 1) * sa ** 2 + (nb - 1) * sb ** 2) / (na + nb - 2)); d = (mb - ma) / sp; J = 1 - 3 / (4 * (na + nb) - 9); gg = J * d
    se = math.sqrt((na + nb) / (na * nb) + gg ** 2 / (2 * (na + nb))); return na, nb, ma, sa, mb, sb, gg, gg - 1.96 * se, gg + 1.96 * se, sa / ma
pairs = [  # sheet, control column, exposed column, endpoint, contrast, legend n
 ("Figure 4", 0, 1, "Pericyte coverage (%)", "PFK15 vs control", "6 BVOs per group, 3 preparations"),
 ("Figure 4", 5, 6, "Vessel density (%)", "PFK15 vs control", "6 BVOs per group, 3 preparations"),
 ("Figure 4", 10, 11, "Vessel length (%)", "PFK15 vs control", "6 BVOs per group, 3 preparations"),
 ("Figure 5", 0, 2, "Pericyte coverage (%)", "AZ67 1 uM vs control", "7 BVOs per group, 3 preparations"),
 ("Figure 5", 5, 7, "Vessel density (%)", "AZ67 1 uM vs control", "7 BVOs per group, 3 preparations"),
 ("Figure 5", 10, 12, "Vessel length (%)", "AZ67 1 uM vs control", "7 BVOs per group, 3 preparations"),
 ("Figure 5", 0, 1, "Pericyte coverage (%)", "AZ67 0.5 uM vs control", "7 BVOs per group, 3 preparations"),
 ("Figure 5", 5, 6, "Vessel density (%)", "AZ67 0.5 uM vs control", "7 BVOs per group, 3 preparations"),
 ("Figure 5", 10, 11, "Vessel length (%)", "AZ67 0.5 uM vs control", "7 BVOs per group, 3 preparations"),
 ("Supplementary Fig. 5", 0, 1, "Pericyte coverage (%)", "Hypoxia 24 h vs normoxia", "see legend"),
 ("Supplementary Fig. 5", 5, 6, "Vessel density (%)", "Hypoxia 24 h vs normoxia", "see legend"),
 ("Supplementary Fig. 5", 10, 11, "Vessel length (%)", "Hypoxia 24 h vs normoxia", "see legend"),
 ("Supplementary Fig. 7", 21, 22, "Collagen IV (basement membrane) thickness (um)", "PFK15 vs control", "see legend"),
]
w = csv.writer(open(sys.argv[2], "w", newline="")); w.writerow(["source_sheet", "endpoint", "contrast", "legend_unit", "n_ctrl_values", "n_exp_values", "mean_ctrl", "sd_ctrl", "mean_exp", "sd_exp", "hedges_g", "g_lo", "g_hi", "cv_ctrl"])
for s, a, b, e, c, u in pairs:
    r = g(col(s, a), col(s, b)); w.writerow([s, e, c, u] + [r[0], r[1]] + [round(x, 4) for x in r[2:]])
    print("%-22s %-28s %-26s n=%3d/%3d  g=%6.2f (%5.2f to %5.2f)  CV ctrl %.2f" % (s, e[:28], c, r[0], r[1], r[6], r[7], r[8], r[9]))
