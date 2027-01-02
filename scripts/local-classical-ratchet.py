#!/usr/bin/env python3
"""Local classical use ratchet (epic qou-4ljd, milestone qou-ifwe).

Owner, 2026-11-29: strangle the constructive side (choice, Zorn, excluded
middle). Owner card 2026-12-05 10:39Z, "Add Decidable hypotheses": lemmas that
are classical only because they decide an equality or membership take the
Decidable instance as a hypothesis. This ratchet keeps what that work removes
from coming back. A strangler starts with its ratchet (skill strangler-guard).

It counts, per Lean file and after comments and strings are stripped, the
places where a declaration's OWN term asks for classical logic:

  tactic     the `classical` tactic (inserts Classical.propDecidable)
  open       `open Classical` / `open scoped Classical` (also `... in`)
  constant   a named classical constant: Classical.choose / .choice / .em /
             .byContradiction / .byCases / .propDecidable / .decEq / .epsilon /
             .indefiniteDescription / .some ..., and Exists.choose

Blind spots, by design (a source scan cannot see them; the axiom census in
qou-a4r0 / qou-b18u can):
  - dot notation `h.choose` / `h.choose_spec` (indistinguishable here from the
    binomial `n.choose k`);
  - `by_contra`, `by_cases`, `omega`, `tauto`, `simp` reaching Classical.choice
    on a goal that is not decidable (omega closing a non-arithmetic goal does,
    finding of 2026-12-05);
  - choice inherited from Mathlib lemmas.

Modes
  (default)   counts by kind and the 20 heaviest files
  --write     write the baseline (only when none exists; never to raise one)
  --check     exit 1 on a file not in the baseline that uses classical (NEW)
              or a file whose count for a kind went up (GREW); drops are
              printed as SHRANK and are fine
  --shrink    lower baseline counts to the current ones (never raises)
  --selftest  check the detector on fixed snippets

The baseline only shrinks. Never raise it to get past --check: give the
declaration a Decidable hypothesis, an explicit witness, or a constructive
proof instead.
"""
import importlib.util
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# The library (lean/) and the content-block .lean siblings beside the chapters.
LEAN = ROOT / "folio/quantum-observable-universe"
sys.path.insert(0, str(ROOT / "scripts/lib"))
from paper_roots import paper_files as _paper_files  # noqa: E402  (the five MEQOU folders)
BASELINE = ROOT / "docs/audits/local-classical-baseline.json"

_spec = importlib.util.spec_from_file_location(
    "tba", ROOT / "scripts/transcendental-boundary-audit.py")
_tba = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_tba)
strip_comments = _tba.strip_comments

RX = {
    "tactic": re.compile(r"(?<![\w.'])classical(?![\w'!?])"),
    "open": re.compile(r"\bopen\b(?:[ \t]+scoped)?[^\n]*?(?<![\w.])Classical\b(?![\w.])"),
    "constant": re.compile(r"(?<![\w])(?:Classical\.[A-Za-z_]\w*|Exists\.choose(?:_spec)?)\b"),
}
KINDS = list(RX)


def count(code: str) -> dict:
    code = strip_comments(code)
    out = {}
    for k, rx in RX.items():
        n = len(rx.findall(code))
        if n:
            out[k] = n
    return out


def scan() -> dict:
    hits = {}
    for p, rel in _paper_files(ROOT):
        if "/.lake/" in f"/{rel}":
            continue
        c = count(p.read_text(encoding="utf-8", errors="replace"))
        if c:
            hits[rel] = c
    return hits


def selftest() -> int:
    cases = [
        ("theorem a : P := by\n  classical\n  exact x", {"tactic": 1}),
        ("open Classical in\ndef f := 1", {"open": 1}),
        ("open scoped Classical\n", {"open": 1}),
        ("open Finset Classical\n", {"open": 1}),
        ("def g := Classical.choose h\nlemma l := (Classical.choose_spec h)", {"constant": 2}),
        ("def g := Exists.choose h", {"constant": 1}),
        ("-- classical\n/- open Classical -/\ndef s := \"classical\"", {}),
        ("def b := n.choose k\ntheorem t := h.choose_spec", {}),
        ("theorem classical_foo : True := trivial\nopen ClassicalX", {}),
        ("import Mathlib.Logic.Classical\n", {}),
    ]
    bad = 0
    for src, want in cases:
        got = count(src)
        if got != want:
            bad += 1
            print(f"FAIL {src!r}: got {got}, want {want}")
    print(f"selftest: {len(cases) - bad}/{len(cases)} pass")
    return 1 if bad else 0


def load_base() -> dict:
    return json.loads(BASELINE.read_text())["files"]


def dump(files: dict) -> None:
    BASELINE.parent.mkdir(parents=True, exist_ok=True)
    total = {k: sum(v.get(k, 0) for v in files.values()) for k in KINDS}
    BASELINE.write_text(json.dumps({
        "schema": "local-classical/v1",
        "epic": "qou-4ljd",
        "note": "drain-only; never raise. Lower with --shrink.",
        "totals": total,
        "files": files}, indent=1, ensure_ascii=False, sort_keys=False) + "\n")


def main() -> int:
    if "--selftest" in sys.argv:
        return selftest()
    hits = scan()
    if "--write" in sys.argv:
        if BASELINE.exists():
            print(f"{BASELINE.relative_to(ROOT)} exists; use --shrink (the baseline never grows)")
            return 1
        dump(hits)
        print(f"wrote {len(hits)} files to {BASELINE.relative_to(ROOT)}")
        return 0
    if "--shrink" in sys.argv:
        base = load_base()
        new = {}
        for f, kinds in base.items():
            cur = hits.get(f, {})
            kept = {k: min(n, cur.get(k, 0)) for k, n in kinds.items() if min(n, cur.get(k, 0))}
            if kept:
                new[f] = kept
        dump(new)
        print(f"baseline: {len(base)} -> {len(new)} files")
        return 0
    if "--check" in sys.argv:
        base = load_base()
        bad = shrank = 0
        for f in sorted(hits):
            for k, n in sorted(hits[f].items()):
                b = base.get(f, {}).get(k, 0)
                if b == 0:
                    print(f"NEW  {f}  {k}: {b} -> {n}  (add a Decidable hypothesis or a "
                          f"constructive proof; see scripts/local-classical-ratchet.py)")
                    bad += 1
                elif n > b:
                    print(f"GREW {f}  {k}: {b} -> {n}")
                    bad += 1
        for f, kinds in sorted(base.items()):
            for k, b in sorted(kinds.items()):
                n = hits.get(f, {}).get(k, 0)
                if n < b:
                    print(f"SHRANK {f}  {k}: {b} -> {n}  (run --shrink to lower the baseline)")
                    shrank += 1
        tot = lambda d: sum(sum(v.values()) for v in d.values())
        print(f"local classical uses: {tot(hits)} in {len(hits)} files "
              f"(baseline {tot(base)} in {len(base)}); new/grew {bad}, shrank {shrank}")
        return 1 if bad else 0
    tot = {k: sum(v.get(k, 0) for v in hits.values()) for k in KINDS}
    print(f"files using classical: {len(hits)}; " + ", ".join(f"{k} {n}" for k, n in tot.items()))
    for f, v in sorted(hits.items(), key=lambda kv: -sum(kv[1].values()))[:20]:
        print(f"  {sum(v.values()):4d}  {f}  {v}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
