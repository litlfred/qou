#!/usr/bin/env python3
"""Coordinates in the paper's definitions: count them, and let the count only fall.

Owner directive 2026-12-28 (epic qou-x2v3, bean qou-jv66): definitions are free of coordinates as
far as possible, and charts are kept for computation after transcription.

Reads the `.md` page of every `def:` block and counts words in five classes:

  basis        a basis, or basis elements
  matrix       a matrix, a determinant or an adjugate
  normal-form  a normal form
  order        an ordering of vertices, letters or monomials
  chart        a chart, coordinates or a ground vertex

This is a WORD MATCH, not a verdict. A page may name a basis and still define its object without
one. The verdict of a reader goes in `docs/audits/chart-in-definition-verdicts.json` as
`{"def:label": {"verdict": ..., "reason": text, "counts": {class: n}}}`, with the counts that were
read and one of four verdicts:

  chart    the definition is a chart, a basis or an algorithm, and says so
  sound    the object does not go through the coordinates that the page names
  restate  the object does not depend on the coordinates, but the page defines it through them
  depends  another choice of coordinates gives another object

`chart` and `sound` allow the counts that were read; `restate` and `depends` are the debt.

Modes:
  --summary          totals and the pages with the most hits (default); other statements are counted
                     but not held
  --list             every definition with a hit
  --check            fail if a definition has more hits than its baseline and its verdict allow; a
                     page that is not in the baseline starts at zero
  --shrink           lower the baseline to today's counts; never raises an entry
  --write-baseline   first baseline; refuses when one exists
  --selftest         known positives and negatives
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPER = ROOT / "folio" / "quantum-observable-universe"
BASELINE = ROOT / "docs" / "audits" / "chart-in-definition-baseline.json"
VERDICTS = ROOT / "docs" / "audits" / "chart-in-definition-verdicts.json"
ALLOWED = ("chart", "sound")
DEBT = ("restate", "depends")

LABEL = re.compile(r"""^\s*label:\s*["'](def|thm|prop|lem|cor|conj):([^"']+)["']""", re.M)
# Phrases that say an object has no coordinates, and the target of a link, are not hits.
IGNORED = re.compile(
    r"\]\([^)]*\)|<!--.*?-->"
    r"|\b(?:basis|coordinate|chart|matrix|order)[- ](?:free|independent)\b"
    r"|\b(?:no|without(?: an?| any)?|independent of the(?: choice of)?)\s+"
    r"(?:basis|coordinates?|chart|matrix|matrices|ordering|normal form|ground vertex)\b"
    r"|\bon the basis of\b",
    re.I | re.S,
)
CLASSES = {
    "basis": re.compile(r"\bbas[ie]s\b", re.I),
    "matrix": re.compile(r"\bmatri(?:x|ces)\b|\bdeterminants?\b|\badjugate\b|\\det\b", re.I),
    "normal-form": re.compile(r"\bnormal[- ]forms?\b", re.I),
    "order": re.compile(r"\borderings?\b|\blexicographic(?:ally)?\b|\bshortlex\b", re.I),
    "chart": re.compile(
        r"\bcharts?\b|\bcoordinates?\b|\bground(?:ed|ing)? (?:vertex|the network|at)\b", re.I
    ),
}


def hits(text: str) -> dict[str, int]:
    text = IGNORED.sub(" ", text)
    found = {name: len(rx.findall(text)) for name, rx in CLASSES.items()}
    return {name: n for name, n in found.items() if n}


def scan() -> dict[str, tuple[Path, dict[str, int]]]:
    pages: dict[str, tuple[Path, dict[str, int]]] = {}
    for ts in sorted(PAPER.rglob("*.ts")):
        md = ts.with_suffix(".md")
        if ".lake" in ts.parts or not md.exists():
            continue
        label = LABEL.search(ts.read_text(encoding="utf-8"))
        if label:
            pages[f"{label[1]}:{label[2]}"] = (md, hits(md.read_text(encoding="utf-8")))
    return pages


def load(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8")) if path.exists() else {}


def write_baseline(counts: dict[str, dict[str, int]]) -> None:
    BASELINE.write_text(json.dumps(counts, indent=1, sort_keys=True) + "\n", encoding="utf-8")


def growth(now: dict[str, dict[str, int]], baseline: dict, verdicts: dict) -> list[str]:
    """Counts above the larger of the baseline and the counts that a reader has judged."""
    out = []
    for label, counts in sorted(now.items()):
        entry = verdicts.get(label, {})
        read = entry.get("counts", {}) if entry.get("verdict") in ALLOWED else {}
        for name, n in counts.items():
            allowed = max(baseline.get(label, {}).get(name, 0), read.get(name, 0))
            if n > allowed:
                out.append(f"{label}: {name} {allowed} -> {n}")
    return out


def bad_verdicts(verdicts: dict) -> list[str]:
    return [
        f"{label}: an entry needs a verdict ({', '.join(ALLOWED + DEBT)}), a reason and counts"
        for label, e in sorted(verdicts.items())
        if e.get("verdict") not in ALLOWED + DEBT or not e.get("reason") or not e.get("counts")
    ]


def selftest() -> int:
    cases = [
        ("Choose a basis of $V$; the matrix of $f$ has determinant one.", {"basis": 1, "matrix": 2}),
        ("The normal form in the shortlex ordering.", {"normal-form": 1, "order": 2}),
        ("Grounding the network at $r$ in this chart.", {"chart": 2}),
        ("It uses no basis, no ordering and no ground vertex.", {}),
        ("A basis-free, coordinate-free definition over an ordered field.", {}),
        ("[the page](#def:matrix-basis) and the ground state", {}),
    ]
    failed = [(t, hits(t), want) for t, want in cases if hits(t) != want]
    judged = {"def:x": {"verdict": "chart", "reason": "r", "counts": {"basis": 3}}}
    debt = {"def:x": {"verdict": "depends", "reason": "r", "counts": {"basis": 3}}}
    checks = [
        growth({"def:x": {"basis": 2}}, {"def:x": {"basis": 2}}, {}) == [],
        len(growth({"def:x": {"basis": 3}}, {"def:x": {"basis": 2}}, {})) == 1,
        len(growth({"def:new": {"matrix": 1}}, {}, {})) == 1,
        growth({"def:x": {"basis": 3}}, {}, judged) == [],
        len(growth({"def:x": {"basis": 4}}, {}, judged)) == 1,
        len(growth({"def:x": {"basis": 3}}, {}, debt)) == 1,
        bad_verdicts(judged) == [] and len(bad_verdicts({"def:x": {"verdict": "ok"}})) == 1,
    ]
    for text, got, want in failed:
        print(f"FAIL {text!r}: got {got}, want {want}")
    if failed or not all(checks):
        print(f"selftest: failed ({checks})")
        return 1
    print(f"selftest: {len(cases) + len(checks)} cases passed")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    mode = parser.add_mutually_exclusive_group()
    for flag in ("summary", "list", "check", "shrink", "write-baseline", "selftest"):
        mode.add_argument(f"--{flag}", action="store_true")
    args = parser.parse_args()
    if args.selftest:
        return selftest()

    pages = scan()
    now = {label: h for label, (_, h) in pages.items() if label.startswith("def:") and h}
    baseline, verdicts = load(BASELINE), load(VERDICTS)

    if args.write_baseline:
        if BASELINE.exists():
            print("a baseline exists; use --shrink", file=sys.stderr)
            return 1
        write_baseline(now)
        print(f"wrote {BASELINE.relative_to(ROOT)}: {len(now)} definitions")
        return 0
    if args.shrink:
        lower = {}
        for label, counts in baseline.items():
            kept = {k: min(n, now.get(label, {}).get(k, 0)) for k, n in counts.items()}
            if any(kept.values()):
                lower[label] = {k: n for k, n in kept.items() if n}
        write_baseline(lower)
        print(f"baseline: {len(baseline)} -> {len(lower)} definitions")
        return 0
    if args.check:
        if not BASELINE.exists():
            print(f"missing {BASELINE.relative_to(ROOT)}", file=sys.stderr)
            return 1
        problems = bad_verdicts(verdicts) + growth(now, baseline, verdicts)
        for line in problems:
            print(line)
        unread = sum(label not in verdicts for label in now)
        debt = Counter(verdicts[label]["verdict"] for label in now if label in verdicts)
        print(f"chart-in-definition: {len(now)} definitions with hits, {unread} not yet read, "
              f"{debt['restate']} to restate, {debt['depends']} that depend on a choice, "
              f"{len(problems)} problem(s)")
        return 1 if problems else 0
    if args.list:
        for label, counts in sorted(now.items()):
            verdict = verdicts.get(label, {}).get("verdict", "unread")
            print(f"{label}\t{verdict}\t{counts}\t{pages[label][0].relative_to(ROOT)}")
        return 0

    total, some = Counter(), Counter()
    for label, (_, h) in pages.items():
        kind = label.split(":", 1)[0]
        total[kind] += 1
        some[kind] += bool(h)
    for kind in ("def", "thm", "prop", "lem", "cor", "conj"):
        print(f"{kind:5} {some[kind]:5} of {total[kind]:5} pages have a hit")
    print("\nDefinitions with the most hits:")
    for label, counts in sorted(now.items(), key=lambda kv: (-sum(kv[1].values()), kv[0]))[:15]:
        print(f"  {sum(counts.values()):3}  {label}  {counts}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
