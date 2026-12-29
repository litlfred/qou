#!/usr/bin/env python3
"""Freeze the old-basis Lipkin-Nogami arm_4 reference used as a labelled COMPARISON arm.

Owner card 2026-12-27, "Two arms: production + old basis" (issue #20862, PR #20840): the dn2m
stage 4 probe recomputes the LN production arm_4 itself and checks the copy. Its copy matches
the arm_4 scores carried by `lipkin-nogami-shared-core-qbeta-qalpha.witness.json` from
5ea16ab3d2 (2026-12-11) through 559de5a7a2 (2026-12-15), before the spherical variational
floor (06f07ca3fd, 2026-12-15) and LN at its fixed point (42a734d853, owner card 2026-12-26)
moved production. This script reads those three scores from git, verbatim as strings.

    python3 computations/probes/comparison_bases/extract_ln_arm4_snapshot.py
"""
from __future__ import annotations

import hashlib
import json
import subprocess
from pathlib import Path

SOURCE_REV = "559de5a7a2"
FIRST_REV = "5ea16ab3d2"
SOURCE_PATH = "computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json"
ARM = "arm_4_combined_ln_shared_hf_pauli_y1"
KEYS = (
    "qalpha_1051_median_pct",
    "binding_2548_median_pct",
    "qalpha_midheavy_150_to_209_median_pct",
)
OUT = Path(__file__).resolve().parent / "ln-arm4-2026-12-11-pre-variational-floor.json"


def _git(repo: Path, *args: str) -> bytes:
    return subprocess.run(["git", *args], cwd=repo, check=True, capture_output=True).stdout


def main() -> int:
    repo = Path(__file__).resolve().parents[3]
    scores = {}
    for rev in (FIRST_REV, SOURCE_REV):
        blob = _git(repo, "show", f"{rev}:{SOURCE_PATH}")
        arm = json.loads(blob, parse_float=str)["data"]["ablation_arms"][ARM]
        scores[rev] = ({k: arm[k] for k in KEYS}, hashlib.sha256(blob).hexdigest())
    if scores[FIRST_REV][0] != scores[SOURCE_REV][0]:
        raise SystemExit("arm_4 scores differ between the two source commits; not a single basis")
    out = {
        "schema": "qou-comparison-basis/v1",
        "role": "COMPARISON ARM ONLY - not the production LN arm_4, not a prediction",
        "ruling": "owner card 2026-12-27 'Two arms: production + old basis' (issue #20862)",
        "source": {
            "path": SOURCE_PATH,
            "arm": ARM,
            "commits_carrying_these_values": {
                FIRST_REV: _git(repo, "rev-parse", FIRST_REV).decode().strip(),
                SOURCE_REV: _git(repo, "rev-parse", SOURCE_REV).decode().strip(),
            },
            "blob_sha256": {rev: sha for rev, (_, sha) in scores.items()},
            "superseded_by": "06f07ca3fd variational floor (2026-12-15), 42a734d853 LN fixed point (2026-12-26)",
        },
        "arm_4": scores[SOURCE_REV][0],
    }
    OUT.write_text(json.dumps(out, indent=1) + "\n", encoding="utf-8")
    print(f"wrote {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
