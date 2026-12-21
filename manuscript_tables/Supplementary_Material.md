# Supplementary Material

## Supplementary Methods S1. Census of human vascular organoid studies

Search. PubMed was searched through the NCBI E-utilities on 17 November 2026 (16:52 UTC) with the string: ("blood vessel organoid"[tiab] OR "blood vessel organoids"[tiab] OR "vascular organoid"[tiab] OR "vascular organoids"[tiab] OR "vessel organoids"[tiab] OR "vessel organoid"[tiab]) AND ("2018/01/01"[dp] : "2026/11/17"[dp]). The search returned 168 records. Full text was retrieved from PubMed Central when available and matched to each record by article title before use.

Codebook. A codebook fixed before extraction defined inclusion (primary studies using human pluripotent-stem-cell-derived blood vessel or vascular organoids with a reported vascular phenotype), four exclusion reasons and the extracted fields. The readout of the main vascular phenotype was classified as images without quantification (Q), manual or semi-manual morphometry (M), automated segmentation or rule-based quantification of a few predefined features (S), high-content image-based profiling or machine learning on images (P), or not described (NR). Numbers of stem cell lines, differentiations, organoids and images were recorded only when stated.

Extraction and adjudication. Each record was coded in two independent passes run with a large language model (Claude, Anthropic; model claude-opus-5-5), each pass blind to the other and restricted to the codebook, the record and its full text. A third pass adjudicated every disputed field against the abstract and full text. Agreement between passes was 96.4% for inclusion (Cohen's kappa 0.93, 95% CI 0.87 to 0.98; 168 records) and 78.7% for readout category among the 94 records both passes included (kappa 0.71, 0.60 to 0.82). Because abstract-only records were coded NR by both passes, agreement is also given for the 64 records with full text that both passes included: 73.4% (kappa 0.64, 0.49 to 0.79), the value reported in the main text. Kappa was computed with psych::cohen.kappa in R. Blind recheck (17 November 2026). A random sample of 19 of the 65 full-text included records (seed 20261117) was recoded by a fresh instance of the same model, blind to the earlier coding; readout category agreed in 13 of 19, and adjudication against the full text found the earlier code wrong in 5 of the 6 disagreements. The disagreements arose from an ambiguity between ImageJ/Fiji plugins and ImageJ measurements of selected fields, so a dated clarification of the codebook was written (automated plugins and software coded S even on investigator-selected fields; measurement by the observer coded M; a quantified phenotype without a stated method coded NR; the number of lines counted as independent donors, with isogenic derivatives counted once) and the remaining 46 full-text records were recoded blind under it. Over all 65, the recheck agreed with the earlier coding on inclusion in 95.4% and on readout category in 75.8% (kappa 0.68, 95% CI 0.54 to 0.82; 62 records). Every disagreement was adjudicated against the full text, which changed 13 readout codes, excluded 2 records in which the organoids served only as a fusion partner or a vesicle source (R3) and changed 13 line counts. All reported estimates use the adjudicated coding. All extraction passes used the same large language model, so the agreement statistics measure within-model reproducibility of the codebook rather than independent replication by a second coder; records coded identically by both of the first two passes were not re-adjudicated. Proportions are given with Wilson 95% confidence intervals. Prompts, both passes, the adjudication log and code are deposited (see Data availability).

Flow. Of 168 records, 74 were excluded (reviews, protocols without new data or other nonprimary items, 48; not human pluripotent-stem-cell-derived vascular organoids, 17; organoids used only as a cell source without a vascular phenotype, 8; other, 1), leaving 94 included studies, of which 63 had full text (coding v1.1). On 21 November 2026 the pre-submission review found that three included records were second reports of studies already included (a preprint and its journal article in each case); they were removed under a fifth exclusion reason, and two readout codes were changed from S to M after the full text was read again (coding v1.2; Supplementary Table S10a). The census therefore holds 91 included studies, 61 with full text and 30 coded from the abstract, one of these from its title alone. Agreement statistics between the two original passes in this section refer to the records as first coded. Limits: one database and six title or abstract phrases; full text only from PubMed Central; screening, coding and adjudication by one language model; no registration of the protocol; no critical appraisal of the included studies. Six included records were bioRxiv preprints indexed in PubMed; a sensitivity analysis without them is reported in the main text. Three PubMed records published before 2018 were screened and none was eligible. Sensitivity searches on 17 November 2026 in Consensus (99 top-ranked records) and Scholar Gateway (14 articles) were screened by title; three possibly eligible primary studies that the PubMed search did not retrieve were identified and not added: a blood vessel organoid model in Organoids (2022; doi: 10.3390/organoids1010005) and a 96-well blood vessel organoid platform in Cellular and Molecular Life Sciences (2026; doi: 10.1007/s00018-026-06388-7), neither indexed in PubMed on the search date, and neurovascular organoids on 3D-printed microfluidic chips (Lab Chip 2022; doi: 10.1039/d1lc00535a; PMID 35333271), indexed but not matched by the query terms. The flow is shown in Supplementary Figure S1. Deviations from the planned procedure: no pilot of the form; screening and extraction in one pass per extractor; a first extraction round that used mismatched full texts was discarded and rerun after every full text was matched to its record by title.

![Supplementary Figure S1. PRISMA-ScR flow of the census.](../figures/FigureS1_PRISMA_ScR.png){width=6in}

Of the 61 studies with full text (coding v1.2), 40 stated the number of stem cell lines (median 1, interquartile range 1 to 1, range 1 to 6), 18 the number of organoids per group (median 9, interquartile range 5 to 16, range 3 to 75) and 9 the number of independent differentiations (median 3, range 2 to 4).

## Supplementary Table S1. Included studies and extracted fields

| PMID | Year | Journal | Model | Readout | Exposure | Patient lines | Patient fluid or EV | Lines | Organoids per group | Blinding | Full text |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 30651639 | 2019 | Nature | BVO | M | synthetic+genetic | no | no | NR | NR | no | yes |
| 32333836 | 2020 | Cell | BVO | Q | synthetic | no | no | NR | NR | no | yes |
| 32363181 | 2020 | Front Bioeng Biotechnol | VO_other | M | none | no | no | 2 | 3 | no | yes |
| 34440805 | 2021 | Cells | VASC_HYBRID | S | none | no | no | 1 | NR | no | yes |
| 34559998 | 2021 | Stem Cell Reports | BVO | Q | genetic | no | no | NR | NR | no | yes |
| 35506651 | 2022 | Elife | VASC_HYBRID | S | synthetic | no | no | 1 | NR | no | yes |
| 35661927 | 2022 | Cell Mol Life Sci | VO_other | S | synthetic+genetic | no | no | 1 | 75 | no | yes |
| 35709328 | 2022 | Cardiovasc Res | BVO | M | synthetic | no | no | NR | 8 | no | yes |
| 36458540 | 2023 | Curr Eye Res | BVO | S | synthetic | no | no | 1 | NR | no | yes |
| 36480964 | 2023 | Am J Respir Crit Care Med | VO_other | NR | synthetic+genetic | yes | no | NR | NR | no | no |
| 36697403 | 2023 | Cell Death Discov | VASC_HYBRID | Q | synthetic | no | no | 1 | 5 | no | yes |
| 37164272 | 2024 | J Genet Genomics | BVO | NR | genetic | yes | no | NR | NR | no | no |
| 37333196 | 2023 | bioRxiv | BVO | Q | none | no | no | 1 | NR | no | yes |
| 37468661 | 2023 | Cell Mol Life Sci | VO_other | NR | genetic | no | no | 1 | NR | no | no |
| 37689702 | 2023 | Nat Commun | BVO | S | synthetic+genetic | no | no | 1 | 6 | no | yes |
| 37802037 | 2023 | Cell Stem Cell | VO_other | S | synthetic | no | no | NR | NR | no | yes |
| 37969757 | 2023 | Bio Protoc | VASC_HYBRID | Q | none | no | no | 1 | 15 | no | yes |
| 38328122 | 2024 | bioRxiv | VO_other | P | synthetic+genetic | no | no | NR | NR | no | yes |
| 38365780 | 2024 | Nat Commun | BVO | S | synthetic | no | no | 1 | NR | no | yes |
| 38592587 | 2024 | Mol Neurobiol | BVO | NR | synthetic+genetic | no | no | 1 | NR | no | yes |
| 38754427 | 2024 | Cell Stem Cell | VASC_HYBRID | M | synthetic+genetic | yes | no | 1 | NR | yes | yes |
| 38775849 | 2024 | Angiogenesis | VO_other | Q | synthetic | no | no | 1 | NR | no | yes |
| 38778363 | 2024 | Cell Biosci | BVO | NR | synthetic+genetic | no | no | 1 | NR | no | yes |
| 39049437 | 2024 | Stem Cells | BVO | Q | genetic+synthetic | yes | no | NR | NR | no | yes |
| 39075623 | 2024 | Stem Cell Res Ther | BVO | NR | synthetic+genetic | no | no | NR | 16 | no | yes |
| 39346547 | 2024 | Theranostics | BVO | NR | synthetic | no | no | 1 | NR | yes | yes |
| 39471724 | 2024 | Eur J Cell Biol | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 39580678 | 2025 | Adv Healthc Mater | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 39609696 | 2024 | J Transl Med | BVO | M | synthetic+genetic | no | no | 1 | NR | no | yes |
| 39640585 | 2024 | iScience | BVO | Q | synthetic | no | no | 1 | NR | no | yes |
| 39682704 | 2024 | Cells | BVO | Q | genetic | yes | no | NR | NR | no | yes |
| 39686788 | 2025 | Adv Mater | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 39743836 | 2025 | ACS Nano | BVO | NR | synthetic+patient_material | no | yes | NR | NR | no | no |
| 39751990 | 2025 | Angiogenesis | VO_other | NR | synthetic | no | no | 1 | NR | no | no |
| 39760384 | 2024 | J Vis Exp | BVO | Q | none | no | no | NR | NR | no | yes |
| 39930472 | 2025 | J Transl Med | VO_other | S | synthetic | no | no | 1 | NR | no | yes |
| 39940638 | 2025 | Int J Mol Sci | VO_other | M | synthetic | no | no | 1 | 50 | yes | yes |
| 40037696 | 2025 | Stem Cells | VASC_HYBRID | NR | synthetic | no | no | NR | NR | no | no |
| 40176124 | 2025 | Eur J Med Res | BVO | Q | genetic | yes | no | NR | NR | no | yes |
| 40250419 | 2025 | Cell | BVO | NR | genetic+synthetic | no | no | NR | NR | no | no |
| 40341804 | 2025 | Lab Chip | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 40391105 | 2025 | Bioact Mater | VASC_HYBRID | Q | none | no | no | NR | NR | yes | yes |
| 40478324 | 2025 | Angiogenesis | BVO | M | genetic | no | no | 1 | 38 | no | yes |
| 40516530 | 2025 | Cell Stem Cell | VO_other | M | synthetic | no | no | 1 | NR | no | yes |
| 40585969 | 2025 | Theranostics | VASC_HYBRID | S | synthetic | no | no | 1 | NR | no | yes |
| 40710334 | 2025 | Cells | BVO | NR | genetic+synthetic | yes | no | NR | NR | no | yes |
| 40817680 | 2025 | Adv Healthc Mater | VASC_HYBRID | Q | none | no | no | 2 | NR | no | yes |
| 40950033 | 2025 | bioRxiv | BVO | S | none | no | no | 1 | NR | no | yes |
| 40996655 | 2026 | Stem Cell Rev Rep | VO_other | S | genetic | yes | no | 3 | 3 | no | yes |
| 41045457 | 2025 | Cell Rep | NR | NR | none | no | no | NR | NR | no | no |
| 41071880 | 2025 | Sci Adv | VASC_HYBRID | S | synthetic | no | no | NR | 14 | no | yes |
| 41094042 | 2025 | Sci Rep | BVO | Q | synthetic | no | no | 1 | 20 | no | yes |
| 41184550 | 2026 | Nat Methods | BVO | Q | synthetic | no | no | NR | NR | no | yes |
| 41184604 | 2026 | Nat Biomed Eng | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 41184606 | 2026 | Nat Biomed Eng | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 41268340 | 2025 | Bioact Mater | VASC_HYBRID | Q | synthetic | no | no | 1 | NR | no | yes |
| 41270660 | 2025 | Environ Int | VO_other | NR | synthetic | no | no | NR | NR | no | no |
| 41286347 | 2025 | Sci Rep | VASC_HYBRID | M | synthetic | no | no | 1 | NR | no | yes |
| 41314218 | 2026 | Dev Cell | BVO | NR | genetic | no | no | NR | NR | no | no |
| 41344157 | 2026 | Redox Biol | VO_other | NR | synthetic | no | no | 3 | NR | no | yes |
| 41447524 | 2026 | STAR Protoc | VO_other | Q | none | no | no | 1 | NR | no | yes |
| 41448181 | 2026 | Cell Stem Cell | BVO | S | synthetic | no | no | NR | NR | no | yes |
| 41483576 | 2026 | Phytomedicine | VO_other | NR | synthetic | no | no | NR | NR | no | no |
| 41501150 | 2026 | Commun Biol | VO_other | Q | genetic | yes | no | 6 | NR | no | yes |
| 41613110 | 2025 | Front Immunol | BVO | M | synthetic | no | no | 2 | 16 | no | yes |
| 41787093 | 2026 | Sci Rep | BVO | M | none | no | no | NR | NR | no | yes |
| 41800458 | 2026 | Mater Today Bio | BVO | Q | synthetic | no | no | 1 | NR | no | yes |
| 41866288 | 2026 | Ann Rheum Dis | BVO | NR | genetic+patient_material+synthetic | yes | yes | NR | NR | no | no |
| 41882917 | 2026 | Adv Healthc Mater | VO_other | NR | genetic | no | no | NR | NR | no | no |
| 42069030 | 2026 | Environ Toxicol Pharmacol | VASC_HYBRID | NR | synthetic | no | no | NR | NR | no | no |
| 42112650 | 2026 | J Histochem Cytochem | BVO | Q | synthetic | no | no | 2 | NR | no | yes |
| 42153647 | 2026 | Autophagy | VO_other | NR | synthetic | no | no | NR | NR | no | no |
| 42232747 | 2026 | Bioact Mater | BVO | S | synthetic | no | no | 1 | NR | no | yes |
| 42240969 | 2026 | Adv Sci (Weinh) | VO_other | M | synthetic | no | no | NR | 3 | no | yes |
| 42289232 | 2026 | Microvasc Res | VO_other | Q | genetic | no | no | NR | NR | no | no |
| 42290975 | 2026 | Bioact Mater | BVO | S | synthetic | no | no | 1 | 5 | no | yes |
| 42327340 | 2026 | Hum Mutat | VASC_HYBRID | M | synthetic | no | no | NR | NR | no | yes |
| 42420230 | 2026 | Biochemistry (Mosc) | VO_other | NR | genetic | yes | no | NR | NR | no | no |
| 42446805 | 2026 | Cell Regen | VO_other | Q | synthetic | no | no | 2 | NR | no | yes |
| 42446827 | 2026 | Sci China Life Sci | BVO | NR | genetic | no | no | NR | NR | no | no |
| 42498414 | 2026 | J Environ Sci (China) | BVO | NR | synthetic | no | no | NR | NR | no | no |
| 42523355 | 2026 | bioRxiv | VO_other | NR | genetic+synthetic | yes | no | 3 | NR | no | no |
| 42560887 | 2026 | Stem Cells Transl Med | BVO | Q | genetic+synthetic | yes | no | NR | NR | no | yes |
| 42679745 | 2026 | Redox Biol | BVO | NR | genetic+synthetic | yes | no | 6 | 10 | no | yes |
| 42695566 | 2026 | J Vis Exp | VO_other | NR | none | no | no | NR | NR | no | no |
| 42799979 | 2026 | Bull Exp Biol Med | VO_other | Q | genetic | yes | no | NR | NR | no | no |
| 42806326 | 2026 | BMC Med | VO_other | S | none | no | no | NR | 3 | no | yes |
| 42816545 | 2026 | Exp Mol Med | VASC_HYBRID | NR | synthetic | no | no | 1 | 5 | no | yes |
| 42887499 | 2026 | Cell Stem Cell | VASC_HYBRID | NR | synthetic | no | no | NR | NR | no | no |
| 42903721 | 2026 | Environ Health (Wash) | BVO | S | synthetic | no | no | 1 | NR | no | yes |
| 42905472 | 2026 | ACS Appl Mater Interfaces | VO_other | NR | synthetic | no | no | NR | NR | no | no |

Model: BVO, self-organizing blood vessel organoid; VO_other, other vascular organoid protocol; VASC_HYBRID, vascular organoid fused or co-cultured with another organoid. Readout codes as in Supplementary Methods S1. NR, not reported.

## Supplementary Methods S2. NHANES analysis

Note added 21 November 2026. The models in this section and in Table S2 that adjust for the cardiometabolic axis used a covariate that included chronic kidney disease by construction (audit finding D01, Supplementary Methods S11). The rows of Table S2 for chronic kidney disease, for the number of axes and for three-axis prevalence are superseded by Supplementary Tables S5b and S10b; the unadjusted means by stage and liver status are unaffected.

Reference for the reporting standard: Parker JD, Talih M, Malec DJ, Beresovsky V, Carroll M, Gonzalez JF, et al. National Center for Health Statistics Data Presentation Standards for Proportions. Vital Health Stat 2. 2017;(175):1–22. PMID: 30248016. Reference for the flow reporting: Tricco AC, Lillie E, Zarin W, O'Brien KK, Colquhoun H, Levac D, et al. PRISMA Extension for Scoping Reviews (PRISMA-ScR). Ann Intern Med. 2018;169(7):467–473. doi: 10.7326/M18-0850.

Data. NHANES 2017 to March 2020 pre-pandemic files (P_DEMO, P_TRIGLY, P_HDL, P_TCHOL, P_GHB, P_GLU, P_BIOPRO, P_ALB_CR, P_LUX, P_BMX, P_BPXO, P_BPQ, P_DIQ, P_MCQ, P_ALQ, P_HEPBD, P_HEPC) were downloaded on 17 November 2026; checksums are deposited. The analytic sample comprised adults aged 20 years or older with a fasting subsample weight above zero, AIP, a complete elastography examination, eGFR and albuminuria categories and body mass index, excluding pregnancy (n = 3,318 unweighted). All estimates used the fasting subsample weight (WTSAFPRP), strata and primary sampling units with the R survey package, analyzing the subpopulation within the full design.

Definitions. AIP = log10(triglycerides/HDL-cholesterol), both in mmol/L. CKM stages followed the 2023 American Heart Association advisory as NHANES allows: stage 1, excess or dysfunctional adiposity (body mass index of 25 kg/m2 or more, or 23 or more in Asian adults; waist circumference of 88 cm or more in women and 102 cm or more in men, or 80 and 90 cm in Asian adults) or prediabetes (fasting glucose 100 to 124 mg/dL or HbA1c 5.7% to 6.4%); stage 2, triglycerides of 135 mg/dL or more, hypertension (mean oscillometric blood pressure of 130/80 mmHg or more or treatment), metabolic syndrome (three of five components), diabetes (HbA1c of 6.5% or more, fasting glucose of 126 mg/dL or more, diagnosis or treatment) or moderate or high KDIGO risk chronic kidney disease; stages 3 to 4 combined, very high KDIGO risk or self-reported coronary heart disease, angina, myocardial infarction, heart failure or stroke. Coronary calcium, cardiac biomarkers and predicted risk were not used, so stage 3 is underestimated. Kidney function was a single measurement, without the three-month persistence that defines chronic kidney disease. eGFR used the 2021 CKD-EPI creatinine equation without race. Steatosis was a median controlled attenuation parameter of 302 dB/m or more (Youden cutoff for any steatosis in Eddowes et al., 2019); MASLD required steatosis, at least one cardiometabolic criterion, alcohol intake below 140 g per week in women and 210 g per week in men (14 g per US standard drink), and no hepatitis B surface antigen or hepatitis C RNA. A sensitivity staging removed every lipid criterion (triglycerides and the triglyceride and HDL components of metabolic syndrome). The three CKLM axes were CKM stage 2 or higher, chronic kidney disease of moderate or higher KDIGO risk, and MASLD. Because triglycerides enter the stage 2 definition, the reported axis count uses the lipid-free stage 2 criterion; rows labeled lipid-inclusive are shown for comparison, and the kidney and liver contrasts are adjusted for lipid-free stage 2 or higher. MASLD criteria were adapted from the multisociety statement: HDL-cholesterol below 40 mg/dL in men or 50 mg/dL in women and blood pressure of 130/80 mmHg or more were used as cardiometabolic criteria, and lipid-lowering treatment was not used.

## Supplementary Table S2. AIP by CKM stage, liver status and number of CKLM axes (survey-weighted)

| Analysis | Group | n (unweighted) | Mean AIP (95% CI) | Median AIP (95% CI) |
|---|---|---|---|---|
| AIP by CKM stage | 0 | 242 | -0.409 (-0.439 to -0.380) | -0.399 (-0.433 to -0.361) |
| AIP by CKM stage | 1 | 758 | -0.261 (-0.286 to -0.236) | -0.248 (-0.299 to -0.210) |
| AIP by CKM stage | 2 | 1921 | 0.003 (-0.021 to 0.027) | 0.018 (-0.030 to 0.050) |
| AIP by CKM stage | 3-4 | 397 | -0.023 (-0.091 to 0.046) | -0.033 (-0.092 to 0.042) |
| AIP by CKM stage without lipid criteria | 0 | 258 | -0.371 (-0.406 to -0.335) | -0.382 (-0.427 to -0.342) |
| AIP by CKM stage without lipid criteria | 1 | 1039 | -0.126 (-0.152 to -0.101) | -0.160 (-0.183 to -0.117) |
| AIP by CKM stage without lipid criteria | 2 | 1624 | -0.052 (-0.077 to -0.027) | -0.059 (-0.090 to -0.016) |
| AIP by CKM stage without lipid criteria | 3-4 | 397 | -0.023 (-0.091 to 0.046) | -0.033 (-0.092 to 0.042) |
| AIP by liver status | MASLD | 864 | 0.098 (0.062 to 0.133) | 0.098 (0.053 to 0.147) |
| AIP by liver status | No SLD | 2384 | -0.186 (-0.206 to -0.167) | -0.197 (-0.226 to -0.165) |
| AIP by liver status | Other SLD | 70 | 0.056 (-0.052 to 0.164) | 0.049 (-0.083 to 0.147) |
| AIP by number of CKLM axes | 0 | 909 | -0.313 (-0.330 to -0.297) | -0.318 (-0.343 to -0.293) |
| AIP by number of CKLM axes | 1 | 1265 | -0.065 (-0.090 to -0.041) | -0.079 (-0.117 to -0.034) |
| AIP by number of CKLM axes | 2 | 975 | 0.043 (0.003 to 0.084) | 0.058 (0.000 to 0.114) |
| AIP by number of CKLM axes | 3 | 169 | 0.161 (0.094 to 0.228) | 0.156 (0.086 to 0.271) |
| AIP by number of CKLM axes lipid free | 0 | 1112 | -0.223 (-0.246 to -0.200) | -0.245 (-0.275 to -0.222) |
| AIP by number of CKLM axes lipid free | 1 | 1156 | -0.082 (-0.110 to -0.054) | -0.099 (-0.132 to -0.060) |
| AIP by number of CKLM axes lipid free | 2 | 881 | 0.001 (-0.045 to 0.047) | 0.012 (-0.055 to 0.078) |
| AIP by number of CKLM axes lipid free | 3 | 169 | 0.161 (0.094 to 0.228) | 0.156 (0.086 to 0.271) |
| Remnant cholesterol by CKM stage | 0 | 242 | 11.637 (11.161 to 12.113) | 11.000 (11.000 to 12.000) |
| Remnant cholesterol by CKM stage | 1 | 758 | 13.953 (13.407 to 14.499) | 13.000 (13.000 to 14.000) |
| Remnant cholesterol by CKM stage | 2 | 1921 | 23.995 (22.784 to 25.205) | 21.000 (20.000 to 23.000) |
| Remnant cholesterol by CKM stage | 3-4 | 397 | 22.675 (20.089 to 25.262) | 19.000 (18.000 to 22.000) |
| AIP by CKM stage MexicanAmerican | 0 | 24 | -0.414 (-0.515 to -0.314) | -0.384 (-0.698 to -0.176) |
| AIP by CKM stage MexicanAmerican | 1 | 116 | -0.220 (-0.269 to -0.170) | -0.234 (-0.285 to -0.130) |
| AIP by CKM stage MexicanAmerican | 2 | 269 | 0.140 (0.092 to 0.188) | 0.143 (0.067 to 0.215) |
| AIP by CKM stage MexicanAmerican | 3-4 | 29 | -0.010 (-0.141 to 0.120) | -0.099 (-0.248 to 0.288) |

Remnant cholesterol rows are in mg/dL. The Mexican American stratum is descriptive: stage 0 (n = 24) and stages 3 to 4 (n = 29) fall below 30 participants, the minimum sample size of the NCHS Data Presentation Standards for Proportions (Parker et al., 2017), applied here by analogy to means.

| Quantity | Estimate (95% CI) |
|---|---|
| CKM stage 0 | 9.8% (8.2 to 11.5) |
| CKM stage 1 | 26.3% (23.7 to 29.0) |
| CKM stage 2 | 54.1% (50.2 to 57.9) |
| CKM stage 3-4 (operational) | 9.7% (7.9 to 11.6) |
| MASLD (CAP >= 302 dB/m) | 25.3% (22.8 to 27.7) |
| CKD, KDIGO moderate or higher | 12.1% (10.9 to 13.2) |
| All three CKLM axes | 4.4% (3.5 to 5.3) |
| At least two CKLM axes | 29.6% (26.9 to 32.4) |
| All three CKLM axes, lipid-free cardiometabolic axis | 4.4% (3.5 to 5.3) |
| At least two CKLM axes, lipid-free cardiometabolic axis | 26.3% (23.7 to 28.8) |
| LSM >= 8.2 kPa | 7.9% (6.3 to 9.5) |

| Model (survey-weighted linear regression, adjusted for age and sex) | Coefficient for AIP (95% CI) | P |
|---|---|---|
| AIP per CKM stage step, adjusted age and sex | 0.186 (0.164 to 0.208) | 1.6e-14 |
| AIP per stage step, staging without lipid criteria | 0.106 (0.084 to 0.128) | 1e-09 |
| AIP per additional CKLM axis | 0.177 (0.155 to 0.198) | 4.5e-14 |
| AIP, MASLD vs not, adjusted stage>=2 | 0.195 (0.158 to 0.232) | 4.1e-10 |
| AIP, CKD vs not, adjusted stage>=2 (lipid-inclusive; superseded) | -0.034 (-0.089 to 0.021) | 0.21 |
| AIP, CKD vs not, adjusted age and sex only | 0.058 (0.004 to 0.111) | 0.035 |
| AIP, CKD vs not, adjusted lipid-free stage>=2 | 0.011 (-0.043 to 0.065) | 0.68 |
| AIP, MASLD vs not, adjusted lipid-free stage>=2 | 0.251 (0.206 to 0.296) | 1.2e-10 |
| AIP per additional CKLM axis, lipid-free cardiometabolic axis | 0.119 (0.095 to 0.142) | 4.6e-10 |

Replication, NHANES August 2021 to August 2023 (files with suffix _L; triglyceride, fasting weight and blood pressure medication variables renamed in that cycle and mapped in the code; n = 2,460 unweighted).

| Model (survey-weighted linear regression, adjusted for age and sex) | Coefficient for AIP (95% CI) | P |
|---|---|---|
| AIP per CKM stage step, adjusted age and sex | 0.171 (0.152 to 0.190) | 1.7e-10 |
| AIP per stage step, staging without lipid criteria | 0.104 (0.081 to 0.127) | 3.7e-07 |
| AIP per additional CKLM axis | 0.167 (0.147 to 0.187) | 4.3e-10 |
| AIP, MASLD vs not, adjusted stage>=2 | 0.193 (0.153 to 0.232) | 3.4e-07 |
| AIP, CKD vs not, adjusted stage>=2 (lipid-inclusive; superseded) | -0.012 (-0.078 to 0.055) | 0.7 |
| AIP, CKD vs not, adjusted age and sex only | 0.065 (0.005 to 0.124) | 0.035 |
| AIP, CKD vs not, adjusted lipid-free stage>=2 | 0.026 (-0.040 to 0.092) | 0.41 |
| AIP, MASLD vs not, adjusted lipid-free stage>=2 | 0.235 (0.185 to 0.285) | 5e-07 |
| AIP per additional CKLM axis, lipid-free cardiometabolic axis | 0.113 (0.094 to 0.132) | 1.9e-08 |

## Supplementary Methods S3 and Table S3. Lipid-handling genes in blood vessel organoid cells (GEO GSE117469)

Per-gene read counts deposited by Wimmer et al. (2019) were analyzed in R (edgeR TMM normalization; limma-voom for contrasts, with genome-wide false discovery rate). Groups contained three samples each, all organoid samples from one iPSC line (NC8). The gene panel was chosen before analysis: lipoprotein lipase and its endothelial transporter, lipoprotein and fatty acid receptors, an LPL inhibitor, and identity markers.

| Gene | NC8_iPSC | HUVEC | Patsch_EC | VO_Ctrl_EC | VO_Dia_EC | Placenta_P | VO_Ctrl_P | VO_Dia_P |
|---|---|---|---|---|---|---|---|---|
| LPL | -0.58 | -0.58 | -0.58 | 3.42 | 2.84 | -0.58 | 0.80 | 3.40 |
| GPIHBP1 | -0.58 | 0.66 | -0.08 | 0.88 | -0.24 | 0.03 | -0.58 | -0.58 |
| CD36 | -0.36 | 0.70 | 1.35 | 3.34 | 3.43 | 1.16 | 3.54 | 3.03 |
| LDLR | 6.58 | 7.72 | 7.42 | 7.04 | 6.57 | 7.12 | 7.56 | 6.81 |
| VLDLR | 2.51 | 1.33 | 4.01 | 5.67 | 4.10 | 3.47 | 4.92 | 4.27 |
| LRP1 | 4.67 | 1.68 | 4.09 | 4.84 | 4.97 | 7.72 | 8.31 | 7.98 |
| SCARB1 | 6.16 | 8.18 | 6.19 | 4.39 | 5.42 | 5.76 | 4.77 | 4.45 |
| OLR1 | -0.58 | -0.58 | -0.58 | -0.58 | -0.58 | -0.14 | -0.58 | -0.58 |
| ANGPTL4 | 0.80 | 3.70 | 4.27 | 7.06 | 8.75 | 5.38 | 7.52 | 7.57 |
| PECAM1 | 1.52 | 10.34 | 9.69 | 10.34 | 10.31 | 3.69 | 2.63 | 2.09 |
| CDH5 | 0.92 | 10.24 | 9.52 | 9.72 | 10.54 | 2.87 | 2.45 | 2.15 |
| PDGFRB | -0.20 | 1.67 | 3.17 | 3.24 | 2.17 | 7.44 | 10.96 | 10.38 |
| CSPG4 | -0.36 | -0.18 | 1.11 | 2.33 | 1.79 | 6.08 | 7.96 | 7.16 |

Values are mean log2 counts per million (prior count 1; -0.58 corresponds to zero counts). HUVEC, human umbilical vein endothelial cells; Patsch_EC, iPSC-derived endothelial cells (two-dimensional protocol); VO, vascular organoid; EC, endothelial cells; P, pericytes; Ctrl, control medium; Dia, diabetic medium.

| Contrast | Gene | log2 fold change (95% CI) | FDR |
|---|---|---|---|
| VOEC_vs_HUVEC | SCARB1 | -3.93 (-5.14 to -2.71) | 7.5e-06 |
| VOEC_vs_HUVEC | LPL | 4.37 (2.69 to 6.05) | 0.00016 |
| VOEC_vs_HUVEC | VLDLR | 4.46 (1.95 to 6.98) | 0.0079 |
| VOEC_vs_HUVEC | ANGPTL4 | 3.32 (1.38 to 5.27) | 0.011 |
| VOEC_vs_HUVEC | CD36 | 2.63 (0.49 to 4.77) | 0.07 |
| VOEC_vs_HUVEC | LRP1 | 3.18 (0.25 to 6.12) | 0.11 |
| VOEC_vs_HUVEC | CSPG4 | 2.62 (0.08 to 5.16) | 0.13 |
| VOEC_vs_HUVEC | PDGFRB | 1.46 (-1.17 to 4.08) | 0.46 |
| VOEC_vs_HUVEC | CDH5 | -0.59 (-1.19 to 0.01) | 0.15 |
| VOEC_vs_HUVEC | LDLR | -0.74 (-1.76 to 0.28) | 0.31 |
| VOEC_vs_HUVEC | PECAM1 | -0.08 (-0.51 to 0.35) | 0.82 |
| VOP_vs_PlacentaP | PDGFRB | 3.35 (2.55 to 4.15) | 5.4e-08 |
| VOP_vs_PlacentaP | CSPG4 | 1.73 (0.65 to 2.81) | 0.015 |
| VOP_vs_PlacentaP | ANGPTL4 | 1.93 (0.48 to 3.37) | 0.043 |
| VOP_vs_PlacentaP | CD36 | 2.41 (0.24 to 4.58) | 0.098 |
| VOP_vs_PlacentaP | LPL | 1.63 (-0.23 to 3.48) | 0.21 |
| VOP_vs_PlacentaP | SCARB1 | -1.24 (-2.69 to 0.21) | 0.22 |
| VOP_vs_PlacentaP | PECAM1 | -1.16 (-3.18 to 0.86) | 0.43 |
| VOP_vs_PlacentaP | VLDLR | 1.39 (-1.11 to 3.89) | 0.45 |
| VOP_vs_PlacentaP | CDH5 | -0.70 (-3.48 to 2.08) | 0.76 |
| VOP_vs_PlacentaP | LRP1 | 0.47 (-0.65 to 1.59) | 0.59 |
| VOP_vs_PlacentaP | LDLR | 0.25 (-0.83 to 1.33) | 0.78 |
| DiaEC_vs_CtrlEC | ANGPTL4 | 1.62 (0.76 to 2.47) | 0.23 |
| DiaEC_vs_CtrlEC | CDH5 | 0.77 (0.22 to 1.33) | 0.4 |
| DiaEC_vs_CtrlEC | VLDLR | -1.60 (-3.63 to 0.44) | 0.67 |
| DiaEC_vs_CtrlEC | SCARB1 | 1.12 (-0.33 to 2.56) | 0.67 |
| DiaEC_vs_CtrlEC | PDGFRB | -1.09 (-3.68 to 1.51) | 0.85 |
| DiaEC_vs_CtrlEC | LPL | -0.64 (-2.24 to 0.95) | 0.86 |
| DiaEC_vs_CtrlEC | CSPG4 | -0.64 (-3.16 to 1.88) | 0.92 |
| DiaEC_vs_CtrlEC | CD36 | 0.12 (-1.84 to 2.08) | 0.98 |
| DiaEC_vs_CtrlEC | LRP1 | 0.11 (-2.04 to 2.26) | 0.99 |
| DiaEC_vs_CtrlEC | LDLR | -0.53 (-1.64 to 0.58) | 0.83 |
| DiaEC_vs_CtrlEC | PECAM1 | -0.05 (-0.46 to 0.36) | 0.96 |
| DiaP_vs_CtrlP | LPL | 2.77 (1.05 to 4.49) | 0.24 |
| DiaP_vs_CtrlP | PDGFRB | -0.54 (-1.05 to -0.03) | 0.66 |
| DiaP_vs_CtrlP | CSPG4 | -0.76 (-1.61 to 0.08) | 0.79 |
| DiaP_vs_CtrlP | PECAM1 | -0.66 (-2.80 to 1.48) | 0.98 |
| DiaP_vs_CtrlP | CD36 | -0.50 (-2.54 to 1.54) | 0.99 |
| DiaP_vs_CtrlP | CDH5 | -0.21 (-3.02 to 2.60) | 1 |
| DiaP_vs_CtrlP | VLDLR | -0.67 (-2.86 to 1.51) | 0.98 |
| DiaP_vs_CtrlP | LDLR | -0.65 (-1.71 to 0.41) | 0.91 |
| DiaP_vs_CtrlP | SCARB1 | -0.15 (-1.77 to 1.47) | 1 |
| DiaP_vs_CtrlP | LRP1 | -0.32 (-1.36 to 0.71) | 0.98 |
| DiaP_vs_CtrlP | ANGPTL4 | 0.16 (-0.78 to 1.10) | 1 |

GPIHBP1 and OLR1 fell below the expression filter and were not tested in contrasts. Raw GPIHBP1 counts in the three control organoid endothelial samples were 30, 0 and 0; LPL counts were 26, 61 and 6, and LPL was not detected in HUVEC, so the LPL contrast is measured against zero. Genome-wide, diabetic medium changed 22 genes in organoid endothelial cells and 113 in pericytes at a false discovery rate below 0.2 (C_genomewide_diabetic_counts.csv); none was in this panel.


### Table S3b. Replication in three further public series (18 November 2026)

Detection of the same panel in series other than GSE117469. Bulk values are counts per million from the deposited counts, without filtering, so a gene absent from a sample reads as zero. GSE108726: vascular organoids from induced pluripotent stem cell line NC8, CD31-positive endothelial fraction sorted at day 10 and day 14, one sample each. GSE263425: whole blood vessel organoids from H9 embryonic stem cells, three samples (PubMed 38754427). Endothelial and mural identity genes are listed so that the detection floor of each assay is visible.

| Gene | NC8_Ctrl_CD31_d10 | NC8_Ctrl_CD31_d14 | VO_1 | VO_2 | VO_3 |
|---|---|---|---|---|---|
| PECAM1 | 370.76 | 491.22 | 776.55 | 1253.72 | 566.87 |
| CDH5 | 37.37 | 34.66 | 697.59 | 397.73 | 456.91 |
| VWF | 10.76 | 9.89 | 4.92 | 27.79 | 5.17 |
| PDGFRB | 1.61 | 2.4 | 1054.94 | 566.19 | 639.73 |
| CSPG4 | 2 | 0.86 | 473.41 | 113.45 | 260.81 |
| LPL | 0.62 | 0.96 | 25.52 | 5.04 | 7.8 |
| GPIHBP1 | 0.15 | 0.67 | 0 | 13.4 | 0 |
| CD36 | 8.15 | 7.2 | 305.08 | 78.29 | 104.36 |
| LDLR | 34.6 | 67.79 | 124 | 19.82 | 61.25 |
| VLDLR | 0.31 | 0.29 | 23.01 | 24 | 17.17 |
| LRP1 | 1.15 | 1.73 | 325.73 | 164.55 | 233.91 |
| SCARB1 | 5.46 | 3.55 | 11.79 | 30.85 | 20.55 |
| OLR1 | 0 | 0 | 0 | 0 | 0.18 |
| ANGPTL4 | 80.35 | 69.9 | 95.15 | 111.85 | 51.26 |

Correction of 21 November 2026: the GSE108726 values (first two columns) were recomputed after five htseq-count summary rows were removed from the library size; the earlier values were lower by a factor of 1.4 to 3.4.

### Table S3c. Single-cell detection in blood vessel organoids (GSE164268)

Percentage of cells with at least one count, by population. Blood vessel organoids from H1 embryonic stem cells carrying an inducible NEUROD1 cassette (PubMed 34559998), three samples. Endothelial cells are those with at least one count of both PECAM1 and CDH5, so those two genes read 100% by construction and are not evidence; VWF is the detection floor for an endothelial gene outside the gate. Mural cells are those with at least one count of PDGFRB or CSPG4 and no count of PECAM1. Computed in Python (C4_singlecell_GSE164268.py); an R block for confirmation is deposited alongside it.

| Gene | Population | 45days_induction | 15days_induction | no_induction |
|---|---|---|---|---|
| PECAM1 | endothelial | 100.0 | 100.0 | 100.0 |
| CDH5 | endothelial | 100.0 | 100.0 | 100.0 |
| VWF | endothelial | 12.5 | 18.9 | 27.6 |
| LPL | endothelial | 4.6 | 6.9 | 7.0 |
| GPIHBP1 | endothelial | 23.3 | 21.2 | 13.8 |
| CD36 | endothelial | 12.1 | 18.2 | 9.9 |
| LDLR | endothelial | 10.4 | 14.1 | 9.2 |
| VLDLR | endothelial | 18.8 | 18.7 | 15.7 |
| LRP1 | endothelial | 20.0 | 21.2 | 17.5 |
| SCARB1 | endothelial | 14.6 | 17.4 | 14.1 |
| OLR1 | endothelial | 0.0 | 0.0 | 0.0 |
| ANGPTL4 | endothelial | 66.2 | 61.4 | 58.3 |
| PECAM1 | mural | 0.0 | 0.0 | 0.0 |
| CDH5 | mural | 1.1 | 1.9 | 2.2 |
| VWF | mural | 0.2 | 0.3 | 0.2 |
| LPL | mural | 2.8 | 5.5 | 3.6 |
| GPIHBP1 | mural | 0.1 | 0.0 | 0.1 |
| CD36 | mural | 5.2 | 8.2 | 2.7 |
| LDLR | mural | 5.9 | 6.8 | 5.4 |
| VLDLR | mural | 13.5 | 15.5 | 11.7 |
| LRP1 | mural | 44.4 | 52.6 | 42.1 |
| SCARB1 | mural | 4.8 | 6.6 | 3.6 |
| OLR1 | mural | 0.1 | 0.0 | 0.2 |
| ANGPTL4 | mural | 40.3 | 51.9 | 29.7 |

Cells per population: 45days_induction endothelial 240, mural 5470; 15days_induction endothelial 391, mural 2899; no_induction endothelial 573, mural 4612.


### Table S3d. Values read from the published supplementary tables of Nikolova et al. (2025)

Taken from the supplementary workbooks of Nikolova et al., Cell 2025 (doi:10.1016/j.cell.2025.03.037), which were supplied by the author; no raw data from that study were reanalyzed. Sheet names and file checksums are recorded in the deposit (inputs_manifest_nikolova.csv). Pseudotime dependence is as the authors report it for endothelial cells of human blood vessel organoids; the Pearson correlations are between organoid endothelial transcriptomes and fetal organ endothelium of the Cao reference, as the authors computed them.

| Source | Quantity | Gene | Value | n |
|---|---|---|---|---|
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | PECAM1 | Padj 0 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | CDH5 | Padj 0 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | APOE | Padj 0 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | VWF | Padj 1.23e-28 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | LRP1 | Padj 4.23e-24 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | LPL | Padj 6.25e-80 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | LDLR | Padj 0.232 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | CD36 | Padj 1 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | ANGPTL4 | Padj 1 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | FABP4 | Padj 1 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | AQP1 | Padj 1 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | VLDLR | Padj 1 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | SCARB1 | Padj 1 | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | GPIHBP1 | not in tested set | 15828 |
| Nikolova 2025 mmc1, Timecourse_EC_pt-dep-genes | pseudotime dependence in hBVO endothelial cells | OLR1 | not in tested set | 15828 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Placenta endothelium (organotypic conditions) | - | median 0.176 (min 0.130, max 0.203) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Liver endothelium (organotypic conditions) | - | median 0.115 (min 0.089, max 0.127) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Adrenal endothelium (organotypic conditions) | - | median 0.245 (min 0.234, max 0.266) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Spleen endothelium (organotypic conditions) | - | median 0.195 (min 0.139, max 0.217) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Eye endothelium (organotypic conditions) | - | median 0.226 (min 0.189, max 0.283) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Kidney endothelium (organotypic conditions) | - | median 0.343 (min 0.313, max 0.365) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Intestine endothelium (organotypic conditions) | - | median 0.312 (min 0.247, max 0.376) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Stomach endothelium (organotypic conditions) | - | median 0.320 (min 0.254, max 0.400) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Cerebellum endothelium (organotypic conditions) | - | median 0.363 (min 0.257, max 0.392) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Cerebrum endothelium (organotypic conditions) | - | median 0.346 (min 0.237, max 0.373) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Heart endothelium (organotypic conditions) | - | median 0.310 (min 0.243, max 0.362) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Lung endothelium (organotypic conditions) | - | median 0.353 (min 0.302, max 0.386) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Muscle endothelium (organotypic conditions) | - | median 0.333 (min 0.278, max 0.365) | 12 |
| Nikolova 2025 mmc6, PCC Cao to organotypic hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Pancreas endothelium (organotypic conditions) | - | median 0.428 (min 0.351, max 0.539) | 12 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Placenta endothelium (transcription factor overexpression) | - | median 0.167 (min 0.163, max 0.185) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Liver endothelium (transcription factor overexpression) | - | median 0.096 (min 0.085, max 0.119) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Adrenal endothelium (transcription factor overexpression) | - | median 0.214 (min 0.199, max 0.231) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Spleen endothelium (transcription factor overexpression) | - | median 0.172 (min 0.163, max 0.199) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Eye endothelium (transcription factor overexpression) | - | median 0.236 (min 0.236, max 0.257) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Kidney endothelium (transcription factor overexpression) | - | median 0.326 (min 0.313, max 0.341) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Intestine endothelium (transcription factor overexpression) | - | median 0.318 (min 0.310, max 0.338) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Stomach endothelium (transcription factor overexpression) | - | median 0.357 (min 0.343, max 0.369) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Cerebellum endothelium (transcription factor overexpression) | - | median 0.354 (min 0.352, max 0.378) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Cerebrum endothelium (transcription factor overexpression) | - | median 0.335 (min 0.331, max 0.351) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Heart endothelium (transcription factor overexpression) | - | median 0.283 (min 0.274, max 0.350) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Lung endothelium (transcription factor overexpression) | - | median 0.352 (min 0.344, max 0.380) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Muscle endothelium (transcription factor overexpression) | - | median 0.328 (min 0.317, max 0.351) | 5 |
| Nikolova 2025 mmc6, PCC Cao to TF OE hBVO ECs | Pearson correlation of hBVO endothelial transcriptome with fetal Pancreas endothelium (transcription factor overexpression) | - | median 0.480 (min 0.466, max 0.494) | 5 |

### Table S3e. Lipid-uptake panel in endothelial cells of control, inflammatory and diabetic blood vessel organoids

Computed from the processed single-cell object deposited by Nikolova et al. (Zenodo doi:10.5281/zenodo.14002044, file diabetes_bvo.seurat.rds), using the authors' own cell type labels; no reclustering was performed and no raw data were reprocessed. Percentages are cells with at least one count, pooled within condition; per-sample values are in the deposit. VWF is reported as the detection floor for an endothelial gene in this object.

| Gene | Cell type | Control | Inflammatory | Diabetic |
|---|---|---|---|---|
| PECAM1 | Endothelial | 93.5 | 95 | 97.4 |
| CDH5 | Endothelial | 90.1 | 92.1 | 96.4 |
| VWF | Endothelial | 41.1 | 42.5 | 33.8 |
| LPL | Endothelial | 4.4 | 4.5 | 8.3 |
| GPIHBP1 | Endothelial | 0.3 | 0.6 | 0 |
| CD36 | Endothelial | 13.9 | 15.6 | 11.3 |
| LDLR | Endothelial | 44.7 | 37.3 | 22.7 |
| VLDLR | Endothelial | 7.9 | 13.9 | 9.1 |
| LRP1 | Endothelial | 21.7 | 35.6 | 22.7 |
| SCARB1 | Endothelial | 17.7 | 17.8 | 11.6 |
| OLR1 | Endothelial | 0 | 0 | 0.1 |
| ANGPTL4 | Endothelial | 48.8 | 58.7 | 47.2 |
| PECAM1 | Mural | 8.6 | 8.3 | 2.7 |
| CDH5 | Mural | 7.2 | 6 | 1.7 |
| VWF | Mural | 1.6 | 0.9 | 0.2 |
| LPL | Mural | 4 | 3.4 | 2.7 |
| GPIHBP1 | Mural | 0 | 0 | 0 |
| CD36 | Mural | 16.3 | 9.4 | 13 |
| LDLR | Mural | 34.5 | 22.8 | 24.6 |
| VLDLR | Mural | 8.4 | 6.2 | 5.2 |
| LRP1 | Mural | 67.8 | 74.5 | 75.5 |
| SCARB1 | Mural | 7.7 | 8.3 | 7.3 |
| OLR1 | Mural | 0 | 0.1 | 0.2 |
| ANGPTL4 | Mural | 53.1 | 52.8 | 55.7 |

Cells: Control endothelial 4642, mural 11827; Inflammatory endothelial 2531, mural 13228; Diabetic endothelial 1163, mural 6772. Per-sample endothelial detection of GPIHBP1 was 0.2% and 0.4% in the two control samples, 0.4% to 1.2% in the three inflammatory samples and 0% in all three diabetic samples; LPL was 3.8% and 6.2% in control, 2.3% to 7.4% in inflammatory and 5.5% to 12.8% in diabetic samples, so the diabetic and control ranges overlap and the eight samples cannot support a test.


### Table S3f. Transplanted blood vessel organoids

Detection of the panel in organoid endothelial and mural cells after transplantation into mice, from the processed object tBVO.seurat.rds of Nikolova et al. (Zenodo doi:10.5281/zenodo.14002044), authors' cell type labels, 16,410 cells. Cultured and transplanted organoids come from separate experiments of that study, so the contrast with Table S3e is descriptive.

| Gene | Cell type | All (n) | % detected, all | H9 | NC8 |
|---|---|---|---|---|---|
| PECAM1 | endothelial | 2140 | 99.7 | 99.5 | 100 |
| CDH5 | endothelial | 2140 | 99.6 | 99.6 | 99.7 |
| VWF | endothelial | 2140 | 87.6 | 86.1 | 89.7 |
| LPL | endothelial | 2140 | 3.1 | 3.3 | 2.9 |
| GPIHBP1 | endothelial | 2140 | 58.1 | 72.1 | 39.3 |
| CD36 | endothelial | 2140 | 38.9 | 32 | 48.2 |
| LDLR | endothelial | 2140 | 53 | 47.1 | 61 |
| VLDLR | endothelial | 2140 | 9.4 | 8.2 | 11.1 |
| LRP1 | endothelial | 2140 | 2.5 | 2.8 | 2.2 |
| SCARB1 | endothelial | 2140 | 14.8 | 15 | 14.6 |
| OLR1 | endothelial | 2140 | 0 | 0 | 0 |
| ANGPTL4 | endothelial | 2140 | 15.5 | 7.6 | 26.1 |
| PECAM1 | mural | 14188 | 1.5 | 1.5 | 1.3 |
| CDH5 | mural | 14188 | 1.3 | 1.3 | 1.3 |
| VWF | mural | 14188 | 0.8 | 0.8 | 0.7 |
| LPL | mural | 14188 | 1.9 | 2.1 | 0.8 |
| GPIHBP1 | mural | 14188 | 0.2 | 0.2 | 0.1 |
| CD36 | mural | 14188 | 8.4 | 9 | 3.9 |
| LDLR | mural | 14188 | 39 | 37.4 | 50.2 |
| VLDLR | mural | 14188 | 18.1 | 18.3 | 16.9 |
| LRP1 | mural | 14188 | 82.7 | 82 | 87.3 |
| SCARB1 | mural | 14188 | 8.5 | 8.6 | 7.6 |
| OLR1 | mural | 14188 | 0 | 0 | 0.1 |
| ANGPTL4 | mural | 14188 | 28.6 | 24.9 | 54 |
## Supplementary Methods S4 and Table S4. Power by simulation (projection, not an estimate)

Two exposure classes; k serum donors per class; two differentiation batches per donor; m organoids per batch; standardized endpoint (basement membrane thickness) with total variance 1 split between donor, batch (0.1) and organoid; difference d = 0.8. Each scenario was simulated 1,000 times (seed 20261117) and analyzed by a two-sample t test on donor means, which is exact for a balanced nested design. Variance shares are scenarios: no published variance decomposition for blood vessel organoid morphometry was found. The donor shares of 0.1, 0.3 and 0.5 bracket the 5% to 46% of induced pluripotent stem cell phenotype variance that arose between donors in the HipSci collection (Kilpinen H, et al. Nature. 2017;546:370–375. doi:10.1038/nature22403; corrigendum doi:10.1038/nature23012). That estimate concerns stem cell donors, not serum donors, and is used as the closest available analogue. Power is given with its Monte Carlo 95% CI.

| Between-donor share | Organoids per batch | Donors per class | Power (Monte Carlo 95% CI) |
|---|---|---|---|
| 0.1 | 5 | 4 | 0.511 (0.480 to 0.542) |
| 0.3 | 5 | 4 | 0.313 (0.284 to 0.342) |
| 0.5 | 5 | 4 | 0.247 (0.220 to 0.274) |
| 0.1 | 15 | 4 | 0.603 (0.573 to 0.633) |
| 0.3 | 15 | 4 | 0.364 (0.334 to 0.394) |
| 0.5 | 15 | 4 | 0.267 (0.240 to 0.294) |
| 0.1 | 5 | 6 | 0.754 (0.727 to 0.781) |
| 0.3 | 5 | 6 | 0.504 (0.473 to 0.535) |
| 0.5 | 5 | 6 | 0.363 (0.333 to 0.393) |
| 0.1 | 15 | 6 | 0.840 (0.817 to 0.863) |
| 0.3 | 15 | 6 | 0.554 (0.523 to 0.585) |
| 0.5 | 15 | 6 | 0.368 (0.338 to 0.398) |
| 0.1 | 5 | 8 | 0.852 (0.830 to 0.874) |
| 0.3 | 5 | 8 | 0.645 (0.615 to 0.675) |
| 0.5 | 5 | 8 | 0.506 (0.475 to 0.537) |
| 0.1 | 15 | 8 | 0.940 (0.925 to 0.955) |
| 0.3 | 15 | 8 | 0.658 (0.629 to 0.687) |
| 0.5 | 15 | 8 | 0.528 (0.497 to 0.559) |
| 0.1 | 5 | 10 | 0.940 (0.925 to 0.955) |
| 0.3 | 5 | 10 | 0.744 (0.717 to 0.771) |
| 0.5 | 5 | 10 | 0.593 (0.563 to 0.623) |
| 0.1 | 15 | 10 | 0.976 (0.967 to 0.985) |
| 0.3 | 15 | 10 | 0.774 (0.748 to 0.800) |
| 0.5 | 15 | 10 | 0.624 (0.594 to 0.654) |
| 0.1 | 5 | 12 | 0.970 (0.959 to 0.981) |
| 0.3 | 5 | 12 | 0.859 (0.837 to 0.881) |
| 0.5 | 5 | 12 | 0.670 (0.641 to 0.699) |
| 0.1 | 15 | 12 | 0.992 (0.986 to 0.998) |
| 0.3 | 15 | 12 | 0.856 (0.834 to 0.878) |
| 0.5 | 15 | 12 | 0.709 (0.681 to 0.737) |
| 0.1 | 5 | 15 | 0.992 (0.986 to 0.998) |
| 0.3 | 5 | 15 | 0.912 (0.894 to 0.930) |
| 0.5 | 5 | 15 | 0.764 (0.738 to 0.790) |
| 0.1 | 15 | 15 | 1.000 (1.000 to 1.000) |
| 0.3 | 15 | 15 | 0.930 (0.914 to 0.946) |
| 0.5 | 15 | 15 | 0.807 (0.783 to 0.831) |
| 0.1 | 5 | 20 | 0.998 (0.995 to 1.000) |
| 0.3 | 5 | 20 | 0.971 (0.961 to 0.981) |
| 0.5 | 5 | 20 | 0.881 (0.861 to 0.901) |
| 0.1 | 15 | 20 | 1.000 (1.000 to 1.000) |
| 0.3 | 15 | 20 | 0.977 (0.968 to 0.986) |
| 0.5 | 15 | 20 | 0.892 (0.873 to 0.911) |

Exact power (noncentral t distribution on donor means, same design): the smallest number of donors per class reaching 80% power was 7, 12 and 16 for donor shares of 0.1, 0.3 and 0.5 with 10 organoids per donor, and 6, 11 and 15 with 30 organoids per donor (D_power_exact.csv). At a donor share of 0.3 and 10 organoids per donor, exact power was 0.796 with 11 donors and 0.833 with 12. Simulated values agree within Monte Carlo error; the simulation grid (4, 6, 8, 10, 12, 15 and 20 donors) is coarser than the exact search (4 to 25).


Sensitivity around the central scenario (donor share 0.3, batch share 0.1, 5 organoids per batch), with both shares halved or doubled:

| Factor applied to variance shares | Donors per class | Power (Monte Carlo 95% CI) |
|---|---|---|
| 0.5 | 8 | 0.832 (0.809 to 0.855) |
| 1 | 8 | 0.665 (0.636 to 0.694) |
| 2 | 8 | 0.416 (0.385 to 0.447) |
| 0.5 | 10 | 0.912 (0.894 to 0.930) |
| 1 | 10 | 0.773 (0.747 to 0.799) |
| 2 | 10 | 0.502 (0.471 to 0.533) |
| 0.5 | 12 | 0.959 (0.947 to 0.971) |
| 1 | 12 | 0.828 (0.805 to 0.851) |
| 2 | 12 | 0.623 (0.593 to 0.653) |
| 0.5 | 15 | 0.986 (0.979 to 0.993) |
| 1 | 15 | 0.909 (0.891 to 0.927) |
| 2 | 15 | 0.706 (0.678 to 0.734) |

Sensitivity to the between-batch share (exact power). Differentiation batch was the largest source of transcriptional variation in kidney organoids (Phipson B, et al. Nat Methods. 2019;16:79–87. doi:10.1038/s41592-018-0253-2), so the batch share was raised to 0.2 and 0.3 (D_power_batch_sensitivity.R). Smallest number of serum donors per class for 80% power, two batches of 5 organoids per donor:

| Between-donor share | Batch share 0.1 | Batch share 0.2 | Batch share 0.3 |
|---|---|---|---|
| 0.1 | 7 | 8 | 9 |
| 0.3 | 12 | 13 | 14 |
| 0.5 | 16 | 17 | 18 |

The first experiment in the main text is sized at 14 donors per class, the requirement at a donor share of 0.3 and a batch share of 0.3. Blocking differentiation batches across exposure classes removes the batch term from the class contrast.


## Supplementary Methods S5. Falsification thresholds for Analyses A and B

The thresholds for Analyses A and B were fixed on 17 November 2026, after the results were known, and were not prespecified. Analysis A: the claim that automated image analysis is a minority practice is falsified if the lower Wilson 95% bound of the automated proportion is 50% or more; the observed proportion was 21 of 63 (33.3%, 95% CI 22.9 to 45.6), and the verdict is the same for any threshold above 45.6%. Analysis B: AIP tracks an organ axis if the adjusted difference has a 95% CI above 0 and a point estimate of at least 0.07 in both NHANES cycles; 0.07 is half the width of the medium-risk AIP band, 0.10 to 0.24 (Dobiasova M. Vnitr Lek. 2006;52:64–71. PMID: 16526201). Lipid-free stage and MASLD met the criterion and chronic kidney disease did not; these primary verdicts are the same for any minimum from 0 to 0.104.


## Supplementary Methods S6. Held-out-sample classifier on public organoid data

Purpose: to test, on public data, the stage of the proposed loop in which a classifier separates exposure classes and its attribution is read as a hypothesis. Data: 5,805 endothelial cells (authors' labels) from two control and three diabetic samples in diabetes_bvo.seurat.rds (Nikolova et al., Zenodo doi:10.5281/zenodo.14002044). Counts were normalized to 10,000 per cell and log-transformed; the 2,000 most dispersed genes, excluding mitochondrial and ribosomal genes, were selected and scaled inside each training fold; the model was L2-penalized logistic regression (C = 0.01, balanced class weights; scikit-learn). Two validation schemes were compared: five-fold cross-validation with cells held out, and leave-one-sample-out with every cell of one sample held out. The null distribution for the second scheme is exact: the analysis was repeated for all ten ways of labeling two of the five samples as control.

Result: area under the curve 0.992 with cells held out and 0.753 with samples held out (pooled held-out predictions). The true labeling ranked 2 of 10 (exact permutation p 0.2); the labeling that grouped two diabetic samples as control separated better. Mean predicted probability of the diabetic class per held-out sample:

| Held-out sample | Condition | Cells | Mean predicted probability, diabetic |
|---|---|---|---|
| Control1 | Control | 3497 | 0.332 |
| Control2 | Control | 1145 | 0.104 |
| Diabetic1 | Diabetic | 531 | 0.347 |
| Diabetic2 | Diabetic | 499 | 0.818 |
| Diabetic3 | Diabetic | 133 | 0.957 |

Interpretation: between-sample structure accounts for most of the apparent separation, and five samples cannot support gene-level attribution; the coefficients are deposited for transparency (C8_attribution_coefficients.csv) and are not interpreted. The analysis is in transcript space on cultured organoids, and is offered as an illustration of the validation design that an image-based classifier on patient serum would need, in which donors, not cells or organoids, are held out.

## Supplementary Methods S7 and Table S5. Additional statistics computed from the result tables (20 November 2026)

These analyses use only the result tables already deposited and add no raw data. They were computed in Python (script E_additional_statistics.py); they were specified after the main results were known and are reported as descriptive.

Census time trend. Among the 63 included studies with full text, use of automated image analysis (readout S or P) was regressed on publication year by logistic regression, and a Cochran-Armitage trend test was evaluated by permutation (200,000 draws, seed 20261120; two-sided p as twice the smaller tail). Counts in 2019 to 2022 are small (1, 2, 2 and 3 studies).

NHANES pooling. The two cycles are independent samples, so each contrast was pooled by fixed-effect inverse-variance weighting. In the version reported here (Analysis B3), cycles are pooled with the model standard errors; an earlier pooling recovered standard errors from the confidence limits and used a covariate that was later corrected (Supplementary Methods S11). Heterogeneity is reported as Cochran Q with one degree of freedom. The pooled interval was compared with the 0.07 threshold of Supplementary Methods S5.

GPIHBP1 by sample. For each sample of the diabetes and transplantation objects of Nikolova et al., the count of endothelial cells with at least one GPIHBP1 read was reconstructed from the deposited percentage and cell number, and a Wilson 95% confidence interval was computed. Cultured and transplanted samples with at least 100 endothelial cells (8 and 3) were compared by an exact two-sided Wilcoxon rank-sum test with samples as units; with 8 and 3 samples the smallest attainable two-sided p value is 0.012. The cultured and transplanted organoids come from separate experiments, so the comparison remains descriptive.

### Table S5a. Automated image analysis by publication year (full-text studies, coding v1.2)

| year | included | fulltext | automated |
|---|---|---|---|
| 2019 | 1 | 1 | 0 |
| 2020 | 2 | 2 | 0 |
| 2021 | 2 | 2 | 1 |
| 2022 | 3 | 3 | 2 |
| 2023 | 8 | 6 | 3 |
| 2024 | 15 | 13 | 2 |
| 2025 | 24 | 15 | 4 |
| 2026 | 36 | 19 | 6 |

| outcome | n | events | odds_ratio_per_year | lo | hi | p |
|---|---|---|---|---|---|---|
| automated readout (S or P), full-text studies | 61 | 18 | 0.987 | 0.715 | 1.362 | 0.935 |

The values for coding v1.1 (21 of 63; odds ratio 0.98, 0.72 to 1.33) are superseded.

### Table S5b. AIP contrasts in two NHANES cycles and pooled (Analysis B3, 21 November 2026)

The pooled columns of this table use inverse-variance weighting with normal intervals. The main text reports the combined-design estimates of Supplementary Table S10b, which use the design degrees of freedom and are slightly wider.

The cardiometabolic covariate excludes lipid and kidney criteria, the MASLD contrast compares MASLD with no steatotic liver disease, and the three axes are counted without overlap (Supplementary Methods S11). Cycles are pooled with the model standard errors.

| model | beta_2017_2020 | lo_2017_2020 | hi_2017_2020 | beta_2021_2023 | lo_2021_2023 | hi_2021_2023 | pooled | pooled_lo | pooled_hi | Q_p |
|---|---|---|---|---|---|---|---|---|---|---|
| AIP, CKD vs not, adjusted age and sex | 0.058 | 0.004 | 0.111 | 0.065 | 0.005 | 0.124 | 0.061 | 0.024 | 0.098 | 0.847 |
| AIP, CKD vs not, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria | 0.033 | -0.020 | 0.086 | 0.044 | -0.017 | 0.104 | 0.038 | 0.002 | 0.075 | 0.780 |
| AIP, CKD vs not, mutually adjusted for MASLD (Other SLD excluded) | 0.023 | -0.025 | 0.070 | 0.026 | -0.026 | 0.078 | 0.024 | -0.008 | 0.056 | 0.919 |
| AIP, MASLD vs no SLD, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria | 0.247 | 0.202 | 0.292 | 0.233 | 0.184 | 0.282 | 0.240 | 0.210 | 0.271 | 0.642 |
| AIP, MASLD vs no SLD, mutually adjusted for CKD | 0.247 | 0.201 | 0.292 | 0.232 | 0.183 | 0.281 | 0.239 | 0.209 | 0.270 | 0.636 |
| AIP, cardiometabolic axis (no lipid or kidney criteria), mutually adjusted | 0.080 | 0.032 | 0.127 | 0.075 | 0.038 | 0.112 | 0.077 | 0.050 | 0.103 | 0.866 |
| AIP per additional axis, three non-overlapping axes | 0.130 | 0.108 | 0.153 | 0.124 | 0.103 | 0.144 | 0.127 | 0.113 | 0.141 | 0.657 |
| AIP, CKD vs not, participants with blood pressure assessed | 0.035 | -0.019 | 0.088 | 0.042 | -0.021 | 0.105 | 0.038 | 0.001 | 0.076 | 0.847 |
| AIP, MASLD vs no SLD, participants with blood pressure assessed | 0.244 | 0.195 | 0.293 | 0.231 | 0.182 | 0.279 | 0.237 | 0.205 | 0.269 | 0.674 |
| AIP per lipid-free stage, participants with blood pressure assessed | 0.108 | 0.085 | 0.131 | 0.104 | 0.082 | 0.126 | 0.106 | 0.091 | 0.120 | 0.787 |
| AIP, MASLD vs no SLD, participants with alcohol intake reported | 0.249 | 0.202 | 0.297 | 0.238 | 0.185 | 0.291 | 0.244 | 0.211 | 0.276 | 0.727 |
| AIP per lipid-free stage (unchanged from Analysis B) | 0.106 | 0.084 | 0.128 | 0.104 | 0.081 | 0.127 | 0.105 | 0.091 | 0.120 | 0.893 |
| AIP, steatosis by CAP alone (302 dB/m or more) vs none, adjusted age, sex, cardiometabolic axis without lipid or kidney criteria | 0.243 | 0.198 | 0.288 | 0.229 | 0.184 | 0.273 | 0.236 | 0.207 | 0.265 | 0.622 |

Three-axis prevalence: 4.2% (3.3 to 5.1; 159 participants) in 2017 to March 2020 and 3.5% (2.6 to 4.4; 108 participants) in August 2021 to August 2023. Survey-weighted mean AIP by number of non-overlapping axes (0, 1, 2, 3): -0.223, -0.094, 0.030 and 0.175 in 2017 to March 2020 (1,112, 1,226, 821 and 159 participants) and -0.182, -0.066, 0.060 and 0.219 in August 2021 to August 2023 (845, 944, 563 and 108 participants). The axis tables of Table S2 use the earlier, overlapping definition and are superseded by this table.

### Table S5c. GPIHBP1 detection in endothelial cells by sample

| setting | condition | sample | n_endothelial_cells | k_detected_reconstructed_from_pct | pct | wilson_lo | wilson_hi |
|---|---|---|---|---|---|---|---|
| cultured | Control | Control1 | 3497 | 7 | 0.2 | 0.1 | 0.41 |
| cultured | Control | Control2 | 1145 | 5 | 0.44 | 0.19 | 1.02 |
| cultured | Inflammatory | Inflammatory1 | 1277 | 6 | 0.47 | 0.22 | 1.02 |
| cultured | Inflammatory | Inflammatory2 | 569 | 7 | 1.23 | 0.6 | 2.52 |
| cultured | Inflammatory | Inflammatory3 | 685 | 3 | 0.44 | 0.15 | 1.28 |
| cultured | Diabetic | Diabetic1 | 531 | 0 | 0.0 | 0.0 | 0.72 |
| cultured | Diabetic | Diabetic2 | 499 | 0 | 0.0 | 0.0 | 0.76 |
| cultured | Diabetic | Diabetic3 | 133 | 0 | 0.0 | 0.0 | 2.81 |
| transplanted | Transplanted | MF1_1 | 6 | 5 | 83.33 | 43.65 | 96.99 |
| transplanted | Transplanted | MF1_2 | 2 | 1 | 50.0 | 9.45 | 90.55 |
| transplanted | Transplanted | NSG_marker-pos_1 | 707 | 389 | 55.02 | 51.34 | 58.65 |
| transplanted | Transplanted | NSG_marker-pos_2 | 661 | 403 | 60.97 | 57.2 | 64.61 |
| transplanted | Transplanted | NSG_marker-pos_3 | 746 | 436 | 58.45 | 54.87 | 61.93 |
| transplanted | Transplanted | NSG | 18 | 10 | 55.56 | 33.72 | 75.44 |

| comparison | n_cultured_samples | n_transplanted_samples | min_cells_per_sample | cultured_range_pct | transplanted_range_pct | test | U | exact_two_sided_p |
|---|---|---|---|---|---|---|---|---|
| GPIHBP1 detection, transplanted vs cultured organoid endothelium, samples as units | 8 | 3 | 100 | 0.0 to 1.2 | 55.0 to 61.0 | Wilcoxon rank-sum, exact | 24.0 | 0.0121 |

## Supplementary Methods S8 and Table S6. Secondary NHANES analyses (20 November 2026)

These analyses use the same analytic samples, staging and survey design as Supplementary Methods S2 (script B2_nhanes_extensions.R, which sources the main script unchanged) and were specified after the main results were known. Each lipid marker and each organ measure was standardized to the survey-weighted mean and standard deviation of the analytic sample of its cycle. Marker comparison: each standardized marker was regressed on MASLD and chronic kidney disease together, with age, sex and the cardiometabolic axis defined without lipid criteria. Triglycerides were log transformed; remnant cholesterol is total minus HDL minus LDL cholesterol, with LDL by the NIH equation as released by NHANES. Organ measures: AIP was regressed on controlled attenuation parameter, log2 liver stiffness, estimated glomerular filtration rate and log2 urine albumin-to-creatinine ratio, each in standard deviation units, singly and in one model. Effect modification: the MASLD and chronic kidney disease contrasts were estimated within strata of sex, Mexican American ethnicity and diabetes, and interaction was tested with a Wald test on the product term. Sensitivity: participants who reported currently taking prescribed cholesterol medicine (BPQ100D in 2017 to March 2020; BPQ101D in 2021 to 2023) were excluded. Cycles were pooled as in Supplementary Methods S7. No correction for multiple comparisons was applied; the analyses are descriptive.

Version 1.1 (21 November 2026): covariate and comparator as in Table S5b.

### Table S6a. Lipid markers (standard deviation units) with MASLD and chronic kidney disease

| model | beta_2017_2020 | lo_2017_2020 | hi_2017_2020 | beta_2021_2023 | lo_2021_2023 | hi_2021_2023 | pooled | pooled_lo | pooled_hi | Q_p |
|---|---|---|---|---|---|---|---|---|---|---|
| AIP (SD units), MASLD vs not | 0.737 | 0.602 | 0.872 | 0.761 | 0.600 | 0.922 | 0.748 | 0.653 | 0.842 | 0.800 |
| AIP (SD units), CKD vs not | 0.067 | -0.075 | 0.210 | 0.085 | -0.085 | 0.255 | 0.075 | -0.025 | 0.175 | 0.864 |
| logTG (SD units), MASLD vs not | 0.665 | 0.516 | 0.815 | 0.727 | 0.574 | 0.880 | 0.698 | 0.600 | 0.795 | 0.533 |
| logTG (SD units), CKD vs not | 0.017 | -0.143 | 0.176 | 0.072 | -0.079 | 0.223 | 0.048 | -0.052 | 0.147 | 0.588 |
| remnant (SD units), MASLD vs not | 0.609 | 0.438 | 0.781 | 0.691 | 0.490 | 0.892 | 0.647 | 0.528 | 0.766 | 0.504 |
| remnant (SD units), CKD vs not | 0.018 | -0.102 | 0.138 | 0.136 | -0.056 | 0.329 | 0.055 | -0.039 | 0.149 | 0.253 |
| nonHDL (SD units), MASLD vs not | 0.281 | 0.164 | 0.398 | 0.393 | 0.280 | 0.505 | 0.343 | 0.269 | 0.416 | 0.137 |
| nonHDL (SD units), CKD vs not | -0.284 | -0.390 | -0.178 | -0.208 | -0.388 | -0.028 | -0.262 | -0.346 | -0.178 | 0.427 |
| LDL (SD units), MASLD vs not | 0.094 | -0.016 | 0.204 | 0.193 | 0.038 | 0.347 | 0.130 | 0.048 | 0.213 | 0.258 |
| LDL (SD units), CKD vs not | -0.342 | -0.464 | -0.221 | -0.298 | -0.494 | -0.102 | -0.329 | -0.424 | -0.233 | 0.673 |
| HDL (SD units), MASLD vs not | -0.579 | -0.676 | -0.482 | -0.515 | -0.646 | -0.384 | -0.554 | -0.626 | -0.483 | 0.390 |
| HDL (SD units), CKD vs not | -0.136 | -0.262 | -0.010 | -0.039 | -0.265 | 0.186 | -0.111 | -0.212 | -0.009 | 0.411 |

### Table S6b. AIP per standard deviation of each organ measure

| model | beta_2017_2020 | lo_2017_2020 | hi_2017_2020 | beta_2021_2023 | lo_2021_2023 | hi_2021_2023 | pooled | pooled_lo | pooled_hi | Q_p |
|---|---|---|---|---|---|---|---|---|---|---|
| AIP per SD of CAP, single organ measure | 0.138 | 0.118 | 0.157 | 0.122 | 0.099 | 0.145 | 0.131 | 0.117 | 0.144 | 0.256 |
| AIP per SD of log2LSM, single organ measure | 0.030 | 0.015 | 0.044 | 0.031 | 0.018 | 0.045 | 0.031 | 0.022 | 0.040 | 0.840 |
| AIP per SD of egfr, single organ measure | 0.015 | -0.012 | 0.043 | 0.022 | -0.006 | 0.050 | 0.019 | 0.001 | 0.037 | 0.718 |
| AIP per SD of log2ACR, single organ measure | 0.027 | 0.009 | 0.045 | 0.033 | 0.012 | 0.053 | 0.030 | 0.017 | 0.042 | 0.665 |
| AIP per SD of CAP, joint model | 0.141 | 0.119 | 0.163 | 0.121 | 0.096 | 0.146 | 0.131 | 0.117 | 0.146 | 0.201 |
| AIP per SD of log2LSM, joint model | -0.009 | -0.026 | 0.008 | -0.007 | -0.019 | 0.006 | -0.007 | -0.016 | 0.001 | 0.802 |
| AIP per SD of egfr, joint model | -0.007 | -0.030 | 0.017 | 0.010 | -0.014 | 0.033 | 0.002 | -0.012 | 0.017 | 0.281 |
| AIP per SD of log2ACR, joint model | 0.027 | 0.011 | 0.044 | 0.025 | 0.004 | 0.045 | 0.026 | 0.015 | 0.038 | 0.809 |

### Table S6c. Contrasts within strata

| model | beta_2017_2020 | lo_2017_2020 | hi_2017_2020 | beta_2021_2023 | lo_2021_2023 | hi_2021_2023 | pooled | pooled_lo | pooled_hi | Q_p | p_interaction_2017_2020 | p_interaction_2021_2023 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AIP, masld vs not, female = FALSE | 0.251 | 0.192 | 0.309 | 0.231 | 0.177 | 0.284 | 0.239 | 0.203 | 0.275 | 0.593 | 0.829 | 0.761 |
| AIP, masld vs not, female = TRUE | 0.246 | 0.182 | 0.310 | 0.235 | 0.178 | 0.293 | 0.240 | 0.201 | 0.279 | 0.787 | 0.829 | 0.761 |
| AIP, ckd vs not, female = FALSE | 0.044 | -0.056 | 0.144 | 0.035 | -0.047 | 0.117 | 0.038 | -0.020 | 0.096 | 0.883 | 0.812 | 0.288 |
| AIP, ckd vs not, female = TRUE | 0.025 | -0.023 | 0.074 | 0.057 | -0.014 | 0.129 | 0.036 | -0.001 | 0.073 | 0.429 | 0.812 | 0.288 |
| AIP, masld vs not, Mexican American = FALSE | 0.243 | 0.194 | 0.292 | 0.239 | 0.190 | 0.288 | 0.241 | 0.209 | 0.273 | 0.910 | 0.418 | 0.013 |
| AIP, masld vs not, Mexican American = TRUE | 0.242 | 0.184 | 0.300 | 0.124 | 0.042 | 0.206 | 0.198 | 0.156 | 0.240 | 0.007 | 0.418 | 0.013 |
| AIP, ckd vs not, Mexican American = FALSE | 0.024 | -0.034 | 0.082 | 0.033 | -0.033 | 0.100 | 0.028 | -0.012 | 0.069 | 0.822 | 0.275 | 0.288 |
| AIP, ckd vs not, Mexican American = TRUE | 0.074 | -0.039 | 0.186 | 0.144 | -0.080 | 0.367 | 0.090 | 0.001 | 0.179 | 0.516 | 0.275 | 0.288 |
| AIP, masld vs not, diabetes = FALSE | 0.230 | 0.174 | 0.286 | 0.207 | 0.164 | 0.249 | 0.215 | 0.184 | 0.245 | 0.485 | 0.644 | 0.260 |
| AIP, masld vs not, diabetes = TRUE | 0.202 | 0.129 | 0.275 | 0.240 | 0.154 | 0.326 | 0.219 | 0.167 | 0.270 | 0.471 | 0.644 | 0.260 |
| AIP, ckd vs not, diabetes = FALSE | -0.046 | -0.104 | 0.012 | 0.008 | -0.060 | 0.077 | -0.022 | -0.063 | 0.019 | 0.195 | 0.064 | 0.848 |
| AIP, ckd vs not, diabetes = TRUE | 0.057 | -0.020 | 0.135 | 0.016 | -0.109 | 0.141 | 0.045 | -0.017 | 0.106 | 0.546 | 0.064 | 0.848 |

### Table S6d. Participants not taking prescribed cholesterol medicine

| model | beta_2017_2020 | lo_2017_2020 | hi_2017_2020 | beta_2021_2023 | lo_2021_2023 | hi_2021_2023 | pooled | pooled_lo | pooled_hi | Q_p |
|---|---|---|---|---|---|---|---|---|---|---|
| AIP, MASLD vs not, no prescribed cholesterol medicine | 0.253 | 0.202 | 0.305 | 0.230 | 0.169 | 0.291 | 0.243 | 0.207 | 0.279 | 0.531 |
| AIP, CKD vs not, no prescribed cholesterol medicine | 0.006 | -0.050 | 0.062 | 0.015 | -0.065 | 0.095 | 0.009 | -0.033 | 0.052 | 0.845 |
| AIP per lipid-free stage, no prescribed cholesterol medicine | 0.109 | 0.081 | 0.136 | 0.100 | 0.075 | 0.124 | 0.103 | 0.087 | 0.120 | 0.601 |

## Supplementary Methods S9 and Table S7. Verification in R of values first computed in Python

The additional statistics (Supplementary Methods S7), the classifier (Supplementary Methods S6) and the single-cell detection in GSE164268 (Table S3c) were first computed in Python. Each was recomputed independently in R 4.3.3 (scripts V_verify_in_R.R and V_C4_GSE164268_in_R.R): logistic regression with glm, pooling with metafor, the exact Wilcoxon test with coin, and the classifier with glmnet (ridge logistic regression, lambda equal to 1/(C n) with C = 0.01, class weights balanced, same gene selection and scaling inside each training fold). Two points arose. The exact Wilcoxon test must come from a conditional test that handles ties, because three cultured samples are tied at zero and the default R function then returns a normal approximation (0.018 instead of the exact 0.012). The permutation p value of the trend test is defined as twice the smaller tail, because the statistic is an integer and a rule based on distance from an estimated mean is unstable. The 45 gene-by-sample detection values of GSE164268 were identical in R and Python.

| item | python | R | abs_diff | tolerance | agrees |
|---|---|---|---|---|---|
| E1 odds ratio per year | 0.9750 | 0.9751 | 0.0001 | 0.0010 | TRUE |
| E1 OR lower | 0.7150 | 0.7151 | 0.0001 | 0.0010 | TRUE |
| E1 OR upper | 1.3300 | 1.3296 | 0.0004 | 0.0010 | TRUE |
| E1 Cochran-Armitage permutation p (twice the smaller tail) | 0.9231 | 0.9231 | 0 | 0.0100 | TRUE |
| E1 Cochran-Armitage asymptotic p (prop.trend.test) against permutation p | 0.9231 | 0.8733 | 0.0498 | 0.1500 | TRUE |
| E2 pooled Per lipid-free CKM stage | 0.1050 | 0.1051 | 0.0001 | 0.0010 | TRUE |
| E2 pooled lower Per lipid-free CKM stage | 0.0890 | 0.0894 | 0.0004 | 0.0010 | TRUE |
| E2 pooled upper Per lipid-free CKM stage | 0.1210 | 0.1208 | 0.0002 | 0.0010 | TRUE |
| E2 Q p Per lipid-free CKM stage | 0.9010 | 0.9013 | 0.0003 | 0.0010 | TRUE |
| E2 pooled Per additional lipid-free CKLM axis | 0.1150 | 0.1154 | 0.0004 | 0.0010 | TRUE |
| E2 pooled lower Per additional lipid-free CKLM axis | 0.1010 | 0.1007 | 0.0003 | 0.0010 | TRUE |
| E2 pooled upper Per additional lipid-free CKLM axis | 0.1300 | 0.1301 | 0.0001 | 0.0010 | TRUE |
| E2 Q p Per additional lipid-free CKLM axis | 0.7060 | 0.7065 | 0.0005 | 0.0010 | TRUE |
| E2 pooled MASLD vs no MASLD | 0.2440 | 0.2438 | 0.0002 | 0.0010 | TRUE |
| E2 pooled lower MASLD vs no MASLD | 0.2100 | 0.2105 | 0.0005 | 0.0010 | TRUE |
| E2 pooled upper MASLD vs no MASLD | 0.2770 | 0.2771 | 0.0001 | 0.0010 | TRUE |
| E2 Q p MASLD vs no MASLD | 0.6390 | 0.6390 | 0.0000 | 0.0010 | TRUE |
| E2 pooled Steatosis by CAP alone vs none | 0.2390 | 0.2389 | 0.0001 | 0.0010 | TRUE |
| E2 pooled lower Steatosis by CAP alone vs none | 0.2070 | 0.2071 | 0.0001 | 0.0010 | TRUE |
| E2 pooled upper Steatosis by CAP alone vs none | 0.2710 | 0.2707 | 0.0003 | 0.0010 | TRUE |
| E2 Q p Steatosis by CAP alone vs none | 0.6210 | 0.6209 | 0.0001 | 0.0010 | TRUE |
| E2 pooled CKD (KDIGO moderate or higher) vs none | 0.0170 | 0.0168 | 0.0002 | 0.0010 | TRUE |
| E2 pooled lower CKD (KDIGO moderate or higher) vs none | -0.0250 | -0.0248 | 0.0002 | 0.0010 | TRUE |
| E2 pooled upper CKD (KDIGO moderate or higher) vs none | 0.0590 | 0.0585 | 0.0005 | 0.0010 | TRUE |
| E2 Q p CKD (KDIGO moderate or higher) vs none | 0.7280 | 0.7283 | 0.0003 | 0.0010 | TRUE |
| E3 exact Wilcoxon p | 0.0121 | 0.0121 | 0.0000 | 0.0005 | TRUE |
| E3 Wilson lower, first sample | 0.1000 | 0.0970 | 0.0030 | 0.0100 | TRUE |
| E3 Wilson upper, first sample | 0.4100 | 0.4126 | 0.0026 | 0.0100 | TRUE |
| C8 AUC, whole samples held out | 0.7530 | 0.7522 | 0.0008 | 0.0200 | TRUE |
| C8 rank of true labeling among 10 | 2 | 2 | 0 | 0 | TRUE |
| C8 exact permutation p | 0.2000 | 0.2000 | 0 | 0 | TRUE |
| C8 mean predicted probability, Control1 | 0.3320 | 0.3320 | 0.0000 | 0.0500 | TRUE |
| C8 mean predicted probability, Control2 | 0.1040 | 0.1036 | 0.0004 | 0.0500 | TRUE |
| C8 mean predicted probability, Diabetic1 | 0.3470 | 0.3458 | 0.0012 | 0.0500 | TRUE |
| C8 mean predicted probability, Diabetic2 | 0.8180 | 0.8182 | 0.0002 | 0.0500 | TRUE |
| C8 mean predicted probability, Diabetic3 | 0.9570 | 0.9574 | 0.0004 | 0.0500 | TRUE |
| C8b AUC, cells held out (5-fold) | 0.9920 | 0.9921 | 0.0001 | 0.0100 | TRUE |

## Supplementary Methods S10 and Table S8. Recoding of the included studies by a second model (20 November 2026)

The 94 studies included in the census were recoded once by a different large language model, claude-sonnet-5-5, through the Anthropic Message Batches API (batch msgbatch_018aHsQDWTcrds2D8imBLYbP, 20 November 2026). The model received the codebook with clarification v1.1 and, for each study, the same source as the deposited coding: the full text for 63 studies and the PubMed abstract for 30; one included record has no abstract in PubMed and was not recoded. The model had no access to the deposited coding. Every value was returned with a verbatim quotation, which the pipeline checked against the source text (638 of 664 quotations were found verbatim). The request parameters, prompt and its SHA-256, model identifier returned by the API, batch and message identifiers and token counts are deposited (F_cross_model_recheck). Agreement with the deposited adjudicated coding was computed in R (psych::cohen.kappa). The deposited coding was not changed by this run, and the disagreements were not adjudicated. This is agreement between two models of one developer under one codebook; it is not verification by a person. The second model would have excluded one included study (PMID 37969757, a protocol article); from abstracts alone it did not state an inclusion decision for 20 studies.

### Table S8a. Agreement between the deposited coding and the second model

| field | set | n | agree | pct_agree | kappa | kappa_lo | kappa_hi |
|---|---|---|---|---|---|---|---|
| readout category (Q, M, S, P, NR) | 63 full-text studies | 63 | 56 | 88.9 | 0.845 | 0.738 | 0.952 |
| automated image analysis (S or P) vs other | 63 full-text studies | 63 | 59 | 93.7 | 0.85 | 0.709 | 0.991 |
| blinding reported | 63 full-text studies | 63 | 62 | 98.4 | 0.849 | 0.559 | 1 |
| patient serum, plasma or vesicles applied | all coded studies | 93 | 93 | 100 | 1 | 1 | 1 |
| synthetic exposure | all coded studies | 93 | 87 | 93.5 | 0.847 | 0.728 | 0.965 |
| patient-derived lines | all coded studies | 93 | 93 | 100 | 1 | 1 | 1 |

### Table S8b. Estimates under each coding (count/denominator, percentage, Wilson 95% limits)

| quantity | deposited | sonnet55 |
|---|---|---|
| automated image analysis, full-text studies | 21/63 (33.3%, 22.9 to 45.6) | 17/63 (27.0%, 17.6 to 39.0) |
| blinding reported, full-text studies | 4/63 (6.3%, 2.5 to 15.2) | 3/63 (4.8%, 1.6 to 13.1) |
| patient serum, plasma or vesicles applied | 2/93 (2.2%, 0.6 to 7.5) | 2/93 (2.2%, 0.6 to 7.5) |
| synthetic exposure | 65/93 (69.9%, 59.9 to 78.3) | 65/93 (69.9%, 59.9 to 78.3) |
| studies the second model would exclude | 0 | 1 |

### Table S8c. Third coding by claude-opus-5-5 and majority coding (21 November 2026)

The same 93 requests were sent to claude-opus-5-5 (batch msgbatch_01VhVrbBiMwmdhD3wS8DmDBa). The model declined 15 of them (stop reason "refusal"; 14 full-text studies and one abstract), so it coded 78 studies, 49 of them from full text; 589 of 590 quotations were found verbatim in the sources. The declined requests were not resubmitted. The majority coding is defined in the 49 full-text studies coded by all three (deposited, Sonnet 5.5, Opus 5.5); no study received three different readout codes. Disagreements were not adjudicated.

| comparison | n | agree | pct_agree | kappa | lo | hi |
|---|---|---|---|---|---|---|
| readout category: deposited vs Sonnet 5.5 | 63 | 56 | 88.9 | 0.845 | 0.738 | 0.952 |
| readout category: deposited vs Opus 5.5 | 49 | 37 | 75.5 | 0.644 | 0.474 | 0.814 |
| readout category: Sonnet 5.5 vs Opus 5.5 | 49 | 39 | 79.6 | 0.698 | 0.536 | 0.86 |
| automated vs other: deposited vs Opus 5.5 | 49 | 43 | 87.8 | 0.675 | 0.445 | 0.906 |
| automated vs other: Sonnet 5.5 vs Opus 5.5 | 49 | 45 | 91.8 | 0.768 | 0.556 | 0.98 |
| patient material: deposited vs Opus 5.5 (all coded) | 78 | 78 | 100 | 1 | 1 | 1 |

| quantity | value |
|---|---|
| full-text studies coded by all three | 49 |
| unanimous readout category | 36/49 (73.5%, 59.7 to 83.8) |
| no majority (three different codes) | 0 |
| automated, deposited coding, these studies | 15/49 (30.6%, 19.5 to 44.5) |
| automated, majority coding, these studies | 13/49 (26.5%, 16.2 to 40.3) |
| automated, Sonnet 5.5, all 63 | 17/63 (27.0%, 17.6 to 39.0) |
| automated, Opus 5.5, the full-text studies it coded | 9/49 (18.4%, 10.0 to 31.4) |
| patient material, Opus 5.5, all studies it coded | 2/78 (2.6%, 0.7 to 8.9) |

### Table S8d. Agreement recomputed on census coding v1.2 (21 November 2026)

Tables S8a to S8c were computed on coding v1.1 (94 studies). After the three duplicate reports were removed and two codes changed, the comparisons were rerun (scripts F_cross_model_agreement.R and F2_three_way_agreement.R). claude-opus-5-5 is also the model that produced the deposited coding in the claude.ai application, so its recoding is a repeat by the same model without access to the first coding, and claude-sonnet-5-5 is the only different model. Where the codings differed on automation, the deposited coding alone coded the study as automated in 5 studies against claude-opus-5-5 (none the other way) and in 2 against claude-sonnet-5-5 (1 the other way). The lower kappa with claude-opus-5-5 is computed on the 48 studies it did not decline.

| field | set | n | agree | pct_agree | kappa | kappa_lo | kappa_hi |
|---|---|---|---|---|---|---|---|
| readout category (Q, M, S, P, NR) | full-text studies | 61 | 54 | 88.500 | 0.841 | 0.731 | 0.951 |
| automated image analysis (S or P) vs other | full-text studies | 61 | 57 | 93.400 | 0.837 | 0.684 | 0.991 |
| blinding reported | full-text studies | 61 | 60 | 98.400 | 0.849 | 0.558 | 1 |
| patient serum, plasma or vesicles applied | all coded studies | 90 | 90 | 100 | 1 | 1 | 1 |
| synthetic exposure | all coded studies | 90 | 84 | 93.300 | 0.841 | 0.719 | 0.964 |
| patient-derived lines | all coded studies | 90 | 90 | 100 | 1 | 1 | 1 |

| quantity | deposited | sonnet55 |
|---|---|---|
| automated image analysis, full-text studies | 18/61 (29.5%, 19.6 to 41.9) | 16/61 (26.2%, 16.8 to 38.4) |
| blinding reported, full-text studies | 4/61 (6.6%, 2.6 to 15.7) | 3/61 (4.9%, 1.7 to 13.5) |
| patient serum, plasma or vesicles applied | 2/90 (2.2%, 0.6 to 7.7) | 2/90 (2.2%, 0.6 to 7.7) |
| synthetic exposure | 63/90 (70.0%, 59.9 to 78.5) | 63/90 (70.0%, 59.9 to 78.5) |
| studies the second model would exclude | 0 | 1 |

| comparison | n | agree | pct_agree | kappa | lo | hi |
|---|---|---|---|---|---|---|
| readout category: deposited vs Sonnet 5.5 | 61 | 54 | 88.500 | 0.841 | 0.731 | 0.951 |
| readout category: deposited vs Opus 5.5 | 48 | 36 | 75 | 0.640 | 0.468 | 0.812 |
| readout category: Sonnet 5.5 vs Opus 5.5 | 48 | 38 | 79.200 | 0.695 | 0.531 | 0.858 |
| automated vs other: deposited vs Opus 5.5 | 48 | 43 | 89.600 | 0.718 | 0.494 | 0.943 |
| automated vs other: Sonnet 5.5 vs Opus 5.5 | 48 | 44 | 91.700 | 0.766 | 0.553 | 0.980 |
| patient material: deposited vs Opus 5.5 (all coded) | 76 | 76 | 100 | 1 | 1 | 1 |

| quantity | value |
|---|---|
| full-text studies coded by all three | 48 |
| unanimous readout category | 35/48 (72.9%, 59.0 to 83.4) |
| no majority (three different codes) | 1 |
| automated, deposited coding, these studies | 14/48 (29.2%, 18.2 to 43.2) |
| automated, majority coding, these studies | 12/48 (25.0%, 14.9 to 38.8) |
| automated, Sonnet 5.5, all full-text studies | 16/61 (26.2%, 16.8 to 38.4) |
| automated, Opus 5.5, the full-text studies it coded | 9/48 (18.8%, 10.2 to 31.9) |
| patient material, Opus 5.5, all studies it coded | 2/76 (2.6%, 0.7 to 9.1) |

## Supplementary Methods S11 and Table S9. Code audit and corrections (20 to 21 November 2026)

The deposited analysis code and result tables were submitted to two language models (claude-opus-5-5 and claude-fable-5-2, Anthropic Message Batches API) with an adversarial audit prompt and the list of manuscript claims. The models received 171 code and result files; 59 files exceeded the size limit of the request and were not sent, and no raw data were available to them, so they executed nothing. They returned 8 and 18 findings. Each finding was treated as a hypothesis and tested against the files or the raw data in R before any change. The findings, tests and actions are listed in Table S9; the two defect registers are deposited unedited. One confirmed finding changed a reported result: the covariate used to adjust the chronic kidney disease contrast included chronic kidney disease by construction, because KDIGO moderate risk or higher is a stage 2 criterion. With a cardiometabolic covariate free of lipid and kidney criteria, the contrast is 0.03 and 0.04 in the two cycles instead of 0.01 and 0.03, and the pooled estimate is 0.04 (0.00 to 0.07). All values in the manuscript are the corrected ones. The audit is a review by language models; it is not a review by a person, and findings it did not raise are not thereby excluded.

Census sensitivity under coding v1.1 (script A_apply_v1.1_and_sensitivity.R; superseded by Supplementary Table S10a):

| analysis | k | n | pct | lo | hi |
|---|---|---|---|---|---|
| automated image analysis, all full-text studies | 21 | 63 | 33.300 | 22.900 | 45.600 |
| automated image analysis, peer-reviewed full-text studies | 18 | 58 | 31 | 20.600 | 43.800 |
| automated image analysis if the three disputed S codes (plugin or macro inside investigator-drawn regions) were M | 18 | 63 | 28.600 | 18.900 | 40.700 |
| blinding reported, all full-text studies | 4 | 63 | 6.300 | 2.500 | 15.200 |
| blinding reported for an organoid readout (PMID 40391105 states it for mouse experiments only) | 3 | 63 | 4.800 | 1.600 | 13.100 |
| patient serum, plasma or vesicles applied, peer-reviewed included studies | 2 | 88 | 2.300 | 0.600 | 7.900 |

### Table S9. Audit findings, tests and actions

| finding | auditor | severity | claim | test | result | action |
|---|---|---|---|---|---|---|
| A1 | Opus 5.5 | critical | Deposited extraction still codes PMID 36458540 as M | Read the deposited file | Not confirmed: the deposited file codes S; the auditor saw only the first rows of superseded files | None |
| A2, D09 | both | critical, major | No deposited code produces coding v1.1; final_census.py regenerates v1.0 | Rebuilt v1.1 from the v1.0 file and the change log in R | Confirmed. The rebuild equals the deposited file in all 168 records and 22 fields | Added A_apply_v1.1_and_sensitivity.R; final_census.py marked as producing v1.0 only |
| A3, D08 | both | major | Peer-reviewed sensitivity file is stale (v1.0 coding) | Recomputed in R under v1.1 | Confirmed for the JSON file. The manuscript value (18 of 58, 31.0%) is correct under v1.1 | Stale JSON removed; A_census_sensitivity_v1.1.csv added |
| A4, D10, D11 | both | major, minor | Non-key fields take pass 1 silently; hard-coded exclusion label | Read the code | Confirmed as described; affects n_organoids, n_differentiations, organoid_model and the label of exclusion reasons, not the readout or exposure estimates | Disclosed in Supplementary Methods S11 |
| D12 | Fable 5.2 | major | Two S codes (PMID 41787093, 35709328) conflict with the rule that investigator-drawn regions are M | Read both full texts and the second-model coding | Disputed, not resolved: both apply a plugin or macro inside investigator-drawn regions; the second model coded one S and one M. PMID 36458540 is the same case | Sensitivity reported: 18 of 63 (28.6%) if all three were M |
| D13 | Fable 5.2 | minor | PMID 40391105 states blinding for mouse experiments only | Read the extraction note | Confirmed | Sensitivity reported: 3 of 63 for an organoid readout |
| D14 | Fable 5.2 | minor | Inclusion agreement in agreement_v1.1.R is not a kappa; readout kappa pools two codebook states | Read the script | Confirmed; the manuscript does not report that inclusion figure | Disclosed in Supplementary Methods S11 |
| D15 | Fable 5.2 | minor | Full-text denominator uses fulltext_available instead of fulltext_used | Compared the two sets | Not a defect in the data: both sets are the same 63 studies | None |
| D01, D02 | Fable 5.2 | critical, major | The cardiometabolic covariate and the axis count include chronic kidney disease, so every participant with CKD has the covariate TRUE and is counted on two axes | Counted CKD participants with the covariate FALSE (0 of 540 and 0 of 368); refitted with a covariate free of kidney criteria | Confirmed. The CKD contrast changes from 0.01 and 0.03 to 0.03 and 0.04 per cycle, pooled 0.04 (0.00 to 0.07); per-axis slope 0.13; three-axis prevalence 4.2% and 3.5% | Analysis B3 added; all manuscript values replaced; B2 rerun as v1.1 |
| B2, D04 | both | minor, major | Secondary MASLD contrast used a reference group that included other steatotic liver disease | Reran with other steatotic liver disease excluded | Confirmed; AIP difference 0.75 SD instead of 0.73 | B2 v1.1 |
| B1, D03 | both | minor, major | Missing blood pressure and missing alcohol data are treated as absent | Counted: blood pressure missing in 184 and 30 participants, alcohol intake missing in 425 and 490; refitted in participants with data | Confirmed as coded; estimates in participants with data are within 0.01 of the main estimates | Sensitivity rows in B3; disclosed |
| D05 | Fable 5.2 | minor | Fasting glucose of 125 mg/dL is neither prediabetes nor diabetes | Counted | Confirmed: 4 and 3 participants are affected | Disclosed; not changed |
| D06 | Fable 5.2 | minor | Standard errors recovered from confidence limits with 1.96; interaction p values attached by row position | Read the code | Confirmed; row order was identical, so no value was wrong | Pooling now uses model standard errors; p values matched by model and term |
| D07 | Fable 5.2 | minor | Group n in est() counts rows regardless of missing values | Read the code | Confirmed; the analytic sample requires AIP, so the counts shown are unaffected | Disclosed |
| C1, D17 | both | major, minor | Marker gating on raw detection in GSE164268 conditions on sequencing depth and admits doublets | Read the code | Confirmed as a limitation of that series; the manuscript gives primacy to the author-annotated dataset | Disclosed |
| C2 | Opus 5.5 | minor | Cell-level cross-validation leaks sample identity | Design | Intended: the manuscript reports it as the contrast to the held-out-sample result | None |
| D16 | Fable 5.2 | minor | GSE108726 library sizes include htseq-count summary rows | Read the raw files; reran in R | Confirmed: CPM values were too low by a factor of 1.4 to 3.4 | Script corrected; Table S3b values replaced; no manuscript sentence cites them |
| D18 | Fable 5.2 | minor | By-group log2 CPM table uses raw library sizes while contrasts use TMM | Read the code | Confirmed; descriptive table only | Disclosed |

## Supplementary Methods S12 and Table S10. Corrections after the pre-submission review (21 November 2026)

Review. Before submission the manuscript and this supplement were read by five reviewing agents run with claude-opus-5-5 and claude-fable-5-2, each with one remit: every number against its result file; statistics; biology and cited literature; methods, reproducibility and integrity; and editorial fit with the journal. The biology reviewer was stopped by the model's safeguards after it returned its report; only those of its findings that could be tested against a result file or a registry record were acted on. The findings register, with the disposition of each finding, is deposited (review/findings_register_v7.csv). The reviewers are language models; their findings were tested against the files before any change was made.

Census (Table S10a). Three duplicate reports were removed and two readout codes changed, as listed. All census values in the main text, Table 1 and Figures 1 and 2C use coding v1.2 (scripts A_apply_v1.2.R, census.R version 1.3 and A_summary_and_sensitivity_v1.2.R).

NHANES combined design (Table S10b). The two cycles were stacked into one survey design with cycle-specific strata and primary sampling units, the fasting subsample weights multiplied by 3.2/5.2 and 2.0/5.2, and a cycle term in every model (script B4_combined_design.R). The stage contrasts use stage as a factor because a linear stage score was rejected. The paired marker contrast is the within-participant difference between standardized AIP and each other standardized marker, regressed on MASLD with the same adjustment.

Power (Table S10c). The exact power formula of Supplementary Methods S4 was evaluated at standardized differences of 0.5, 0.8 and 1.0 (script D2_effect_size_sensitivity.R). The value 0.8 used in the main text is an assumption without pilot data.

### Table S10a. Census coding changes from v1.1 to v1.2 and sensitivity under v1.2

| pmid | field | v1_1 | v1_2 | reason |
|---|---|---|---|---|
| 40909548 | include | yes | no | Duplicate report: bioRxiv preprint of PMID 41184550 (Nat Methods 2026), which is retained with its full text. Found by the pre-submission review of 21 November 2026. |
| 40463206 | include | yes | no | Duplicate report: bioRxiv preprint of PMID 41448181 (Cell Stem Cell 2026), which is retained with its full text. |
| 39209948 | include | yes | no | Duplicate report: journal version (Nat Biomed Eng 2024) of bioRxiv preprint PMID 37333196. The journal record had no full text in the census, so the study is retained under PMID 37333196, whose full text was coded. |
| 35709328 | readout_primary | S | M | Full text: 'ROIs were drawn around 5 distinct separate sectioned organoids'; colocalization measured inside regions drawn by the investigator, and no automatic threshold is stated. The v1.1 adjudication reason (automatic-threshold colocalization) is not supported by the text. Clarification rule: user-drawn regions are M. |
| 41787093 | readout_primary | S | M | Full text: 'a 10-pixel-wide line region of interest (ROI) was consistently placed through the organoid'; intensity read along a line placed by the investigator. Clarification rule: hand-placed lines are M. |

| quantity | k | n | pct | lo | hi | note |
|---|---|---|---|---|---|---|
| automated image analysis, all full-text studies | 18 | 61 | 29.500 | 19.600 | 41.900 |  |
| automated image analysis, full-text studies not coded from a preprint | 16 | 58 | 27.600 | 17.800 | 40.200 | preprint records among full-text studies: 3 |
| automated image analysis if PMID 36458540 (colocalization plugin, coded Q by both other models) were not automated | 17 | 61 | 27.900 | 18.200 | 40.200 |  |
| blinding reported, any experiment | 4 | 61 | 6.600 | 2.600 | 15.700 |  |
| blinding reported for an organoid readout | 2 | 61 | 3.300 | 0.900 | 11.200 | PMID 40391105 and 39346547 state blinding for animal or clinical experiments only |
| patient serum, plasma or vesicles applied, full-text studies | 0 | 61 | 0 | 0 | 5.900 | both studies with patient material were coded from the abstract |
| patient serum, plasma or vesicles applied, abstract-only studies | 2 | 30 | 6.700 | 1.800 | 21.300 |  |

| quantity | k | n | pct | lo | hi |
|---|---|---|---|---|---|
| Readout Q (images only, no quantification), full-text studies | 22 | 61 | 36.100 | 25.200 | 48.600 |
| Readout M (manual or semi-manual morphometry), full-text studies | 13 | 61 | 21.300 | 12.900 | 33.100 |
| Readout S (automated segmentation, few features), full-text studies | 17 | 61 | 27.900 | 18.200 | 40.200 |
| Readout P (high-content profiling or machine learning), full-text studies | 1 | 61 | 1.600 | 0.300 | 8.700 |
| Readout NR (method not reported or not assessable), full-text studies | 8 | 61 | 13.100 | 6.800 | 23.800 |
| Readout Q, all included | 24 | 91 | 26.400 | 18.400 | 36.300 |
| Readout M, all included | 13 | 91 | 14.300 | 8.500 | 22.900 |
| Readout S, all included | 17 | 91 | 18.700 | 12 | 27.900 |
| Readout P, all included | 1 | 91 | 1.100 | 0.200 | 6 |
| Readout NR, all included | 36 | 91 | 39.600 | 30.100 | 49.800 |
| Automated (S or P), full-text studies | 18 | 61 | 29.500 | 19.600 | 41.900 |
| Manual or none (Q or M), full-text studies | 35 | 61 | 57.400 | 44.900 | 69 |
| Patient-derived iPSC lines, all included | 15 | 91 | 16.500 | 10.300 | 25.400 |
| Patient serum, plasma or EVs applied, all included | 2 | 91 | 2.200 | 0.600 | 7.700 |
| Blinding reported, full-text studies | 4 | 61 | 6.600 | 2.600 | 15.700 |
| Number of PSC lines stated, full-text studies | 40 | 61 | 65.600 | 53 | 76.300 |
| Organoids per group stated, full-text studies | 18 | 61 | 29.500 | 19.600 | 41.900 |
| One PSC line only, among full-text studies stating lines | 31 | 40 | 77.500 | 62.500 | 87.700 |
| Exposure includes synthetic, all included | 64 | 91 | 70.300 | 60.300 | 78.700 |
| Exposure includes none, all included | 13 | 91 | 14.300 | 8.500 | 22.900 |
| Exposure includes genetic, all included | 31 | 91 | 34.100 | 25.200 | 44.300 |
| Exposure includes patient_material, all included | 2 | 91 | 2.200 | 0.600 | 7.700 |

### Table S10b. AIP in the combined two-cycle NHANES design

| estimate | beta | lo | hi | p | n | df |
|---|---|---|---|---|---|---|
| CKD vs none, adjusted age, sex, cardiometabolic axis | 0.037 | -0.002 | 0.075 | 0.063 | 5778 | 35 |
| CKD vs none, adjusted age and sex | 0.060 | 0.021 | 0.098 | 0.004 | 5778 | 36 |
| CKD vs none, mutually adjusted (three axes) | 0.023 | -0.011 | 0.057 | 0.176 | 5659 | 34 |
| MASLD vs no SLD, adjusted age, sex, cardiometabolic axis | 0.242 | 0.210 | 0.274 | 4.99e-17 | 5659 | 35 |
| MASLD vs no SLD, mutually adjusted (three axes) | 0.241 | 0.209 | 0.274 | 9.59e-17 | 5659 | 34 |
| Cardiometabolic axis, mutually adjusted (three axes) | 0.078 | 0.046 | 0.109 | 1.51e-05 | 5659 | 34 |
| Steatosis by CAP alone vs none | 0.238 | 0.206 | 0.269 | 3.95e-17 | 5778 | 35 |
| Lipid-free stage 1 vs 0 | 0.221 | 0.187 | 0.256 | 9.82e-15 | 5778 | 34 |
| Lipid-free stage 2 vs 0 | 0.288 | 0.251 | 0.326 | 4.69e-17 | 5778 | 34 |
| Lipid-free stage 3 to 4 vs 0 | 0.335 | 0.283 | 0.387 | 6.18e-15 | 5778 | 34 |
| Per lipid-free stage (linear score) | 0.105 | 0.090 | 0.120 | 6.04e-16 | 5778 | 36 |
| Per additional axis (linear score) | 0.128 | 0.112 | 0.143 | 1.84e-18 | 5778 | 36 |
| MASLD: z(AIP) minus z(log triglycerides), SD | 0.058 | 0.034 | 0.082 | 2.05e-05 | 5659 | 34 |
| MASLD: z(AIP) minus z(remnant cholesterol), SD | 0.095 | 0.043 | 0.148 | 0.000815 | 5649 | 34 |
| MASLD vs no SLD, AIP in SD units | 0.745 | 0.647 | 0.844 | 7.45e-17 | 5659 | 34 |
| MASLD vs no SLD, log triglycerides in SD units | 0.688 | 0.583 | 0.793 | 4.67e-15 | 5659 | 34 |
| MASLD vs no SLD, remnant cholesterol in SD units | 0.639 | 0.513 | 0.764 | 4.75e-12 | 5649 | 34 |
| Joint organ model: per SD of CAP | 0.133 | 0.118 | 0.149 | 8.23e-18 | 5778 | 32 |
| Joint organ model: per SD of log liver stiffness | -0.008 | -0.020 | 0.003 | 0.164 | 5778 | 32 |
| Joint organ model: per SD of eGFR | 0.000104 | -0.016 | 0.016 | 0.990 | 5778 | 32 |
| Joint organ model: per SD of log albuminuria | 0.026 | 0.013 | 0.038 | 0.000155 | 5778 | 32 |

| test | p |
|---|---|
| linearity of the stage score (stage 2 = 2 x stage 1 and stage 3 to 4 = 3 x stage 1) | 5.42e-07 |
| equal effects of the three axes (MASLD = cardiometabolic = CKD) | 1.85e-10 |

| quantity | pct | lo | hi | n_unweighted |
|---|---|---|---|---|
| all three non-overlapping axes, combined cycles | 3.911 | 3.243 | 4.580 | 267 |

| cycle | fasting_adults | analytic | weighted_retention_pct | alcohol_abstainer_lifetime | alcohol_intake_unknown |
|---|---|---|---|---|---|
| P | 3801 | 3318 | 89.903 | 280 | 145 |
| L | 2958 | 2460 | 84.648 | 179 | 311 |

Cycle P is 2017 to March 2020 and cycle L is August 2021 to August 2023. Not adjusted for: selection after the fasting weight was assigned, multiple testing in the stratified analyses of Table S6c, and the lower reporting limit of urine albumin. Apolipoprotein B was not analyzed.

### Table S10c. Donors per class for 80% power by standardized difference (projection)

| d | s_don | s_bat | b | m | k |
|---|---|---|---|---|---|
| 0.500 | 0.100 | 0.100 | 2 | 5 | 16 |
| 0.800 | 0.100 | 0.100 | 2 | 5 | 7 |
| 1 | 0.100 | 0.100 | 2 | 5 | 5 |
| 0.500 | 0.300 | 0.100 | 2 | 5 | 27 |
| 0.800 | 0.300 | 0.100 | 2 | 5 | 12 |
| 1 | 0.300 | 0.100 | 2 | 5 | 8 |
| 0.500 | 0.500 | 0.100 | 2 | 5 | 39 |
| 0.800 | 0.500 | 0.100 | 2 | 5 | 16 |
| 1 | 0.500 | 0.100 | 2 | 5 | 11 |
| 0.500 | 0.100 | 0.200 | 2 | 5 | 18 |
| 0.800 | 0.100 | 0.200 | 2 | 5 | 8 |
| 1 | 0.100 | 0.200 | 2 | 5 | 6 |
| 0.500 | 0.300 | 0.200 | 2 | 5 | 30 |
| 0.800 | 0.300 | 0.200 | 2 | 5 | 13 |
| 1 | 0.300 | 0.200 | 2 | 5 | 9 |
| 0.500 | 0.500 | 0.200 | 2 | 5 | 41 |
| 0.800 | 0.500 | 0.200 | 2 | 5 | 17 |
| 1 | 0.500 | 0.200 | 2 | 5 | 11 |
| 0.500 | 0.100 | 0.300 | 2 | 5 | 21 |
| 0.800 | 0.100 | 0.300 | 2 | 5 | 9 |
| 1 | 0.100 | 0.300 | 2 | 5 | 6 |
| 0.500 | 0.300 | 0.300 | 2 | 5 | 32 |
| 0.800 | 0.300 | 0.300 | 2 | 5 | 14 |
| 1 | 0.300 | 0.300 | 2 | 5 | 9 |
| 0.500 | 0.500 | 0.300 | 2 | 5 | 44 |
| 0.800 | 0.500 | 0.300 | 2 | 5 | 18 |
| 1 | 0.500 | 0.300 | 2 | 5 | 12 |
| 0.500 | 0.100 | 0.100 | 3 | 5 | 13 |
| 0.800 | 0.100 | 0.100 | 3 | 5 | 6 |
| 1 | 0.100 | 0.100 | 3 | 5 | 5 |
| 0.500 | 0.300 | 0.100 | 3 | 5 | 25 |
| 0.800 | 0.300 | 0.100 | 3 | 5 | 11 |
| 1 | 0.300 | 0.100 | 3 | 5 | 7 |
| 0.500 | 0.500 | 0.100 | 3 | 5 | 37 |
| 0.800 | 0.500 | 0.100 | 3 | 5 | 15 |
| 1 | 0.500 | 0.100 | 3 | 5 | 10 |
| 0.500 | 0.100 | 0.200 | 3 | 5 | 15 |
| 0.800 | 0.100 | 0.200 | 3 | 5 | 7 |
| 1 | 0.100 | 0.200 | 3 | 5 | 5 |
| 0.500 | 0.300 | 0.200 | 3 | 5 | 27 |
| 0.800 | 0.300 | 0.200 | 3 | 5 | 11 |
| 1 | 0.300 | 0.200 | 3 | 5 | 8 |
| 0.500 | 0.500 | 0.200 | 3 | 5 | 38 |
| 0.800 | 0.500 | 0.200 | 3 | 5 | 16 |
| 1 | 0.500 | 0.200 | 3 | 5 | 11 |
| 0.500 | 0.100 | 0.300 | 3 | 5 | 17 |
| 0.800 | 0.100 | 0.300 | 3 | 5 | 7 |
| 1 | 0.100 | 0.300 | 3 | 5 | 5 |
| 0.500 | 0.300 | 0.300 | 3 | 5 | 28 |
| 0.800 | 0.300 | 0.300 | 3 | 5 | 12 |
| 1 | 0.300 | 0.300 | 3 | 5 | 8 |
| 0.500 | 0.500 | 0.300 | 3 | 5 | 40 |
| 0.800 | 0.500 | 0.300 | 3 | 5 | 17 |
| 1 | 0.500 | 0.300 | 3 | 5 | 11 |
| 0.500 | 0.100 | 0.100 | 2 | 15 | 13 |
| 0.800 | 0.100 | 0.100 | 2 | 15 | 6 |
| 1 | 0.100 | 0.100 | 2 | 15 | 5 |
| 0.500 | 0.300 | 0.100 | 2 | 15 | 25 |
| 0.800 | 0.300 | 0.100 | 2 | 15 | 11 |
| 1 | 0.300 | 0.100 | 2 | 15 | 7 |
| 0.500 | 0.500 | 0.100 | 2 | 15 | 37 |
| 0.800 | 0.500 | 0.100 | 2 | 15 | 15 |
| 1 | 0.500 | 0.100 | 2 | 15 | 10 |
| 0.500 | 0.100 | 0.200 | 2 | 15 | 16 |
| 0.800 | 0.100 | 0.200 | 2 | 15 | 7 |
| 1 | 0.100 | 0.200 | 2 | 15 | 5 |
| 0.500 | 0.300 | 0.200 | 2 | 15 | 28 |
| 0.800 | 0.300 | 0.200 | 2 | 15 | 12 |
| 1 | 0.300 | 0.200 | 2 | 15 | 8 |
| 0.500 | 0.500 | 0.200 | 2 | 15 | 40 |
| 0.800 | 0.500 | 0.200 | 2 | 15 | 16 |
| 1 | 0.500 | 0.200 | 2 | 15 | 11 |
| 0.500 | 0.100 | 0.300 | 2 | 15 | 18 |
| 0.800 | 0.100 | 0.300 | 2 | 15 | 8 |
| 1 | 0.100 | 0.300 | 2 | 15 | 6 |
| 0.500 | 0.300 | 0.300 | 2 | 15 | 31 |
| 0.800 | 0.300 | 0.300 | 2 | 15 | 13 |
| 1 | 0.300 | 0.300 | 2 | 15 | 9 |
| 0.500 | 0.500 | 0.300 | 2 | 15 | 43 |
| 0.800 | 0.500 | 0.300 | 2 | 15 | 18 |
| 1 | 0.500 | 0.300 | 2 | 15 | 12 |
| 0.500 | 0.100 | 0.100 | 3 | 15 | 11 |
| 0.800 | 0.100 | 0.100 | 3 | 15 | 5 |
| 1 | 0.100 | 0.100 | 3 | 15 | 4 |
| 0.500 | 0.300 | 0.100 | 3 | 15 | 23 |
| 0.800 | 0.300 | 0.100 | 3 | 15 | 10 |
| 1 | 0.300 | 0.100 | 3 | 15 | 7 |
| 0.500 | 0.500 | 0.100 | 3 | 15 | 36 |
| 0.800 | 0.500 | 0.100 | 3 | 15 | 15 |
| 1 | 0.500 | 0.100 | 3 | 15 | 10 |
| 0.500 | 0.100 | 0.200 | 3 | 15 | 13 |
| 0.800 | 0.100 | 0.200 | 3 | 15 | 6 |
| 1 | 0.100 | 0.200 | 3 | 15 | 5 |
| 0.500 | 0.300 | 0.200 | 3 | 15 | 25 |
| 0.800 | 0.300 | 0.200 | 3 | 15 | 11 |
| 1 | 0.300 | 0.200 | 3 | 15 | 8 |
| 0.500 | 0.500 | 0.200 | 3 | 15 | 37 |
| 0.800 | 0.500 | 0.200 | 3 | 15 | 16 |
| 1 | 0.500 | 0.200 | 3 | 15 | 11 |
| 0.500 | 0.100 | 0.300 | 3 | 15 | 15 |
| 0.800 | 0.100 | 0.300 | 3 | 15 | 7 |
| 1 | 0.100 | 0.300 | 3 | 15 | 5 |
| 0.500 | 0.300 | 0.300 | 3 | 15 | 27 |
| 0.800 | 0.300 | 0.300 | 3 | 15 | 12 |
| 1 | 0.300 | 0.300 | 3 | 15 | 8 |
| 0.500 | 0.500 | 0.300 | 3 | 15 | 39 |
| 0.800 | 0.500 | 0.300 | 3 | 15 | 16 |
| 1 | 0.500 | 0.300 | 3 | 15 | 11 |

Columns: d, standardized difference; s_don and s_bat, shares of variance between donors and between batches; b, batches per donor; m, organoids per batch; k, donors per class.
