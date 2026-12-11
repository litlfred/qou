#!/usr/bin/env python3
"""Half-power audit: a drain-only strangler ratchet on square roots of q.

Owner ruling 2026-12-11, verbatim: "add to comm ring R/divided poweere
strangulation milestone - where can restate w/o q^½ do so." (milestone qou-ifwe,
epic qou-dk7p; ledger row in docs/coordination/owner-rulings.md). Wherever a
result can be stated over ℤ[q^{±1}] (by the parameter change q^½ ↦ q, or by
clearing a half-power factor), it is; q^½ stays only where it is genuinely
needed (comparison with classical Jones / Kauffman values, framing factors,
modular-double b-parameters). This script counts the remaining uses per file and
holds them to a baseline that only shrinks.

What counts (per file, per class), after comments are stripped:

  Lean (folio/quantum-observable-universe/lean/**/*.lean, every module):
    lean-rpow   (the whole exponent group is tested) `q ^ (1/2 : ℝ)`, `q ^ ((1:ℝ)/2)`, `q ^ (-1/2)`, `q ^ (3/2 : ℝ)`,
                `q ^ (0.5 : ℝ)`, `Real.rpow q (1/2)`: q (or q₀ / q0 / q_0) to an
                odd-over-two exponent
    lean-sqrt   `Real.sqrt q`, `Real.sqrt (q : ℝ)`, `√q`, `√(q)`, `NNReal.sqrt q`
                with the argument exactly q / q₀ / q0 / q_0
    lean-name   a variable or definition named for a square root of q:
                `qHalf`, `q_half`, `qhalf`, `sqrt_q`, `qSqrt`, `q_sqrt`,
                `qTildeHalf`, `qHalfInt` (and `_inv` / `Inv` suffixes); not `sqrtQ`,
                which in the corpus is the square root of an α-decay Q-value
    lean-sq-eq  a square-root hypothesis or equation: `s ^ 2 = q`, `s * s = q`,
                `q = s ^ 2`, `q = s * s` (casts `↑s`, `(s : R)` allowed), s ≠ q

  Content .md (folio/quantum-observable-universe/<chapter>/**/*.md, not lean/
  or latex/):
    md-power    `q^{1/2}`, `q^{-1/2}`, `q^{\\pm 1/2}`, `q^{3/2}`, `q^{n+1/2}`,
                `q^{\\frac12}`, `q^{-\\tfrac{1}{2}}`, `q^½`, `q^{½}`, `q^(1/2)`,
                for q and q_0 / q₀
    md-sqrt     `\\sqrt{q}`, `\\sqrt q`, `√q`, `\\sqrt{q_0}` with the argument
                exactly q / q_0
  HTML comments `<!-- … -->` are stripped. `t^{1/2}` (the Jones variable),
  `q^{n(n-1)/2}` (an integer power) and `\\sqrt{q-1}` are NOT counted.

Modes
  (default)   totals by class and the largest files
  --files     one line per counted file
  --json      machine-readable counts
  --write     write the baseline from the current tree (refuses to overwrite)
  --shrink    lower baseline counts to the current ones; never raises a count
  --check     exit 1 if a (file, class) count is above the baseline (NEW / GREW);
              drained counts are reported, not failed (lock them in with --shrink)
  --selftest  run the matcher on built-in fixtures; exit 1 on any miscount

Baseline: docs/audits/half-power-baseline.json. Never raise a count by hand;
restate the new statement over ℤ[q^{±1}] instead. A genuinely needed new use
(a Jones/Kauffman comparison remark) is a designed admit with a
`Strangler-admit: half-power <n> — <reason>` line in the PR body.
Skill: skills/local/strangler-guard.md (half-power).
"""
from __future__ import annotations

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPER = "folio/quantum-observable-universe"
LEAN_DIR = PAPER + "/lean/"
BASELINE = ROOT / "docs/audits/half-power-baseline.json"
SCHEMA = "half-power-audit/v1"

