#!/usr/bin/env python3
"""Download the 27 preregistered NIST WebBook 'Constants of diatomic molecules' pages (issue 13793).
Stdlib only. Run locally (NIST is blocked in the agent container): ./scripts/fetch_nist_diatomics.sh
Saves library/nist-webbook-<formula>/nist-webbook-<formula>-constants.html, then writes a manifest
(sha256, bytes, status) to library/nist-webbook-blind27-manifest.tsv and prints failures."""
import hashlib, os, re, sys, time, urllib.parse, urllib.request
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = "https://webbook.nist.gov/cgi/cbook.cgi"
UA = "Mozilla/5.0 (compatible; research-fetch/1.0)"
PAUSE = 3.0
# formula -> CAS id hint (from memory; the formula search is the fallback)
MOLS = [("HF","C7664393"),("OH","C3352576"),("NH","C13774920"),("CH","C3315375"),("CS","C2944050"),
 ("SO","C13827322"),("PN","C17739478"),("CN","C2074875"),("C2","C12070154"),("P2","C12185094"),
 ("S2","C23550450"),("BrCl","C13863417"),("ClF","C7790898"),("IBr","C7789335"),("Se2",None),("Te2",None),
 ("BH","C13766262"),("LiH","C7580678"),("NaH","C7646697"),("NaCl","C7647145"),("SiO","C10097286"),
 ("BF","C13768933"),("LiF","C7789244"),("KCl","C7447407"),("KBr","C7758023"),("B2",None),("Si2",None)]
def get(url):
    time.sleep(PAUSE)
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read().decode("utf-8", "replace")
def title_ok(html, formula):
    # page heading carries the formula; subscripts are rendered as <sub>n</sub>
    plain = re.sub(r"<sub>(\d+)</sub>", r"\1", html)
    m = re.search(r"<title>(.*?)</title>", plain, re.S | re.I)
    return bool(m) and formula.lower() in re.sub(r"\s", "", m.group(1)).lower() or ("Formula: " + formula) in re.sub(r"<[^>]+>", "", plain)
def page_for(formula, cas):
    cands = []
    if cas: cands.append(cas)
    # fallback: formula search; take species ids from result links (neutral only)
    try:
        s = get(BASE + "?" + urllib.parse.urlencode({"Formula": formula, "NoIon": "on", "Units": "SI"}))
        cands += [c for c in dict.fromkeys(re.findall(r"cbook\.cgi\?ID=(C\d+)", s)) if c not in cands]
    except Exception as e:
        print(f"  search failed for {formula}: {e}", file=sys.stderr)
    for c in cands[:6]:
        try:
            h = get(BASE + "?" + urllib.parse.urlencode({"ID": c, "Mask": "1000", "Units": "SI"}))
        except Exception as e:
            print(f"  {formula} {c}: {e}", file=sys.stderr); continue
        if title_ok(h, formula):
            return c, h
    return None, None
def main():
    rows, bad = [], []
    for f, cas in MOLS:
        print(f"{f} ...", flush=True)
        c, h = page_for(f, cas)
        if h is None:
            rows.append((f, "-", 0, "", "FAILED_NO_PAGE")); bad.append(f); continue
        d = os.path.join(ROOT, "library", f"nist-webbook-{f}"); os.makedirs(d, exist_ok=True)
        p = os.path.join(d, f"nist-webbook-{f}-constants.html")
        open(p, "w", encoding="utf-8").write(h)
        has = "Constants of diatomic molecules" in h
        status = "ok" if has else "NO_CONSTANTS_SECTION"
        if not has: bad.append(f + " (no constants section)")
        rows.append((f, c, len(h), hashlib.sha256(h.encode()).hexdigest()[:16], status))
    m = os.path.join(ROOT, "library", "nist-webbook-blind27-manifest.tsv")
    with open(m, "w") as fh:
        fh.write("formula\tcas_id\tbytes\tsha256_16\tstatus\n")
        for r in rows: fh.write("\t".join(map(str, r)) + "\n")
    print("\n" + open(m).read())
    print("PROBLEMS:" if bad else "All 27 pages saved with a constants section.")
    for b in bad: print("  -", b)
    print(f"\nNext: git add library/nist-webbook-*/ library/nist-webbook-blind27-manifest.tsv && git commit -m 'NIST pages for q-spiral blind set' && git push")
if __name__ == "__main__": main()
