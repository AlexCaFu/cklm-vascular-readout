# Analysis A codebook (version 1, 17 November 2026, fixed before extraction)

Unit: one PubMed record from the dated search in search_string.txt (run 2026-11-17 16:52 UTC, 168 records).

## Inclusion
Include a record only if it is a primary research article (original research, methods, brief report, resource, letter with data) in which human pluripotent-stem-cell-derived (ESC or iPSC) blood vessel organoids or vascular organoids are used as an experimental model AND some vascular phenotype of those organoids is shown or measured.

Exclude, with one reason code:
- R1 review, commentary, editorial, protocol-only without new data, conference abstract
- R2 not human PSC-derived vascular organoids (animal cells, primary-cell spheroids only, tumor organoids, organ organoids whose vascularization is the only use of the term without a vessel-organoid model)
- R3 vascular organoids used only as a cell source or co-culture partner with no vascular phenotype reported
- R4 other (state it)

## Fields for included records
- organoid_model: BVO (Wimmer-type self-organizing blood vessel organoid), VO_other (other vascular organoid protocol), VASC_HYBRID (vascular organoid fused or co-cultured with another organoid, vascular phenotype reported)
- readout_primary: the most advanced method used to quantify the MAIN vascular phenotype (network, sprouting, basement membrane, pericyte coverage, vessel diameter, EndMT markers by image, etc.):
  - Q = images shown, no quantification
  - M = manual or semi-manual morphometry or scoring (hand tracing, manual counting, observer scoring, ImageJ/Fiji measurements of selected fields, line measurements on TEM)
  - S = automated segmentation or rule-based quantification software applied to images (AngioTool, Imaris surfaces/filaments with automated detection, CellProfiler-type pipelines measuring a few predefined features) without high-dimensional profiling
  - P = high-content image-based profiling (hundreds or more features per object) or machine-learning/deep-learning on images (classification, segmentation network, feature learning)
  - NR = quantification shown but method not described
- non_image_readouts: list among scRNA, bulkRNA, proteomics, ATAC, flow, ELISA/cytokines, functional (perfusion, transplantation), other
- blinding_reported: yes / no
- exposure_type: none (characterization only), synthetic (glucose, cytokines, lipids, drugs, toxins, pathogens, mechanical), genetic (edited or disease iPSC lines), patient_material (patient serum, plasma, extracellular vesicles, patient immune cells), or combinations joined by +
- patient_derived_lines: yes / no (iPSC lines from patients with a disease)
- patient_fluid_or_EV: yes / no (serum, plasma, EVs or other biofluid from patients applied to organoids)
- n_lines: number of independent PSC lines or donors used for the main readout (integer or NR)
- n_differentiations: number of independent differentiation batches (integer or NR)
- n_organoids_per_group: smallest number of organoids quantified per group for the main readout (integer or NR)
- n_images_or_fields: number of images or fields quantified per group if stated (integer or NR)
- fulltext_used: yes (full text read) / no (abstract only)
- evidence: location and a short quote of 15 words or fewer supporting readout_primary
- note: anything ambiguous

Rules: record what the paper states; never infer a number. When several readouts exist, classify the most advanced one used for the main vascular phenotype. "Main" is the phenotype in the title or first result.
