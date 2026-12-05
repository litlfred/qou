#!/usr/bin/env python3
"""
library-question-scan — re-read the held library against a NEW question.

Owner, 2026-12-04: "some of it ingested long ago w/o 'is it useful' and for
only very specific context. Update the research skills ... so that the Library
can be re-looked at whenever there is a new question to see if there's anything
relevant."

A document is ingested for one question and then forgotten. This scans every
held document for a question it was NOT ingested for. It reads, per document,
what the library already holds about it, with no network and no model:

  * the title (manifest.jsonld `title`, or referenced.json `identity.title`)
  * the extractive brief in `library/INDEX.md`
  * the manifest `narrative` when present
  * candidate statements, names and section titles in `candidates.json`
  * the `note` of the `folio/references/*.json` entry that points at it
  * every `folio/references/*.json` entry with no library copy (kind `reference`):
    its title, authors, container and note, so a work cited in the bibliography but
    never ingested is still found (and flagged as having no held text)

and ranks them with BM25 against the question's terms. A referenced
(fair-use) source has only its title and result index, and a bibliography-only
reference only its citation, so they score lower than a fully ingested one; the
scan says which kind each hit is ([full], [referenced], [reference] = no held copy).

The number is topical proximity, not relevance. Open the top hits and decide;
record the verdict per the `document-intake` §Usefulness report.

Usage:
    scripts/library-question-scan.py "q-Racah polynomials Leonard pairs tetrahedron algebra"
    scripts/library-question-scan.py --top 25 --json "Bost-Connes KMS states"
    scripts/library-question-scan.py --questions questions.txt   # one question per line,
                                                                 # "label: terms" allowed
Exit 0 always (a scan with no hit is an answer: "nothing held on point").
"""
from __future__ import annotations

import argparse
import glob
import json
import math
import os
import re
import sys
from collections import Counter

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
LIB = os.path.join(ROOT, "library")

STOP = set(
    """a an and are as at be by for from in into is it its of on or that the this to with
    we our us via using use used than then there these those which who whose what when where
    how does do can not no all any each per between over under up down new one two three
    theorem lemma proposition corollary definition proof section paper result results""".split()
)


def tokens(text: str) -> list[str]:
    out = []
    raw = []
    for t in re.findall(r"[a-z0-9][a-z0-9\-]*", text.lower()):
        t = t.strip("-")
        raw.append(t)
        if "-" in t:  # "neumann-zagier", "three-manifold": keep the compound and its parts
            raw.extend(x for x in t.split("-") if x)
    for t in raw:
        if len(t) < 2 or t in STOP:
            continue
        # light stemming: plural and common suffixes
        if len(t) > 4 and not t.endswith(("ss", "us", "is")):
            if t.endswith("ies"):
                t = t[:-3] + "y"
            elif t.endswith(("ses", "xes", "zes", "ches", "shes")):
                t = t[:-2]
            elif t.endswith("s"):
                t = t[:-1]
        out.append(t)
    return out


def load_json(path: str):
    try:
        with open(path, encoding="utf-8") as fh:
            return json.load(fh)
    except Exception:
        return None


def index_briefs() -> dict[str, str]:
    briefs = {}
    path = os.path.join(LIB, "INDEX.md")
    if not os.path.exists(path):
        return briefs
    row = re.compile(r"^\| \[`([^`]+)`\]\([^)]*\) \| (.*) \|$")
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            m = row.match(line.rstrip("\n"))
            if m:
                briefs[m.group(1)] = m.group(2)
    return briefs


def reference_notes() -> dict[str, list[str]]:
    """library doc id -> [reference id + note] from folio/references."""
    out: dict[str, list[str]] = {}
    for p in glob.glob(os.path.join(ROOT, "folio", "references", "*.json")):
        r = load_json(p)
        if not isinstance(r, dict):
            continue
        docs = []
        lib = r.get("library")
        if isinstance(lib, dict):
            docs += [lib.get("docId")] + list(lib.get("alternates") or [])
        note = str(r.get("note", ""))
        docs += re.findall(r"library/([A-Za-z0-9._\-]+)/", note)
        if os.path.isdir(os.path.join(LIB, str(r.get("id", "")))):
            docs.append(r["id"])
        authors = " ".join(f"{a.get('family','')} {a.get('given','')}" for a in r.get("author") or []
                           if isinstance(a, dict))
        line = f"{r.get('id','')} {r.get('title','')} {authors} {r.get('container-title','')} {note}"
        for doc in dict.fromkeys(d for d in docs if d):
            out.setdefault(doc, []).append(line)
    return out


