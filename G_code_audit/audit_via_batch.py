"""Submit or collect the code audit of the CKLM deposit through the Message Batches API.
Uses the pipeline's own request builder, budget guard and provenance log (hcf.audit, hcf.llm); it exists because the
standard audit command makes one long synchronous call, which the remote shell cut off twice on 20 and 21 Nov 2026.
Usage: python3 work/census/audit_via_batch.py submit <deposit path> <claims file> [second|first] [max output tokens]
       python3 work/census/audit_via_batch.py collect
"""
import sys, json, pathlib, datetime as dt
sys.path.insert(0, ".")
import os
for _l in open(".env"):  # same rule as run.py: KEY=VALUE lines, values already set in the shell win
    if "=" in _l and not _l.lstrip().startswith("#"):
        _k, _v = _l.split("=", 1)
        if _v.strip() and not os.environ.get(_k.strip()):
            os.environ[_k.strip()] = _v.strip().strip('"').strip("'")
from hcf import audit as A, llm
from hcf.settings import model, prompt, no_em_dash
ST = pathlib.Path("work/census/audits/batch_state.json")
st = json.loads(ST.read_text()) if ST.exists() else {}
if sys.argv[1] == "submit":
    path, claims = sys.argv[2], sys.argv[3]
    files = A._files([path]); base = pathlib.Path(path).resolve()
    listing, skipped = A._listing([f.resolve() for f in files], base)
    user = "<analysis>\n" + listing + "\n</analysis>\n<manuscript_claims>\n" + pathlib.Path(claims).read_text(encoding="utf-8") + "\n</manuscript_claims>"
    system, meta = prompt("code_audit.md")
    chosen = model("audit_second") if len(sys.argv) > 4 and sys.argv[4] == "second" else model("audit")
    tag = chosen.replace("claude-", "").replace("-", ""); cid = f"aud_batch_{dt.datetime.now().strftime('%Y%m%d_%H%M')}_{tag}"
    bid = llm.submit_batch("census", "audit", [(cid, llm.build(chosen, system, user, A.TOOL, int(sys.argv[5]) if len(sys.argv) > 5 else 16000))], meta)
    names = sorted({str(f.resolve().relative_to(base)) for f in files})
    st[bid] = {"cid": cid, "model": chosen, "files": names, "skipped": skipped, "meta": meta, "collected": False}
    ST.write_text(json.dumps(st, indent=1))
else:
    for bid, s in st.items():
        if s["collected"]:
            continue
        status, counts = llm.batch_status("census", bid); print(bid, s["model"], status, counts)
        if status != "ended":
            continue
        res = llm.collect_batch("census", "audit", bid, s["model"])[s["cid"]]
        out = pathlib.Path("work/census/audits") / s["cid"]; out.mkdir(exist_ok=True)
        if not res["ok"]:
            (out / "FAILED.txt").write_text(str(res["error"])); print("failed:", res["error"]); s["collected"] = True; continue
        data = res["input"]
        for d in data.get("defects", []):
            d["file_in_listing"] = d.get("file") in s["files"]
            for k in ("description", "failure_scenario", "suggested_test"):
                d[k] = no_em_dash(d.get(k, ""))
        rec = {"audited_utc": dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds"), "model": res["model"], "message_id": res["message_id"],
               "batch_id": bid, **s["meta"], "files": s["files"], "files_not_sent_size_limit": s["skipped"], **data}
        (out / "defect_register.json").write_text(json.dumps(rec, indent=1, ensure_ascii=False))
        s["collected"] = True; print("register:", out / "defect_register.json", len(data.get("defects", [])), "findings")
    ST.write_text(json.dumps(st, indent=1))
