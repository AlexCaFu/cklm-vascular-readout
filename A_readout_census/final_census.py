# NOTE of 21 November 2026: this script produces coding v1.0 only and overwrites A_census_final_extraction.csv.
# Do not rerun it over the deposited v1.1 file. Coding v1.1 is v1.0 plus check/changes_v1.0_to_v1.1.csv;
# A_apply_v1.1_and_sensitivity.R rebuilds and verifies it. The peer-reviewed sensitivity file this script wrote
# (v1.0 coding) was removed; see A_census_sensitivity_v1.1.csv.
"""Merge passes with adjudication and compute census statistics (Analysis A).
Agreed fields take the common value; disputed fields take the adjudicated value."""
import csv, json, glob, collections, math, re, statistics as st
def load(p):
    rows={}
    for f in sorted(glob.glob(f'/path/to/working-tree/A/{p}_chunk*.csv')):
        for r in csv.DictReader(open(f)): rows[r['pmid'].strip()]=r
    return rows
p1,p2=load('pass1'),load('pass2')
adj={}
for f in glob.glob('/path/to/working-tree/A/adjudicated_*.csv'):
    for r in csv.DictReader(open(f)): adj[(r['pmid'].strip(),r['field'].strip())]=r['value'].strip()
recs={r['pmid']:r for r in json.load(open('/path/to/working-tree/A/records.json'))}
F=list(p1[next(iter(p1))].keys())
yes=lambda v: str(v).strip().lower() in ('yes','y','true','1')
final={}; unresolved=[]
for i in recs:
    row={}
    for f in F:
        a,b=p1[i][f].strip(),p2[i][f].strip()
        if a.lower()==b.lower(): row[f]=a
        elif (i,f) in adj: row[f]=adj[(i,f)]
        elif f in ('include','readout_primary','exposure_type','patient_derived_lines','patient_fluid_or_EV','n_lines','blinding_reported'):
            row[f]=a; unresolved.append((i,f))
        else: row[f]=a  # non-key fields: pass 1 kept, pass 2 retained in the audit file
    row['title']=recs[i]['title']; row['year']=recs[i]['year']; row['journal']=recs[i]['journal']; row['doi']=recs[i]['doi']
    row['fulltext_available']='yes' if recs[i]['fulltext_path'] else 'no'
    if not yes(row['include']) and not row['exclusion_reason'].strip() and any(k[0]==i and k[1]=='include' for k in adj):
        row['exclusion_reason']='R2 (adjudicated: human PSC origin not stated)'
    final[i]=row
inc=[r for r in final.values() if yes(r['include'])]
def wilson(k,n,z=1.959964):
    if n==0: return (float('nan'),)*3
    p=k/n; d=1+z*z/n; c=(p+z*z/(2*n))/d; h=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/d
    return p,c-h,c+h
def num(v):
    m=re.match(r'^\s*(\d+)\s*$',str(v)); return int(m.group(1)) if m else None
out=[]
def add(q,k,n,note=''):
    p,lo,hi=wilson(k,n); out.append(dict(quantity=q,k=k,n=n,pct=round(100*p,1),lo=round(100*lo,1),hi=round(100*hi,1),note=note))
N=len(final); excl=collections.Counter(r['exclusion_reason'].strip()[:2] for r in final.values() if not yes(r['include']))
ft=[r for r in inc if r['fulltext_available']=='yes']
rc_all=collections.Counter(r['readout_primary'].strip().upper() for r in inc)
rc_ft=collections.Counter(r['readout_primary'].strip().upper() for r in ft)
for cat,lab in [('Q','images only, no quantification'),('M','manual or semi-manual morphometry'),('S','automated segmentation, few features'),('P','high-content profiling or machine learning'),('NR','method not reported or not assessable')]:
    add(f'Readout {cat} ({lab}), full-text studies',rc_ft[cat],len(ft))
