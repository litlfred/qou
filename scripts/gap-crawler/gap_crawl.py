#!/usr/bin/env python3
"""Gap-targeted literature crawler for qou.

Design centre: one query profile per open gap (gap_profiles.json), ranked by
whether a paper states a DERIVATION RULE for the missing quantity (not a fit).
Scope (a): a hit is a candidate, never an exclusion. No empirical values enter.

Subcommands
  probe                      which hosts are reachable from this machine
  local  [--gap ID]          scan library/ (sections, abstracts) + bibliography
  plan   [--gap ID]          write a query pack for agents that only have WebSearch/WebFetch
  online --backend B [--gap] query INSPIRE / arXiv / Semantic Scholar / Crossref / OpenAlex
  expand --backend B [--gap] forward+backward citations of each profile's seed_ids
  ladder ARXIV[,DOI]         per-paper fallback URL ladder (what yields full text vs metadata)
  score  FILE --gap ID       score text saved from WebFetch / a downloaded PDF against one gap
  emit   IN.json             candidates -> markdown with test sketch + light-ingest bib stubs

Standard library only. Generic client name, no personal details, robots.txt
checked, one request per host per MIN_DELAY seconds, responses cached on disk.
Nothing is ever deleted; outputs go to --out (default ./gap-crawl-out).
"""
from __future__ import annotations
import argparse, json, os, re, sys, time, hashlib, urllib.request, urllib.parse, urllib.error
import urllib.robotparser, xml.etree.ElementTree as ET
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
UA = "gap-literature-crawler/1.0 (research tool)"
MIN_DELAY = 3.0
HOSTS = {
    "arxiv": "export.arxiv.org", "inspire": "inspirehep.net",
    "s2": "api.semanticscholar.org", "crossref": "api.crossref.org",
    "openalex": "api.openalex.org",
}
EXTRA_PROBE = ["arxiv.org", "doi.org", "europepmc.org", "zenodo.org", "api.github.com",
               "raw.githubusercontent.com", "pypi.org"]


class HostBlocked(Exception):
    def __init__(self, host, why):
        super().__init__(f"{host} blocked: {why}. Add '{host}' to the environment Network access allowlist.")
        self.host = host


def load_profiles(path=HERE / "gap_profiles.json"):
    return json.loads(Path(path).read_text())


# ---------- scoring -------------------------------------------------------
def _count(patterns, text):
    return sum(len(re.findall(p, text, re.I)) for p in patterns)


def score(text, gap, prof):
    """topic = distinct topic terms present; rule = derive-phrases minus fit-phrases.
    Returns dict. Rank key favours topical papers that state rules, never fits."""
    topic_hit = [p for p in gap["topic"] if re.search(p, text, re.I)]
    d = _count(prof["derive_terms"], text)
    f = _count(prof["fit_terms"], text)
    rule = d - f
    key = len(topic_hit) * 10 + max(min(rule, 10), -10)
    return {"topic_terms": topic_hit, "derive_hits": d, "fit_hits": f, "rule_score": rule, "rank": key}


# ---------- dedupe --------------------------------------------------------
ARXIV_RE = re.compile(r"(?:arxiv[:/ ]*)?((?:[a-z\-]+(?:\.[A-Z]{2})?/\d{7})|(?:\d{4}\.\d{4,5}))(?:v\d+)?", re.I)
DOI_RE = re.compile(r"10\.\d{4,9}/[^\s\"'<>]+")


def held_index(root=ROOT):
    """ids already held: library structure.json arXiv ids + DOIs, bibliography ids/DOIs,
    qou-private upload inventory first_lines."""
    ids, dois = set(), set()
    lib = root / "library"
    if lib.is_dir():
        for sj in lib.glob("*/structure.json"):
            try:
                m = json.loads(sj.read_text()).get("metadata", {})
            except Exception:
                continue
            a = (m.get("arxiv") or {}).get("id")
            if a: ids.add(a.lower())
            if m.get("doi"): dois.add(str(m["doi"]).lower())
            ids.add(sj.parent.name.lower())
    refs = root / "folio" / "references"
    if refs.is_dir():
        for rj in refs.glob("*.json"):
            t = rj.read_text(errors="ignore")
            for mm in ARXIV_RE.finditer(t):
                ids.add(mm.group(1).lower())
            for mm in DOI_RE.finditer(t):
                dois.add(mm.group(0).lower().rstrip(".,;"))
    for csv in (root / "docs" / "audits").glob("2026-12-05-literature-inventory-*.csv"):
        for mm in ARXIV_RE.finditer(csv.read_text(errors="ignore")):
            ids.add(mm.group(1).lower())
    return ids, dois


