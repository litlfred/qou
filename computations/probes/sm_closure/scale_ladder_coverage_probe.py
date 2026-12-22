"""Scale-ladder coverage: discriminating power of the threshold menus (S7, S8).

Preregistration: docs/preregistrations/2026-12-13-scale-ladder-coverage.md
Lean companion: QOU/StandardModel/ScaleLadderCoverage.lean

Scope-(a) diagnostic. Reads the committed witnesses of the two-stage Weinberg threshold
probe and of the Weinberg-locked seesaw probe; recomputes nothing physical. Measured values
appear only as comparison columns, taken from those witnesses' own recorded comparison
fields. Exact (owner 2026-12-18, "exact where possible"): every input is the exact rational
its decimal string prints, all table statistics are exact rationals, the two window widths
W = sqrt(ratio) are printed from certified rational cuts, and the W < 2.1 test is decided on
the exact square. No float on any computed path.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))

from fractions import Fraction  # noqa: E402

from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import (  # noqa: E402
    atomic_write_json,
    file_content_hash,
    q0_stamped,
)

sys.path.insert(0, str(Path(__file__).resolve().parent))
from exact_cuts import frac, nstr, nstr_sqrt  # noqa: E402

SM = ROOT / "computations" / "standard_model"
OUT = Path(__file__).with_name("scale-ladder-coverage.witness.json")


def s(x: Fraction, n=20):
    return nstr(x, n)


def main() -> dict:
    q0 = frac(Q_50_DIGIT_STR)
    u = q0 ** 2 - 1
    single = 1 / u
    even = 1 / u ** 2
    # W = sqrt(ratio): printed from certified cuts; W_even = sqrt(1/u^2) = 1/u exactly.

    # ---- (b) 96-cell sin^2 theta_W table -------------------------------------------
    two_stage = json.loads((SM / "weinberg-two-stage-chiral-threshold.witness.json").read_text())
    table = two_stage["data"]["two_stage_chiral_threshold_running"]["all_pre_existing_pairs"]
    seesaw = json.loads((SM / "seesaw-pmns-weinberg-lock.witness.json").read_text())
    quoted = frac(seesaw["data"]["calibration_and_weinberg_locked_scales"][
        "wave5_locked_sin2_thetaW_MZ_1loop_85dps"])
    cells = []
    for key, v in table.items():
        rb = v.get("route_b_qou_ir_aem", {})
        if "sin2_thetaW_MZ_1loop" in rb:
            cells.append((key, frac(rb["sin2_thetaW_MZ_1loop"])))
    # comparison value: back out from the quoted cell's recorded relative deviation
    q_cell = next(v for k, v in table.items()
                  if k == "LR_Triplet_Seesaw_DParity__NH2__MR_Sweedler_k14_7hop__MU_Lambda_EWB_cubic")
    rel_pct_key = [k for k in q_cell["route_b_qou_ir_aem"] if "sin2" in k and "rel" in k]
    vals = sorted(v for _, v in cells)
    n = len(vals)
    lo, hi = vals[0], vals[-1]
    # robust occupied range: central 80 percent of cells
    p10, p90 = vals[n // 10], vals[(9 * n) // 10]
    ref = None
    if rel_pct_key:
        rp = frac(q_cell["route_b_qou_ir_aem"][rel_pct_key[0]])
        ref = quoted / (1 + rp / 100)
    devs = sorted((abs(v - ref) / ref, k) for k, v in cells) if ref is not None else []
    within = {lab: sum(1 for d, _ in devs if d <= frac(t))
              for lab, t in (("0.1pct", "0.001"), ("0.5pct", "0.005"), ("1pct", "0.01"))}
    # flat density over the central 80 percent: 0.8 n cells spread over (p90 - p10);
    # expected nearest distance to an interior point ~ width / (2 * (count + 1))
    dens_count = Fraction(8 * n, 10)
    expected_best_abs = (p90 - p10) / (2 * (dens_count + 1))
    expected_best_rel = expected_best_abs / ref if ref is not None else None
    observed_best_rel = devs[0][0] if devs else None

    # ---- (c) seesaw arms --------------------------------------------------------------
    arms = seesaw["data"]["weinberg_locked_type_i_seesaw_spectrum"]["arms"]
    arm_rows = {k: {"sqrt_dm31_rel_pct": a.get("sqrt_dm31_rel_pct_vs_nufit60"),
                    "dm21_over_dm31_rel_pct": a.get("dm21_over_dm31_rel_pct_vs_nufit60"),
                    "hierarchy_step": a.get("hierarchy_step")} for k, a in arms.items()}

    P2 = bool(single < 5 and even < 25 and single < frac("2.1") ** 2)   # W_single < 2.1
    P3 = bool(within["1pct"] > 5 and observed_best_rel is not None
              and observed_best_rel * 3 >= expected_best_rel)
    out = {
        "description": "Scale-ladder coverage: discriminating power of the Sweedler threshold menus "
                       "behind the conditional neutrino seesaw and heavy-quark comparisons (scope-(a)).",
        "preregistration": "docs/preregistrations/2026-12-13-scale-ladder-coverage.md",
        "scriptFile": "computations/probes/sm_closure/scale_ladder_coverage_probe.py",
        "scriptHash": file_content_hash(Path(__file__)),
        "inputs": {
            "weinberg-two-stage-chiral-threshold.witness.json": file_content_hash(
                SM / "weinberg-two-stage-chiral-threshold.witness.json"),
            "seesaw-pmns-weinberg-lock.witness.json": file_content_hash(
                SM / "seesaw-pmns-weinberg-lock.witness.json"),
        },
        "ladder": {
            "single_step_ratio": s(single), "even_step_ratio": s(even),
            "window_single_W": nstr_sqrt(single, 20), "window_even_W": s(1 / u),
        },
        "sin2_table": {
            "cells": n, "min": s(lo), "max": s(hi), "p10": s(p10), "p90": s(p90),
            "comparison_value_from_witness": s(ref) if ref is not None else None,
            "within_counts": within,
            "best_cell": devs[0][1] if devs else None,
            "observed_best_rel": s(observed_best_rel) if observed_best_rel is not None else None,
            "flat_density_expected_best_rel": s(expected_best_rel) if expected_best_rel is not None else None,
            "top10": [{"cell": k, "rel": s(d, 6)} for d, k in devs[:10]],
        },
        "seesaw_arms": arm_rows,
        "P2_holds": P2,
        "P3_holds": P3,
        "note": "comparison columns only; nothing wired; no exponent chosen",
    }
    atomic_write_json(OUT, q0_stamped(out, "proton"), indent=1)
    return out


if __name__ == "__main__":
    print(json.dumps(main(), indent=1))
