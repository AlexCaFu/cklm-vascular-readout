"""Figure 2, generated from result tables only (B/out, B/out_L, C4, D, E). 20 November 2026."""
import csv, matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
R="/path/to/working-tree/"
plt.rcParams.update({"font.family":"Liberation Sans","font.size":8.5,"axes.spines.top":False,"axes.spines.right":False,"axes.linewidth":0.6})
INK,MUTED,GRID,BLUE,ORANGE="#0b0b0b","#52514e","#d9d8d4","#2a78d6","#c8571b"
def rd(p): return list(csv.DictReader(open(R+p)))
fig=plt.figure(figsize=(7.09,8.6))
def lab(ax,s): ax.text(-0.02,1.06,s,transform=ax.transAxes,weight="bold",fontsize=11,ha="right",va="bottom")
def grid(ax,axis="y"):
    (ax.yaxis if axis=="y" else ax.xaxis).grid(True,color=GRID,lw=0.75); ax.set_axisbelow(True)
# A
ax=fig.add_axes([0.09,0.72,0.36,0.23])
for (p,c,name,dx,n) in [("B/out/B_AIP_by_group.csv",BLUE,"2017 to March 2020",-0.07,"3,318"),("B/out_L/B_AIP_by_group.csv",ORANGE,"August 2021 to August 2023",0.07,"2,460")]:
    g=[r for r in rd(p) if r["table"]=="AIP_by_CKM_stage_without_lipid_criteria"]
    x=[i+dx for i in range(len(g))]; m=[float(r["mean"]) for r in g]
    ax.errorbar(x,m,yerr=[[float(r["mean"])-float(r["mean_lo"]) for r in g],[float(r["mean_hi"])-float(r["mean"]) for r in g]],fmt="o-",ms=4,lw=1,color=c,capsize=2,label=f"{name} (n = {n})",mec="white",mew=0.6)
ax.set_xticks(range(4)); ax.set_xticklabels(["0","1","2","3 to 4"]); ax.set_xlabel("CKM stage defined without lipid criteria"); ax.set_ylabel("AIP, survey-weighted mean (95% CI)")
ax.legend(frameon=False,fontsize=8,loc="upper left"); grid(ax); lab(ax,"A")
# B
ax=fig.add_axes([0.66,0.72,0.31,0.23])
## version 3 (21 November 2026): per-cycle estimates from B3, pooled estimates from the combined two-cycle design (B4)
_b3={r["model"]:r for r in rd("B3/B3_pooled_corrected_models.csv")}; _b4={r["estimate"]:r for r in rd("B4/B4_combined_design_estimates.csv")}
_map=[("AIP, MASLD vs no SLD, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria","MASLD vs no SLD, adjusted age, sex, cardiometabolic axis"),
      ("AIP, steatosis by CAP alone (302 dB/m or more) vs none, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria","Steatosis by CAP alone vs none"),
      ("AIP, cardiometabolic axis (no lipid or kidney criteria), mutually adjusted","Cardiometabolic axis, mutually adjusted (three axes)"),
      ("AIP, CKD vs not, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria","CKD vs none, adjusted age, sex, cardiometabolic axis"),
      ("AIP, CKD vs not, mutually adjusted for MASLD (Other SLD excluded)","CKD vs none, mutually adjusted (three axes)")]
raw=[[a]+[_b3[a][c] for c in ("beta_2017_2020","lo_2017_2020","hi_2017_2020","beta_2021_2023","lo_2021_2023","hi_2021_2023")]+[_b4[b][c] for c in ("beta","lo","hi")] for a,b in _map]
names=["MASLD\nvs no SLD","Steatosis by\nCAP alone","Cardiometabolic\naxis","CKD","CKD, adjusted\nfor MASLD"]
ax.axvspan(-0.07,0.07,color="#efeeea",zorder=0); ax.axvline(0,color=MUTED,lw=0.75)
for i,r in enumerate(raw):
    y=len(raw)-1-i; v=[float(z) for z in r[1:10]]
    for (b,lo,hi),c,dy,mk,ms in [(v[0:3],BLUE,0.24,"o",3.5),(v[3:6],ORANGE,0.0,"o",3.5),(v[6:9],INK,-0.24,"D",3.8)]:
        ax.plot([lo,hi],[y+dy,y+dy],color=c,lw=1.1); ax.plot([b],[y+dy],mk,ms=ms,color=c,mec="white",mew=0.5)