# ── Lean matchers ────────────────────────────────────────────────────────────
# q, q₀, q0, q_0 as a whole identifier (not qa, q', q₁, …)
LQ = r"(?<![\w'.])(?:q₀|q_0|q0|q)(?![\w'₀-₉])"
LEAN_RX = {
    "lean-sqrt": re.compile(
        r"(?:\b(?:Real|NNReal)\.sqrt\s*|√\s*)(?:" + LQ +
        r"|\(\s*↑?" + LQ + r"\s*(?::\s*[ℝℂ\w]+\s*)?\))"),
    "lean-name": re.compile(
        r"(?<![\w'])(?:qHalf(?:Int|Inv)?|q_half(?:_inv)?|qhalf|sqrt_q|qSqrt|q_sqrt|qTildeHalf)(?![\w'])"),
}
# s ^ 2 = q / s * s = q / q = s ^ 2 / q = s * s, with optional ↑ and (· : R) casts
def _atom(name: str) -> str:
    """An identifier, bare or cast: `s`, `↑s`, `(s : R)`, `(↑s : R)`."""
    ident = r"[A-Za-z_][\w']*"
    return (rf"(?:\(\s*↑?\s*(?P<{name}a>{ident})\s*:\s*[^()=]{{1,12}}\)"
            rf"|\(\s*↑?\s*(?P<{name}b>{ident})\s*\)|↑?\s*(?P<{name}c>{ident}))")


_QC = r"(?:\(\s*↑?\s*" + LQ + r"\s*(?::\s*[^()=]{1,12})?\)|↑?\s*" + LQ + ")"
# the equation starts a binder, conjunct or hypothesis: after `(` `:` `,` `∧` `∨` `→` `↔` `⟨`
# or at the start of a line, so `f x q = c ^ 2` (an application ending in q) is not read
_LEAD = r"(?:(?<=[(:,∧∨→↔⟨])|(?m:^))[ \t]*"
_SQ = r"(?:\^\s*2(?![\d.])|\*\s*" + _atom("w") + ")"
SQ_EQ_L = re.compile(_LEAD + _atom("v") + r"\s*" + _SQ + r"\s*=\s*" + _QC + r"(?!\s*[\^*+\-/•])")
SQ_EQ_R = re.compile(_LEAD + _QC + r"\s*=\s*" + _atom("v") + r"\s*" + _SQ + r"(?![\w'])")
_HAS_Q = re.compile(LQ)
Q_NAMES = {"q", "q₀", "q0", "q_0"}


# q ^ ( … ) and Real.rpow q ( … ): the balanced exponent group is then tested whole
RPOW_HEAD = re.compile(LQ + r"\s*\^\s*(?=\()|\bReal\.rpow\s+" + LQ + r"\s*(?=\()")
# the exponent with spaces removed: ±odd/2 with optional casts and parentheses, or 0.5
HALF_EXP = re.compile(r"\(?-?\(?-?\(?(?:\d*[13579](?::[ℝℂ])?\)?/\(?2(?::[ℝℂ])?\)?|0\.5)"
                      r"(?::[ℝℂ])?\)?")


def balanced(code: str, i: int) -> str | None:
    depth = 0
    for j in range(i, min(len(code), i + 60)):
        depth += {"(": 1, ")": -1}.get(code[j], 0)
        if depth == 0:
            return code[i:j + 1]
    return None


def lean_rpow(code: str) -> int:
    n = 0
    for m in RPOW_HEAD.finditer(code):
        g = balanced(code, m.end())
        if g and HALF_EXP.fullmatch(re.sub(r"\s+", "", g)[1:-1]):
            n += 1
    return n


def lean_sq_eq(code: str) -> int:
    n = 0
    lines = "\n".join(ln for ln in code.splitlines() if "=" in ln and _HAS_Q.search(ln))
    for rx in (SQ_EQ_L, SQ_EQ_R):
        for m in rx.finditer(lines):
            v = m.group("va") or m.group("vb") or m.group("vc")
            w = m.group("wa") or m.group("wb") or m.group("wc")
            if v in Q_NAMES or (w is not None and w != v):
                continue
            n += 1
    return n