for cat in ['Q','M','S','P','NR']: add(f'Readout {cat}, all included',rc_all[cat],len(inc))
add('Automated (S or P), full-text studies',rc_ft['S']+rc_ft['P'],len(ft))
add('Manual or none (Q or M), full-text studies',rc_ft['Q']+rc_ft['M'],len(ft))
add('Patient-derived iPSC lines, all included',sum(yes(r['patient_derived_lines']) for r in inc),len(inc))
add('Patient serum, plasma or EVs applied, all included',sum(yes(r['patient_fluid_or_EV']) for r in inc),len(inc))
add('Blinding reported, full-text studies',sum(yes(r['blinding_reported']) for r in ft),len(ft))
nl=[num(r['n_lines']) for r in ft]; no=[num(r['n_organoids_per_group']) for r in ft]
add('Number of PSC lines stated, full-text studies',sum(v is not None for v in nl),len(ft))
add('Organoids per group stated, full-text studies',sum(v is not None for v in no),len(ft))
add('One PSC line only, among full-text studies stating lines',sum(v==1 for v in nl if v is not None),sum(v is not None for v in nl))
ex=collections.Counter()
for r in inc:
    e=r['exposure_type'].lower()
    for k in ['none','synthetic','genetic','patient_material']:
        if k in e: ex[k]+=1
for k,v in ex.items(): add(f'Exposure includes {k}, all included',v,len(inc))
summ=dict(records=N,excluded=N-len(inc),excl_reasons=dict(excl),included=len(inc),included_fulltext=len(ft),
  readout_ft=dict(rc_ft),readout_all=dict(rc_all),
  lines_median=st.median([v for v in nl if v is not None]) if any(v is not None for v in nl) else None,
  lines_range=(min([v for v in nl if v is not None]),max([v for v in nl if v is not None])) if any(v is not None for v in nl) else None,
  organoids_median=st.median([v for v in no if v is not None]) if any(v is not None for v in no) else None,
  organoids_range=(min([v for v in no if v is not None]),max([v for v in no if v is not None])) if any(v is not None for v in no) else None,
  unresolved=unresolved, years=dict(sorted(collections.Counter(r['year'] for r in inc).items())))
with open('/path/to/working-tree/A/A_census_final_extraction.csv','w',newline='') as f:
    cols=['pmid','title','journal','year','doi','fulltext_available']+[c for c in F if c!='pmid']
    w=csv.DictWriter(f,fieldnames=cols); w.writeheader()
    for i in sorted(final): w.writerow({c:final[i].get(c,'') if c!='pmid' else i for c in cols})
with open('/path/to/working-tree/A/A_census_summary.csv','w',newline='') as f:
    w=csv.DictWriter(f,fieldnames=list(out[0].keys())); w.writeheader(); w.writerows(out)
json.dump(summ,open('/path/to/working-tree/A/A_census_summary.json','w'),indent=1)
for o in out: print(o)
print(json.dumps(summ,indent=1))

## Sensitivity: peer-reviewed records only (PubMed-indexed bioRxiv preprints removed)
pre={i for i,r in recs.items() if 'Preprint' in r['pubtypes'] or (r['journal'] or '').lower().startswith('biorxiv')}
inc_pr=[r for i,r in final.items() if yes(r['include']) and i not in pre]
ft_pr=[r for r in inc_pr if r['fulltext_available']=='yes']
rc=collections.Counter(r['readout_primary'].strip().upper() for r in ft_pr)
sens=dict(preprints_included=sorted(i for i in pre if yes(final[i]['include'])), included_peer_reviewed=len(inc_pr), fulltext_peer_reviewed=len(ft_pr),
  readout_ft=dict(rc), automated=wilson(rc['S']+rc['P'],len(ft_pr)),
  patient_fluid=wilson(sum(yes(r['patient_fluid_or_EV']) for r in inc_pr),len(inc_pr)))
json.dump(sens,open('/path/to/working-tree/A/A_census_sensitivity_peer_reviewed.json','w'),indent=1,default=str)
print('SENSITIVITY',json.dumps(sens,default=str))
