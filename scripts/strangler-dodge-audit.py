#!/usr/bin/env python3
"""Strangler-dodge audit: catch the ways a Lean change can pass a strangler
ratchet without draining it.

Owner, 2026-12-13: "add QA to check for open audit dodging". The drain-only
ratchets (matrix-use, base-ring, local-classical, transcendental-boundary) count
spellings. A change can lower or avoid the count by hiding a spelling while the
strangled object is still used. This audit counts those spellings, per Lean file
and after comments and strings are stripped:

  alias       a definition, abbreviation, notation or macro whose body is the bare
              strangled name: `abbrev Mat := Matrix`, `notation "M" => Matrix`,
              `def V : Type := Matrix (Fin 2) (Fin 2) R`, `abbrev em := Classical.em`.
              Each later use of the alias is invisible to the matrix-use and
              local-classical ratchets.
  export      `export Matrix (...)`, which puts Matrix names in scope unqualified.
  open-hide   under `open ... Matrix ...`: an unqualified use of a name that
              exists only in the `Matrix` namespace (`diagonal`, `kronecker`,
              `toLin'`, `mul_apply`, ...). One `open Matrix` token then stands for
              many Matrix uses that the ratchet does not see.
  location    a file under `QOU/Transcendental/` whose own code uses nothing
              analytic (no ℝ, ℂ, Real., Complex., Filter, limits, derivatives,
              sums, integrals, metrics). Advisory only: printed as WARN, never fails.
              The base-ring and transcendental ratchets expect fields and analysis
              there, so moving algebra there removes it from their view.

What this audit does NOT cover (other gates do): `def X : True := trivial` and other
vacuous proofs (lean-vacuity-axiom-audit.ts, `def-disguised-true`), raising a
baseline (strangler-ratchet-diff.py, "baselines only shrink"), and sorry without a
reference. Blind spots, by design: a name reached through a lemma whose own name
is not in the list below, and an alias defined in a baselined file and used in a
new one (the use is not a spelling this audit can tie to Matrix).

Modes, as for the other ratchets:
  (default)   counts by kind and the heaviest files
  --write     write the baseline (only when none exists)
  --check     exit 1 on a NEW file or a GREW count
  --shrink    lower baseline counts (never raises)
  --selftest  check the detector on fixed snippets

The baseline only shrinks. Never raise it: drain the hidden use instead (restate
over Module.End, use a generic ring, add a Decidable hypothesis), or qualify the
name so the ratchet that owns it can count it.
"""
import importlib.util
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe"
sys.path.insert(0, str(ROOT / "scripts/lib"))
from paper_roots import paper_files as _paper_files  # noqa: E402  (the five MEQOU folders)
BASELINE = ROOT / "docs/audits/strangler-dodge-baseline.json"

_spec = importlib.util.spec_from_file_location(
    "tba", ROOT / "scripts/transcendental-boundary-audit.py")
_tba = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_tba)
strip_comments = _tba.strip_comments

_PRE = r"^[ \t]*(?:@\[[^\]]*\][ \t]*)?(?:(?:private|protected|noncomputable|local|scoped)[ \t]+)*"
ALIAS = re.compile(
    # a Matrix type alias (def/abbrev/notation/macro whose body is `Matrix ...`) ...
    _PRE + r"(?:abbrev|def|notation|macro|syntax)\b[^\n]*?(?::=|=>)[ \t]*@?Matrix(?![\w.'])"
    # ... or a bare Classical constant renamed by abbrev/notation (not an application in a def body)
    r"|" + _PRE + r"(?:abbrev|notation|macro)\b[^\n]*?(?::=|=>)[ \t]*@?Classical\.\w+[ \t]*$",
    re.M)
EXPORT = re.compile(r"^[ \t]*export[ \t]+Matrix\b", re.M)
OPEN_MATRIX = re.compile(r"^[ \t]*open\b(?![ \t]+scoped)[^\n]*(?<![\w.'])Matrix(?![\w.'])", re.M)
# Names that live only in Mathlib's `Matrix` namespace (or whose unqualified form,
# under `open Matrix`, resolves there). Kept short and unambiguous on purpose.
MATRIX_ONLY = [
    "diagonal", "diagonalAlgHom", "diagonal_apply", "kronecker", "kronecker_apply",
    "kroneckerMap", "toLin'", "toLin'_apply", "toLinAlgEquiv'", "toLinAlgEquiv",
    "of_apply", "mul_apply", "one_apply", "add_apply", "sum_apply", "smul_apply",
    "single_apply", "stdBasisMatrix", "submatrix", "blockDiagonal", "reindex",
    "det_fin_two", "det_fin_three", "trace_fin_two", "trace_fin_three",
    "inv_eq_left_inv", "inv_eq_right_inv", "nonsing_inv", "transpose_apply",
]
UNQUAL = re.compile(r"(?<![\w.'])(" + "|".join(re.escape(n) for n in MATRIX_ONLY) + r")(?![\w'])")
# Analytic content in the file's own code (imports are no guide: Mathlib.Tactic pulls
# in the reals, and many algebraic modules are imported by analytic ones).
ANALYTIC_USE = re.compile(
    r"ℝ|ℂ|(?<![\w.])(?:Real|Complex|NNReal|EReal|Filter|MeasureTheory|intervalIntegral)\.|"
    r"(?<![\w.'])(?:Tendsto|HasDerivAt|deriv|Continuous|ContinuousOn|Differentiable|"
    r"IsLittleO|IsBigO|Summable|tsum|HasSum|Metric|dist|EMetric|Real|Complex|"
    r"Filter|nhds|atTop|ENNReal|NNReal|Integrable|MeasurableSet)(?![\w'])|∫|∑'|𝓝")
