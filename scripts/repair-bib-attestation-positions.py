#!/usr/bin/env python3
"""Find, and optionally repair, duplicate ledger positions in the bib attestation store.

The bib attestation store (``test/attestations/bib-verification/`` and
``test/attestations/bib-human-review/``) keeps one file per reference. Each row
carries an integer ``position``, and the platform loader
(``cat-harness-tools/schemas/library/bib-attestations.ts``) sorts rows by it and
REFUSES the whole family when two rows share one ("store corrupt: position N is
also held by ..."). That refusal also stops ``references.bib`` from being
regenerated (``scripts/check-references-bib.ts --write``), which is how the
2026-11-29 collisions left the paper PDF with undefined citations until #10693.

Collisions come from parallel sessions: each branch appends its new rows at
"next position" computed from its own checkout, and two branches that both
append get the same numbers when they merge. Positions need only be unique
(the loader sorts by them; gaps are fine), so repair is mechanical:

* in each colliding slot keep the row verified earliest (``verified_at`` or
  ``date``; ties by subject id), and
* move every other row to a fresh position after the current maximum, in
  (old position, timestamp, id) order.

Only the ``"position": N`` text of the moved row changes; each file is otherwise
byte-identical, so the diff is reviewable at a glance.

    python3 scripts/repair-bib-attestation-positions.py           # check: exit 1 if any duplicate
    python3 scripts/repair-bib-attestation-positions.py --apply   # renumber, then re-check

Exit codes: 0 no duplicates, 1 duplicates found (check mode) or left (apply mode),
2 a store file could not be read.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FAMILIES = (
    # (directory under test/attestations, array key, timestamp field inside the row payload, payload key)
    ("bib-verification", "verifications", "verified_at", "entry"),
    ("bib-human-review", "reviews", "date", "review"),
)


def scan(family_dir: Path, array_key: str, ts_field: str, payload_key: str):
    rows = []  # (position, timestamp, subject_id, path, index_in_array)
    for p in sorted(family_dir.rglob("*.json")):
        try:
            doc = json.loads(p.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as e:
            print(f"✗ cannot read {p.relative_to(ROOT)}: {e}", file=sys.stderr)
            sys.exit(2)
        sid = str((doc.get("subject") or {}).get("id") or p.name)
        for i, rec in enumerate(doc.get(array_key) or []):
            pos = rec.get("position")
            if not isinstance(pos, int):
                continue
            ts = str(((rec.get(payload_key) or {}).get(ts_field)) or "")
            rows.append((pos, ts, sid, p, i))
    return rows


def duplicates(rows):
    by = defaultdict(list)
    for r in rows:
        by[r[0]].append(r)
    return {pos: sorted(g, key=lambda r: (r[1], r[2])) for pos, g in by.items() if len(g) > 1}


def set_position(path: Path, index: int, array_key: str, old: int, new: int) -> None:
    """Rewrite the `"position": old` of row `index` only, leaving every other byte alone."""
    raw = path.read_text(encoding="utf-8")
    pat = re.compile(r'("position"\s*:\s*)' + str(old) + r"\b")
    hits = list(pat.finditer(raw))
    doc = json.loads(raw)
    # Which textual hit is row `index`? Count rows of this array that hold `old`, in order.
    holders = [j for j, rec in enumerate(doc[array_key]) if rec.get("position") == old]
    if len(hits) != len(holders) or index not in holders:
        raise SystemExit(f"✗ {path.relative_to(ROOT)}: cannot locate position {old} of row {index} textually")
    m = hits[holders.index(index)]
    path.write_text(raw[: m.start()] + m.group(1) + str(new) + raw[m.end():], encoding="utf-8")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--apply", action="store_true", help="renumber the colliding rows")
    args = ap.parse_args()
    bad = 0
    for fam, array_key, ts_field, payload_key in FAMILIES:
        d = ROOT / "test" / "attestations" / fam
        if not d.is_dir():
            continue
        rows = scan(d, array_key, ts_field, payload_key)
        dups = duplicates(rows)
        if not dups:
            print(f"✓ {fam}: {len(rows)} rows, positions unique")
            continue
        n = sum(len(g) - 1 for g in dups.values())
        if not args.apply:
            print(f"✗ {fam}: {n} row(s) share a position with another row:")
            for pos, g in sorted(dups.items()):
                print(f"    position {pos}: " + ", ".join(f"{r[2]} ({r[1] or 'no date'})" for r in g))
            print("  repair: python3 scripts/repair-bib-attestation-positions.py --apply")
            bad += n
            continue
        nxt = max(r[0] for r in rows) + 1
        for pos, g in sorted(dups.items()):
            for r in g[1:]:
                set_position(r[3], r[4], array_key, pos, nxt)
                print(f"  {fam}: {r[2]}: {pos} -> {nxt}")
                nxt += 1
        left = duplicates(scan(d, array_key, ts_field, payload_key))
        if left:
            print(f"✗ {fam}: duplicates remain after repair: {sorted(left)}")
            bad += 1
        else:
            print(f"✓ {fam}: repaired {n} row(s); positions unique")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
