#!/usr/bin/env python3
"""Saddle-point exactness audit: where a saddle LOCATION is given by a non-exact form.

Owner, 2026-12-04 18:50Z: "do we have exact forms for location of saddle points? if not
that's a bean.... need audit/strangulation milestone for non-exact forms" and "anything
new comes in gets a QA for non-exact forms (treat like transcendental/divided
powers/analytic/etc...)". Milestone qou-sdx0.

EXACT saddle location (no hit): a closed form over Q, Q(zeta), Q-rational multiples of
pi, radicals, or a named root of an explicit Z-polynomial with a root-isolating selector
(sign of Im, a rational interval), together with the critical equation proved there.
Examples on main: 4_1 at theta* = 5pi/6 (z* = e^{i pi/3}, y^2 - y + 1 = 0) and discrete
k* = floor(5N/6); 5_2 at the roots of y^3 - 2y^2 + 3y - 1; Whitehead y = pi/4;
Borromean x = 3/4; colour cubic u^3 - u + 2/5.

NON-EXACT markers (a hit), counted in Lean declarations whose name, statement or
docstring mentions a saddle, and in module docstrings that mention a saddle:
  code   decimal     a decimal literal (0.087) standing for a location
         float       `Float`
         compact     location only by compactness (`exists_isMaxOn`, `exists_forall_ge`, ...)
         choice      location only by choice (`Classical.choose`, `Exists.choose`, ...)
         ivt         location only by the intermediate value theorem
         sorry       `sorry`
  doc    numeric     "numerically", "≈", "approx", "Newton", "findroot", "truncat..."
A compact / choice / ivt hit is fine when the same declaration pins the point exactly
afterwards (critical equation solved in closed form, or the polynomial named): list it in
scripts/saddle-exactness-exclusions.json WITH that reason. The script never guesses.

Scopes:
  lean     every tracked folio/**.lean file                        (strict gate)
  paper    folio/{quantum-observable-universe,meqou-*}/**.{ts,md,tex},
           not lean/: a line naming a saddle with ≈ or a decimal   (warn)
  compute  computations/**.py, docs/audits/scripts/**.py: a file    (warn)
           naming a saddle that calls a numeric root finder / argmax

Usage:
    python3 scripts/saddle-exactness-audit.py              # summary, all scopes
    python3 scripts/saddle-exactness-audit.py --files      # one line per counted file
    python3 scripts/saddle-exactness-audit.py --json
    python3 scripts/saddle-exactness-audit.py --check      # gate, lean scope: exit 1 on a
                                                           # NEW file or a GROWN count
    python3 scripts/saddle-exactness-audit.py --check --scope paper,compute
    python3 scripts/saddle-exactness-audit.py --rebaseline # only after a DRAIN

The baseline scripts/saddle-exactness-baseline.json drains, it never grows. A new hit is
fixed at the source (give the closed form / the polynomial and prove the critical
equation there), or excluded with a reason a reviewer can check. Never add a file to the
baseline to make the gate pass.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts/lib"))
from paper_roots import paper_roots as _paper_roots  # noqa: E402
BASELINE = ROOT / "scripts" / "saddle-exactness-baseline.json"
EXCLUSIONS = ROOT / "scripts" / "saddle-exactness-exclusions.json"
SCOPES = ("lean", "paper", "compute")

SADDLE = re.compile(r"saddle", re.I)
CODE_MARKERS = {
    "decimal": re.compile(r"(?<![\w.\]])\d+\.\d+(?![\w.])"),
    "float": re.compile(r"\bFloat\b"),
    "compact": re.compile(r"exists_isMaxOn|exists_isMinOn|exists_forall_ge|exists_forall_le"
                          r"|IsCompact\.exists_is(Max|Min)|exists_isLocalMax|exists_isLocalMin"),
    "choice": re.compile(r"Classical\.(choose|choice|epsilon|indefiniteDescription)|Exists\.choose"),
    "ivt": re.compile(r"intermediate_value"),
    "sorry": re.compile(r"\bsorry\b"),
}
DOC_MARKERS = {
    "numeric": re.compile(r"numerical|numerically|≈|\bapprox|Newton|findroot|fsolve|nsolve"
                          r"|brentq|truncat|\bmeasure[sd]?\b", re.I),
}
DECL = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
                  r"(theorem|lemma|def|abbrev|structure|class|instance|example|inductive|opaque|axiom)\b")
PAPER_NUM = re.compile(r"≈|(?<![\w.$\\])\d+\.\d{2,}(?![\w.])")
ROOTFINDER = re.compile(r"findroot|fsolve|nsolve|brentq|newton|root_scalar|polyroots|np\.roots"
                        r"|minimize|argmax|bisect")


def tracked(pattern: str) -> list[str]:
    r = subprocess.run(["git", "ls-files", pattern], cwd=ROOT, capture_output=True, text=True,
                       check=True)
    return [p for p in r.stdout.split() if "/.lake/" not in p]


def split_comments(text: str) -> tuple[list[str], list[str]]:
    """Per line: (code with comments blanked, comment text). Handles nested /- -/."""
    code, com = [], []
    cl, mc, depth, i, n = [], [], 0, 0, len(text)
    while i < n:
        ch = text[i]
        if ch == "\n":
            code.append("".join(cl)); com.append("".join(mc)); cl, mc = [], []
            i += 1
            continue
        if text.startswith("/-", i):
            depth += 1; i += 2
            continue
        if depth and text.startswith("-/", i):
            depth -= 1; i += 2
            continue
        if depth:
            mc.append(ch); i += 1
            continue
        if text.startswith("--", i):
            j = text.find("\n", i)
            j = n if j < 0 else j
            mc.append(text[i:j]); i = j
            continue
        cl.append(ch); i += 1
    code.append("".join(cl)); com.append("".join(mc))
    return code, com


def scan_lean(path: Path) -> list[tuple[int, str, str]]:
    text = path.read_text(encoding="utf-8", errors="replace")
    if not SADDLE.search(text):
        return []
    code, com = split_comments(text)
    # declaration chunks: [start, end) line ranges; a chunk's docstring is the comment run
    # directly above its first line
    starts = [k for k, ln in enumerate(code) if DECL.match(ln)]
    hits: list[tuple[int, str, str]] = []
    # docs: comment-only lines in a comment block that mentions a saddle
    for k in range(len(code)):
        if com[k].strip() and not code[k].strip() and _block_mentions(com, code, k):
            for tag, rx in DOC_MARKERS.items():
                if rx.search(com[k]):
                    hits.append((k + 1, "doc:" + tag, com[k].strip()))
    for a, s in enumerate(starts):
        e = starts[a + 1] if a + 1 < len(starts) else len(code)
        d = s
        while d > 0 and not code[d - 1].strip() and com[d - 1].strip():
            d -= 1
        chunk_com = com[d:e]
        chunk_code = code[s:e]
        if not (SADDLE.search(" ".join(chunk_code)) or SADDLE.search(" ".join(chunk_com))):
            continue
        for off, ln in enumerate(chunk_code):
            for tag, rx in CODE_MARKERS.items():
                if rx.search(ln):
                    hits.append((s + off + 1, tag, ln.strip()))
        for off, ln in enumerate(chunk_com):
            if code[d + off].strip():
                continue
            for tag, rx in DOC_MARKERS.items():
                if rx.search(ln):
                    hits.append((d + off + 1, "doc:" + tag, ln.strip()))
    return sorted(set(hits))


def _block_mentions(com: list[str], code: list[str], k: int) -> bool:
    """Does the comment block containing line k mention a saddle?"""
    lo = k
    while lo > 0 and com[lo - 1].strip() and not code[lo - 1].strip():
        lo -= 1
    hi = k
    while hi + 1 < len(com) and com[hi + 1].strip() and not code[hi + 1].strip():
        hi += 1
    return any(SADDLE.search(com[j]) for j in range(lo, hi + 1))


def scan_paper(path: Path) -> list[tuple[int, str, str]]:
    hits = []
    for k, ln in enumerate(path.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
        if SADDLE.search(ln) and PAPER_NUM.search(ln):
            hits.append((k, "paper:numeric", ln.strip()))
    return hits


def scan_compute(path: Path) -> list[tuple[int, str, str]]:
    text = path.read_text(encoding="utf-8", errors="replace")
    if not SADDLE.search(text):
        return []
    return [(k, "compute:rootfinder", ln.strip())
            for k, ln in enumerate(text.splitlines(), 1) if ROOTFINDER.search(ln)]


def files_for(scope: str) -> list[str]:
    if scope == "lean":
        return [p for p in tracked("*.lean") if p.startswith("folio/")]
    if scope == "paper":
        prefixes = tuple(f"{p.relative_to(ROOT).as_posix()}/" for p in _paper_roots(ROOT))
        out = []
        for pat in ("*.ts", "*.md", "*.tex"):
            out += [p for p in tracked(pat) if p.startswith(prefixes)
                    and "/lean/" not in p]
        return out
    return [p for p in tracked("*.py")
            if p.startswith("computations/") or p.startswith("docs/audits/scripts/")]


SCAN = {"lean": scan_lean, "paper": scan_paper, "compute": scan_compute}


def survey(scope: str, excl: dict):
    ex = excl.get(scope, {})
    counted, skipped = {}, {}
    for rel in files_for(scope):
        p = ROOT / rel
        if not p.exists():
            continue
        hits = SCAN[scope](p)
        if not hits:
            continue
        keep = [h for h in hits if not _excluded(ex.get(rel), h)]
        if len(keep) < len(hits):
            skipped[rel] = len(hits) - len(keep)
        if keep:
            counted[rel] = keep
    return counted, skipped


def _excluded(entry, hit) -> bool:
    """entry: {marker: reason} for that file ('*' = every marker)."""
    if not entry:
        return False
    return "*" in entry or hit[1] in entry


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--scope", default=None, help="comma list of lean,paper,compute")
    ap.add_argument("--files", action="store_true")
    ap.add_argument("--hits", action="store_true", help="print every hit")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--rebaseline", action="store_true")
    a = ap.parse_args()
    scopes = a.scope.split(",") if a.scope else (["lean"] if a.check else list(SCOPES))
    excl = json.loads(EXCLUSIONS.read_text()) if EXCLUSIONS.exists() else {}
    results = {s: survey(s, excl) for s in scopes}
    if a.check or a.rebaseline:
        return ratchet(results, a.rebaseline)
    if a.json:
        json.dump({s: {"files": len(c), "hits": sum(map(len, c.values())),
                       "excluded_hits": sum(sk.values()),
                       "per_file": {k: len(v) for k, v in sorted(c.items())}}
                   for s, (c, sk) in results.items()}, sys.stdout, indent=1, ensure_ascii=False)
        print()
        return 0
    for s, (c, sk) in results.items():
        print(f"[{s}] non-exact saddle forms: {len(c)} files, {sum(map(len, c.values()))} hits"
              f" ({sum(sk.values())} hits excluded by list)")
        tags: dict[str, int] = {}
        for v in c.values():
            for h in v:
                tags[h[1]] = tags.get(h[1], 0) + 1
        for t, n in sorted(tags.items(), key=lambda x: -x[1]):
            print(f"    {n:4d}  {t}")
        if a.files or a.hits:
            for k in sorted(c):
                print(f"  {len(c[k]):4d}  {k}")
                if a.hits:
                    for h in c[k]:
                        print(f"          {h[0]:5d} {h[1]:14s} {h[2][:110]}")
    return 0


def ratchet(results: dict, rebaseline: bool) -> int:
    base_all = json.loads(BASELINE.read_text()) if BASELINE.exists() else {}
    red = False
    for s, (c, _) in results.items():
        base = base_all.get(s, {})
        now = {k: len(v) for k, v in c.items()}
        new = sorted(k for k in now if k not in base)
        grew = sorted(k for k in now if k in base and now[k] > base[k])
        drained = sorted(k for k in base if now.get(k, 0) < base[k])
        if rebaseline:
            if s in base_all and (new or grew):
                print(f"[{s}] refusing to rebaseline: the count would GROW.")
                for k in new + grew:
                    print(f"   {k}  ({base.get(k, 0)} -> {now[k]})")
                red = True
                continue
            base_all[s] = dict(sorted(now.items()))
            print(f"[{s}] baseline rewritten: {len(base)} -> {len(now)} files")
            continue
        for k in drained:
            print(f"[{s}] drained: {k}  ({base[k]} -> {now.get(k, 0)}); --rebaseline to lock in")
        if new or grew:
            red = True
            print(f"[{s}] saddle-exactness gate RED: a saddle location in a non-exact form.")
            print("  Give the closed form (or the Z-polynomial and a root selector) and prove the")
            print("  critical equation there, or exclude the marker WITH a reason in")
            print(f"  {EXCLUSIONS.relative_to(ROOT)}. Milestone qou-sdx0.")
            for k in new:
                h = c[k][0]
                print(f"  NEW   {k}  | {h[0]} {h[1]}: {h[2][:90]}")
            for k in grew:
                print(f"  GREW  {k}  ({base[k]} -> {now[k]})")
        else:
            print(f"[{s}] saddle-exactness gate green: {len(now)} files in baseline, 0 new, 0 grown")
    if rebaseline and not red:
        base_all["$comment"] = ("Ratchet baseline for scripts/saddle-exactness-audit.py --check "
                                "(milestone qou-sdx0). Per scope, files with non-exact saddle-"
                                "location markers and their hit counts. Drains only; never add a "
                                "file here to make the gate pass.")
        BASELINE.write_text(json.dumps(dict(sorted(base_all.items())), indent=1,
                                       ensure_ascii=False) + "\n")
    return 1 if red else 0


if __name__ == "__main__":
    sys.exit(main())