KINDS = ["alias", "export", "open-hide", "location"]
# `location` is a heuristic (a file can be analytic through names this audit does
# not list); it is reported as WARN, never as a failing NEW/GREW line.
ADVISORY = {"location"}


def count(code: str, rel: str = "") -> dict:
    code = strip_comments(code)
    out = {}
    n = len(ALIAS.findall(code))
    if n:
        out["alias"] = n
    n = len(EXPORT.findall(code))
    if n:
        out["export"] = n
    if OPEN_MATRIX.search(code):
        n = len(UNQUAL.findall(code))
        if n:
            out["open-hide"] = n
    if "QOU/Transcendental/" in rel and not ANALYTIC_USE.search(code):
        out["location"] = 1
    return out


def scan() -> dict:
    hits = {}
    for p, rel in _paper_files(ROOT):
        if "/.lake/" in f"/{rel}":
            continue
        c = count(p.read_text(encoding="utf-8", errors="replace"), rel)
        if c:
            hits[rel] = c
    return hits


def selftest() -> int:
    cases = [
        ("abbrev Mat := Matrix", "", {"alias": 1}),
        ("noncomputable def V : Type := Matrix (Fin 2) (Fin 2) R", "", {"alias": 1}),
        ("local notation \"M\" => Matrix", "", {"alias": 1}),
        ("abbrev em' := Classical.em", "", {"alias": 1}),
        ("def d := Matrix.diagonal f", "", {}),
        ("export Matrix (diagonal)", "", {"export": 1}),
        ("open Matrix\ntheorem t : diagonal f = 1 := by rw [diagonal_apply, Matrix.one_apply]", "",
         {"open-hide": 2}),
        ("open Matrix in\ndef x := kronecker A B", "", {"open-hide": 1}),
        ("def x := diagonal f", "", {}),
        ("open Foo\n-- diagonal\ndef y := 1", "", {}),
        ("import Mathlib.Tactic\ndef z (n : ℕ) := n + 1", "lean/QOU/Transcendental/A.lean", {"location": 1}),
        ("import Mathlib.Tactic\ndef z (x : ℝ) := Real.log x", "lean/QOU/Transcendental/A.lean", {}),
        ("noncomputable def coord (d : D) : G := Classical.choose\n  (h d)", "", {}),
    ]
    bad = 0
    for src, rel, want in cases:
        got = count(src, rel)
        if got != want:
            bad += 1
            print(f"FAIL {src!r}: got {got}, want {want}")
    print(f"selftest: {len(cases) - bad}/{len(cases)} pass")
    return 1 if bad else 0


def load_base() -> dict:
    return json.loads(BASELINE.read_text())["files"]


def dump(files: dict) -> None:
    total = {k: sum(v.get(k, 0) for v in files.values()) for k in KINDS}
    BASELINE.write_text(json.dumps({
        "schema": "strangler-dodge/v1",
        "owner": "2026-12-13 add QA to check for open audit dodging",
        "note": "drain-only; never raise. Lower with --shrink.",
        "totals": total,
        "files": files}, indent=1, ensure_ascii=False) + "\n")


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
        bad = 0
        for f in sorted(hits):
            for k, n in sorted(hits[f].items()):
                b = base.get(f, {}).get(k, 0)
                if k in ADVISORY:
                    if n > b:
                        print(f"WARN {f}  {k}  (advisory: is this file analytic?)")
                    continue
                if n > b:
                    tag = "NEW " if b == 0 else "GREW"
                    print(f"{tag} {f}  {k}: {b} -> {n}  (a hidden strangled use; see "
                          f"scripts/strangler-dodge-audit.py)")
                    bad += 1
        for f in sorted(base):
            for k, n in sorted(base[f].items()):
                cur = hits.get(f, {}).get(k, 0)
                if cur < n:
                    print(f"SHRANK {f}  {k}: {n} -> {cur}")
        print(f"strangler-dodge: {bad} new or grown")
        return 1 if bad else 0
    total = {k: sum(v.get(k, 0) for v in hits.values()) for k in KINDS}
    print(f"strangler-dodge: {len(hits)} files; " + ", ".join(f"{k} {n}" for k, n in total.items()))
    for f, c in sorted(hits.items(), key=lambda kv: -sum(kv[1].values()))[:20]:
        print(f"  {sum(c.values()):4d}  {f}  {c}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
