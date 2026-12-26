#!/usr/bin/env python3
"""Arm spread of 1/alpha over the two-loop slots on record, and pulls against four determinations.

Preregistration: docs/audits/2026-12-26-alpha-arm-spread-vs-recoil-preregistration.md
(committed before this script existed). Beans qou-3l2l, qou-l4t2, qou-amvo.

Reads only committed witnesses:
  * computations/alpha-em-schwinger-ladder.witness.json        Form B, Form C (proton pin)
  * computations/probes/formc-two-loop-coefficient-backups.witness.json   B1, B2
  * computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json
        comparison boundary: CODATA 2022, Fan 2023, Morel 2020 (Rb), Parker 2018 (Cs)
No arm is selected; measured values enter only the comparison columns.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

import mpmath as mp
from mpmath import mpf

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP))
import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps(60)


def load(rel: str) -> dict:
    return json.loads((COMP / rel).read_text())


def parse_concise(s: str) -> tuple[mpf, mpf]:
    """'137.035999177(21)' -> (value, sigma) in exact decimal arithmetic."""
    m = re.fullmatch(r"([0-9]+)\.([0-9]+)\(([0-9]+)\)", s.strip())
    if not m:
        raise ValueError(s)
    whole, frac, unc = m.groups()
    val = mpf(f"{whole}.{frac}")
    sig = mpf(unc) / mpf(10) ** len(frac)
    return val, sig


def main() -> int:
    ladder = load("alpha-em-schwinger-ladder.witness.json")["data"]["ladder_proton"]
    backups = load("probes/formc-two-loop-coefficient-backups.witness.json")["data"]["slots"]
    rec = load("standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
    exps_raw = rec["data"]["comparison_boundary_experimental"]["alpha_inv_four_experiments"]

    arms = {
        "C_formc": mpf(ladder["form_C_alpha_inv"]),
        "B_zero_slot": mpf(ladder["form_B_alpha_inv"]),
        "B1_planar_cs": mpf(backups["B1_planar_cs"]["alpha_inv"]),
        "B2_zagier_L3": mpf(backups["B2_zagier_L3"]["alpha_inv"]),
    }
    # consistency: the two witnesses must agree on Form C
    c_back = mpf(backups["C_formc"]["alpha_inv"])
    assert abs(c_back - arms["C_formc"]) < mpf("1e-40"), "Form C differs between witnesses"

    exps = {k: parse_concise(v["exp"]) for k, v in exps_raw.items() if isinstance(v, dict) and "exp" in v}
    codata_val, codata_sig = exps["CODATA_2022"]
    sigma_pred = mpf("7.77e-10")  # recorded on the scorecard row (q0 only)

    vals = list(arms.values())
    spread = max(vals) - min(vals)
    spread_ppb = spread / codata_val * mpf(10) ** 9

    pulls = {}
    for a, x in arms.items():
        pulls[a] = {e: (x - v) / s for e, (v, s) in exps.items()}
    dchi2 = {
        a: pulls[a]["Parker_2018_Berkeley_Cs_recoil"] ** 2 - pulls[a]["Morel_2020_LKB_Rb_recoil"] ** 2
        for a in arms
    }

    rb, srb = exps["Morel_2020_LKB_Rb_recoil"]
    cs, scs = exps["Parker_2018_Berkeley_Cs_recoil"]
    rb_cs_gap_ppb = (rb - cs) / codata_val * mpf(10) ** 9
    target_100x_ppb = codata_sig / codata_val * mpf(10) ** 9 / 100

    print(f"arm spread of 1/alpha: {mp.nstr(spread, 6)}  ({mp.nstr(spread_ppb, 4)} ppb)")
    print(f"  / sigma_exp(CODATA): {mp.nstr(spread / codata_sig, 4)}   / sigma_pred: {mp.nstr(spread / sigma_pred, 4)}")
    print(f"Rb - Cs gap: {mp.nstr(rb_cs_gap_ppb, 4)} ppb; L2 100x bar: {mp.nstr(target_100x_ppb, 4)} ppb; "
          f"ratio {mp.nstr(rb_cs_gap_ppb / target_100x_ppb, 4)}")
    for a in arms:
        row = "  ".join(f"{e.split('_')[0]}:{mp.nstr(z, 4)}" for e, z in pulls[a].items())
        print(f"{a:14s} 1/a={mp.nstr(arms[a], 15)}  {row}  dchi2(Cs-Rb)={mp.nstr(dchi2[a], 4)}")

    signs = {a: (1 if dchi2[a] > 0 else -1) for a in arms}
    checks = [
        ("arm spread exceeds sigma_exp(CODATA)", spread > codata_sig),
        ("arm spread exceeds sigma_pred by > 10x", spread > 10 * sigma_pred),
        ("Cs-vs-Rb preference changes sign across arms", len(set(signs.values())) > 1),
        ("Rb-Cs experimental gap exceeds the L2 100x bar by > 100x", rb_cs_gap_ppb > 100 * target_100x_ppb),
    ]
    for name, ok in checks:
        print(("PASS " if ok else "FAIL ") + name)

    wb = WitnessBuilder("alpha-arm-spread-vs-recoil", engine="mpmath")
    wb.set_description(
        "Spread of 1/alpha over the four two-loop slots on record (C, B=0, B1, B2) and pulls "
        "against CODATA 2022, Fan 2023, Morel 2020 (Rb), Parker 2018 (Cs). Comparison only; "
        "no arm selected, nothing fitted. Preregistered in "
        "docs/audits/2026-12-26-alpha-arm-spread-vs-recoil-preregistration.md.")
    wb.add_data("arms_alpha_inv", {a: fmt(x) for a, x in arms.items()})
    wb.add_data("arm_spread_alpha_inv", fmt(spread))
    wb.add_data("arm_spread_ppb", fmt(spread_ppb))
    wb.add_data("arm_spread_over_sigma_exp_codata", fmt(spread / codata_sig))
    wb.add_data("arm_spread_over_sigma_pred_recorded", fmt(spread / sigma_pred))
    wb.add_data("rb_minus_cs_ppb", fmt(rb_cs_gap_ppb))
    wb.add_data("l2_100x_bar_ppb", fmt(target_100x_ppb))
    wb.add_data("comparison_boundary_experimental", {
        "source": "standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json",
        "pulls_sigma": {a: {e: fmt(z) for e, z in p.items()} for a, p in pulls.items()},
        "delta_chi2_cs_minus_rb": {a: fmt(d) for a, d in dchi2.items()},
    })
    wb.add_data("preregistered_checks", {n: bool(ok) for n, ok in checks})
    for n, ok in checks:
        wb.add_assertion(n, "1" if ok else "0", "1", "0",
                         source="docs/audits/2026-12-26-alpha-arm-spread-vs-recoil-preregistration.md")
    from qou_substrate.constants import Q_50_DIGIT_STR  # q0 stamp (qou-3f7a)
    wb.save(extra={"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