_TOK = re.compile(r"/-|-/|--|'\\?\"'|\"|\n")


def strip_lean(src: str) -> str:
    """Drop `--` and nested `/- -/` comments and string literals (newlines kept)."""
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        m = _TOK.search(src, i)
        if m is None:
            if not depth:
                out.append(src[i:])
            break
        tok, a, b = m.group(0), m.start(), m.end()
        if depth:
            if tok == "/-":
                depth += 1
            elif tok == "-/":
                depth -= 1
            elif tok == "\n":
                out.append("\n")
            i = b
            continue
        out.append(src[i:a])
        if tok == "/-":
            depth += 1; i = b
        elif tok == "--":
            j = src.find("\n", b); i = n if j < 0 else j
        elif tok.startswith("'"):
            out.append("' '"); i = b
        elif tok == '"':
            j = b
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append('""'); i = j + 1
        else:  # a stray "-/" or a newline outside a comment
            out.append(tok); i = b
    return "".join(out)


def count_lean(src: str) -> dict:
    code = strip_lean(src)
    c = {k: len(rx.findall(code)) for k, rx in LEAN_RX.items()}
    c["lean-rpow"] = lean_rpow(code)
    c["lean-sq-eq"] = lean_sq_eq(code)
    return {k: v for k, v in c.items() if v}


# ── Markdown matchers ────────────────────────────────────────────────────────
MQ = r"(?<![A-Za-z\\_'])(?:q_\{?0\}?|q₀|q)(?![A-Za-z'_₀-₉])"
M_HALF = (r"(?:\d*[13579]\s*/\s*2(?!\d)|\\[td]?frac\s*\{?\s*\d*[13579]\s*\}?\s*\{?\s*2\s*\}?|½)")
M_SIGN = r"(?:\\pm|\\mp|±|∓|-|−|\+)?"
MD_RX = {
    "md-power": re.compile(
        MQ + r"\s*\^\s*(?:"
        r"\{\s*(?:[^{}]*?[+\-−]\s*)?" + M_SIGN + r"\s*(?:\\[,;! ]\s*)*" + M_HALF + r"\s*\}"
        r"|\(\s*" + M_SIGN + r"\s*" + M_HALF + r"\s*\)"
        r"|" + M_SIGN + r"½)"),
    "md-sqrt": re.compile(
        r"(?:\\sqrt\s*\{\s*" + MQ + r"\s*\}|\\sqrt\s+" + MQ + r"(?![\^{])|√\s*" + MQ + r"(?![\^{]))"),
}
HTML_COMMENT = re.compile(r"<!--.*?-->", re.S)


def count_md(src: str) -> dict:
    text = HTML_COMMENT.sub("", src)
    c = {k: len(rx.findall(text)) for k, rx in MD_RX.items()}
    return {k: v for k, v in c.items() if v}


CLASSES = ["lean-rpow", "lean-sqrt", "lean-name", "lean-sq-eq", "md-power", "md-sqrt"]


# ── scan ─────────────────────────────────────────────────────────────────────
def tracked() -> list[str]:
    r = subprocess.run(["git", "ls-files", "-z", "--", PAPER], cwd=ROOT,
                       capture_output=True, text=True, check=True)
    return [p for p in r.stdout.split("\0") if p]


def is_content_md(rel: str) -> bool:
    if not rel.endswith(".md") or rel.startswith(LEAN_DIR):
        return False
    parts = rel.split("/")
    # generated indices repeat their sources' titles (bun scripts/gen-volume-indices.ts)
    return (len(parts) >= 4 and parts[2] not in ("lean", "latex")
            and not parts[-1].endswith("-index.md"))


def scan() -> dict:
    hits = {}
    for rel in tracked():
        p = ROOT / rel
        if rel.startswith(LEAN_DIR) and rel.endswith(".lean") and "/.lake/" not in rel:
            fn = count_lean
        elif is_content_md(rel):
            fn = count_md
        else:
            continue
        try:
            src = p.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        c = fn(src)
        if c:
            hits[rel] = c
    return hits


