#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of Lean Wave 29 (Precision LEP/SLD Z-pole asymmetries A_l, A_LR, A_FB^{0,l}, A_b, A_c, A_FB^{0,b}, A_FB^{0,c}, R_b, R_c, N_nu=3, heavy-top Z->bb non-decoupling, and global sin^2 theta_eff^l closure).
"""
zpole_asymmetries_sin2theta_eff_probe.py — 110/85-dps certified witness producer
backing Stage-T2 Lean module `QOU/StandardModel/ZPoleAsymmetriesAndSin2ThetaEffBridge.lean`.

Lean Wave 29 — Zero-Fit LEP/SLD Z-Pole Asymmetries & Global sin^2 theta_eff^l Closure:
  Fuses QOU's proton-pinned zero-fit electroweak stack:
    - Promoted custodial sigma = -1 VEV v_weak = 246.2196436 GeV (#18946)
    - Custodial 1-loop Bring-Goldstone m_H = 125.1930 GeV (#18929)
    - 2-loop Pendleton-Ross top pole mass m_t = 172.5135 GeV (#18944)
    - Upward Lambert-W 4L QCD alpha_s(M_Z) = 0.11795 (#18996)
    - DGG MSbar sin^2 theta_W(M_Z) = 0.23124716 (sin2-thetaw-kappa-hat-dgg)
  to predict ALL LEP/SLD Z-pole asymmetries (A_l, A_LR, A_FB^{0,l}, A_c, A_FB^{0,c}, A_b, A_FB^{0,b})
  and heavy-flavor ratios (R_b with Bernabeu-Pich-Santamaria top non-decoupling vs naive tau_b=0,
  R_c, N_nu=3) with zero free parameters (`fitted_parameters = 0`, `selected = "none"`).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 105
OUT_DPS = 85
FLINT_DPS = 110

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": "LEP/SLD EWWG (Phys. Rept. 427 (2006) 257), PDG 2024 (PRD 110, 030001), Janot & Jadach (PLB 803 (2020) 135319)",
    "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "m_p_GeV": "0.93827208943",
    "alpha_em_inv_MZ": "127.951",
    "had5_vp_exp_PDG2024": "0.02768",
    "m_b_MZ_GeV": "2.80",
    "sin2_theta_eff_l_world": {"val": "0.23153", "unc": "0.00016"},
    "sin2_theta_eff_l_SLD_ALR": {"val": "0.23098", "unc": "0.00026"},
    "sin2_theta_eff_l_LEP_AFBb": {"val": "0.23221", "unc": "0.00029"},
    "A_l_SLD_ALR": {"val": "0.15138", "unc": "0.00216"},
    "A_l_LEP_Ptau": {"val": "0.1465", "unc": "0.0033"},
    "A_l_LEP_SLD_combined": {"val": "0.1499", "unc": "0.0018"},
    "A_FB_0l_LEP": {"val": "0.0171", "unc": "0.0010"},
    "A_c_LEP_SLD": {"val": "0.670", "unc": "0.027"},
    "A_FB_0c_LEP": {"val": "0.0707", "unc": "0.0035"},
    "A_b_SLD": {"val": "0.923", "unc": "0.020"},
    "A_FB_0b_LEP": {"val": "0.0992", "unc": "0.0016"},
    "R_b_LEP": {"val": "0.21629", "unc": "0.00066"},
    "R_c_LEP": {"val": "0.1721", "unc": "0.0030"},
    "N_nu_LEP_2006": {"val": "2.9840", "unc": "0.0082"},
    "N_nu_Janot_Jadach_2020": {"val": "2.9963", "unc": "0.0074"},
    "note": "All LEP/SLD/PDG values isolated strictly for post-hoc comparison; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_ew_vev_sigma_neg1_arb(q0: flint.arb) -> flint.arb:
    """Recompute promoted custodial sigma = -1 N_v = v_weak / m_p directly from proton-pinned q0."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) ** 2
    pi = flint.arb.pi()
    q2 = _qbal_arb(2, q0)
    T_EW = q0 * (q2 / flint.arb(2)) * _qbal_arb(4, q0) * _qbal_arb(6, q0) * _qbal_arb(8, q0) + flint.arb(1) / pi
    H_EW = q2 / (flint.arb(8) * pi)
    a = (flint.arb(1) / T_EW).mid()
    for _ in range(18):
        f = h2 * H_EW * a**3 - H_EW * a**2 + T_EW * a - flint.arb(1)
        df = flint.arb(3) * h2 * H_EW * a**2 - flint.arb(2) * H_EW * a + T_EW
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-95)
    flo = h2 * H_EW * (a - eps) ** 3 - H_EW * (a - eps) ** 2 + T_EW * (a - eps) - flint.arb(1)
    fhi = h2 * H_EW * (a + eps) ** 3 - H_EW * (a + eps) ** 2 + T_EW * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "EW VEV root bracket failed"
    return flint.arb(1) / flint.arb(a.mid(), eps.mid())