def is_held(c, held):
    ids, dois = held
    if c.get("arxiv") and c["arxiv"].lower() in ids: return True
    if c.get("doi") and c["doi"].lower() in dois: return True
    return False


# ---------- local scan ----------------------------------------------------
def local_scan(prof, gaps, root=ROOT, max_chars=60_000, per_gap=25):
    lib = root / "library"
    docs = []
    for sj in sorted(lib.glob("*/structure.json")):
        try:
            s = json.loads(sj.read_text())
        except Exception:
            continue
        md = s.get("metadata", {})
        parts = [md.get("title") or "", md.get("abstract") or ""]
        got = 0
        for f in sorted((sj.parent / "sections").glob("*.md")) if (sj.parent / "sections").is_dir() else []:
            t = f.read_text(errors="ignore"); parts.append(t); got += len(t)
            if got > max_chars: break
        docs.append({"doc": sj.parent.name, "title": md.get("title") or "", "arxiv": (md.get("arxiv") or {}).get("id"),
                     "doi": md.get("doi"), "text": "\n".join(parts)})
    out = {}
    for g in gaps:
        rows = []
        for d in docs:
            sc = score(d["text"], g, prof)
            if len(sc["topic_terms"]) >= 3:
                rows.append({"source": "library", "id": d["doc"], "title": d["title"], "arxiv": d["arxiv"],
                             "doi": d["doi"], "held": True, **sc})
        rows.sort(key=lambda r: -r["rank"])
        out[g["id"]] = rows[:per_gap]
    return out


# ---------- polite HTTP ---------------------------------------------------
_last = {}
_robots = {}


def _robots_ok(host, url):
    if host not in _robots:
        rp = urllib.robotparser.RobotFileParser()
        try:
            req = urllib.request.Request(f"https://{host}/robots.txt", headers={"User-Agent": UA})
            body = urllib.request.urlopen(req, timeout=15).read().decode("utf-8", "ignore")
            rp.parse(body.splitlines())
        except Exception:
            rp = None  # no robots.txt reachable: API endpoints documented for programmatic use
        _robots[host] = rp
    rp = _robots[host]
    return True if rp is None else rp.can_fetch(UA, url)


def http_get(url, cache_dir, accept="application/json"):
    host = urllib.parse.urlparse(url).netloc
    cp = Path(cache_dir) / (hashlib.sha1(url.encode()).hexdigest() + ".txt")
    if cp.exists():
        return cp.read_text()
    if not _robots_ok(host, url):
        raise RuntimeError(f"robots.txt disallows {url}")
    wait = MIN_DELAY - (time.time() - _last.get(host, 0))
    if wait > 0: time.sleep(wait)
    req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": accept})
    try:
        body = urllib.request.urlopen(req, timeout=30).read().decode("utf-8", "ignore")
    except urllib.error.URLError as e:
        msg = str(e)
        if "403" in msg or "tunnel" in msg.lower() or "Forbidden" in msg:
            raise HostBlocked(host, msg)
        raise
    _last[host] = time.time()
    cp.parent.mkdir(parents=True, exist_ok=True)
    cp.write_text(body)
    return body


# ---------- backends (each returns list of candidate dicts) ---------------
def q_inspire(q, cache, n=15):
    u = "https://inspirehep.net/api/literature?" + urllib.parse.urlencode(
        {"q": q, "size": n, "sort": "mostrecent", "fields": "titles,arxiv_eprints,abstracts,dois,citation_count"})
    out = []
    for h in json.loads(http_get(u, cache)).get("hits", {}).get("hits", []):
        m = h["metadata"]
        out.append({"title": (m.get("titles") or [{}])[0].get("title", ""),
                    "abstract": (m.get("abstracts") or [{}])[0].get("value", ""),
                    "arxiv": (m.get("arxiv_eprints") or [{}])[0].get("value"),
                    "doi": (m.get("dois") or [{}])[0].get("value"), "cites": m.get("citation_count")})
    return out


