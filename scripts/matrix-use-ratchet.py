#!/usr/bin/env python3
"""Matrix-use ratchet (strangler guidance "Matrix to End", owner 2026-12-12).

Owner, 2026-12-12: "change all Lean Matrix uses to End() uses where possible",
"do properly, systematically; part of general strangulation guidance". A
coordinate `Matrix` fixes a basis; the basis-free form is `Module.End R M`
(`LinearMap.trace`, `LinearMap.det`), with `Matrix.toLin'` / `toLinAlgEquiv` as the
bridge back to a concrete statement. Technique and shard procedure:
skills/local/matrix-to-end.md. A strangler starts with its ratchet.

It counts, per Lean file and after comments and strings are stripped:

  type      the identifier `Matrix` (type, `Matrix.mul_apply`, `open Matrix`, ...)
  literal   a matrix literal `!![` (an entry-by-entry coordinate definition)

Not counted: the declarations of the `![…]` vector notation (Fin-indexed tuples,
not matrices), that is the `Matrix` namespace of Mathlib's `Data/Fin/VecNotation`
(`cons_val*`, `vecCons`, `vecHead`, `vecTail`, `head_cons`, `tail_cons`,
`empty_val'`, `range_cons`, ...) and of `Algebra/Group/Fin/Tuple` (`cons_add_cons`,
`cons_sub_cons`, `cons_eq_zero_iff`, `smul_cons`, ...). See `VEC_NOTATION`.

Blind spots, by design: `Fin n → Fin n → R` written without `Matrix`; `Mat`
abbreviations defined elsewhere; matrices reached only through a Mathlib lemma.

Modes
  (default)   counts by kind and the 20 heaviest files; per-group table with --groups
  --write     write the baseline (only when none exists; never to raise one)
  --check     exit 1 on a file not in the baseline that uses Matrix (NEW) or a
              file whose count for a kind went up (GREW); drops print as SHRANK
  --shrink    lower baseline counts to the current ones (never raises)
  --selftest  check the detector on fixed snippets

The baseline only shrinks. Never raise it to get past --check: restate the
statement over `Module.End`, or keep the entry literals in a thin concrete file.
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
BASELINE = ROOT / "docs/audits/matrix-use-baseline.json"

_spec = importlib.util.spec_from_file_location(
    "tba", ROOT / "scripts/transcendental-boundary-audit.py")
_tba = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_tba)
strip_comments = _tba.strip_comments

# Mathlib declarations in namespace `Matrix` that are about `![…]` vectors, not
# matrices: `Mathlib/Data/Fin/VecNotation.lean` and `Mathlib/Algebra/Group/Fin/Tuple.lean`.
# `vecMul`, `vecMulVec`, `mulVec`, `dotProduct` are matrix-vector products and stay counted.
VEC_NOTATION = [re.escape(n) for n in sorted("""
cons_fin_one cons_head_tail cons_vecAlt0 cons_vecAlt1 cons_vecAppend
cons_vec_bit0_eq_alt0 cons_vec_bit1_eq_alt1 const_fin1_eq empty_eq empty_val'
empty_vecAlt0 empty_vecAlt1 empty_vecAppend head_cons head_fin_const range_cons
range_cons_cons_empty range_cons_empty range_empty tail_cons vecAlt0
vecAlt0_vecAppend vecAlt1 vecAlt1_vecAppend vecAppend vecAppend_apply_zero
vecAppend_empty vecAppend_eq_ite vecCons vecCons_const vecCons_inj vecEmpty
vecHead vecHead_vecAlt0 vecHead_vecAlt1 vecTail vec_single_eq_const
smul_empty smul_cons empty_add_empty cons_add add_cons cons_add_cons head_add
tail_add empty_sub_empty cons_sub sub_cons cons_sub_cons head_sub tail_sub
zero_empty cons_zero_zero head_zero tail_zero cons_eq_zero_iff cons_nonzero_iff
neg_empty neg_cons head_neg tail_neg
""".split(), key=len, reverse=True)]

RX = {
    # The `![…]` vector notation (Fin-indexed tuples, not matrices) is not counted.
    "type": re.compile(
        r"(?<![\w.'])Matrix(?![\w'])"
        r"(?!\.(?:cons_val[\w']*|" + "|".join(VEC_NOTATION) + r")(?![\w']))"
    ),
    "literal": re.compile(r"!!\["),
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
        ("def A : Matrix (Fin 3) (Fin 3) R := !![1, 0, 0; 0, 1, 0; 0, 0, 1]", {"type": 1, "literal": 1}),
        ("open Matrix\ntheorem t := Matrix.trace_mul_cycle", {"type": 2}),
        ("-- Matrix\n/- Matrix -/\ndef s := \"Matrix\"", {}),
        ("def m := MatrixX 3\ndef n := x.Matrixy", {}),
        ("variable (f : Module.End R M)\n#check LinearMap.trace", {}),
        ("simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val']", {}),
        ("simp [Matrix.vecCons, Matrix.vecHead, Matrix.vecTail]", {}),
        ("simp [Matrix.cons_val_zero, Matrix.mul_apply]", {"type": 1}),
        ("simp [Matrix.head_cons, Matrix.tail_cons, Matrix.empty_val', Matrix.cons_sub_cons]", {}),
        ("simp [Matrix.cons_eq_zero_iff, Matrix.range_empty, Matrix.head_fin_const]", {}),
        ("simp [Matrix.vecMul, Matrix.head_consX]", {"type": 2}),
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
        "schema": "matrix-use/v1",
        "owner": "2026-12-12 Matrix to End",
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
                    print(f"NEW  {f}  {k}: {b} -> {n}  (restate over Module.End, see "
                          f"skills/local/matrix-to-end.md)")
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
        print(f"matrix uses: {tot(hits)} in {len(hits)} files "
              f"(baseline {tot(base)} in {len(base)}); new/grew {bad}, shrank {shrank}")
        return 1 if bad else 0
    if "--groups" in sys.argv:
        g = {}
        for f, v in hits.items():
            parts = f.split("/")
            key = parts[2] if len(parts) > 3 and parts[1] == "lean" else (parts[1] if len(parts) > 1 else "(root)")
            e = g.setdefault(key, [0, 0, 0])
            e[0] += 1
            e[1] += v.get("type", 0)
            e[2] += v.get("literal", 0)
        print("| group | files | Matrix | !![ |\n|---|---:|---:|---:|")
        for k, (n, t, l) in sorted(g.items(), key=lambda kv: -kv[1][1]):
            print(f"| {k} | {n} | {t} | {l} |")
        return 0
    tot = {k: sum(v.get(k, 0) for v in hits.values()) for k in KINDS}
    print(f"files using Matrix: {len(hits)}; " + ", ".join(f"{k} {n}" for k, n in tot.items()))
    for f, v in sorted(hits.items(), key=lambda kv: -sum(kv[1].values()))[:20]:
        print(f"  {sum(v.values()):4d}  {f}  {v}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
