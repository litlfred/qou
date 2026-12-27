#!/usr/bin/env python3
"""Pre-registered 80-dps check of corpus horizon areas against S = A/4 (bean qou-slfm).

Pre-registration: PREREGISTRATION.md in this directory (committed before this script).
Lean companion: QOU/Core/HorizonCorpusArea.lean, which proves (generic, no q_0) that the
restated class `LCQHorizonCorpusAreaConjecture` holds exactly when a_0 = 4 q s, and that the five
corpus candidates C1-C5 all fail for every q > 1 when 4 s > 1.

This probe only reports the size of each miss at the proton pin q_0, and for the comparison
candidates the root q of a_0(q) = 4 q ln 2. A root near q_0 is NOT counted as support
(selection against the target). mpmath at 80 dps, no float64.

Reproduce:
    python3 -u computations/probes/horizon_corpus_area/horizon_corpus_area_probe.py
"""

from __future__ import annotations

import os as _os
import sys as _sys
from pathlib import Path as _Path

_os.environ.setdefault("QOU_COMPUTE_DPS", "80")
_os.environ.setdefault("QOU_OUTPUT_DPS", "70")

_ROOT = _Path(__file__).resolve().parents[3]
if str(_ROOT / "tools" / "qou-substrate" / "python") not in _sys.path:
    _sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))
if str(_ROOT / "computations") not in _sys.path:
    _sys.path.insert(0, str(_ROOT / "computations"))

import _path_bridge as _bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 80
OUT_DPS = 70
PREREG_COMMIT = "bafa157ac4"


def corpus_candidates(q):
    """Per-puncture corpus areas a_0(q) from the pre-registration (C1-C5)."""
    one = mp.mpf(1)
    hbar = one - one / q
    return {
        "C1_cone_radius_squared": (one / q) ** 2,
        "C2_null_step_radius_times_time": (one / q) * hbar,
        "C3_unit_reeb_circuit_squared": one,
        "C4_cone_radius_times_unit_width": one / q,
        "C5_one_corpus_planck_area": q,
    }


def comparison_candidates(q):
    """Comparison areas that import a number from outside the corpus."""
    one = mp.mpf(1)
    hbar = one - one / q
    spin_half = mp.sqrt(3) / 2
    return {
        "X1_solid_angle_pi": +mp.pi,
        "X2_solid_angle_2pi": 2 * mp.pi,
        "X3_solid_angle_4pi": 4 * mp.pi,
        "X4_lqg_spin_half_gamma_hbar": 8 * mp.pi * hbar * spin_half,
        "X5_lqg_spin_half_gamma_q_minus_1": 8 * mp.pi * (q - one) * spin_half,
    }


def root_of_lock(fn, name, s):
    """Root q > 1 of a_0(q) = 4 q s, or None. Brackets a sign change on (1, 64]."""
    def g(q):
        return fn(q)[name] - 4 * q * s
    grid = [mp.mpf(1) + mp.mpf(k) / 64 for k in range(1, 64 * 63 + 1)]
    prev = grid[0]
    for x in grid[1:]:
        if g(prev) * g(x) < 0:
            lo, hi = prev, x
            for _ in range(300):
                mid = (lo + hi) / 2
                if g(lo) * g(mid) <= 0:
                    hi = mid
                else:
                    lo = mid
            return (lo + hi) / 2
        prev = x
    return None


def main() -> None:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        one = mp.mpf(1)
        s_cat = mp.log(2)
        s_tl = mp.log(q0 + one / q0)
        planck_area = q0  # hbar_q G_q / c_q^3 = q (proved in Lean)
        rows = {}
        for name, a0 in corpus_candidates(q0).items():
            s_req = a0 / (4 * planck_area)
            rows[name] = {
                "a0": fmt(a0, dps=30),
                "s_required": fmt(s_req, dps=30),
                "ratio_to_ln2": fmt(s_req / s_cat, dps=30),
                "ratio_to_ln_q2": fmt(s_req / s_tl, dps=30),
                "root_q_for_ln2": None if root_of_lock(corpus_candidates, name, s_cat) is None
                else fmt(root_of_lock(corpus_candidates, name, s_cat), dps=30),
            }
        comps = {}
        for name, a0 in comparison_candidates(q0).items():
            s_req = a0 / (4 * planck_area)
            root = root_of_lock(comparison_candidates, name, s_cat)
            comps[name] = {
                "a0": fmt(a0, dps=30),
                "s_required": fmt(s_req, dps=30),
                "ratio_to_ln2": fmt(s_req / s_cat, dps=30),
                "root_q_for_ln2": None if root is None else fmt(root, dps=30),
                "root_relative_offset_from_q0": None if root is None
                else fmt((root - q0) / q0, dps=12),
            }

        ratios = [mp.mpf(r["ratio_to_ln2"]) for r in rows.values()]
        p4 = all(mp.mpf(0) <= x <= mp.mpf("0.40") for x in ratios)
        p2_numeric = all(r["root_q_for_ln2"] is None for r in rows.values())

        wb = WitnessBuilder("horizon-corpus-area", engine="mpmath",
                            output_dir=_Path(__file__).resolve().parent)
        wb.set_description(
            "Pre-registered check of corpus horizon areas against S = A/4 for the restated "
            "class LCQHorizonCorpusAreaConjecture (bean qou-slfm). Planck area hbar_q G_q/c_q^3 = q; "
            "puncture entropy ln 2 (Catalan) with ln[2]_q as comparison. Scope-(a) negative.")
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("q0_pin", "proton (qou_substrate.constants.q_at)")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("preregistration_commit", PREREG_COMMIT)
        out = wb.save({
            "q0Anchor": "proton",
            "s_cat_ln2": fmt(s_cat, dps=OUT_DPS),
            "s_tl_ln_q2": fmt(s_tl, dps=OUT_DPS),
            "corpus_candidates": rows,
            "comparison_candidates": comps,
            "predictions": {
                "P2_no_root_q_gt_1_for_C1_C5": p2_numeric,
                "P4_ratios_in_0_to_0p40": p4,
            },
        })
        print(f"q0 = {fmt(q0, dps=30)}   ln 2 = {fmt(s_cat, dps=30)}")
        for name, r in rows.items():
            print(f"{name:40s} s_req={r['s_required'][:12]}  s_req/ln2={r['ratio_to_ln2'][:10]}"
                  f"  root={r['root_q_for_ln2']}")
        for name, r in comps.items():
            print(f"{name:40s} s_req={r['s_required'][:12]}  root={str(r['root_q_for_ln2'])[:14]}"
                  f"  offset={r['root_relative_offset_from_q0']}")
        print(f"P2 (no root for C1-C5): {p2_numeric}   P4 (ratios in [0,0.40]): {p4}")
        print(f"witness: {out}")


if __name__ == "__main__":
    main()
