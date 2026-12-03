#!/usr/bin/env python3
"""MathlibExt namespace audit (owner ruling 2026-11-29, bean qou-lwoj, issue #10383).

Rule: a file in a MathlibExt tree uses the namespace Mathlib itself would use
(`MvPolynomial`, `PowerSeries`, ...), never a `QOU.` prefix. New files follow the
rule now; existing files are renamed later, in batches, under bean qou-lwoj.

This script lists every file under the MathlibExt trees that declares a namespace
starting with `QOU` (comments, docstrings and strings are stripped first).

Modes
  (default)  print counts by tree and by namespace style
  --write    write the baseline (drain-only ratchet) to the JSON file
  --check    exit 1 if a file NOT in the baseline declares a QOU namespace (NEW),
             or if the baseline lists a file that no longer does (GONE: drop it)

The baseline only shrinks. Never add a file to it by hand to get past --check:
give the new file a Mathlib-style namespace instead.
"""
import importlib.util, json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
TREES = ["MathlibExt/", "QOU/MathlibExt/", "QOU/Transcendental/MathlibExt/"]
BASELINE = ROOT / "docs/audits/mathlibext-namespace-baseline.json"

# One comment stripper for both audits: reuse the transcendental audit's.
_spec = importlib.util.spec_from_file_location(
    "tba", ROOT / "scripts/transcendental-boundary-audit.py")
_tba = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_tba)
strip_comments = _tba.strip_comments

NS_RX = re.compile(r"^\s*namespace\s+([^\s]+)", re.M)


def files():
    for t in TREES:
        for p in sorted((LEAN / t).rglob("*.lean")):
            yield p.relative_to(LEAN).as_posix(), p


def style(names):
    if not names:
        return "none"
    first = names[0]
    if first == "QOU" or first.startswith("QOU."):
        return "QOU"
    if first == "MathlibExt" or first.startswith("MathlibExt."):
        return "MathlibExt"
    return "Mathlib-style"


def scan():
    """Return (all files -> namespaces in order, flagged files -> QOU namespaces)."""
    every, hits = {}, {}
    for rel, p in files():
        code = strip_comments(p.read_text(encoding="utf-8", errors="replace"))
        names = NS_RX.findall(code)
        every[rel] = names
        qou = sorted({n for n in names if n == "QOU" or n.startswith("QOU.")})
        if qou:
            hits[rel] = qou
    return every, hits


def main():
    every, hits = scan()
    if "--write" in sys.argv:
        BASELINE.parent.mkdir(parents=True, exist_ok=True)
        BASELINE.write_text(json.dumps({"schema": "mathlibext-namespace/v1", "trees": TREES,
                                        "files": hits}, indent=1, ensure_ascii=False) + "\n")
        print(f"wrote {len(hits)} files to {BASELINE.relative_to(ROOT)}")
        return 0
    if "--check" in sys.argv:
        base = json.loads(BASELINE.read_text())["files"]
        new = sorted(set(hits) - set(base))
        gone = sorted(set(base) - set(hits))
        for f in new:
            print(f"NEW  {f}  {hits[f]}  (use the namespace Mathlib would use, not QOU.*)")
        for f in gone:
            print(f"GONE {f}  (drop it from the baseline: it no longer uses a QOU namespace)")
        print(f"MathlibExt files with a QOU namespace: {len(hits)} (baseline {len(base)}), "
              f"new {len(new)}, gone {len(gone)}")
        return 1 if (new or gone) else 0
    print(f"MathlibExt files: {len(every)}; declaring a QOU namespace: {len(hits)}")
    for t in TREES:
        n = sum(1 for f in every if f.startswith(t) and not any(
            f.startswith(u) and len(u) > len(t) for u in TREES))
        q = sum(1 for f in hits if f.startswith(t) and not any(
            f.startswith(u) and len(u) > len(t) for u in TREES))
        print(f"  {t}: {n} files, {q} with a QOU namespace")
    counts = {}
    for names in every.values():
        s = style(names)
        counts[s] = counts.get(s, 0) + 1
    print("  first namespace: " + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))
    return 0


if __name__ == "__main__":
    sys.exit(main())