def q_arxiv(q, cache, n=15):
    u = "https://export.arxiv.org/api/query?" + urllib.parse.urlencode(
        {"search_query": f"all:{q}", "max_results": n, "sortBy": "relevance"})
    ns = {"a": "http://www.w3.org/2005/Atom"}
    root = ET.fromstring(http_get(u, cache, "application/atom+xml"))
    out = []
    for e in root.findall("a:entry", ns):
        idu = e.findtext("a:id", "", ns)
        m = ARXIV_RE.search(idu.split("/abs/")[-1])
        out.append({"title": " ".join((e.findtext("a:title", "", ns) or "").split()),
                    "abstract": " ".join((e.findtext("a:summary", "", ns) or "").split()),
                    "arxiv": m.group(1) if m else None, "doi": None})
    return out


def q_s2(q, cache, n=15):
    u = "https://api.semanticscholar.org/graph/v1/paper/search?" + urllib.parse.urlencode(
        {"query": q, "limit": n, "fields": "title,abstract,externalIds,citationCount"})
    out = []
    for p in json.loads(http_get(u, cache)).get("data", []):
        x = p.get("externalIds") or {}
        out.append({"title": p.get("title") or "", "abstract": p.get("abstract") or "",
                    "arxiv": x.get("ArXiv"), "doi": x.get("DOI"), "cites": p.get("citationCount")})
    return out


def q_crossref(q, cache, n=15):
    u = "https://api.crossref.org/works?" + urllib.parse.urlencode({"query": q, "rows": n})
    out = []
    for p in json.loads(http_get(u, cache)).get("message", {}).get("items", []):
        out.append({"title": (p.get("title") or [""])[0], "abstract": re.sub("<[^>]+>", "", p.get("abstract", "")),
                    "arxiv": None, "doi": p.get("DOI")})
    return out


def q_openalex(q, cache, n=15):
    u = "https://api.openalex.org/works?" + urllib.parse.urlencode({"search": q, "per-page": n})
    out = []
    for p in json.loads(http_get(u, cache)).get("results", []):
        inv = p.get("abstract_inverted_index") or {}
        words = sorted(((i, w) for w, ix in inv.items() for i in ix))
        doi = (p.get("doi") or "").replace("https://doi.org/", "") or None
        out.append({"title": p.get("title") or "", "abstract": " ".join(w for _, w in words),
                    "arxiv": None, "doi": doi, "cites": p.get("cited_by_count")})
    return out


BACKENDS = {"inspire": q_inspire, "arxiv": q_arxiv, "s2": q_s2, "crossref": q_crossref, "openalex": q_openalex}


def expand_ids(backend, aid, cache, n=25):
    """Forward and backward citations of one seed (INSPIRE or Semantic Scholar)."""
    out = []
    if backend == "inspire":
        for rel in ("refersto", "citedby"):
            out += q_inspire(f"{rel}:arxiv:{aid}", cache, n)
    elif backend == "s2":
        for rel in ("citations", "references"):
            u = f"https://api.semanticscholar.org/graph/v1/paper/ARXIV:{aid}/{rel}?" + urllib.parse.urlencode(
                {"limit": n, "fields": "title,abstract,externalIds,citationCount"})
            for p in json.loads(http_get(u, cache)).get("data", []):
                p = p.get("citingPaper") or p.get("citedPaper") or {}
                x = p.get("externalIds") or {}
                out.append({"title": p.get("title") or "", "abstract": p.get("abstract") or "",
                            "arxiv": x.get("ArXiv"), "doi": x.get("DOI"), "cites": p.get("citationCount")})
    else:
        raise SystemExit("expand supports --backend inspire or s2")
    return out


def rank_candidates(cands, gap, prof, held):
    seen, rows = set(), []
    for c in cands:
        k = c.get("arxiv") or c.get("doi") or c["title"].lower()
        if k in seen: continue
        seen.add(k)
        sc = score(c["title"] + " " + c.get("abstract", ""), gap, prof)
        rows.append({"source": "online", **c, "held": is_held(c, held), **sc})
    rows = [r for r in rows if r["topic_terms"]]
    rows.sort(key=lambda r: (r["held"], -r["rank"]))  # new papers first
    return rows


