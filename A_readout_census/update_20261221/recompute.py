import csv, collections, math
from statistics import median
def wilson(k,n,z=1.959963984540054):
    if n==0: return (float('nan'),)*3
    p=k/n; d=1+z*z/n; c=(p+z*z/(2*n))/d
    h=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/d
    return p*100,(c-h)*100,(c+h)*100
r=list(csv.DictReader(open('upd/A_census_final_extraction_v2_20261221.csv',encoding='utf8')))
inc=[a for a in r if a['include']=='yes']
ft=[a for a in inc if a['fulltext_used']=='yes']
N=len(ft)
print('records screened 168+8=176 | included',len(inc),'| full text',N)
cnt=collections.Counter(a['readout_primary'] for a in ft)
for k in ['Q','M','S','P','NR']:
    print(f"{k}: {cnt[k]:3d}  {wilson(cnt[k],N)[0]:.1f}% ({wilson(cnt[k],N)[1]:.1f} to {wilson(cnt[k],N)[2]:.1f})")
auto=cnt['S']+cnt['P']
print('automated %d/%d  %.1f%% (%.1f to %.1f)'%((auto,N)+wilson(auto,N)))
npp=[a for a in ft if 'preprint' not in a['journal'].lower() and a['journal'].lower()!='biorxiv']
# non-preprint set as in the manuscript: identify preprints by journal field
pre=[a for a in ft if 'biorxiv' in a['journal'].lower() or 'preprint' in (a['journal']+a['note']).lower() and 'preprint' in a['journal'].lower()]
print('journals flagged preprint:',[a['journal'] for a in pre])
Np=len(ft)-len(pre); ap=sum(1 for a in ft if a['readout_primary'] in('S','P') and a not in pre)
print('non-preprint automated %d/%d  %.1f%% (%.1f to %.1f)'%((ap,Np)+wilson(ap,Np)))
b=sum(1 for a in ft if a['blinding_reported']=='yes')
print('blinding %d/%d  %.1f%% (%.1f to %.1f)'%((b,N)+wilson(b,N)))
org=[int(a['n_organoids_per_group']) for a in ft if a['n_organoids_per_group'].isdigit()]
print('organoids stated %d/%d  %.1f%% (%.1f to %.1f) median %g range %g to %g'%((len(org),N)+wilson(len(org),N)+(median(org),min(org),max(org))))
lines=[a for a in ft if a['n_lines'].isdigit()]
one=[a for a in lines if int(a['n_lines'])==1]
print('lines stated',len(lines),'one line',len(one))
diff=[a for a in ft if a['n_differentiations'].isdigit()]
print('differentiations stated',len(diff))
print('models',collections.Counter(a['organoid_model'] for a in ft))
yr=collections.Counter(a['year'] for a in ft); ya=collections.Counter(a['year'] for a in ft if a['readout_primary'] in ('S','P'))
for y in sorted(yr): print(' ',y,ya[y],'/',yr[y])
# logistic trend
import itertools
X=[(int(a['year']),1 if a['readout_primary'] in('S','P') else 0) for a in ft]
def logit(X):
    b0,b1=0.0,0.0; xm=sum(x for x,_ in X)/len(X)
    for _ in range(200):
        g=[0,0]; H=[[0,0],[0,0]]
        for x,y in X:
            xx=x-xm; eta=b0+b1*xx; p=1/(1+math.exp(-eta)); w=p*(1-p)
            g[0]+=y-p; g[1]+=(y-p)*xx
            H[0][0]+=w; H[0][1]+=w*xx; H[1][0]+=w*xx; H[1][1]+=w*xx*xx
        det=H[0][0]*H[1][1]-H[0][1]*H[1][0]
        if det==0: break
        inv=[[H[1][1]/det,-H[0][1]/det],[-H[1][0]/det,H[0][0]/det]]
        d0=inv[0][0]*g[0]+inv[0][1]*g[1]; d1=inv[1][0]*g[0]+inv[1][1]*g[1]
        b0+=d0; b1+=d1
        if abs(d0)+abs(d1)<1e-10: break
    se=math.sqrt(inv[1][1])
    return b1,se
b1,se=logit(X)
print('OR per year %.2f (%.2f to %.2f), p=%.3f'%(math.exp(b1),math.exp(b1-1.96*se),math.exp(b1+1.96*se),
      2*(1-0.5*(1+math.erf(abs(b1/se)/math.sqrt(2))))))