def corpus() -> list[dict]:
    briefs = index_briefs()
    notes = reference_notes()
    docs = []
    for d in sorted(glob.glob(os.path.join(LIB, "*/"))):
        doc_id = os.path.basename(d.rstrip("/"))
        man = load_json(os.path.join(d, "manifest.jsonld")) or {}
        ref = load_json(os.path.join(d, "referenced.json")) or {}
        cand = load_json(os.path.join(d, "candidates.json")) or {}
        title = man.get("title") or (ref.get("identity") or {}).get("title") or ""
        if not title or title == doc_id or title.startswith("PII:") or title.lower().startswith("arxiv:"):
            title = briefs.get(doc_id, "").split(" — ")[0] or title
        kind = "referenced" if ref else ("full" if os.path.isdir(os.path.join(d, "sections")) else "other")
        parts = [title, title, briefs.get(doc_id, ""), str(man.get("narrative", ""))]
        for c in (cand.get("candidates") or []) if isinstance(cand, dict) else []:
            if isinstance(c, dict):
                parts += [str(c.get(k, "")) for k in ("name", "statement", "section_title")]
        parts += notes.get(doc_id, [])
        text = " ".join(p for p in parts if p)
        if not text.strip():
            continue
        docs.append({"id": doc_id, "title": title or briefs.get(doc_id, "")[:90], "kind": kind,
                     "tf": Counter(tokens(text)), "len": 0})
    for p in sorted(glob.glob(os.path.join(ROOT, "folio", "references", "*.json"))):
        r = load_json(p)
        if not isinstance(r, dict) or not r.get("id"):
            continue
        rid = r["id"]
        lib = r.get("library") if isinstance(r.get("library"), dict) else {}
        held = [lib.get("docId"), rid] + re.findall(r"library/([A-Za-z0-9._\-]+)/", str(r.get("note", "")))
        if any(h and os.path.isdir(os.path.join(LIB, h)) for h in held):
            continue  # already scored through its library copy
        authors = " ".join(f"{a.get('family','')} {a.get('given','')}" for a in r.get("author") or []
                           if isinstance(a, dict))
        title = str(r.get("title", ""))
        text = " ".join([title, title, authors, str(r.get("container-title", "")), str(r.get("note", ""))])
        docs.append({"id": rid, "title": title, "kind": "reference", "tf": Counter(tokens(text)), "len": 0})
    for doc in docs:
        doc["len"] = sum(doc["tf"].values())
    return docs


def bm25(docs: list[dict], query: str, top: int, k1: float = 1.4, b: float = 0.75):
    q = list(dict.fromkeys(tokens(query)))
    if not q or not docs:
        return []
    n = len(docs)
    avg = sum(d["len"] for d in docs) / n
    df = {t: sum(1 for d in docs if t in d["tf"]) for t in q}
    scored = []
    for d in docs:
        s, hit = 0.0, []
        for t in q:
            f = d["tf"].get(t, 0)
            if not f:
                continue
            idf = math.log(1 + (n - df[t] + 0.5) / (df[t] + 0.5))
            s += idf * f * (k1 + 1) / (f + k1 * (1 - b + b * d["len"] / avg))
            hit.append(t)
        if s > 0:
            # documents matching more distinct question terms first
            scored.append((s * (len(hit) / len(q)) ** 0.5, d, hit))
    scored.sort(key=lambda x: -x[0])
    return [{"doc": d["id"], "title": d["title"], "kind": d["kind"], "score": round(s, 2),
             "terms": hit} for s, d, hit in scored[:top]]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("question", nargs="*", help="the new question, in words")
    ap.add_argument("--questions", help="file with one question per line ('label: terms' allowed)")
    ap.add_argument("--top", type=int, default=12)
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--root", help="qou checkout to scan (default: the one holding this script)")
    a = ap.parse_args()
    if a.root:
        global ROOT, LIB
        ROOT = os.path.abspath(a.root)
        LIB = os.path.join(ROOT, "library")
    qs: list[tuple[str, str]] = []
    if a.questions:
        with open(a.questions, encoding="utf-8") as fh:
            for line in fh:
                line = line.strip()
                if not line or line.startswith("#"):
                    continue
                label, _, terms = line.partition(":") if ":" in line else (line, "", line)
                qs.append((label.strip(), terms.strip() or label.strip()))
    if a.question:
        q = " ".join(a.question)
        qs.append((q, q))
    if not qs:
        ap.error("give a question or --questions FILE")
    docs = corpus()
    held = sum(1 for d in docs if d["kind"] != "reference")
    if held == 0:
        print(f"library-question-scan: no library documents found under {LIB}. Is library/ "
              "checked out (a sparse or shallow clone may omit it)? Results cover "
              "folio/references only.", file=sys.stderr)
    results = {label: bm25(docs, terms, a.top) for label, terms in qs}
    if a.json:
        json.dump(results, sys.stdout, ensure_ascii=False, indent=1)
        print()
        return 0
    for label, hits in results.items():
        print(f"## {label}")
        if not hits:
            print("  nothing held on point")
        for h in hits:
            print(f"  {h['score']:6.2f}  {h['doc']:<44} [{h['kind']}] {h['title'][:70]}  ({', '.join(h['terms'])})")
        print()
    return 0


if __name__ == "__main__":
    sys.exit(main())