# ── baseline ─────────────────────────────────────────────────────────────────
def load() -> dict:
    return json.loads(BASELINE.read_text())["files"] if BASELINE.exists() else {}


def save(files: dict) -> None:
    BASELINE.write_text(json.dumps({
        "$comment": "Ratchet baseline for scripts/half-power-audit.py --check (owner ruling "
                    "2026-12-11, milestone qou-ifwe, epic qou-dk7p). Per-file counts of square "
                    "roots of q. Drains only: lower with --shrink, never raise by hand.",
        "schema": SCHEMA,
        "files": {k: dict(sorted(v.items())) for k, v in sorted(files.items())},
    }, indent=1, ensure_ascii=False) + "\n")


def compare(hits: dict, base: dict):
    grew, drained = [], []
    for f in sorted(set(hits) | set(base)):
        h, b = hits.get(f, {}), base.get(f, {})
        for k in CLASSES:
            if h.get(k, 0) > b.get(k, 0):
                grew.append((f, k, b.get(k, 0), h.get(k, 0)))
            elif h.get(k, 0) < b.get(k, 0):
                drained.append((f, k, b.get(k, 0), h.get(k, 0)))
    return grew, drained


def totals(d: dict) -> dict:
    return {k: sum(v.get(k, 0) for v in d.values()) for k in CLASSES}


# ── selftest ─────────────────────────────────────────────────────────────────
LEAN_CASES = [
    ("example (q : ℝ) : q ^ (1/2 : ℝ) = q ^ ((1:ℝ)/2) := rfl", {"lean-rpow": 2}),
    ("def f (q : ℝ) := q ^ (-1/2 : ℝ) + q ^ (3/2 : ℝ) + q ^ (0.5 : ℝ)", {"lean-rpow": 3}),
    ("def g (q : ℝ) := q ^ (2 : ℝ) + q ^ (1/3 : ℝ) + x ^ (1/2 : ℝ) + q ^ ((1 / 2) * n ^ 2 / 2)", {}),
    ("example (D : Data) : D.q_half ^ 2 = D.q := D.sq", {"lean-name": 1}),
    ("def h (q : ℝ) := Real.sqrt q + √q + √(q : ℝ) + Real.sqrt (q - 1)", {"lean-sqrt": 3}),
    ("def k (q₀ : ℝ) := Real.sqrt q₀ + Real.sqrt qa + √(q^2+1)", {"lean-sqrt": 1}),
    ("theorem t (q s : R) (hs : s ^ 2 = q) (ht : t * t = q) : True := trivial", {"lean-sq-eq": 2}),
    ("theorem u (q s : R) (h : q = s ^ 2) (h' : (↑s : R) ^ 2 = (q : R)) : True := trivial", {"lean-sq-eq": 2}),
    ("theorem v (q : R) (h : q * q = q) (h2 : a * b = q) (h3 : s ^ 2 = q ^ 3) : True := trivial", {}),
    ("theorem w : omega (fun k => c) q = c ^ 2 ∧ ‖w‖ ^ 2 = q - 1 := sorry", {}),
    ("structure S where\n  v_sq : v * v = q\ndef g (C sqrtQ : K) := C / sqrtQ", {"lean-sq-eq": 1}),
    ("variable (qHalf : Rˣ) (q_half_inv : R)\ndef qHalfEven := 1\ndef Q12p := 1", {"lean-name": 2}),
    ("-- q ^ (1/2 : ℝ) and √q in a comment\n/- Real.sqrt q -/ def s := \"√q\"", {}),
]
MD_CASES = [
    ("$q^{1/2} + q^{-1/2}$ and $q^{\\pm 1/2}$", {"md-power": 3}),
    ("$q^{\\frac12}$, $q^{-\\tfrac{1}{2}}$, $q^½$, $q^{3/2}$, $q^{n+1/2}$", {"md-power": 5}),
    ("$q_0^{1/2}$ and $q^{\\pm\\frac{1}{2}}$ and q^(1/2)", {"md-power": 3}),
    ("$q^{n(n-1)/2}$, $q^{1/3}$, $t^{1/2}$, $Q^{1/2}$, $\\eq^{1/2}$, ½ of q", {}),
    ("$\\sqrt{q}$, $\\sqrt q$, √q, $\\sqrt{q_0}$, $\\sqrt{q-1}$, $\\sqrt{q^2+1}$", {"md-sqrt": 4}),
    ("<!-- q^{1/2} -->text $q^{2}$", {}),
]