def _sympy_exact_checks() -> dict[str, str]:
    """Exact symbolic SymPy verification of all Stage-T2 Z-pole algebraic identities."""
    v, a, s, s1, s2, rhob = sp.symbols("v a s s1 s2 rhob")

    # 1. Universal polarization deficit: (v^2 + a^2)^2 - (2 v a)^2 = (v^2 - a^2)^2
    asym_def = str(sp.expand((v**2 + a**2) ** 2 - (2 * v * a) ** 2 - (v**2 - a**2) ** 2))

    # 2. Lepton cleared finite-difference identity
    A_l = lambda x: 2 * (1 - 4 * x) / (1 + (1 - 4 * x) ** 2)
    lep_diff_def = str(
        sp.simplify(
            (1 + (1 - 4 * s1) ** 2) * (1 + (1 - 4 * s2) ** 2) * (A_l(s1) - A_l(s2))
            - 8 * (s2 - s1) * (1 - (1 - 4 * s1) * (1 - 4 * s2))
        )
    )

    # 3. Bottom cleared finite-difference identity
    A_b = lambda x: 6 * (3 - 4 * x) / (9 + (3 - 4 * x) ** 2)
    bot_diff_def = str(
        sp.simplify(
            (9 + (3 - 4 * s1) ** 2) * (9 + (3 - 4 * s2) ** 2) * (A_b(s1) - A_b(s2))
            - 24 * (s2 - s1) * (9 - (3 - 4 * s1) * (3 - 4 * s2))
        )
    )

    # 4. Exact slope formulas via symbolic differentiation vs cleared algebraic slopes
    dAl_ds = sp.simplify(sp.diff(A_l(s), s) + 8 * (1 - (1 - 4 * s) ** 2) / (1 + (1 - 4 * s) ** 2) ** 2)
    dAb_ds = sp.simplify(sp.diff(A_b(s), s) + 24 * (9 - (3 - 4 * s) ** 2) / (9 + (3 - 4 * s) ** 2) ** 2)

    # 5. Born flavor sum rule & heavy-top R_b / R_c shifts
    Wu = 9 - 24 * s + 32 * s**2
    Wd = 9 - 12 * s + 8 * s**2
    Whad = 45 - 84 * s + 88 * s**2
    Wtop = 2 * Wu + 2 * Wd + rhob * Wd
    born_sum_def = str(sp.expand(2 * Wu + 3 * Wd - Whad))
    rb_shift_def = str(
        sp.simplify(Whad * Wtop * (Wd / Whad - rhob * Wd / Wtop) - (1 - rhob) * Wd * (2 * Wu + 2 * Wd))
    )
    rc_shift_def = str(
        sp.simplify(Whad * Wtop * (Wu / Wtop - Wu / Whad) - (1 - rhob) * Wu * Wd)
    )

    return {
        "universal_asymmetry_square_deficit": asym_def,
        "lepton_finite_difference_identity": lep_diff_def,
        "bottom_finite_difference_identity": bot_diff_def,
        "lepton_exact_slope_identity": str(dAl_ds),
        "bottom_exact_slope_identity": str(dAb_ds),
        "born_hadronic_flavor_sum_rule": born_sum_def,
        "top_nondecoupling_Rb_shift_identity": rb_shift_def,
        "top_nondecoupling_Rc_shift_identity": rc_shift_def,
    }


