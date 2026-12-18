#!/usr/bin/env python3
"""Half-power audit (owner ruling 2026-12-11, bean qou-ewqp).

Owner, verbatim: "add to comm ring R/divided poweere strangulation milestone -
where can restate w/o q^½ do so." Milestone qou-ifwe, epic qou-dk7p.

A half-power is a power of the aether parameter whose exponent is an odd
integer over 2: q^{1/2}, q^{-1/2}, q^{±1/2}, q^{3/2}, sqrt(q), and the same for
q₀. Where the elements are Laurent in q, the statement belongs over
Z[q^{±1}] (class a: the parameter change q^½ -> q, or naming the smaller
ring; class b: clearing a factor, e.g. (q^½ - q^{-½})² = q - 2 + q^{-1}).
Class (c) uses stay (Jones/Kauffman comparison, framing, modular double,
ramification). The survey, with one line per file, is
docs/audits/2026-12-11-half-power-survey.md.

What is counted, per file:
  Lean  (comments, docstrings and strings stripped first)
        q ^ (1/2 : ℝ), q ^ ((-3 : ℝ) / 2), Real.sqrt q, √q, Real.rpow q (1/2);
        a square root adjoined as data (t ^ 2 = q, v * v = q, s ^ 2 = q⁻¹);
        every use of a name that carries one (qHalf, q_half, sqrtQ, sqrt_q0)
  .md   (content blocks of the paper; prose and math alike)
        q^{1/2}, q^{-1/2}, q^{\\pm 1/2}, q^{3/2}, q^{\\frac12}, q^{½}, q^½,
        \\sqrt{q}, \\sqrt q, √q
The base symbol is q, q_0, q_{0}, q₀ or q0 (Lean: also any identifier that
starts with q followed by a subscript, digit or prime, e.g. q₀, q0, q').

Modes
  (default)   print totals and the 15 heaviest files
  --write     write the baseline (only to start the ratchet; never to pass --check)
  --shrink    lower baseline counts to the measured ones and drop files at 0
  --check     exit 1 on a file NOT in the baseline that has a half-power (NEW)
              or a file whose count rose (GREW); a file that went down is
              reported as SHRANK (run --shrink and commit the baseline)
  --selftest  run the pattern self-test

The baseline only shrinks. Never raise a count by hand to get past --check:
restate the new use over Z[q^{±1}] instead, or, for a class (c) use, ask the
owner. Skill: skills/local/strangler-guard.md (half-power).
"""
import importlib.util, json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FOLIO = ROOT / "folio/quantum-observable-universe"
BASELINE = ROOT / "docs/audits/half-power-baseline.json"

_spec = importlib.util.spec_from_file_location(
    "tba", ROOT / "scripts/transcendental-boundary-audit.py")
_tba = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_tba)
strip_comments = _tba.strip_comments

# ── patterns ─────────────────────────────────────────────────────────────────
ODD = r"(?:1|3|5|7|9|11|13|15)"           # odd numerators that occur in practice
SIGN = r"(?:[-−±∓]\s*|\\pm\s*|\\mp\s*)?"
MD_Q = r"(?<![A-Za-z\\])q(?:_0|_\{0\}|₀|0)?"
MD_HALF = (r"(?:" + SIGN + ODD + r"\s*/\s*2"
           r"|" + SIGN + r"\\t?frac\s*\{?\s*" + ODD + r"\s*\}?\s*\{?\s*2\s*\}?"
           r"|" + SIGN + r"\\tfrac" + ODD + r"2"
           r"|" + SIGN + r"½)")
MD = [
    re.compile(MD_Q + r"\s*\^\s*\{\s*" + MD_HALF + r"\s*\}"),
    re.compile(MD_Q + r"\s*\^\s*" + SIGN + r"½"),
    re.compile(r"\\sqrt\s*\{\s*" + MD_Q + r"\s*\}"),
    re.compile(r"\\sqrt\s+" + MD_Q + r"(?![\w{])"),
    re.compile(r"√\s*" + MD_Q + r"(?![\w])"),
]
LEAN_Q = r"(?<![\w.])q(?:[₀-₉0-9']*)(?![\w])"
LEAN_HALF = (r"\(\s*\(?\s*-?\s*\(?\s*" + ODD + r"\s*(?::\s*ℝ\s*)?\)?\s*/\s*\(?\s*2\s*(?::\s*ℝ\s*)?\)?\s*\)?"
             r"(?:\s*:\s*ℝ\s*)?\)")
END = r"(?=\s*(?:\)|,|\]|:=|→|∧|$))"
LEAN_RX = [
    re.compile(LEAN_Q + r"\s*\^\s*" + LEAN_HALF),
    re.compile(r"Real\.rpow\s+" + LEAN_Q + r"\s+" + LEAN_HALF),
    re.compile(r"Real\.sqrt\s*\(?\s*" + LEAN_Q),
    re.compile(r"√\s*\(?\s*" + LEAN_Q),
    # a square root of q adjoined as data: `t ^ 2 = q`, `v * v = q`, `s ^ 2 = q⁻¹`
    # (the right side must be the whole term, so `q ^ 2 = q * q` is not one)
    re.compile(r"(?<![\w.⁻])([A-Za-zα-ωΑ-Ω][\w']*)\s*\^\s*2\s*=\s*(" + LEAN_Q + r")(?:⁻¹)?" + END, re.M),
    re.compile(r"(?<![\w.⁻])([A-Za-zα-ωΑ-Ω][\w']*)\s*\*\s*\1\s*=\s*(" + LEAN_Q + r")(?:⁻¹)?" + END, re.M),
    # a half-power carried by name: qHalf, q_half, hq_half, sqrtQ, sqrt_q0, qSqrt
    re.compile(r"(?<![A-Za-z])h?(?:qHalf|QHalf|q_half|sqrtQ|SqrtQ|sqrt_q|qSqrt)\w*"),
]