# ---------- emit ----------------------------------------------------------
def bib_stub(c):
    key = re.sub(r"\W+", "", (c["title"].split() or ["x"])[0].lower()) + (c.get("arxiv") or "").replace(".", "").replace("/", "")
    note = ("ACCESS: " + (f"arXiv {c['arxiv']} abstract page open; PDF not redistributed (light ingest, owner 2026-12-04). " if c.get("arxiv") else "publisher copy; access not checked. ")
            + "UNVERIFIED: authors, year, venue, pages (crawler metadata only; verify before citing).")
    s = {"$schema": "folio-reference/v1", "id": key, "type": "article-journal", "title": c["title"], "note": note}
    if c.get("doi"): s["DOI"] = c["doi"]
    if c.get("arxiv"): s["number"] = f"arXiv:{c['arxiv']}"
    return s


def emit(results, prof, out_dir, only_new=True):
    out_dir = Path(out_dir); (out_dir / "bib-stubs").mkdir(parents=True, exist_ok=True)
    md = ["# Gap-crawler candidates\n", "Scope (a): candidates only, no exclusions. Ranked: topical coverage, then derivation-rule language minus fit language. Read each before any use; metadata unverified.\n"]
    gaps = {g["id"]: g for g in prof["gaps"]}
    for gid, rows in results.items():
        g = gaps[gid]
        md.append(f"\n## {g['title']} (`{gid}`)\n\nMissing quantity: {g['target']}.\n")
        shown = [r for r in rows if not (only_new and r.get("held"))][:10] or rows[:5]
        md.append("| rank | held | id | title | derive/fit | topic terms |\n|---|---|---|---|---|---|")
        for r in shown:
            ident = r.get("id") or r.get("arxiv") or r.get("doi") or ""
            md.append(f"| {r['rank']} | {'yes' if r.get('held') else 'NEW'} | {ident} | {r['title'][:90]} | {r['derive_hits']}/{r['fit_hits']} | {', '.join(r['topic_terms'][:4])} |")
            if not r.get("held") and r["source"] == "online":
                (out_dir / "bib-stubs" / (bib_stub(r)["id"] + ".json")).write_text(json.dumps(bib_stub(r), indent=2) + "\n")
        md.append(f"\nPreregistered test sketch (complete after reading the top hit, before any run): {g['prereg']}\n")
    p = out_dir / "candidates.md"; p.write_text("\n".join(md) + "\n")
    (out_dir / "candidates.json").write_text(json.dumps(results, indent=1))
    return p


# Measured 2026-12-05 from the qou cloud sandbox (see docs/audits/2026-12-05-gap-crawler.md).
# curl/urllib: every host below except api.github.com, raw.githubusercontent.com, pypi.org is a proxy 403.
# WebFetch (agent tool, not scriptable): 'full' = full text (paged, 100k chars per call), 'meta' = metadata/abstract.
LADDER = [
    ("ar5iv", "https://ar5iv.labs.arxiv.org/html/{arxiv}", "full", "paged: re-call with offset=100000"),
    ("arxiv-abs", "https://arxiv.org/abs/{arxiv}", "meta", "abstract + journal-ref + DOI link"),
    ("arxiv-pdf", "https://arxiv.org/pdf/{arxiv}", "full", "worked for 1309.3796 (120k chars); stored copy"),
    ("openalex", "https://api.openalex.org/works/doi:{doi}", "meta", "OA status, abstract index"),
    ("crossref", "https://api.crossref.org/works/{doi}", "meta", "volume/pages; shared rate limit, retry once"),
    ("unpaywall", "https://api.unpaywall.org/v2/{doi}?email=<generic-contact>", "meta", "OA location URL; needs a contact email: ask owner, never use personal one"),
    ("inspire", "https://inspirehep.net/api/literature?q=arxiv:{arxiv}", "meta", "returned empty for 1801.00191 via WebFetch: do not trust empty"),
    ("doi", "https://doi.org/{doi}", "meta", "302 to publisher; follow once; publisher pages often paywalled"),
]
UNREACHABLE = {"export.arxiv.org": "robots_disallowed (WebFetch)", "api.semanticscholar.org": "client_error",
               "europepmc.org": "client_error", "core.ac.uk": "robots_disallowed", "hal.science": "Anubis bot wall"}


