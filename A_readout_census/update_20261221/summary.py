import csv, math
def wilson(k,n,z=1.959963984540054):
    p=k/n; d=1+z*z/n; c=(p+z*z/(2*n))/d; h=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/d
    return round(p*100,1),round((c-h)*100,1),round((c+h)*100,1)
r=[a for a in csv.DictReader(open('upd/A_census_final_extraction_v2_20261221.csv',encoding='utf8')) if a['include']=='yes']
ft=[a for a in r if a['fulltext_used']=='yes']; N=len(ft); M=len(r)
rows=[]
lab={'Q':'Readout Q (images only, no quantification), full-text studies',
     'M':'Readout M (manual or semi-manual morphometry), full-text studies',
     'S':'Readout S (automated segmentation, few features), full-text studies',
     'P':'Readout P (high-content profiling or machine learning), full-text studies',
     'NR':'Readout NR (method not reported or not assessable), full-text studies'}
for c in ['Q','M','S','P','NR']:
    k=sum(1 for a in ft if a['readout_primary']==c); rows.append((lab[c],k,N)+wilson(k,N))
for c in ['Q','M','S','P','NR']:
    k=sum(1 for a in r if a['readout_primary']==c); rows.append((f'Readout {c}, all included',k,M)+wilson(k,M))
k=sum(1 for a in ft if a['readout_primary'] in('S','P')); rows.append(('Automated (S or P), full-text studies',k,N)+wilson(k,N))
k=sum(1 for a in ft if a['readout_primary'] in('Q','M')); rows.append(('Manual or none (Q or M), full-text studies',k,N)+wilson(k,N))
k=sum(1 for a in r if a['patient_derived_lines']=='yes'); rows.append(('Patient-derived iPSC lines, all included',k,M)+wilson(k,M))
k=sum(1 for a in r if a['patient_fluid_or_EV']=='yes'); rows.append(('Patient serum, plasma or EVs applied, all included',k,M)+wilson(k,M))
k=sum(1 for a in ft if a['blinding_reported']=='yes'); rows.append(('Blinding reported, full-text studies',k,N)+wilson(k,N))
ln=[a for a in ft if a['n_lines'].isdigit()]; rows.append(('Number of PSC lines stated, full-text studies',len(ln),N)+wilson(len(ln),N))
k=sum(1 for a in ft if a['n_organoids_per_group'].isdigit()); rows.append(('Organoids per group stated, full-text studies',k,N)+wilson(k,N))
k=sum(1 for a in ln if int(a['n_lines'])==1); rows.append(('One PSC line only, among full-text studies stating lines',k,len(ln))+wilson(k,len(ln)))
for e in ['synthetic','none','genetic','patient_material']:
    k=sum(1 for a in r if e in a['exposure_type']); rows.append((f'Exposure includes {e}, all included',k,M)+wilson(k,M))
w=csv.writer(open('upd/A_census_summary_v2_20261221.csv','w',newline='',encoding='utf8'))
w.writerow(['quantity','k','n','pct','lo','hi','note'])
for q,k,n,p,lo,hi in rows: w.writerow([q,k,n,p,lo,hi,''])
print(open('upd/A_census_summary_v2_20261221.csv',encoding='utf8').read())
