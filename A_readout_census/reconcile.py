"""Merge pass 1 and pass 2, compute agreement (Cohen's kappa) and list disagreements for adjudication."""
import csv, json, glob, collections, math
def load(p):
    rows={}
    for f in sorted(glob.glob(f'/path/to/working-tree/A/{p}_chunk*.csv')):
        for r in csv.DictReader(open(f)): rows[r['pmid'].strip()]=r
    return rows
p1,p2=load('pass1'),load('pass2')
recs={r['pmid']:r for r in json.load(open('/path/to/working-tree/A/records.json'))}
def norm_inc(v): return v.strip().lower() in ('yes','y','true','1','include','included')
def kappa(a,b):
    cats=sorted(set(a)|set(b)); n=len(a)
    po=sum(x==y for x,y in zip(a,b))/n
    ca,cb=collections.Counter(a),collections.Counter(b)
    pe=sum(ca[c]*cb[c] for c in cats)/n/n
    return po,(po-pe)/(1-pe) if pe<1 else float('nan')
ids=sorted(set(recs))
missing=[i for i in ids if i not in p1 or i not in p2]
both=[i for i in ids if i in p1 and i in p2]
inc1=[norm_inc(p1[i]['include']) for i in both]; inc2=[norm_inc(p2[i]['include']) for i in both]
po,k=kappa(inc1,inc2)
print('records',len(ids),'missing',missing)
print('inclusion agreement %.3f kappa %.3f'%(po,k))
bi=[i for i in both if norm_inc(p1[i]['include']) and norm_inc(p2[i]['include'])]
r1=[p1[i]['readout_primary'].strip().upper() for i in bi]; r2=[p2[i]['readout_primary'].strip().upper() for i in bi]
po2,k2=kappa(r1,r2); print('both-included',len(bi),'readout agreement %.3f kappa %.3f'%(po2,k2))
dis=[]
for i in both:
    a,b=p1[i],p2[i]
    fields=['include','readout_primary','exposure_type','patient_derived_lines','patient_fluid_or_EV','n_lines','blinding_reported']
    d={f:(a[f],b[f]) for f in fields if a[f].strip().lower()!=b[f].strip().lower()}
    if d: dis.append(dict(pmid=i,title=recs[i]['title'][:120],fulltext=bool(recs[i]['fulltext_path']),**{f+'_p1':v[0] for f,v in d.items()},**{f+'_p2':v[1] for f,v in d.items()}))
json.dump(dis,open('/path/to/working-tree/A/disagreements.json','w'),indent=1)
c=collections.Counter(k for d in dis for k in d if k.endswith('_p1'))
print('records with any disagreement',len(dis),dict(c))
