#!/usr/bin/env python3
"""Freeze two later LN arm_4 references used as labelled COMPARISON arms.

Owner card 2026-12-27 18:07Z, "Yes, two arms for all five" (issue #20862, PR #20840): the five
pairing-arm probes that recompute the production LN arm_4 (C2, C3, dn2m stages 8, 19, 20) report
their copy's residual against today's production arm_4 and against the arm_4 they were last run
beside. Two such bases exist, and this script reads both from git, verbatim as strings:

  pre-fixed-point  arm_4 as carried from f0fcae283a (2026-12-16) through 4e81eff9ec (2026-12-25),
                   after the spherical variational floor and before LN at its fixed point.
                   qbeta_1009_two_mass_subtraction_median_pct first appears at c365b19446.
  fixed-point      arm_4 at 42a734d853 (LN at its fixed point, owner card 2026-12-26), before the
                   Form C re-run of the LN witness (064c089fe1, 2026-12-27).

    python3 computations/probes/comparison_bases/extract_ln_arm4_dec_bases.py
"""
from __future__ import annotations

import hashlib
import json
import subprocess
from pathlib import Path

SOURCE_PATH = "computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json"
ARM = "arm_4_combined_ln_shared_hf_pauli_y1"
KEYS = (
    "qalpha_1051_median_pct",
    "binding_2548_median_pct",
    "qalpha_midheavy_150_to_209_median_pct",
    "qbeta_1013_unified_median_pct",
    "qbeta_1009_canonical_median_pct",
    "qbeta_1013_two_mass_subtraction_median_pct",
    "qbeta_1009_two_mass_subtraction_median_pct",
)
BASES = {
    "ln-arm4-2026-12-16-to-25-pre-fixed-point.json": {
        "revs": ("c365b19446", "4e81eff9ec"),
        "carried": "f0fcae283a (2026-12-16) through 4e81eff9ec (2026-12-25); the 1009 two-mass key from c365b19446",
        "superseded_by": "42a734d853 LN fixed point (2026-12-26), 064c089fe1 Form C re-run (2026-12-27)",
    },
    "ln-arm4-2026-12-26-fixed-point-pre-form-c.json": {
        "revs": ("42a734d853",),
        "carried": "42a734d853 (2026-12-26) until 064c089fe1",
        "superseded_by": "064c089fe1 Form C re-run of the LN witness (2026-12-27)",
    },
}


def _git(repo: Path, *args: str) -> bytes:
    return subprocess.run(["git", *args], cwd=repo, check=True, capture_output=True).stdout


def main() -> int:
    repo = Path(__file__).resolve().parents[3]
    for name, spec in BASES.items():
        scores = {}
        for rev in spec["revs"]:
            blob = _git(repo, "show", f"{rev}:{SOURCE_PATH}")
            arm = json.loads(blob, parse_float=str)["data"]["ablation_arms"][ARM]
            scores[rev] = ({k: arm[k] for k in KEYS}, hashlib.sha256(blob).hexdigest())
        first = next(iter(scores.values()))[0]
        if any(s != first for s, _ in scores.values()):
            raise SystemExit(f"{name}: arm_4 scores differ between source commits; not a single basis")
        out = {
            "schema": "qou-comparison-basis/v1",
            "role": "COMPARISON ARM ONLY - not the production LN arm_4, not a prediction",
            "ruling": "owner card 2026-12-27 18:07Z 'Yes, two arms for all five' (issue #20862)",
            "source": {
                "path": SOURCE_PATH,
                "arm": ARM,
                "carried": spec["carried"],
                "commits_read": {rev: _git(repo, "rev-parse", rev).decode().strip() for rev in spec["revs"]},
                "blob_sha256": {rev: sha for rev, (_, sha) in scores.items()},
                "superseded_by": spec["superseded_by"],
            },
            "arm_4": first,
        }
        path = Path(__file__).resolve().parent / name
        path.write_text(json.dumps(out, indent=1) + "\n", encoding="utf-8")
        print(f"wrote {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
