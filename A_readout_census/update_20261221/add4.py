import csv, io
src='verified/A_census_final_extraction_author_verified.csv'
rows=list(csv.DictReader(open(src,encoding='utf8')))
hdr=list(rows[0].keys())
new=[
 dict(pmid='43130575',title='PRMT1 Couples Endothelial Hypoxia Sensing to Reparative Angiogenesis after Myocardial Infarction',
  journal='Adv Sci (Weinh)',year='2026',doi='10.1002/advs.79107',fulltext_available='yes',include='yes',exclusion_reason='',
  organoid_model='VO_other',readout_primary='M',non_image_readouts='bulkRNA;other',blinding_reported='no',
  exposure_type='synthetic+genetic',patient_derived_lines='no',patient_fluid_or_EV='no',n_lines='1',n_differentiations='NR',
  n_organoids_per_group='NR',n_images_or_fields='NR',fulltext_used='yes',
  evidence='Methods 4.6: "Sprout lengths were manually measured using ImageJ software."',
  note='Added in the 21 December 2026 update search. iPSC VOs exposed to hypoxia with PRMT1 inhibition or heterozygous knockout; one donor line (WC035i-SOD1-D90D) plus an isogenic PRMT1 het knockout; 20 to 30 organoids pooled per RNA-seq sample. Coding verified by the authors.'),
 dict(pmid='43046807',title='DNA Damage-Induced Senescence Reshapes Transcriptomic and Functional Landscape of Human Neural Progenitor Cells',
  journal='Aging Cell',year='2026',doi='10.1111/acel.70838',fulltext_available='yes',include='yes',exclusion_reason='',
  organoid_model='BVO',readout_primary='M',non_image_readouts='bulkRNA;ELISA/cytokines',blinding_reported='no',
  exposure_type='synthetic',patient_derived_lines='no',patient_fluid_or_EV='no',n_lines='1',n_differentiations='NR',
  n_organoids_per_group='4',n_images_or_fields='NR',fulltext_used='yes',
  evidence='Methods 5.3: "Sprout lengths were measured manually using the segmented line tool."',
  note='Added in the 21 December 2026 update search. Wimmer-type iPSC vascular organoids (Kolf2.1J) exposed to conditioned medium from senescent neural progenitors; four independent organoids per group. Coding verified by the authors.'),
 dict(pmid='43108201',title='A 96-well platform for blood vessel organoid construction',
  journal='Cell Mol Life Sci',year='2026',doi='10.1007/s00018-026-06388-7',fulltext_available='yes',include='yes',exclusion_reason='',
  organoid_model='BVO',readout_primary='Q',non_image_readouts='other',blinding_reported='no',
  exposure_type='none',patient_derived_lines='no',patient_fluid_or_EV='no',n_lines='2',n_differentiations='NR',
  n_organoids_per_group='NR',n_images_or_fields='NR',fulltext_used='yes',
  evidence='Results: vascular network-like structures shown by whole-mount and section staining; quantification is RT-qPCR only.',
  note='Added in the 21 December 2026 update search. Wimmer protocol adapted to one organoid per well of a 96-well ultra-low-attachment plate; H9 ESC and one iPSC line; other = RT-qPCR of endothelial and mural markers. Coding verified by the authors.'),
 dict(pmid='43076769',title='Long-Term PM2.5 Exposure Promoted Vascular Calcification through XBP1s-Associated Osteogenic Switching and Inflammatory Crosstalk',
  journal='Environ Sci Technol',year='2026',doi='10.1021/acs.est.6c11259',fulltext_available='no',include='yes',exclusion_reason='',
  organoid_model='BVO',readout_primary='NR',non_image_readouts='other',blinding_reported='no',
  exposure_type='synthetic',patient_derived_lines='no',patient_fluid_or_EV='no',n_lines='NR',n_differentiations='NR',
  n_organoids_per_group='NR',n_images_or_fields='NR',fulltext_used='no',
  evidence='Abstract: iPSC-derived blood vessel organoid and macrophage coculture; osteogenic remodeling and calcification amplified by macrophages.',
  note='Added in the 21 December 2026 update search. Coded from the abstract; no open-access full text available. Coding verified by the authors.'),
]
for n in new:
    assert set(n)==set(hdr), set(hdr)^set(n)
out='upd/A_census_final_extraction_v2_20261221.csv'
w=csv.DictWriter(open(out,'w',newline='',encoding='utf8'),fieldnames=hdr)
w.writeheader(); [w.writerow(r) for r in rows+new]
print('wrote',out,len(rows)+len(new),'rows')