def selftest() -> int:
    bad = 0
    for src, want in LEAN_CASES:
        got = count_lean(src)
        if got != want:
            bad += 1; print(f"FAIL lean {src!r}: got {got}, want {want}")
    for src, want in MD_CASES:
        got = count_md(src)
        if got != want:
            bad += 1; print(f"FAIL md {src!r}: got {got}, want {want}")
    g, d = compare({"a": {"md-power": 2}, "b": {"lean-sqrt": 1}}, {"a": {"md-power": 3}})
    if g != [("b", "lean-sqrt", 0, 1)] or d != [("a", "md-power", 3, 2)]:
        bad += 1; print(f"FAIL compare: {g} {d}")
    n = len(LEAN_CASES) + len(MD_CASES) + 1
    print(f"selftest: {n - bad}/{n} passed")
    return 1 if bad else 0


# ── main ─────────────────────────────────────────────────────────────────────
def main() -> int:
    argv = sys.argv[1:]
    if "--selftest" in argv:
        return selftest()
    hits = scan()
    if "--write" in argv:
        if BASELINE.exists():
            print(f"refusing: {BASELINE.relative_to(ROOT)} exists; use --shrink")
            return 2
        save(hits)
        print(f"wrote {len(hits)} files to {BASELINE.relative_to(ROOT)}; totals {totals(hits)}")
        return 0
    if "--shrink" in argv:
        base = load()
        new = {}
        for f, b in base.items():
            m = {k: min(b.get(k, 0), hits.get(f, {}).get(k, 0)) for k in CLASSES}
            m = {k: v for k, v in m.items() if v}
            if m:
                new[f] = m
        save(new)
        print(f"shrunk baseline: {len(base)} -> {len(new)} files; "
              f"{sum(totals(base).values())} -> {sum(totals(new).values())} uses")
        grew, _ = compare(hits, new)
        for f, k, b, h in grew:
            print(f"GREW {f}  {k}: {b} -> {h}  (not absorbed; restate over ℤ[q^{{±1}}])")
        return 1 if grew else 0
    if "--check" in argv:
        base = load()
        grew, drained = compare(hits, base)
        for f, k, b, h in grew:
            print(f"{'NEW ' if f not in base else 'GREW'} {f}  {k}: {b} -> {h}")
        for f, k, b, h in drained:
            print(f"drained: {f}  {k}: {b} -> {h}  (run --shrink to lock it in)")
        t = sum(totals(hits).values())
        if grew:
            print("half-power gate RED: a new square root of q. Restate over ℤ[q^{±1}] "
                  "(parameter change q^½ ↦ q, or clear the half-power factor); "
                  "skill strangler-guard (half-power).")
        print(f"half-power: {len(hits)} files, {t} uses (baseline {len(base)} files, "
              f"{sum(totals(base).values())} uses); grew {len(grew)}, drained {len(drained)}")
        return 1 if grew else 0
    if "--json" in argv:
        json.dump({"files": hits, "totals": totals(hits)}, sys.stdout, indent=1, ensure_ascii=False)
        print()
        return 0
    if "--files" in argv:
        for f, c in sorted(hits.items()):
            print(f"{sum(c.values()):4d}  {f}  {c}")
    t = totals(hits)
    print(f"files with square roots of q: {len(hits)}; uses {sum(t.values())}")
    for k, v in t.items():
        print(f"  {k}: {v} in {sum(1 for x in hits.values() if k in x)} files")
    if "--files" not in argv:
        for f, c in sorted(hits.items(), key=lambda x: -sum(x[1].values()))[:15]:
            print(f"  {sum(c.values()):5d} {f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
