# J1 (6 December 2026). Candidate sentences with group statistics (mean and dispersion) in the full texts of the census studies that are in PubMed Central.
# Output is a worklist for extraction; no value is used before it is read against the article.
import csv, json, re, time, urllib.request, urllib.parse, os
D = "/path/to/cklm-vascular-readout/A_readout_census/A_census_final_extraction.csv"
rows = [r for r in csv.DictReader(open(D)) if r["include"].strip().lower() in ("yes", "1", "true", "y") and r["fulltext_used"].strip().lower() in ("yes", "1", "true", "y")]
print("included with full text:", len(rows))
def get(u):
    for k in range(4):
        try: return urllib.request.urlopen(u, timeout=60).read().decode("utf8", "replace")
        except Exception as e: time.sleep(3)
    return ""
pm = [r["pmid"] for r in rows]; conv = {}
for i in range(0, len(pm), 30):
    j = json.loads(get("https://eutils.ncbi.nlm.nih.gov/entrez/eutils/elink.fcgi?dbfrom=pubmed&db=pmc&linkname=pubmed_pmc&retmode=json&" + "&".join("id=" + p for p in pm[i:i + 30])) or "{}")
    for ls in j.get("linksets", []):
        for db in ls.get("linksetdbs", []): conv[ls["ids"][0]] = db["links"][0]
    time.sleep(0.6)
print("in PubMed Central:", len(conv)); os.makedirs("pmc", exist_ok=True)
PAT = re.compile(r"[^.]{0,260}(?:\d\s?±\s?\d|\bSD\b|\bs\.d\.|\bSEM\b|s\.e\.m\.)[^.]{0,260}\.")
KEY = re.compile(r"thick|diameter|densit|length|area|branch|junction|coverage|sprout|vessel|pericyte|leak|permeab|basement", re.I)
out = csv.writer(open("J1_candidate_sentences.csv", "w", newline="")); out.writerow(["pmid", "pmcid", "year", "journal", "has_body", "n_plusminus", "sentence"]); summ = []
for r in rows:
    p = r["pmid"]
    if p not in conv: summ.append((p, "", 0, 0)); continue
    f = "pmc/PMC%s.xml" % conv[p]
    if not os.path.exists(f): open(f, "w").write(get("https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=pmc&retmode=xml&id=" + conv[p])); time.sleep(0.5)
    x = open(f).read(); body = "<body" in x; t = re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", x)); n = len(re.findall(r"\d\s?±\s?\d", t)); k = 0
    for m in PAT.finditer(t):
        s = m.group(0).strip()
        if KEY.search(s) and re.search(r"\d\s?±\s?\d", s): out.writerow([p, "PMC" + conv[p], r["year"], r["journal"], body, n, s[:520]]); k += 1
    summ.append((p, conv[p], body, k))
print("with body text:", sum(1 for s in summ if s[2]), " studies with at least one candidate sentence:", sum(1 for s in summ if s[3] > 0), " sentences:", sum(s[3] for s in summ))
