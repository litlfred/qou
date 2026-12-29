#!/usr/bin/env python3
"""Check folio/classifications.json: every paper in folio/folio.ts has at least
one LCC number, and every LCC number is a concept of the 2024 Class Q scheme.

Usage: scripts/check-paper-classifications.py [--scheme PATH]

The scheme is folio-assistant-core's library/corpus/lcc-class-q-2024/
classification-scheme.json. Without --scheme the script looks for it beside
this checkout and in the mounted platform. Exits 1 on any finding.
Owner rulings 2026-12-27 and 2026-12-28.
"""
import argparse, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
REL = "library/corpus/lcc-class-q-2024/classification-scheme.json"
CANDIDATES = [ROOT.parent / "folio-assistant-core" / REL,
              ROOT / "folio-assistant" / "folio-assistant-core" / REL]
NOT_PAPERS = {"visualizer"}  # an app, not a paper


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--scheme")
    a = ap.parse_args()
    path = pathlib.Path(a.scheme) if a.scheme else next((p for p in CANDIDATES if p.exists()), None)
    if not path or not path.exists():
        print("scheme file not found; pass --scheme <path to classification-scheme.json>")
        return 1
    concepts = {}
    for c in json.loads(path.read_text())["concepts"]:
        concepts.setdefault(c["id"], c)

    def heading(n):
        c, parts = concepts.get(n), []
        while c:
            parts.append(c.get("caption", ""))
            c = concepts.get(c.get("broader"))
        return " > ".join(reversed(parts))

    data = json.loads((ROOT / "folio/classifications.json").read_text())
    dirs = set(re.findall(r'dir:\s*"([^"]+)"', (ROOT / "folio/folio.ts").read_text())) - NOT_PAPERS
    bad = 0
    for d in sorted(dirs - set(data["papers"])):
        print(f"MISSING  {d}: no classification record"); bad += 1
    for d, rec in sorted(data["papers"].items()):
        if d not in dirs:
            print(f"UNKNOWN  {d}: not a paper in folio/folio.ts"); bad += 1
        lcc = rec.get("lcc", [])
        if not lcc:
            print(f"MISSING  {d}: no LCC number"); bad += 1
        for n in lcc:
            if n in concepts:
                print(f"ok       {d}  {n}  {heading(n)}")
            else:
                print(f"NOTFOUND {d}  {n}: not a concept of the scheme"); bad += 1
    print(f"{bad} finding(s)")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
