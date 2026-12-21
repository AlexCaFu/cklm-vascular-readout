"""E. Additional statistics computed from the deposited result tables only (no new raw data).
Python implementation, 20 November 2026. Inputs: A/A_census_final_extraction.csv, B/out, B/out_L,
C3/C6_nikolova_diabetes_panel_by_sample.csv, C4/C7_tBVO_panel.csv. Outputs: CSV files in E/.
E1 census time trend (exact permutation Cochran-Armitage; logistic slope)
E2 inverse-variance pooling of the two independent NHANES cycles, heterogeneity, and comparison
   of the pooled chronic kidney disease contrast with the 0.07 threshold of Supplementary Methods S5
E3 sample-level comparison of GPIHBP1 detection, cultured versus transplanted organoid endothelium
"""
import csv, math, itertools, random, sys
import numpy as np
from scipy import stats
import statsmodels.api as sm
R="/path/to/working-tree/"
def wilson(k,n,z=1.959964):
    p=k/n; d=1+z*z/n; c=(p+z*z/(2*n))/d; h=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/d
    return c-h,c+h
# ---------- E1
rows=[r for r in csv.DictReader(open(R+"A/A_census_final_extraction.csv")) if r["include"]=="yes"]
ft=[r for r in rows if r["fulltext_used"]=="yes"]
print("included",len(rows),"full text",len(ft))
yrs=sorted({int(r["year"]) for r in ft})
out=[]
for y in yrs:
    s=[r for r in ft if int(r["year"])==y]; k=sum(r["readout_primary"] in("S","P") for r in s)
    lo,hi=wilson(k,len(s)); out.append((y,k,len(s),100*k/len(s),100*lo,100*hi))
with open("E1_census_automated_by_year.csv","w",newline="") as f:
    w=csv.writer(f); w.writerow(["year","automated_k","fulltext_n","pct","wilson_lo","wilson_hi"]); w.writerows([(a,b,c,round(d,1),round(e,1),round(g,1)) for a,b,c,d,e,g in out])
x=np.array([int(r["year"]) for r in ft]); yb=np.array([int(r["readout_primary"] in("S","P")) for r in ft])
obs=float((x*yb).sum()); rng=np.random.default_rng(20261120); B=200000
perm=np.array([ (x*rng.permutation(yb)).sum() for _ in range(B)])
p_two=min(1.0,2*min((np.sum(perm<=obs)+1)/(B+1),(np.sum(perm>=obs)+1)/(B+1)))  # two-sided as twice the smaller tail: the statistic is an integer, so a rule based on distance from an estimated mean is unstable
m=sm.Logit(yb,sm.add_constant(x-x.min())).fit(disp=0)
b=m.params[1]; ci=m.conf_int()[1]
# same for all 94: patient material and synthetic exposure by year
with open("E1_census_trend_tests.csv","w",newline="") as f:
    w=csv.writer(f); w.writerow(["outcome","n_studies","events","test","statistic","value","lo","hi","p"])
    w.writerow(["automated readout (S or P), full-text studies",len(ft),int(yb.sum()),"Cochran-Armitage trend, permutation (200,000 draws, seed 20261120), two-sided as twice the smaller tail","","","","",round(float(p_two),4)])
    w.writerow(["automated readout (S or P), full-text studies",len(ft),int(yb.sum()),"logistic regression, odds ratio per publication year","OR",round(math.exp(b),3),round(math.exp(ci[0]),3),round(math.exp(ci[1]),3),round(float(m.pvalues[1]),4)])
print(open("E1_census_automated_by_year.csv").read()); print(open("E1_census_trend_tests.csv").read())
# ---------- E2
def load(p):
    return {r["model"]:r for r in csv.DictReader(open(p))}
a=load(R+"B/out/B_trend_models.csv"); l=load(R+"B/out_L/B_trend_models.csv")
sa=load(R+"B/out/B_masld_lipidfree_sensitivity.csv"); sl=load(R+"B/out_L/B_masld_lipidfree_sensitivity.csv")
a.update(sa); l.update(sl)
keys=[("AIP per stage step, staging without lipid criteria","Per lipid-free CKM stage"),
      ("AIP per additional CKLM axis, lipid-free cardiometabolic axis","Per additional lipid-free CKLM axis"),
      ("AIP, MASLD vs not, adjusted lipid-free stage>=2","MASLD vs no MASLD"),
      ("AIP, steatosis (CAP >= 302) vs none, adjusted lipid-free stage>=2","Steatosis by CAP alone vs none"),
      ("AIP, CKD vs not, adjusted lipid-free stage>=2","CKD (KDIGO moderate or higher) vs none")]
