#!/usr/bin/env python3
"""Freeze the old-basis mass table used as a labelled COMPARISON arm.

Owner card 2026-12-27, "Two arms: production + old basis" (issue #20862, PR #20840): the
simplicial-Hodge and spin-orbit probes keep their original claims, but only as comparisons
on the mass table they were written against. That table is
`computations/mass-table-comprehensive.witness.json` at commit 3751cff62b (2026-12-15), the
last regeneration before the site-sum Coulomb (owner ruling 2026-12-07) reached the table at
6f48568c4b (2026-12-18).

This script reads that blob from git and keeps only the per-nuclide fields the two probes
read, verbatim as strings (no arithmetic, no rounding). The output is not a prediction and
must never be read as the production table.

    python3 computations/probes/comparison_bases/extract_mass_table_snapshot.py
"""
from __future__ import annotations

import hashlib
import json
import subprocess
from pathlib import Path

SOURCE_COMMIT = "3751cff62b72eda57b5d845562e98e613d9f917d"
SOURCE_PATH = "computations/mass-table-comprehensive.witness.json"
FIELDS = (
    "Z",
    "N",
    "A",
    "atom",
    "B_pred_MeV",
    "B_pred_cap_rule_MeV",
    "E_C_corpus_MeV",
    "B_shell_MeV",
    "m_ruled_MeV",
    "m_symbolic_MeV",
)
OUT = Path(__file__).resolve().parent / "mass-table-2026-12-15-pre-site-sum.json"


def main() -> int:
    repo = Path(__file__).resolve().parents[3]
    blob = subprocess.run(
        ["git", "show", f"{SOURCE_COMMIT}:{SOURCE_PATH}"],
        cwd=repo,
        check=True,
        capture_output=True,
    ).stdout
    src = json.loads(blob, parse_float=str)
    rows = [{k: r[k] for k in FIELDS if k in r} for r in src["data"]["rows"]]
    out = {
        "schema": "qou-comparison-basis/v1",
        "role": "COMPARISON ARM ONLY - not the production mass table, not a prediction",
        "ruling": "owner card 2026-12-27 'Two arms: production + old basis' (issue #20862)",
        "source": {
            "commit": SOURCE_COMMIT,
            "path": SOURCE_PATH,
            "date": "2026-12-15",
            "blob_sha256": hashlib.sha256(blob).hexdigest(),
            "superseded_by": "site-sum Coulomb (owner ruling 2026-12-07), in the table from 6f48568c4b",
        },
        "fields": list(FIELDS),
        "rows": rows,
    }
    head = json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1)[:-2]
    body = ",\n".join(json.dumps(r, separators=(",", ":")) for r in rows)
    OUT.write_text(f'{head},\n "rows": [\n{body}\n]\n}}\n', encoding="utf-8")
    print(f"wrote {OUT} ({len(rows)} rows)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