def ladder(arxiv=None, doi=None):
    rows = []
    for name, tpl, kind, note in LADDER:
        if ("{arxiv}" in tpl and not arxiv) or ("{doi}" in tpl and not doi): continue
        rows.append({"rung": name, "url": tpl.format(arxiv=arxiv or "", doi=doi or ""), "yields": kind, "note": note})
    return rows


def score_text(path, prof, gap_id):
    """Score text an agent saved from WebFetch (or a PDF the owner downloaded) against one gap."""
    g = next(x for x in prof["gaps"] if x["id"] == gap_id)
    return score(Path(path).read_text(errors="ignore"), g, prof)


def write_plan(prof, gaps, out_dir):
    out_dir = Path(out_dir); out_dir.mkdir(parents=True, exist_ok=True)
    lines = ["# Query pack (for agents with WebSearch/WebFetch only)\n"]
    for g in gaps:
        lines.append(f"\n## {g['id']}: {g['target']}\n")
        for q in g["queries"]:
            lines.append(f"- WebSearch: `{q}`")
            lines.append(f"  - INSPIRE: https://inspirehep.net/api/literature?q={urllib.parse.quote(q)}&size=15")
            lines.append(f"  - arXiv: https://export.arxiv.org/api/query?search_query=all:{urllib.parse.quote(q)}&max_results=15")
        for s in g["seed_ids"]:
            lines.append(f"- citations of seed {s}: https://inspirehep.net/api/literature?q=refersto:arxiv:{s}  and  citedby:arxiv:{s}")
        lines.append("- keep hits whose abstract states a derivation rule for the target; discard fits; record only abstract-level facts, mark the rest UNVERIFIED")
    p = out_dir / "query-pack.md"; p.write_text("\n".join(lines) + "\n"); return p


def probe():
    import subprocess
    res = {}
    for h in list(HOSTS.values()) + EXTRA_PROBE:
        r = subprocess.run(["curl", "-sS", "-m", "10", "-o", "/dev/null", "-w", "%{http_code}", f"https://{h}/"],
                           capture_output=True, text=True)
        res[h] = r.stdout.strip() if r.returncode == 0 else "BLOCKED: " + r.stderr.strip().splitlines()[-1][:80]
    return res


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("cmd", choices=["probe", "local", "plan", "online", "expand", "emit", "ladder", "score"])
    ap.add_argument("infile", nargs="?")
    ap.add_argument("--gap"); ap.add_argument("--backend", default="inspire", choices=list(BACKENDS))
    ap.add_argument("--out", default="gap-crawl-out"); ap.add_argument("--profiles", default=str(HERE / "gap_profiles.json"))
    a = ap.parse_args(argv)
    prof = load_profiles(a.profiles)
    gaps = [g for g in prof["gaps"] if not a.gap or g["id"] == a.gap]
    out = Path(a.out); out.mkdir(parents=True, exist_ok=True)
    if a.cmd == "probe":
        for h, s in probe().items(): print(f"{h:30s} {s}")
        return 0
    if a.cmd == "ladder":
        for r in ladder(*(a.infile.split(",") + [None])[:2] if a.infile and "," in a.infile else (a.infile, None)):
            print(f"{r['rung']:10s} {r['yields']:5s} {r['url']}  # {r['note']}")
        return 0
    if a.cmd == "score":
        print(json.dumps(score_text(a.infile, prof, a.gap), indent=1)); return 0
    if a.cmd == "plan":
        print(write_plan(prof, gaps, out)); return 0
    if a.cmd == "emit":
        print(emit(json.loads(Path(a.infile).read_text()), prof, out)); return 0
    if a.cmd == "local":
        res = local_scan(prof, gaps)
    else:
        held, cache, res = held_index(), out / "cache", {}
        try:
            for g in gaps:
                cands = []
                if a.cmd == "online":
                    for q in g["queries"]: cands += BACKENDS[a.backend](q, cache)
                else:
                    for s in g["seed_ids"]: cands += expand_ids(a.backend, s, cache)
                res[g["id"]] = rank_candidates(cands, g, prof, held)
        except HostBlocked as e:
            print(f"ERROR: {e}", file=sys.stderr)
            print("Fallback: python3 gap_crawl.py plan  (query pack for WebSearch/WebFetch)", file=sys.stderr)
            return 2
    (out / f"{a.cmd}.json").write_text(json.dumps(res, indent=1))
    print(emit(res, prof, out)); return 0


if __name__ == "__main__":
    sys.exit(main())
