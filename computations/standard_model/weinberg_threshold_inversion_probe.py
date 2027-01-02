#!/usr/bin/env python3
"""Invert the two-stage Left-Right threshold (M_R, M_U) from QOU-derived couplings (bean qou-mr0u).

Preregistered in PREREGISTRATION_weinberg_threshold_inversion.md before first run.
One-loop inverse couplings are linear in L_IR = ln(M_R/M_Z)/2pi and L_UV = ln(M_U/M_R)/2pi, so the
inversion is a 2x2 linear solve: zero root finding, zero fit, zero menu, zero selection.
Inputs are all QOU-derived: alpha_em^-1(M_Z), alpha_s(M_Z) (upward-RG witness arms), alpha_U^-1.
sin^2 theta_W(M_Z) is a prediction; PDG appears only at the comparison boundary.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "schemas" / "witness-schema" / "python",
           _ROOT / "computations", _ROOT / "computations" / "standard_model"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
import weinberg_two_stage_chiral_threshold_probe as base  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

PDG_SIN2 = _NI.str("SIN2_THETA_W_MSBAR_PDG2024")
PDG_SIN2_UNC = "0.00004"
ALPHA_S_UNC = "0.0009"
LR_MODELS = base.LR_MODELS if hasattr(base, "LR_MODELS") else {
    "LR_Bidoublet_Core": (1, 0, 0),
    "LR_Doublet_DParity": (1, 1, 0),
    "LR_Triplet_Seesaw_DParity": (1, 0, 1),
}


def _b1(nphi, nchi, ndelta):
    t = mp.mpf(30)
    return [(mp.mpf(120 - 132 + 6 * nphi + 9 * nchi + 48 * ndelta)) / t,
            (mp.mpf(120 - 220 + 10 * nphi + 5 * nchi + 20 * ndelta)) / t, -mp.mpf(7)]


def _b1_ir(nh):
    t = mp.mpf(30)
    return [(mp.mpf(120 + 3 * nh)) / t, (mp.mpf(120 - 220 + 5 * nh)) / t, -mp.mpf(7)]


def invert(inv_aem, inv_as, inv_au, b_uv, b_ir):
    """Solve (5/3)a1+a2 = inv_aem, a3 = inv_as for (L_IR, L_UV); return scales and predicted sin2."""
    c_uv = mp.mpf(5) / 3 * b_uv[0] + b_uv[1]
    c_ir = mp.mpf(5) / 3 * b_ir[0] + b_ir[1]
    r1 = inv_aem - mp.mpf(8) / 3 * inv_au
    r2 = inv_as - inv_au
    # [c_ir c_uv; b3_ir b3_uv] [L_IR; L_UV] = [r1; r2]
    det = c_ir * b_uv[2] - c_uv * b_ir[2]
    l_ir = (r1 * b_uv[2] - c_uv * r2) / det
    l_uv = (c_ir * r2 - b_ir[2] * r1) / det
    a2 = inv_au + b_uv[1] * l_uv + b_ir[1] * l_ir
    return l_ir, l_uv, a2 / inv_aem


def run(dps=60):
    set_compute_dps(dps)
    data, _ = base.run_probe()
    set_compute_dps(dps)
    cal = data["calibration_and_electroweak_scales"]
    inv_aem = mp.mpf(cal["inv_alpha_EM_MZ_qou_internal_85dps"])
    inv_au_arms = {"kashaev": mp.mpf(cal["inv_alpha_U_kashaev_85dps"]), "tew": mp.mpf(cal["inv_alpha_U_tew_85dps"])}
    u0 = mp.mpf(cal["u0_sweedler_single_passage_85dps"])
    mz = mp.mpf(cal["MZ_qou_onshell_GeV_85dps"])
    two_pi = 2 * mp.pi
    menu = {}
    for grp in ("pre_existing_MR_candidates_GeV", "pre_existing_MU_candidates_GeV"):
        for k, v in cal[grp].items():
            menu[k] = mp.mpf(v["GeV_85dps"])
    w = json.load(open(_ROOT / "computations/standard_model/strong-coupling-upward-rg-audit.witness.json"))
    arms = {}
    for an, a in w["data"]["side_by_side_ir_anchor_arms"].items():
        for kn, kv in a.items():
            if not isinstance(kv, dict):
                continue
            if "alpha_s_MZ" in kv:
                arms[f"{an[4:]}|{kn}"] = mp.mpf(kv["alpha_s_MZ"])
                continue
            for mn, mv in kv.items():
                if isinstance(mv, dict) and "alpha_s_MZ" in mv:
                    arms[f"{an[4:]}|{kn}|{mn}"] = mp.mpf(mv["alpha_s_MZ"])
    primary = "type_b_gluon_reflection_dressed|perturbative_2loop_4loop_bracket_midpoint_at_MZ|"
    primary = next(k for k in arms if k.startswith("type_b_gluon") and "midpoint" in k)
    rows = []
    for au_name, inv_au in inv_au_arms.items():
        for arm, a_s in arms.items():
            for mname, (nphi, nchi, nd) in LR_MODELS.items():
                for nh in (1, 2):
                    l_ir, l_uv, s2 = invert(inv_aem, 1 / a_s, inv_au, _b1(nphi, nchi, nd), _b1_ir(nh))
                    ok = l_ir > 0 and l_uv > 0
                    mr = mz * mp.e ** (two_pi * l_ir)
                    mu = mr * mp.e ** (two_pi * l_uv)
                    kr = mp.log(mr / mz) / (-mp.log(u0))
                    ku = mp.log(mu / mz) / (-mp.log(u0))
                    near = lambda k: abs(k - mp.nint(k)) < mp.mpf("0.05")
                    menu_hit = lambda m: [n for n, v in menu.items() if abs(m / v - 1) < mp.mpf("0.05")]
                    rows.append({
                        "alpha_U_arm": au_name, "alpha_s_arm": arm, "primary": au_name == "kashaev" and arm == primary,
                        "lr_model": mname, "N_H": nh, "physical": bool(ok),
                        "MR_GeV": fmt(mr, 12), "MU_GeV": fmt(mu, 12),
                        "k_R": fmt(kr, 8), "k_U": fmt(ku, 8),
                        "k_R_integer_hit": bool(near(kr)), "k_U_integer_hit": bool(near(ku)),
                        "MR_menu_hits": menu_hit(mr), "MU_menu_hits": menu_hit(mu),
                        "sin2_pred": fmt(s2, 10),
                        "sin2_pull_sigma_vs_pdg": fmt((s2 - mp.mpf(PDG_SIN2)) / mp.mpf(PDG_SIN2_UNC), 6),
                    })
    return rows, {"menu_GeV": {k: fmt(v, 12) for k, v in menu.items()}, "MZ": fmt(mz, 12), "arms": {k: fmt(v, 12) for k, v in arms.items()}}


def _forward_residual():
    set_compute_dps(60)
    inv_aem, inv_as, inv_au = mp.mpf("128.5"), mp.mpf("8.5"), mp.mpf("42.3")
    worst = mp.mpf(0)
    for (nphi, nchi, nd) in LR_MODELS.values():
        for nh in (1, 2):
            bu, bi = _b1(nphi, nchi, nd), _b1_ir(nh)
            l_ir, l_uv, s2 = invert(inv_aem, inv_as, inv_au, bu, bi)
            a = [inv_au + bu[i] * l_uv + bi[i] * l_ir for i in range(3)]
            worst = max(worst, abs(mp.mpf(5) / 3 * a[0] + a[1] - inv_aem), abs(a[2] - inv_as))
    return worst


def _mu_model_spread(rows):
    set_compute_dps(60)
    sub = [r for r in rows if r["primary"]]
    vals = [mp.mpf(r["MU_GeV"]) for r in sub]
    return (max(vals) - min(vals)) / min(vals)


def main():
    rows, meta = run()
    prim = [r for r in rows if r["primary"]]
    print("PRIMARY (Kashaev alpha_U, dressed midpoint alpha_s):")
    for r in prim:
        print(f'  {r["lr_model"]:28s} NH{r["N_H"]} phys={r["physical"]} MR={r["MR_GeV"]:>16s} MU={r["MU_GeV"]:>16s} kR={r["k_R"]} kU={r["k_U"]} s2={r["sin2_pred"]} pull={r["sin2_pull_sigma_vs_pdg"]} menu={r["MR_menu_hits"]}{r["MU_menu_hits"]}')
    phys = [r for r in rows if r["physical"]]
    nR = sum(r["k_R_integer_hit"] for r in phys); nU = sum(r["k_U_integer_hit"] for r in phys)
    print(f"physical rows {len(phys)}/{len(rows)}; integer hits kR {nR}, kU {nU} (null 10% = {len(phys)/10:.1f})")
    print("menu hits:", sum(bool(r['MR_menu_hits']) for r in phys), sum(bool(r['MU_menu_hits']) for r in phys))
    # forward-check: re-run couplings from solved scales and compare to the three inputs
    res = _forward_residual()
    mu_spread = _mu_model_spread(rows)
    wb = WitnessBuilder("weinberg-threshold-inversion", engine="mpmath", output_dir=_ROOT / "computations/standard_model")
    wb.set_description("Inversion of the two-stage LR threshold (M_R, M_U) from QOU-derived alpha_em, alpha_s, alpha_U; "
                       "one-loop linear solve, zero fit, zero menu. Scope-(a) negative: no identification with the menu.")
    wb.set_content_block("thm:two-stage-weinberg-chiral-threshold-rg")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("zero_fitting", True)
    wb.add_assertion("forward_residual_of_inversion", computed=fmt(res, 15), expected="0",
                     tolerance="1e-50", source="re-evaluating a_i(M_Z) from solved L_IR, L_UV")
    wb.add_assertion("MU_independent_of_LR_model_at_one_loop", computed=fmt(mu_spread, 15), expected="0",
                     tolerance="1e-10", source="b_3 is the same above and below M_R, so M_U fixed by alpha_U, alpha_s")
    wb.add_data("meta", meta)
    wb.add_data("rows", rows)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (2026-12-25): published PDG 2024 & LEP/SLD Z-pole gauge-coupling benchmarks recorded strictly for zero-fit comparison; NEVER fitted.",
            "benchmarks": {
                "sin2_thetaW_MSbar_MZ": {"value": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"), "uncertainty": "0.00004", "unit": "dimensionless", "citation": "PDG 2024 / LEP-SLD"},
                "alpha_s_MZ": {"value": "0.1180", "uncertainty": "0.0009", "unit": "dimensionless", "citation": "PDG 2024 world average"},
                "alpha_em_inv_MSbar_MZ": {"value": "127.951", "uncertainty": "0.009", "unit": "dimensionless", "citation": "PDG 2024"},
                "M_Z_GeV": {"value": "91.1880", "uncertainty": "0.0020", "unit": "GeV", "citation": "PDG 2024 / LEP-1"},
            },
        },
    )
    out = wb.save({"q0Anchor": "proton"})
    print("wrote", out)


if __name__ == "__main__":
    main()