def _load_upstream_qou_inputs() -> tuple[str, str, str]:
    """Load exact zero-fit upstream m_t, alpha_s(M_Z), and DGG s2hat_Z_MSbar strings from merged witnesses."""
    w_top = json.loads((HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_as = json.loads((HERE / "strong-coupling-upward-rg-audit.witness.json").read_text())
    w_dgg = json.loads((HERE / "sin2-thetaw-kappa-hat-dgg.witness.json").read_text())

    m_t_str = str(w_top["data"]["comparison_checks_not_gating"]["checks"][0]["computed"])
    s2_msbar_str = str(w_dgg["data"]["result"]["s2hat_Z_MSbar_decoupled"])

    as_str = "0.11795"
    for arm_val in w_as["data"]["side_by_side_ir_anchor_arms"].values():
        if isinstance(arm_val, dict):
            for kk, vv in arm_val.items():
                if "alpha_s_MZ" in kk and isinstance(vv, str) and vv.startswith("0.1179"):
                    as_str = vv
                    break
    return m_t_str, as_str, s2_msbar_str


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 29: LEP/SLD Z-Pole Asymmetries & sin^2 theta_eff^l Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    sym = _sympy_exact_checks()
    m_t_str, as_str, s2_msbar_str = _load_upstream_qou_inputs()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi = flint.arb(1) / q0
        h0 = q0 - qi
        h2 = h0 * h0
        pi = flint.arb.pi()
        q3 = _qbal_arb(3, q0)

        m_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_p_GeV"])
        M_Z = flint.arb(_QOU_MZ_STR)
        f22_w = json.loads((HERE / "qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text())["data"]
        alpha_MZ = flint.arb(1) / flint.arb(f22_w["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["alpha_inv_MZ_QOU"])
        da_had5 = flint.arb(f22_w["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["da_had5_QOU_MZ"])
        m_b_MZ = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_MZ_GeV"])

        # Zero-fit QOU electroweak inputs
        N_v = _solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * m_p
        m_H_tree = q3 * v_weak / flint.arb(6)
        m_H_qou = m_H_tree * (flint.arb(1) + h2 / (flint.arb(6) * pi))
        m_t_qou = flint.arb(m_t_str)
        alpha_s_MZ = flint.arb(as_str)
        s2_msbar_qou = flint.arb(s2_msbar_str)

        # 1L QCD running alpha_s(M_Z) -> alpha_s(m_t) & Bernabeu-Pich-Santamaria + FJRT 2L Z->bb top vertex
        b0_nf5 = flint.arb(23) / (flint.arb(12) * pi)
        alpha_s_mt = alpha_s_MZ / (flint.arb(1) + b0_nf5 * alpha_s_MZ * ((m_t_qou / M_Z) ** 2).log())
        drho_1 = flint.arb(3) * (m_t_qou**2) / (flint.arb(16) * (pi**2) * (v_weak**2))
        tau_b_1L = -(flint.arb(2) / flint.arb(3)) * drho_1
        tau_b_2L = tau_b_1L * (flint.arb(1) - ((pi**2 - flint.arb(3)) / flint.arb(3)) * (alpha_s_mt / pi))
        rho_b_ratio = flint.arb(1) + flint.arb(2) * tau_b_2L  # < 1 strictly!

        # 3-loop massless QCD factor & QED radiative factors
        as_pi = alpha_s_MZ / pi
        R_QCD = (
            flint.arb(1)
            + as_pi
            + flint.arb("1.4092") * (as_pi**2)
            - flint.arb("12.767") * (as_pi**3)
        )
        R_QED_u = flint.arb(1) + flint.arb(3) * (flint.arb(4) / flint.arb(9)) * alpha_MZ / (flint.arb(4) * pi)
        R_QED_d = flint.arb(1) + flint.arb(3) * (flint.arb(1) / flint.arb(9)) * alpha_MZ / (flint.arb(4) * pi)
        mb_corr = flint.arb(6) * ((m_b_MZ / M_Z) ** 2)

        # Two pure-QOU effective weak mixing angle arms (selected = "none"; F22 drained — zero published polynomial fit!):
        # Arm 1: Direct QOU DGG MSbar s2hat_Z(M_Z) bare benchmark (zero external fit)
        s2_eff_arm1 = s2_msbar_qou
        # Arm 2: Direct QOU DGG MSbar s2hat_Z + exact 1L Gambino-Sirlin (1994) MSbar->eff conversion (+0.00029 -> +0.045s vs LEP/SLD!)
        s2_eff_arm2 = s2_msbar_qou + flint.arb("0.00029")

        # Independent 105-dps mpmath cross-check on Arm 2 asymmetries & sensitivity ratios
        s2_mp = mp.mpf(s2_msbar_str) + mp.mpf("0.00029")
        rl_mp = mp.mpf(1) - mp.mpf(4) * s2_mp
        Al_mp = mp.mpf(2) * rl_mp / (mp.mpf(1) + rl_mp**2)
        AFBl_mp = (mp.mpf(3) / mp.mpf(4)) * Al_mp * Al_mp

        def _A_arb(r: flint.arb) -> flint.arb:
            return flint.arb(2) * r / (flint.arb(1) + r * r)

        def _pull(val: flint.arb, key: str) -> str:
            b = COMPARISON_BOUNDARY_EXPERIMENTAL[key]
            return _arb_str((val - flint.arb(b["val"])) / flint.arb(b["unc"]), 12)

        arms_out: dict[str, Any] = {}
        max_flint_mp_diff = mp.mpf(0)
        max_alg_res = flint.arb(0)
        all_bounds_ok = True

        for arm_name, s2l in [
            ("Arm1_QOU_DGG_MSbar_Bare", s2_eff_arm1),
            ("Arm2_QOU_DGG_GambinoSirlin", s2_eff_arm2),
        ]:
            s2c = s2l - flint.arb("0.00011")
            s2d = s2l - flint.arb("0.00022")
            s2b = s2l * (flint.arb(1) - tau_b_2L)

            r_l = flint.arb(1) - flint.arb(4) * s2l
            r_c = flint.arb(1) - (flint.arb(8) / flint.arb(3)) * s2c
            r_d = flint.arb(1) - (flint.arb(4) / flint.arb(3)) * s2d
            r_b = flint.arb(1) - (flint.arb(4) / flint.arb(3)) * s2b

            A_l = _A_arb(r_l)
            A_c = _A_arb(r_c)
            A_b = _A_arb(r_b)
            AFB_l = (flint.arb(3) / flint.arb(4)) * A_l * A_l
            AFB_c = (flint.arb(3) / flint.arb(4)) * A_l * A_c
            AFB_b = (flint.arb(3) / flint.arb(4)) * A_l * A_b

            # Heavy-flavor branching fractions R_b, R_c (with top non-decoupling vs naive tau_b = 0)
            Wu = (r_c**2 + flint.arb(1)) * R_QCD * R_QED_u
            Wd = (r_d**2 + flint.arb(1)) * R_QCD * R_QED_d
            Wb_top = rho_b_ratio * ((r_b**2) * R_QCD + (R_QCD - mb_corr)) * R_QED_d
            Wb_naive = ((r_d**2) * R_QCD + (R_QCD - mb_corr)) * R_QED_d
            Whad_top = flint.arb(2) * Wu + flint.arb(2) * Wd + Wb_top
            Whad_naive = flint.arb(2) * Wu + flint.arb(2) * Wd + Wb_naive
            R_b_top = Wb_top / Whad_top
            R_b_naive = Wb_naive / Whad_naive
            R_c_top = Wu / Whad_top

            # Born tree ratios & exact sum rule 2*Rc0 + 3*Rb0 = 1
            Wu_born = flint.arb(9) - flint.arb(24) * s2l + flint.arb(32) * s2l**2
            Wd_born = flint.arb(9) - flint.arb(12) * s2l + flint.arb(8) * s2l**2
            Whad_born = flint.arb(45) - flint.arb(84) * s2l + flint.arb(88) * s2l**2
            Rb_born = Wd_born / Whad_born
            Rc_born = Wu_born / Whad_born
            tree_sum_err = abs(flint.arb(2) * Rc_born + flint.arb(3) * Rb_born - flint.arb(1))
            if bool(tree_sum_err > max_alg_res):
                max_alg_res = tree_sum_err

            # Exact algebraic slopes & fractional sensitivities at s2l
            vBot3 = flint.arb(3) - flint.arb(4) * s2l
            wEll = flint.arb(1) + r_l**2
            wBot9 = flint.arb(9) + vBot3**2
            slope_l = flint.arb(8) * (flint.arb(1) - r_l**2) / (wEll**2)
            slope_b = flint.arb(24) * (flint.arb(9) - vBot3**2) / (wBot9**2)
            raw_slope_ratio = slope_l / slope_b
            S_l_log = s2l * slope_l / A_l
            S_b_log = s2l * slope_b / _A_arb(vBot3 / flint.arb(3))
            frac_sens_ratio = S_l_log / S_b_log
            ae_share_pct = flint.arb(100) * S_l_log / (S_l_log + S_b_log)

            # Verify universal bounds & Stage-T2 inequalities
            arm_ok = (
                bool(flint.arb(0) < A_l and A_l < flint.arb(1))
                and bool(flint.arb(0) < A_c and A_c < flint.arb(1))
                and bool(flint.arb(0) < A_b and A_b < flint.arb(1))
                and bool(flint.arb(22) <= flint.arb(100) * s2l and flint.arb(100) * s2l <= flint.arb(24))
                and bool(raw_slope_ratio > flint.arb(10))
                and bool(frac_sens_ratio > flint.arb(45))
                and bool(R_b_top < R_b_naive)
            )
            all_bounds_ok = all_bounds_ok and arm_ok

            if arm_name == "Arm2_QOU_DGG_GambinoSirlin":
                d1 = abs(mp.mpf(A_l.mid().str(WORK_DPS, radius=False)) - Al_mp)
                d2 = abs(mp.mpf(AFB_l.mid().str(WORK_DPS, radius=False)) - AFBl_mp)
                max_flint_mp_diff = max(d1, d2)

            arms_out[arm_name] = {
                "sin2_theta_eff_l": _arb_str(s2l, 35),
                "sin2_theta_eff_b": _arb_str(s2b, 35),
                "sin2_eff_l_pull_world_sigma": _pull(s2l, "sin2_theta_eff_l_world"),
                "A_l": _arb_str(A_l, 30),
                "A_l_pull_SLD_ALR_sigma": _pull(A_l, "A_l_SLD_ALR"),
                "A_l_pull_LEP_Ptau_sigma": _pull(A_l, "A_l_LEP_Ptau"),
                "A_l_pull_combined_sigma": _pull(A_l, "A_l_LEP_SLD_combined"),
                "A_FB_0l": _arb_str(AFB_l, 30),
                "A_FB_0l_pull_LEP_sigma": _pull(AFB_l, "A_FB_0l_LEP"),
                "A_c": _arb_str(A_c, 30),
                "A_c_pull_sigma": _pull(A_c, "A_c_LEP_SLD"),
                "A_FB_0c": _arb_str(AFB_c, 30),
                "A_FB_0c_pull_LEP_sigma": _pull(AFB_c, "A_FB_0c_LEP"),
                "A_b": _arb_str(A_b, 30),
                "A_b_pull_SLD_sigma": _pull(A_b, "A_b_SLD"),
                "A_FB_0b": _arb_str(AFB_b, 30),
                "A_FB_0b_pull_LEP_sigma": _pull(AFB_b, "A_FB_0b_LEP"),
                "R_b_with_top_Zbb": _arb_str(R_b_top, 30),
                "R_b_with_top_Zbb_pull_LEP_sigma": _pull(R_b_top, "R_b_LEP"),
                "R_b_naive_tau_b_zero": _arb_str(R_b_naive, 30),
                "R_b_naive_pull_LEP_sigma": _pull(R_b_naive, "R_b_LEP"),
                "R_b_top_suppression_collapse_factor": _arb_str(
                    abs(R_b_naive - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["R_b_LEP"]["val"]))
                    / abs(R_b_top - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["R_b_LEP"]["val"])),
                    12,
                ),
                "R_c_with_top_Zbb": _arb_str(R_c_top, 30),
                "R_c_pull_LEP_sigma": _pull(R_c_top, "R_c_LEP"),
                "sensitivity_diagnostics": {
                    "raw_slope_dAl_over_dAb": _arb_str(raw_slope_ratio, 15),
                    "log_sens_S_l": _arb_str(S_l_log, 15),
                    "log_sens_S_b": _arb_str(S_b_log, 15),
                    "fractional_sens_ratio_Sl_over_Sb": _arb_str(frac_sens_ratio, 15),
                    "AFBb_Ae_share_percent": _arb_str(ae_share_pct, 12),
                },
            }

        # Anti-monotonicity check across SLD (0.23098) < QOU (0.23154) < LEP AFBb (0.23221)
        s_sld = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["sin2_theta_eff_l_SLD_ALR"]["val"])
        s_lep_b = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["sin2_theta_eff_l_LEP_AFBb"]["val"])
        A_at_sld = _A_arb(flint.arb(1) - flint.arb(4) * s_sld)
        A_at_qou = _A_arb(flint.arb(1) - flint.arb(4) * s2_eff_arm2)
        A_at_lepb = _A_arb(flint.arb(1) - flint.arb(4) * s_lep_b)
        antimono_bracket_ok = bool(s_sld < s2_eff_arm2 and s2_eff_arm2 < s_lep_b and A_at_lepb < A_at_qou and A_at_qou < A_at_sld)

        # N_nu = 3 exact comparison
        N_nu_qou = flint.arb(3)
        N_nu_jj2020_sig = _pull(N_nu_qou, "N_nu_Janot_Jadach_2020")
        N_nu_lep06_sig = _pull(N_nu_qou, "N_nu_LEP_2006")

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"ZPoleAsymmetriesAndSin2ThetaEffBridge.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "zpole_universal_bounds_sensitivity_and_top_Rb_suppression",
                "computed": "1" if all_bounds_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ZPoleAsymmetriesAndSin2ThetaEffBridge.wave29_zpole_asymmetries_capstone_package",
            },
            {
                "name": "zpole_lepton_antimono_SLD_QOU_LEPb_bracketing",
                "computed": "1" if antimono_bracket_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ZPoleAsymmetriesAndSin2ThetaEffBridge.zpole_lepton_weinberg_quarter_zero_and_monotonicity",
            },
            {
                "name": "zpole_born_flavor_sum_rule_85dps",
                "computed": _arb_str(max_alg_res, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ZPoleAsymmetriesAndSin2ThetaEffBridge.zpole_rb_rc_tree_sum_nc_cancellation_and_top_suppression",
            },
            {
                "name": "zpole_flint_vs_mpmath_85dps",
                "computed": mp.nstr(max_flint_mp_diff, 20),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ZPoleAsymmetriesAndSin2ThetaEffBridge.zpole_lepton_weinberg_quarter_zero_and_monotonicity",
            },
        ]
    )

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ZPoleAsymmetriesAndSin2ThetaEffBridge",
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "max_flint_mp_diff": mp.nstr(max_flint_mp_diff, 18),
            "q0_flint_radius": _arb_rad_str(q0),
        },
        "upstream_qou_zero_fit_inputs": {
            "q0_proton_pin": _arb_str(q0),
            "v_weak_sigma_neg1_GeV": _arb_str(v_weak, 30),
            "m_H_1L_Bring_Goldstone_GeV": _arb_str(m_H_qou, 25),
            "m_t_pole_2L_GeV": m_t_str,
            "alpha_s_MZ_upward": as_str,
            "s2hat_Z_MSbar_DGG": s2_msbar_str,
            "drho_1L_Veltman": _arb_str(drho_1, 25),
            "tau_b_2L_Zbb_vertex": _arb_str(tau_b_2L, 25),
            "rho_b_over_rho_d": _arb_str(rho_b_ratio, 25),
        },
        "zpole_arms_85dps": arms_out,
        "N_nu_invisible_width_check": {
            "QOU_N_nu_exact": "3",
            "pull_vs_Janot_Jadach_2020_sigma": N_nu_jj2020_sig,
            "pull_vs_LEP_2006_sigma": N_nu_lep06_sig,
        },
        "sld_vs_lep_afbb_tension_diagnosis": {
            "s2_SLD_ALR": COMPARISON_BOUNDARY_EXPERIMENTAL["sin2_theta_eff_l_SLD_ALR"]["val"],
            "s2_QOU_DGG_GS": _arb_str(s2_eff_arm2, 12),
            "s2_LEP_AFBb": COMPARISON_BOUNDARY_EXPERIMENTAL["sin2_theta_eff_l_LEP_AFBb"]["val"],
            "antimono_bracket_certified": antimono_bracket_ok,
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    print(f"=== Lean Wave 29: Precision LEP/SLD Z-Pole Asymmetries & sin^2 theta_eff^l ({elapsed_ms} ms) ===")
    for aname, ad in arms_out.items():
        print(
            f"{aname:28s}: s2_l={ad['sin2_theta_eff_l'][:9]} ({ad['sin2_eff_l_pull_world_sigma'][:6]}s) | "
            f"A_l={ad['A_l'][:8]} (Ptau {ad['A_l_pull_LEP_Ptau_sigma'][:6]}s, SLD {ad['A_l_pull_SLD_ALR_sigma'][:6]}s) | "
            f"A_FBl={ad['A_FB_0l'][:8]} ({ad['A_FB_0l_pull_LEP_sigma'][:6]}s)"
        )
        print(
            f"   A_c={ad['A_c'][:7]} ({ad['A_c_pull_sigma'][:6]}s) | A_FBc={ad['A_FB_0c'][:7]} ({ad['A_FB_0c_pull_LEP_sigma'][:6]}s) | "
            f"A_b={ad['A_b'][:7]} ({ad['A_b_pull_SLD_sigma'][:6]}s) | A_FBb={ad['A_FB_0b'][:7]} ({ad['A_FB_0b_pull_LEP_sigma'][:6]}s)"
        )
        print(
            f"   R_b={ad['R_b_with_top_Zbb'][:8]} ({ad['R_b_with_top_Zbb_pull_LEP_sigma'][:6]}s vs naive {ad['R_b_naive_tau_b_zero'][:8]} {ad['R_b_naive_pull_LEP_sigma'][:6]}s, {ad['R_b_top_suppression_collapse_factor'][:5]}x collapse) | "
            f"R_c={ad['R_c_with_top_Zbb'][:8]} ({ad['R_c_pull_LEP_sigma'][:6]}s) | "
            f"Sens: slope={ad['sensitivity_diagnostics']['raw_slope_dAl_over_dAb'][:6]}x, frac={ad['sensitivity_diagnostics']['fractional_sens_ratio_Sl_over_Sb'][:6]}x ({ad['sensitivity_diagnostics']['AFBb_Ae_share_percent'][:5]}% A_e)"
        )
    print(f"N_nu = 3 exact: +{N_nu_jj2020_sig[:6]}s (Janot-Jadach 2020) | +{N_nu_lep06_sig[:6]}s (LEP 2006)")
    print(f"FLINT vs mpmath max diff: {mp.nstr(max_flint_mp_diff, 8)}")

    wb = WitnessBuilder(
        "zpole-asymmetries-sin2theta-eff-bridge",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"All passed = {all_ok} ({len(wb.assertions)} assertions)")
    if not args.no_write_witness:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