with open("E2_nhanes_pooled_two_cycles.csv","w",newline="") as f:
    w=csv.writer(f); w.writerow(["contrast","beta_2017_2020","lo","hi","beta_2021_2023","lo","hi","pooled_beta","pooled_lo","pooled_hi","cochran_Q","Q_p","I2_pct","pooled_hi_below_0.07","pooled_lo_above_0.07"])
    for k,lab in keys:
        e=[]; 
        for d in (a,l):
            r=d[k]; b_=float(r["beta"]); lo=float(r["lo"]); hi=float(r["hi"]); e.append((b_,lo,hi,(hi-lo)/(2*1.959964)))
        wts=[1/x[3]**2 for x in e]; pb=sum(wi*x[0] for wi,x in zip(wts,e))/sum(wts); se=math.sqrt(1/sum(wts))
        Q=sum(wi*(x[0]-pb)**2 for wi,x in zip(wts,e)); qp=1-stats.chi2.cdf(Q,1); I2=max(0,(Q-1)/Q)*100 if Q>0 else 0
        w.writerow([lab]+[round(v,3) for x in e for v in x[:3]]+[round(pb,3),round(pb-1.959964*se,3),round(pb+1.959964*se,3),round(Q,3),round(qp,3),round(I2,1),pb+1.959964*se<0.07,pb-1.959964*se>0.07])
print(open("E2_nhanes_pooled_two_cycles.csv").read())
# ---------- E3
cul=[r for r in csv.DictReader(open(R+"C3/C6_nikolova_diabetes_panel_by_sample.csv")) if r["gene"]=="GPIHBP1" and r["cell_type"]=="Endothelial"]
tb=[r for r in csv.DictReader(open(R+"C4/C7_tBVO_panel.csv")) if r["gene"]=="GPIHBP1" and r["cell_type"]=="endothelial" and r["line"].startswith("sample:")]
recs=[]
for r in cul:
    n=int(r["n_cells"]); k=round(float(r["pct_detected"])*n/100); lo,hi=wilson(k,n); recs.append(("cultured",r["condition"],r["sample"],n,k,100*k/n,100*lo,100*hi))
for r in tb:
    n=int(r["n_cells"]); k=round(float(r["pct_detected"])*n/100); lo,hi=wilson(k,n); recs.append(("transplanted","Transplanted",r["line"][7:],n,k,100*k/n,100*lo,100*hi))
with open("E3_gpihbp1_by_sample.csv","w",newline="") as f:
    w=csv.writer(f); w.writerow(["setting","condition","sample","n_endothelial_cells","k_detected_reconstructed_from_pct","pct","wilson_lo","wilson_hi"])
    for r in recs: w.writerow(list(r[:5])+[round(v,2) for v in r[5:]])
c=[r[5] for r in recs if r[0]=="cultured" and r[3]>=100]; t=[r[5] for r in recs if r[0]=="transplanted" and r[3]>=100]
u=stats.mannwhitneyu(t,c,alternative="two-sided",method="exact")
with open("E3_gpihbp1_sample_level_test.csv","w",newline="") as f:
    w=csv.writer(f); w.writerow(["comparison","n_cultured_samples","n_transplanted_samples","min_cells_per_sample","cultured_range_pct","transplanted_range_pct","test","U","exact_two_sided_p"])
    w.writerow(["GPIHBP1 detection, transplanted vs cultured organoid endothelium, samples as units",len(c),len(t),100,f"{min(c):.1f} to {max(c):.1f}",f"{min(t):.1f} to {max(t):.1f}","Wilcoxon rank-sum, exact",u.statistic,round(u.pvalue,4)])
print(open("E3_gpihbp1_by_sample.csv").read()); print(open("E3_gpihbp1_sample_level_test.csv").read())
