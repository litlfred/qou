#!/usr/bin/env python3
"""Re-runnable count of Lean files that divide by a factorial (bean qou-gp24, DP-10).

Report, plus a ratchet gate (`--check`). Milestone qou-ifwe moves formal-series statements that divide
by n! over Q / R onto a commutative ring R (divided powers, Hurwitz ring). This script
gives that work a number that goes down.

A line DIVIDES BY A FACTORIAL when, outside a comment, it contains either
  * `/` followed (within the same parenthesised operand) by a factorial: `n !`,
    `(n+1)!`, `x.factorial`, `Nat.factorial x`; or
  * the inverse of a factorial: `(n ! : ℚ)⁻¹`, `(Nat.factorial n : ℝ)⁻¹`, `(n.factorial)⁻¹`.
A file counts when at least one of its lines does. Comments (`--` and `/- ... -/`) are
stripped first, so docstrings that only MENTION 1/n! do not count.

Files whose factorial divisions are not formal-series statements (finite ratios such as
Plancherel weights (f^λ)²/n!, growth / Stirling bounds, Laplace integrals, archimedean
Li₂ / Vol) are excluded BY LIST, in scripts/divided-power-survey-exclusions.json, each
with a reason. The list is maintained by hand; the script never guesses an exclusion.

Usage:
    python3 scripts/divided-power-survey.py            # summary
    python3 scripts/divided-power-survey.py --files    # one line per counted file
    python3 scripts/divided-power-survey.py --json     # machine-readable
    python3 scripts/divided-power-survey.py --check    # gate: exit 1 on a NEW file or a
                                                       # file whose hit count grew
    python3 scripts/divided-power-survey.py --rebaseline  # only after a DRAIN (count down)

The gate (owner, 2026-12-03: "whole corpus divided powers until post archimedean ...
it should be caught"): every pre-archimedean statement is stated over a commutative ring
with a divided-power structure (Mathlib `DividedPowers`, `hI.dpow`), and no factorial is
inverted before the archimedean layer. The baseline
scripts/divided-power-survey-baseline.json lists the files that still divide by a
factorial; it drains, it never grows. A new hit is fixed at the source (restate with
`hI.dpow n x`, or `factorial_mul_dpow_eq_pow` for the n!-multiplied form), or, if the
division is genuinely archimedean / a finite ratio, added to the exclusion list WITH a
reason a reviewer can check. Never add a file to the baseline to make the gate pass.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EXCLUSIONS = ROOT / "scripts" / "divided-power-survey-exclusions.json"
BASELINE = ROOT / "scripts" / "divided-power-survey-baseline.json"

# a factorial term: `n !`, `n!`, `(n + 1)!`, `x.factorial`, `Nat.factorial x`
# (`![` is Lean's vector notation, not a factorial)
FACT = r"(?:[\w.']+\s*!(?!\[)|\)\s*!(?!\[)|\.factorial\b|Nat\.factorial\b)"
FACT_RE = re.compile(FACT)
# inverse of a factorial cast: `(… ! : ℚ)⁻¹`, `(Nat.factorial n : ℝ)⁻¹`, `(n.factorial)⁻¹`
INV_FACT = re.compile(r"\([^()]*" + FACT + r"[^()]*\)\s*⁻¹")
# the factorial must reach a field: an explicit field type on the line, or a `/` / `⁻¹`
# (Nat division `n / k!` is excluded only if the line names no field and uses `Nat`)
FIELD = re.compile(r"ℚ|ℝ|ℂ|Rat|Real|Complex|Field|DivisionRing|Algebra\s*ℚ")


def strip_comments(text: str) -> str:
    out, i, depth, n = [], 0, 0, len(text)
    while i < n:
        if text.startswith("/-", i):
            depth += 1
            i += 2
            continue
        if depth and text.startswith("-/", i):
            depth -= 1
            i += 2
            continue
        if depth:
            if text[i] == "\n":
                out.append("\n")
            i += 1
            continue
        if text.startswith("--", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
            continue
        out.append(text[i])
        i += 1
    return "".join(out)


def lean_files() -> list[Path]:
    r = subprocess.run(["git", "ls-files", "*.lean"], cwd=ROOT, capture_output=True, text=True, check=True)
    return [ROOT / p for p in r.stdout.split() if p.startswith("folio/") and "/.lake/" not in p]


def divisor_operands(line: str):
    """The operand right of each `/`: a balanced `( … )` group (with a trailing `!` or
    `.factorial`), or a single token such as `n !`, `Nat.factorial n`, `k.factorial`."""
    for m in re.finditer(r"/(?![-/])", line):
        i = m.end()
        while i < len(line) and line[i] in " ↑":
            i += 1
        if i < len(line) and line[i] == "(":
            depth, j = 0, i
            while j < len(line):
                depth += {"(": 1, ")": -1}.get(line[j], 0)
                j += 1
                if depth == 0:
                    break
            t = re.match(r"\s*(!(?!\[)|\.factorial)?", line[j:])
            yield line[i:j + t.end()]
        else:
            t = re.match(r"(Nat\.factorial\s+[\w.']+|\(?[\w.']+(\s*!(?!\[))?)", line[i:])
            if t:
                yield t.group(0)


def scan(path: Path) -> list[tuple[int, str]]:
    body = strip_comments(path.read_text(encoding="utf-8", errors="replace"))
    has_field = bool(FIELD.search(body))
    hits = []
    for k, line in enumerate(body.splitlines(), 1):
        if any(FACT_RE.search(op) for op in divisor_operands(line)) or INV_FACT.search(line):
            if has_field:
                hits.append((k, line.strip()))
    return hits


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--files", action="store_true")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--check", action="store_true", help="ratchet gate against the baseline")
    ap.add_argument("--rebaseline", action="store_true", help="rewrite the baseline (drain only)")
    a = ap.parse_args()
    excl = json.loads(EXCLUSIONS.read_text()) if EXCLUSIONS.exists() else {"files": {}}
    excluded = excl.get("files", {})
    prefixes = excl.get("prefixes", {})
    counted, skipped = {}, {}
    for p in lean_files():
        hits = scan(p)
        if not hits:
            continue
        rel = str(p.relative_to(ROOT))
        out = rel in excluded or any(rel.startswith(px) for px in prefixes)
        (skipped if out else counted)[rel] = hits
    stale = sorted(set(excluded) - set(skipped))
    if a.check or a.rebaseline:
        return ratchet(counted, a.rebaseline)
    if a.json:
        json.dump({"counted": len(counted), "excluded": len(skipped), "stale_exclusions": stale,
                   "files": {k: len(v) for k, v in sorted(counted.items())}}, sys.stdout, indent=1)
        print()
        return 0
    if a.files:
        for k in sorted(counted):
            print(f"{len(counted[k]):4d}  {k}  | {counted[k][0][1][:100]}")
    print(f"Lean files dividing by a factorial over a field: {len(counted)} counted, "
          f"{len(skipped)} excluded by list ({EXCLUSIONS.relative_to(ROOT)})")
    by_reason = {}
    for k in skipped:
        r = excluded.get(k) or next(v for px, v in prefixes.items() if k.startswith(px))
        by_reason[r] = by_reason.get(r, 0) + 1
    for r, c in sorted(by_reason.items(), key=lambda t: -t[1]):
        print(f"  excluded {c:3d}: {r}")
    if stale:
        print(f"stale exclusions (no longer match, remove them): {len(stale)}")
        for s in stale:
            print("   ", s)
    return 0


def ratchet(counted: dict, rebaseline: bool) -> int:
    base = json.loads(BASELINE.read_text())["files"] if BASELINE.exists() else {}
    now = {k: len(v) for k, v in counted.items()}
    new = sorted(k for k in now if k not in base)
    grew = sorted(k for k in now if k in base and now[k] > base[k])
    drained = sorted(k for k in base if now.get(k, 0) < base[k])
    if rebaseline:
        if BASELINE.exists() and (new or grew):
            print("refusing to rebaseline: the count would GROW (new or grown files below).")
            for k in new + grew:
                print(f"   {k}  ({base.get(k, 0)} -> {now[k]})")
            return 1
        BASELINE.write_text(json.dumps({
            "$comment": "Ratchet baseline for scripts/divided-power-survey.py --check. Files "
                        "that still divide by a factorial pre-archimedean, with hit counts. "
                        "Drains only; never add a file here to make the gate pass.",
            "files": dict(sorted(now.items()))}, indent=1, ensure_ascii=False) + "\n")
        print(f"baseline rewritten: {len(base)} -> {len(now)} files")
        return 0
    for k in drained:
        print(f"drained: {k}  ({base[k]} -> {now.get(k, 0)}); run --rebaseline to lock it in")
    if new or grew:
        print("divided-power gate RED: factorial division before the archimedean layer.")
        print("Restate over a CommRing with `DividedPowers I` (hI.dpow), or exclude WITH a reason")
        print(f"in {EXCLUSIONS.relative_to(ROOT)} if the division is archimedean or a finite ratio.")
        for k in new:
            print(f"  NEW   {k}  | {counted[k][0][0]}: {counted[k][0][1][:90]}")
        for k in grew:
            print(f"  GREW  {k}  ({base[k]} -> {now[k]})")
        return 1
    print(f"divided-power gate green: {len(now)} files in baseline scope, 0 new, 0 grown")
    return 0


if __name__ == "__main__":
    sys.exit(main())
