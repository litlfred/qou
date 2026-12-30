#!/usr/bin/env python3
"""Ratchet for the register of named choices (milestone: N-table to zero).

Reads folio/quantum-observable-universe/introduction/intro-named-choices.md,
collects the active choice IDs (every N-ID in the ID column outside the
"Retired" group; a condensed row "N16–N21" counts each ID), and checks:

  1. the stated count "There are **K** active choices" equals the active IDs,
     counted as the register's own opening sentence counts them: each pair
     named in "counting N1 and N2, ... each as one row" counts once, and an ID
     marked "(convention)" or "(identification)" in the ID column is not
     counted (it stays in the baseline, so it still cannot be added silently);
  2. no active ID is missing from the baseline (a new choice needs the
     owner's card and a `Strangler-admit:` line, then --update);
  3. the count never exceeds the baseline.

--check exits 1 on a violation. --update rewrites the baseline only when the
active set shrank (it drains; it never grows without --admit).
"""
import argparse, json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REG = ROOT / "folio/quantum-observable-universe/introduction/intro-named-choices.md"
BASE = ROOT / "scripts/named-choices-baseline.json"
KEY_RESULTS = ROOT / "folio/quantum-observable-universe/introduction/intro-key-results.md"
NUMBER_WORDS = {w: i for i, w in enumerate(
    "zero one two three four five six seven eight nine ten eleven twelve thirteen "
    "fourteen fifteen sixteen seventeen eighteen nineteen twenty".split())}


def active_ids(text):
    ids, group = [], None
    for line in text.splitlines():
        if not line.startswith("|") or line.startswith("|---"):
            continue
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) < 4 or cells[0] == "Group":
            continue
        if cells[0]:
            group = cells[0]
        if group and group.startswith("Retired"):
            continue
        # Only rows of the N table define an N label (with :defterm). Rows of
        # the F table that merely mention an N label in prose do not count.
        if ":defterm[N" not in cells[1]:
            continue
        for a, b in re.findall(r"N(\d+)(?:\s*[–-]\s*N(\d+))?", cells[1]):
            lo, hi = int(a), int(b or a)
            for n in range(lo, hi + 1):
                ids.append(f"N{n}")
    return sorted(set(ids), key=lambda s: int(s[1:]))


def counted(text, ids):
    """The number of active choices as the register counts them."""
    conventions = set()
    for line in text.splitlines():
        if not line.startswith("|") or line.startswith("|---"):
            continue
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) >= 4 and any(
                k in cells[1] for k in ("(convention)", "(identification)")):
            conventions.update(f"N{n}" for n in re.findall(r"N(\d+)", cells[1]))
    pairs = []
    m = re.search(r"counting ((?:N\d+ and N\d+(?:, (?:and )?)?)+) each as one row", text)
    if m:
        pairs = re.findall(r"N(\d+) and N(\d+)", m.group(1))
    active = set(ids) - conventions
    merged = sum(1 for a, b in pairs if f"N{a}" in active and f"N{b}" in active)
    return len(active) - merged, sorted(conventions & set(ids), key=lambda s: int(s[1:]))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--update", action="store_true")
    ap.add_argument("--admit", action="store_true", help="allow growth (owner card only)")
    args = ap.parse_args()
    text = REG.read_text()
    ids = active_ids(text)
    m = re.search(r"There are \*\*(\d+)\*\* active choices", text)
    stated = int(m.group(1)) if m else None
    base = json.loads(BASE.read_text()) if BASE.exists() else {"active": []}
    bset = set(base["active"])
    errs = []
    count, conv = counted(text, ids)
    if stated != count:
        errs.append(f"stated count {stated} != {count} counted choices "
                    f"({len(ids)} active IDs {ids}; not counted {conv})")
    # Key Results restates the count; it drifted to "ten" while the register
    # said 12 (referee critique 2026-12-29), so check it against the register.
    if KEY_RESULTS.exists():
        for w in re.findall(r"(\w+) (?:independent )?active choices", KEY_RESULTS.read_text()):
            n = NUMBER_WORDS.get(w.lower(), int(w) if w.isdigit() else None)
            if n is not None and n != stated:
                errs.append(f"{KEY_RESULTS.name} says {w} active choices, register says {stated}")
    new = [i for i in ids if i not in bset]
    if new:
        errs.append(f"new active choices not in baseline: {new}")
    if len(ids) > len(bset):
        errs.append(f"active count grew: {len(ids)} > baseline {len(bset)}")
    print(f"named choices: {count} counted, {len(ids)} active IDs (baseline {len(bset)}): "
          f"{' '.join(ids)}; not counted {conv}")
    drained = sorted(bset - set(ids), key=lambda s: int(s[1:]))
    if drained:
        print(f"drained since baseline: {drained} (run --update to lower the baseline)")
    if args.update:
        if errs and not args.admit:
            print("\n".join(errs)); sys.exit(1)
        base["active"] = ids
        BASE.write_text(json.dumps(base, indent=1, ensure_ascii=False) + "\n")
        print("baseline updated")
        return
    if errs:
        print("\n".join(errs))
        sys.exit(1 if args.check else 0)


if __name__ == "__main__":
    main()
