#!/usr/bin/env python3
"""q-integer / aether-ring carrier lint (owner ruling 2026-12-17, "A Canonical + bridges").

The library defines the sequence u_n(delta) (u_0 = 0 or 1, x_{n+2} = c * x_{n+1} - x_n) and
the quadratic extension k[x]/(x^2 - delta x + 1) many times. The ruling: one canonical
definition of each, bridge lemmas from the others, no existing statement changed.

  canonical u_n(delta)   Mathlib `Polynomial.Chebyshev.S`
                         (in the library: `chebU` of
                         QOU/PreTranscription/T2VacuumAetherHypothesisStrata.lean, bridged by
                         `chebU_succ_eq_aeval_chebyshevS`)
  canonical aether ring  `AetherExt K delta` of the same module (coordinate pairs)
  bridges                QOU/StandardModel/VacuumRingCarrierBridges*.lean

This lint keeps the list from growing. Its baseline is the file
`docs/audits/q-integer-carrier-baseline.json` (kept on main: the lint reads it on every run). It finds, after comments and strings are stripped:

  recursion   a definition whose body has a clause `| n + 2 => c * f (n + 1) - f n`
              (the three-term recursion with unit determinant), by its name
  adjoinroot  a use of `AdjoinRoot (X ^ 2 - C _ * X + 1 ...)`, per file

Blind spots, by design: a q-integer written as a finite sum or a quotient (those are different
statements at q = 1, see `qIntBal_one_ne_chebU_two`); a recursion written with `Nat.rec` or
with the clause split over lines differently; a pair structure for the quadratic extension
(no syntactic signature); namespaces are not resolved, so the key is file + short name.

Modes
  (default)   list the carriers found
  --write     write the baseline (only when none exists)
  --check     exit 1 on a carrier not in the baseline (NEW); a baseline entry no longer found
              prints as GONE and exits 0
  --shrink    drop baseline entries no longer found (never adds)
  --selftest  check the detector on fixed snippets

A NEW finding is fixed by using the canonical definition (or an existing carrier), or, when a
new carrier is really needed, by adding its bridge lemma to VacuumRingCarrierBridges and
listing it in the baseline in the same PR, with the reason in the PR body.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio" / "quantum-observable-universe" / "lean"
BASELINE = ROOT / "docs" / "audits" / "q-integer-carrier-baseline.json"
SCHEMA = "q-integer-carrier-lint/v1"

# `| n + 2 => c * f ... (n + 1) - f ... n`   (optionally `(n + 2)`, `n+2`, any index name)
REC = re.compile(
    r"\|\s*(?:[\w', ]+,\s*)?\(?\s*(\w+)\s*\+\s*2\s*\)?(?:\s*,\s*[\w']+)*\s*=>\s*"
    r"[^|\n]*?\*\s*(\w[\w.']*)\b[^|\n]*?\(\s*\1\s*\+\s*1\s*\)[^|\n]*?-\s*\2\b[^|\n]*?\b\1\b"
)
DEF = re.compile(r"^\s*(?:private\s+|protected\s+|noncomputable\s+|@\[[^\]]*\]\s*)*def\s+([\w.']+)", re.M)
ADJ = re.compile(r"AdjoinRoot\s*\(?\s*\(?\s*X\s*\^\s*2\s*-\s*C\s+[^*]+\*\s*X\s*\+\s*1")


def strip(src: str) -> str:
    """Remove comments (nested block comments, line comments) and string literals."""
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        two = src[i:i + 2]
        if depth:
            if two == "/-":
                depth += 1; i += 2
            elif two == "-/":
                depth -= 1; i += 2
            else:
                out.append("\n" if src[i] == "\n" else " "); i += 1
        elif two == "/-":
            depth = 1; i += 2
        elif two == "--":
            while i < n and src[i] != "\n":
                i += 1
        elif src[i] == '"':
            i += 1
            while i < n and src[i] != '"':
                i += 2 if src[i] == "\\" else 1
            i += 1
        else:
            out.append(src[i]); i += 1
    return "".join(out)


def scan_text(src: str) -> tuple[list[str], int]:
    s = strip(src)
    names = []
    defs = [(m.start(), m.group(1)) for m in DEF.finditer(s)]
    for k, (pos, name) in enumerate(defs):
        end = defs[k + 1][0] if k + 1 < len(defs) else len(s)
        body = s[pos:end]
        short = name.split(".")[-1]
        for m in REC.finditer(body):
            if m.group(2).split(".")[-1] == short:
                names.append(short)
                break
    return sorted(set(names)), len(ADJ.findall(s))


def scan() -> dict[str, dict]:
    found: dict[str, dict] = {}
    for f in sorted(LEAN.rglob("*.lean")):
        if ".lake" in f.parts:
            continue
        try:
            names, adj = scan_text(f.read_text(encoding="utf-8"))
        except (OSError, UnicodeDecodeError):
            continue
        if names or adj:
            found[f.relative_to(LEAN).as_posix()] = {"recursion": names, "adjoinroot": adj}
    return found


def selftest() -> int:
    cases = [
        ("def u (d : R) : Nat -> R\n  | 0 => 0\n  | 1 => 1\n  | n + 2 => d * u d (n + 1) - u d n\n", ["u"], 0),
        ("def qn : Nat -> R\n  | 0 => 0\n  | 1 => 1\n  | (n + 2) => (q + qi) * qn (n + 1) - qn n\n", ["qn"], 0),
        ("def v : Nat -> R -> R\n  | 0, _ => 2\n  | 1, x => x\n  | n + 2, x => x * v (n + 1) x - v n x\n", ["v"], 0),
        ("-- | n + 2 => d * u d (n + 1) - u d n\ndef f (n : Nat) := n\n", [], 0),
        ("def fib : Nat -> Nat\n  | 0 => 0\n  | 1 => 1\n  | n + 2 => fib (n + 1) + fib n\n", [], 0),
        ("abbrev Q := AdjoinRoot (X ^ 2 - C t * X + 1 : R[X])\n", [], 1),
        ("abbrev A := AdjoinRoot (X ^ 2 - C h * X - 1 : R[X])\n", [], 0),
    ]
    bad = 0
    for src, names, adj in cases:
        got = scan_text(src)
        if got != (names, adj):
            bad += 1
            print(f"SELFTEST FAIL: expected {(names, adj)}, got {got} on:\n{src}")
    print("selftest: " + ("FAILED" if bad else f"ok ({len(cases)} cases)"))
    return 1 if bad else 0


def main() -> int:
    args = set(sys.argv[1:])
    if "--selftest" in args:
        return selftest()
    found = scan()
    n_rec = sum(len(v["recursion"]) for v in found.values())
    n_adj = sum(v["adjoinroot"] for v in found.values())
    if "--write" in args:
        if BASELINE.exists():
            print(f"refusing to overwrite {BASELINE.relative_to(ROOT)}; use --shrink")
            return 1
        BASELINE.write_text(json.dumps({"schema": SCHEMA, "carriers": found}, indent=1, ensure_ascii=False) + "\n")
        print(f"wrote {BASELINE.relative_to(ROOT)}: {n_rec} recursion carriers, {n_adj} AdjoinRoot uses, {len(found)} files")
        return 0
    if "--check" in args or "--shrink" in args:
        if not BASELINE.exists():
            print(f"no baseline at {BASELINE.relative_to(ROOT)}; run --write")
            return 1
        data = json.loads(BASELINE.read_text())
        base = data["carriers"]
        new, gone = [], []
        for f, v in found.items():
            b = base.get(f, {"recursion": [], "adjoinroot": 0})
            for name in v["recursion"]:
                if name not in b["recursion"]:
                    new.append(f"NEW   recursion  {f}  {name}")
            if v["adjoinroot"] > b["adjoinroot"]:
                new.append(f"NEW   adjoinroot {f}  {b['adjoinroot']} -> {v['adjoinroot']}")
        for f, b in base.items():
            v = found.get(f, {"recursion": [], "adjoinroot": 0})
            for name in b["recursion"]:
                if name not in v["recursion"]:
                    gone.append(f"GONE  recursion  {f}  {name}")
            if v["adjoinroot"] < b["adjoinroot"]:
                gone.append(f"GONE  adjoinroot {f}  {b['adjoinroot']} -> {v['adjoinroot']}")
        if "--shrink" in args:
            shrunk = {}
            for f, b in base.items():
                v = found.get(f)
                if not v:
                    continue
                rec = [x for x in b["recursion"] if x in v["recursion"]]
                adj = min(b["adjoinroot"], v["adjoinroot"])
                if rec or adj:
                    shrunk[f] = {"recursion": rec, "adjoinroot": adj}
            data["carriers"] = shrunk
            BASELINE.write_text(json.dumps(data, indent=1, ensure_ascii=False) + "\n")
            print(f"shrank baseline: {len(base)} -> {len(shrunk)} files")
            return 0
        for line in new + gone:
            print(line)
        print(f"q-integer-carrier-lint: {n_rec} recursion carriers, {n_adj} AdjoinRoot uses; new {len(new)}, gone {len(gone)}")
        if new:
            print("Use the canonical definition (Polynomial.Chebyshev.S / chebU; AetherExt K delta), or add a bridge "
                  "lemma to QOU/StandardModel/VacuumRingCarrierBridges*.lean and the baseline in the same PR.")
        return 1 if new else 0
    for f, v in found.items():
        print(f"{f}: recursion={v['recursion']} adjoinroot={v['adjoinroot']}")
    print(f"total: {n_rec} recursion carriers, {n_adj} AdjoinRoot (X^2 - C _ X + 1) uses, {len(found)} files")
    return 0


if __name__ == "__main__":
    sys.exit(main())