ax.set_yticks(range(len(raw))); ax.set_yticklabels(names[::-1],fontsize=8); ax.tick_params(axis="y",length=0)
ax.set_xlabel("Difference in AIP (95% CI)"); ax.set_xlim(-0.09,0.32)
ax.plot([],[],"o",color=BLUE,ms=3.5,label="2017 to 2020"); ax.plot([],[],"o",color=ORANGE,ms=3.5,label="2021 to 2023"); ax.plot([],[],"D",color=INK,ms=3.5,label="Combined")
ax.legend(frameon=False,fontsize=8,loc="lower right",handletextpad=0.2); ax.text(0.0,4.62,"below threshold\n(±0.07)",fontsize=8,color=MUTED,ha="center",va="bottom"); lab(ax,"B")
# C
ax=fig.add_axes([0.09,0.40,0.36,0.22])
e=rd("E/E1_census_automated_by_year.csv"); t=rd("E/E1_census_trend_tests.csv")[1]
x=[int(r["year"]) for r in e]; n=[int(r["fulltext_n"]) for r in e]; k=[int(r["automated_k"]) for r in e]
ax.bar(x,n,color="#c9c8c3",width=0.7,label="Other or no quantification"); ax.bar(x,k,color=BLUE,width=0.7,label="Automated image analysis")
for xi,ki,ni in zip(x,k,n): ax.text(xi,ni+0.4,f"{ki}/{ni}",ha="center",fontsize=8,color=INK)
ax.set_xticks(x); ax.set_xlabel("Publication year (2026 to 17 November)"); ax.set_ylabel("Studies with full text"); ax.set_ylim(0,23)
ax.legend(frameon=False,fontsize=8,loc="upper left")
ax.text(0.03,0.62,f"Odds ratio per year {float(t['value'])+1e-9:.2f}\n(95% CI {float(t['lo'])+1e-9:.2f} to {float(t['hi'])+1e-9:.2f})",transform=ax.transAxes,fontsize=8,color=MUTED); grid(ax); lab(ax,"C")
# D
ax=fig.add_axes([0.58,0.40,0.39,0.22])
g=[r for r in rd("E/E3_gpihbp1_by_sample.csv") if int(r["n_endothelial_cells"])>=100]
cols={"Control":BLUE,"Inflammatory":MUTED,"Diabetic":ORANGE,"Transplanted":INK}
for i,r in enumerate(g):
    p,lo,hi=float(r["pct"]),float(r["wilson_lo"]),float(r["wilson_hi"])
    ax.plot([i,i],[lo,hi],color=cols[r["condition"]],lw=1.2); ax.plot([i],[p],"o",ms=4.2,color=cols[r["condition"]],mec="white",mew=0.6)
    ax.text(i,hi+2.5,f"{int(r['n_endothelial_cells']):,}",ha="center",fontsize=8,color=MUTED,rotation=90,va="bottom")
ax.axvline(7.5,color=GRID,lw=0.8); ax.set_xticks([0.5,3,6,9]); ax.set_xticklabels(["Control","Inflammatory","Diabetic","After\ntransplantation"],fontsize=8)
ax.text(3.5,88,"Cultured organoids",ha="center",fontsize=8,color=MUTED); ax.set_ylim(-3,95); ax.set_ylabel("Endothelial cells with GPIHBP1\ndetected, % (95% CI)")
tt=rd("E/E3_gpihbp1_sample_level_test.csv")[0]; ax.text(9,30,f"samples as units:\nexact p = {float(tt['exact_two_sided_p']):.3f}",ha="center",fontsize=8,color=MUTED); grid(ax); lab(ax,"D")
# E
ax=fig.add_axes([0.09,0.07,0.36,0.23])
pn=sorted(rd("C4/C8_permutation_null.csv"),key=lambda r: float(r["pooled_heldout_auc"]))
for i,r in enumerate(pn):
    tr=r["is_true_labeling"]=="True"; ax.bar(i,float(r["pooled_heldout_auc"]),color=ORANGE if tr else "#c9c8c3",width=0.7)
cv=float(rd("C4/C8b_cell_level_cv.csv")[0]["cell_level_5fold_auc"]); ho=float(rd("C4/C8_summary.csv")[0]["pooled_heldout_auc"])
ax.axhline(cv,color=BLUE,lw=1.1,ls="--"); ax.text(0,cv-0.035,f"cells held out: {cv:.2f}",fontsize=8,color=BLUE,va="top")
ax.axhline(0.5,color=MUTED,lw=0.75); ti=[i for i,r in enumerate(pn) if r["is_true_labeling"]=="True"][0]
ax.text(ti,ho+0.015,f"true labels\n{ho:.2f}",ha="center",fontsize=8,color=ORANGE,va="bottom")
ax.set_xticks([]); ax.set_xlabel("Ten possible labelings of five samples, ranked"); ax.set_ylabel("AUC, whole samples held out"); ax.set_ylim(0,1.08); grid(ax); lab(ax,"E")
# F
ax=fig.add_axes([0.58,0.07,0.39,0.23])
P=rd("D/D_power_exact_batch_sensitivity.csv")
for sd,c in [("0.1",BLUE),("0.3",INK),("0.5",ORANGE)]:
    for sb,ls in [("0.1","-"),("0.3","--")]:
        s=sorted([(int(r["k"]),float(r["power_exact"])) for r in P if r["s_don"]==sd and r["s_bat"]==sb and r["b"]=="2" and r["m"]=="5"])
        ax.plot([a for a,_ in s],[b for _,b in s],ls,color=c,lw=1.1)
ax.axhline(0.8,color=MUTED,lw=0.75); ax.set_xlabel("Serum donors per class"); ax.set_ylabel("Power (d = 0.8, two-sided alpha 0.05)"); ax.set_ylim(0,1.02)
for c,l in [(BLUE,"10% of variance between donors"),(INK,"30%"),(ORANGE,"50%")]: ax.plot([],[],color=c,lw=1.1,label=l)
ax.plot([],[],"-",color=MUTED,lw=1,label="batch share 10%"); ax.plot([],[],"--",color=MUTED,lw=1,label="batch share 30%")
ax.legend(frameon=False,fontsize=8,loc="lower right"); grid(ax); lab(ax,"F")
for ext,kw in [("png",{"dpi":300}),("pdf",{}),("tif",{"dpi":600,"pil_kwargs":{"compression":"tiff_lzw"}})]:
    fig.savefig(R+"fig/Figure2."+ext,facecolor="white",**kw)
from PIL import Image; Image.MAX_IMAGE_PIXELS=None
im=Image.open(R+"fig/Figure2.tif").convert("RGB"); im.save(R+"fig/Figure2.tif",compression="tiff_lzw",dpi=(600,600)); print("ok",im.size)