def count_md(text: str) -> int:
    return sum(len(r.findall(text)) for r in MD)


def count_lean(text: str) -> int:
    code = strip_comments(text)
    n = 0
    for i, r in enumerate(LEAN_RX):
        if i in (4, 5):   # root data: skip `q ^ 2 = q` style self-references
            n += sum(1 for m in r.finditer(code) if m.group(1) != m.group(2))
        else:
            n += len(r.findall(code))
    return n


def scan() -> dict:
    hits = {}
    for p in sorted(FOLIO.rglob("*")):
        rel = p.relative_to(ROOT).as_posix()
        if "/.lake/" in rel or not p.is_file():
            continue
        if p.suffix == ".lean":
            n = count_lean(p.read_text(encoding="utf-8", errors="replace"))
        elif p.suffix == ".md":
            n = count_md(p.read_text(encoding="utf-8", errors="replace"))
        else:
            continue
        if n:
            hits[rel] = n
    return hits


def write(files: dict) -> None:
    BASELINE.parent.mkdir(parents=True, exist_ok=True)
    BASELINE.write_text(json.dumps({"schema": "half-power/v1", "files": dict(sorted(files.items()))},
                                   indent=1, ensure_ascii=False) + "\n")


def selftest() -> int:
    md_cases = {
        r"$q^{1/2} - q^{-1/2}$": 2, r"$\mathbb{Z}[q^{\pm 1/2}]$": 1, r"$q_0^{3/2}$": 1,
        r"$q^{\frac12}$": 1, r"$\sqrt{q}$ and $\sqrt q$": 2, "√q₀": 1, "q^½": 1,
        r"$q^{1/3}$": 0, r"$q^{2}$": 0, r"$\sqrt{\hbar G}$": 0, r"$eq^{1/2}$": 0,
        r"$\tfrac{1}{2}(q + q^{-1})$": 0, r"$q^{-1}$": 0,
    }
    lean_cases = {
        "q ^ (1/2 : ℝ)": 1, "q₀ ^ ((-1 : ℝ) / 2)": 1, "Real.sqrt q": 1, "√q0": 1,
        "Real.rpow q (1/2)": 1, "q ^ (2 : ℕ)": 0, "-- q ^ (1/2 : ℝ)": 0,
        "/- Real.sqrt q -/ x": 0, "sq ^ (1/2 : ℝ)": 0, "x.q ^ (1/2 : ℝ)": 0,
        "(t_sq : t ^ 2 = q)": 1, "v_sq : v * v = q": 1, "(hs : s ^ 2 = q⁻¹)": 1,
        "x ^ 2 = q2": 1, "x ^ 2 = qq": 0, "z ^ 2 = 4": 0, "(qHalf : Rˣ) (h : qHalf ^ 2 = q)": 3,
        "sqrt_q0_sq : sqrt_q0 ^ 2 = q0": 3, "q ^ 2 = x": 0,
        "h : q ^ 2 = q * q": 0, "n ^ 2 = q + 1": 0, "perLoop_eq_half_heatKernel": 0,
        "SqSqrtOneAddSq": 0, "hq_half": 1, "qPow_mul_qHalfEven": 1, "(h : q₀ ^ 2 = q)": 1,
    }
    bad = [f"md {k!r}: {count_md(k)} != {v}" for k, v in md_cases.items() if count_md(k) != v]
    bad += [f"lean {k!r}: {count_lean(k)} != {v}" for k, v in lean_cases.items() if count_lean(k) != v]
    for b in bad:
        print("FAIL", b)
    print(f"selftest: {len(md_cases) + len(lean_cases) - len(bad)}/{len(md_cases) + len(lean_cases)} pass")
    return 1 if bad else 0


def main() -> int:
    if "--selftest" in sys.argv:
        return selftest()
    hits = scan()
    if "--write" in sys.argv:
        write(hits)
        print(f"wrote {len(hits)} files ({sum(hits.values())} uses) to {BASELINE.relative_to(ROOT)}")
        return 0
    base = json.loads(BASELINE.read_text())["files"] if BASELINE.exists() else {}
    if "--shrink" in sys.argv:
        new = {f: min(n, hits.get(f, 0)) for f, n in base.items() if hits.get(f, 0)}
        write(new)
        print(f"baseline {len(base)} files ({sum(base.values())} uses) -> "
              f"{len(new)} files ({sum(new.values())} uses)")
        return 0
    if "--check" in sys.argv:
        bad = 0
        for f, n in sorted(hits.items()):
            b = base.get(f, 0)
            if not b:
                print(f"NEW  {f}  (0 -> {n})  restate over Z[q^±1] (bean qou-ewqp)"); bad += 1
            elif n > b:
                print(f"GREW {f}  ({b} -> {n})"); bad += 1
        for f, b in sorted(base.items()):
            if hits.get(f, 0) < b:
                print(f"SHRANK {f}  ({b} -> {hits.get(f, 0)})  run --shrink and commit the baseline")
        print(f"half-power uses: {sum(hits.values())} in {len(hits)} files "
              f"(baseline {sum(base.values())} in {len(base)}), new/grew {bad}")
        return 1 if bad else 0
    print(f"half-power uses: {sum(hits.values())} in {len(hits)} files "
          f"({sum(1 for f in hits if f.endswith('.lean'))} Lean, "
          f"{sum(1 for f in hits if f.endswith('.md'))} content)")
    for f, n in sorted(hits.items(), key=lambda x: -x[1])[:15]:
        print(f"  {n:4d}  {f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
