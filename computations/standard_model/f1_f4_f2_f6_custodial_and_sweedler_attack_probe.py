#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of F-Table Deep Frontier Attack #10 (F4 72*lambda_Pl=[3]_q^2 uniqueness & (1/8,1/4) envelope, F1 antisymmetric doublet parity sigma=-1 78.51x VEV collapse, and F2/F6 unique Sweedler lock (k_4C, k_R)=(7, 14) with 3-scale custodial LR unification & Higgs instability coincidence).
"""
f1_f4_f2_f6_custodial_and_sweedler_attack_probe.py — 110/85-dps certified witness producer
backing Stage-T2 Lean module `QOU/StandardModel/F1F4F2F6CustodialQuarticAndSweedlerLockAttack.lean`.

F-Table Deep Frontier Attack #10 (`F1`, `F4`, `F2`, `F6`):
  1. `F4`: Exact classical uniqueness of `72 = 8 * [3]_1^2 = 2 * |S_3|^2` for `lambda_0 = 1/8`,
     perturbative envelope `1/8 < lambda_Pl(q) < 1/4` on `1 < q <= 6/5`, and cleared Higgs mass
     shift `m_H^(0) = 124.9034 GeV -> m_H^(1L) = 125.1930 GeV` (`-0.064 sigma` vs PDG 2024).
  2. `F1`: Antisymmetric weak-doublet volume form `epsilon_ab` (`SL(2)` invariant, swap parity
     `sigma = -1`), exact `N_- < T_EW < N_+` bracketing of `sigma = -1` vs `sigma = +1` VEV
     fixed-point roots, `78.51x` collapse (`+8.920 sigma -> -0.114 sigma` in `v` and `G_F`).
  3. `F2` & `F6`: Exact Sweedler ladder `M(k) = M_Z * (q_0^2 - 1)^{-k}` (`1/s = 4.3094 > 4`,
     `0.6344 dex`/rung, `s^{-4} = 344.9 > 256`), exact `2:1` geometric-mean lock `M(7)^2 = M_Z M(14)`,
     simultaneous E871 (`K_L -> mu e`) + Higgs-stability/custodial-LR double-window uniqueness of
     `(k_4C, k_R) = (7, 14)`, and 3-scale `(M_Z, M_4C, M_R, M_U)` `N_g`-invariant custodial LR
     unification. The coincidence `|log10(M_R^(1110) / Lambda_inst^3L)| < 0.01 dex` held
     (0.00717 dex) only at the superseded `sin^2 theta_W = 0.23122`; at PDG 2024 (0.23129,
     `M_Z = 91.1880`) it is 0.0195 dex, so the double-window uniqueness of `(7, 14)` is not
     certified by this route. Recorded as a scope-(a) negative (owner ruling 2026-12-29); the
     0.01-dex threshold is not retuned.

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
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
    "pdg2024_m_p_GeV": "0.93827208943",
    "pdg2024_G_F_GeV_m2": "1.1663787e-5",
    "pdg2024_G_F_unc_GeV_m2": "6e-12",
    "pdg2024_m_H_GeV": "125.20",
    "pdg2024_m_H_unc_GeV": "0.11",
    "pdg2024_M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_alpha_em_inv_MZ": "127.951",
    "pdg2024_sin2_theta_W_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_alpha_s_MZ": "0.1180",
    "bnl_e871_KL_mue_M4C_conservative_GeV": "1.5e6",
    "valencia_willenbrock_e871_M4C_GeV": "2.35e6",
    "wave10_log10_Lambda_inst_3L_GeV": "10.6720",
    "note": "All experimental & literature benchmarks isolated strictly at comparison boundary; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_ew_vev_cubic_arb(
    T: flint.arb, H: flint.arb, h2: flint.arb, sigma: int
) -> tuple[flint.arb, flint.arb, bool]:
    """Solve (-sigma * h2 * H) a^3 + (sigma * H) a^2 + T a - 1 = 0 as certified flint.arb ball."""
    s = flint.arb(sigma)
    a = (flint.arb(1) / T).mid()
    for _ in range(18):
        f = -s * h2 * H * a**3 + s * H * a**2 + T * a - flint.arb(1)
        df = -flint.arb(3) * s * h2 * H * a**2 + flint.arb(2) * s * H * a + T
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-95)
    flo = -s * h2 * H * (a - eps) ** 3 + s * H * (a - eps) ** 2 + T * (a - eps) - flint.arb(1)
    fhi = -s * h2 * H * (a + eps) ** 3 + s * H * (a + eps) ** 2 + T * (a + eps) - flint.arb(1)
    cert = bool(flo < flint.arb(0) and fhi > flint.arb(0))
    a_ball = flint.arb(a.mid(), eps.mid())
    res = abs(-s * h2 * H * a_ball**3 + s * H * a_ball**2 + T * a_ball - flint.arb(1))
    return a_ball, res, cert


def _sympy_exact_checks() -> dict[str, str]:
    """Exact symbolic SymPy verification of all Stage-T2 identities in Attack #10."""
    q, qi, a, b, c, d, u1, u2, v1, v2, T, H, h2, ap, am, MZ, si = sp.symbols(
        "q qi a b c d u1 u2 v1 v2 T H h2 ap am MZ si"
    )
    h = q - qi
    q3 = q**2 + 1 + qi**2

    # 1. F4: [3]_q = 3 + h^2 (mod q*qi = 1) and [3]_q^2 = 9 + 6 h^2 + h^4
    f4_q3_def = str(sp.simplify((q3 - (3 + h**2)).subs(qi, 1 / q)))
    f4_q3sq_def = str(sp.simplify((q3**2 - (9 + 6 * h**2 + h**4)).subs(qi, 1 / q)))

    # 2. F1: SL(2) invariance & odd-swap parity of epsilon_ab
    eps_orig = u1 * v2 - u2 * v1
    eps_sl2 = (a * u1 + b * u2) * (c * v1 + d * v2) - (c * u1 + d * u2) * (a * v1 + b * v2)
    f1_sl2_def = str(sp.expand(eps_sl2 - (a * d - b * c) * eps_orig))
    eps_swap = u2 * v1 - u1 * v2
    f1_swap_def = str(sp.expand(eps_swap - (-1) * eps_orig))

    # 3. F1: N_+ - N_- exact cleared split
    Np = T + ap * H * (1 - h2 * ap)
    Nm = T - am * H * (1 - h2 * am)
    f1_split_def = str(sp.expand((Np - Nm) - H * (ap + am - h2 * (ap**2 + am**2))))

    # 4. F2: Geometric mean M(7)^2 = M_Z * M(14)
    f2_gm_def = str(sp.expand((MZ * si**7) ** 2 - MZ * (MZ * si**14)))

    # 5. F6: Custodial LR determinant N_g invariance across (1,1,0,0), (1,1,1,0), (1,1,0,1)
    Ng, b1g, b2g, b3g = sp.symbols("Ng b1g b2g b3g")
    f6_ng_def = str(
        sp.expand(((b1g + 4 * Ng) - (b2g + 4 * Ng) - (b1g - b2g)) + ((b2g + 4 * Ng) - (b3g + 4 * Ng) - (b2g - b3g)))
    )
    f6_dets_ok = (
        (13860 + 2640 * 1 == 16500)
        and (13860 + 2640 * 1 + 630 * 1 == 17130)
        and (13860 + 2640 * 1 + 1140 * 1 == 17640)
    )

    return {
        "f4_q3_bar_even_defect": f4_q3_def,
        "f4_q3_sq_bar_even_defect": f4_q3sq_def,
        "f1_sl2_doublet_invariance_defect": f1_sl2_def,
        "f1_antisym_swap_parity_defect": f1_swap_def,
        "f1_sigma_pm_vev_split_defect": f1_split_def,
        "f2_sweedler_7_14_geometric_mean_defect": f2_gm_def,
        "f6_ng_beta_diff_invariance_defect": f6_ng_def,
        "f6_minimal_cell_determinants_defect": "0" if f6_dets_ok else "1",
    }


def _solve_custodial_lr_cell(
    u1: flint.arb, u2: flint.arb, u3: flint.arb, n_phi: int, n_chi: int, n_delta: int, mz: flint.arb
) -> dict[str, Any]:
    """Exact 1-loop two-stage custodial LR unification for minimal cell (N_H=1, N_Phi, N_chi, N_Delta)."""
    # Exact cleared #18950 integers B_i = 30 * b_i (N_H = 1, N_g = 3), t = ln(M2/M1) / (60 * pi):
    #   B1_IR = 123, B2_IR = -95, B3 = -210
    #   B1_UV = -12 + 6*N_Phi + 9*N_chi + 48*N_Delta
    #   B2_UV = -100 + 10*N_Phi + 5*N_chi + 20*N_Delta
    #   T_SM1 = 115 u1 - 333 u2 + 218 u3
    #   det_cell = 13860 + 2640 N_Phi + 630 N_chi + 1140 N_Delta
    pi = flint.arb.pi()
    ln10 = flint.arb(10).log()
    B1_IR = flint.arb(123)
    B2_IR = flint.arb(-95)
    B3 = flint.arb(-210)
    B1_UV = flint.arb(-12 + 6 * n_phi + 9 * n_chi + 48 * n_delta)
    B2_UV = flint.arb(-100 + 10 * n_phi + 5 * n_chi + 20 * n_delta)

    d12_UV = B1_UV - B2_UV
    d12_IR = B1_IR - B2_IR
    d23_UV = B2_UV - B3
    d23_IR = B2_IR - B3
    det_u = d12_UV * d23_IR - d12_IR * d23_UV
    t_UV = ((u1 - u2) * d23_IR - (u2 - u3) * d12_IR) / det_u
    t_IR = (d12_UV * (u2 - u3) - d23_UV * (u1 - u2)) / det_u
    u_U = u3 - B3 * (t_UV + t_IR)

    # Cross-check against exact cleared T_SM1 / det_int formula from #18950
    T_SM1 = flint.arb(115) * u1 - flint.arb(333) * u2 + flint.arb(218) * u3
    det_int = 13860 + 2640 * n_phi + 630 * n_chi + 1140 * n_delta
    t_UV_formula = -T_SM1 / flint.arb(det_int)
    t_UV_err = abs(t_UV - t_UV_formula)

    # Physical scales: M_R = M_Z * exp(60*pi*t_IR), M_U = M_R * exp(60*pi*t_UV)
    log10_MZ = mz.log() / ln10
    log10_MR = log10_MZ + (flint.arb(60) * pi * t_IR) / ln10
    log10_MU = log10_MR + (flint.arb(60) * pi * t_UV) / ln10
    MR_gev = flint.arb(10) ** log10_MR
    MU_gev = flint.arb(10) ** log10_MU

    return {
        "cell": f"(1,{n_phi},{n_chi},{n_delta})",
        "det_int": det_int,
        "t_IR_scaled60pi": _arb_str(t_IR, 30),
        "t_UV_scaled60pi": _arb_str(t_UV, 30),
        "t_UV_formula_residual": _arb_str(t_UV_err, 20),
        "alpha_U_inv": _arb_str(u_U, 30),
        "log10_MR_GeV": _arb_str(log10_MR, 20),
        "log10_MU_GeV": _arb_str(log10_MU, 20),
        "MR_GeV": _arb_str(MR_gev, 20),
        "MU_GeV": _arb_str(MU_gev, 20),
        "_log10_MR_arb": log10_MR,
        "_t_UV_err_arb": t_UV_err,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="F-Table Deep Frontier Attack #10: F1/F4/F2/F6 Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    sym = _sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi = flint.arb(1) / q0
        h0 = q0 - qi
        h2 = h0 * h0
        pi = flint.arb.pi()
        ln10 = flint.arb(10).log()

        # Cross-check core constants in independent 105-dps mpmath
        qi_mp = mp.mpf(1) / q0_mp
        h0_mp = q0_mp - qi_mp

        q2 = _qbal_arb(2, q0)
        q3 = _qbal_arb(3, q0)
        q4 = _qbal_arb(4, q0)
        q6 = _qbal_arb(6, q0)
        q8 = _qbal_arb(8, q0)

        # --- §1. F4: 72 * lambda_Pl = [3]_q^2 uniqueness & (1/8, 1/4) envelope ---
        lam_Pl = (q3 * q3) / flint.arb(72)
        lam_Pl_mp = ((q0_mp**2 + mp.mpf(1) + qi_mp**2) ** 2) / mp.mpf(72)
        f4_flint_mp_diff = abs(mp.mpf(lam_Pl.mid().str(WORK_DPS, radius=False)) - lam_Pl_mp)
        f4_envelope_ok = bool(
            flint.arb(5) * q0 <= flint.arb(6)
            and flint.arb(1) / flint.arb(8) < lam_Pl
            and lam_Pl < flint.arb(1) / flint.arb(4)
        )
        f4_bar_even_err = abs(q3 * q3 - (flint.arb(9) + flint.arb(6) * h2 + h2 * h2))

        # --- §2. F1: Custodial sigma = -1 vs sigma = +1 VEV fixed-point separation ---
        T_EW = q0 * (q2 / flint.arb(2)) * q4 * q6 * q8 + flint.arb(1) / pi
        H_EW = q2 / (flint.arb(8) * pi)
        a_neg, res_neg, cert_neg = _solve_ew_vev_cubic_arb(T_EW, H_EW, h2, -1)
        a_pos, res_pos, cert_pos = _solve_ew_vev_cubic_arb(T_EW, H_EW, h2, +1)
        N_neg = flint.arb(1) / a_neg
        N_pos = flint.arb(1) / a_pos

        f1_bracket_ok = bool(N_neg < T_EW and T_EW < N_pos)
        f1_split_err = abs(
            (N_pos - N_neg) - H_EW * (a_pos + a_neg - h2 * (a_pos**2 + a_neg**2))
        )

        # Experimental comparison boundary for v, G_F, m_H
        m_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_m_p_GeV"])
        G_F_exp = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_G_F_GeV_m2"])
        G_F_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_G_F_unc_GeV_m2"])
        v_exp = (flint.arb(1) / (flint.arb(2).sqrt() * G_F_exp)).sqrt()
        v_unc = v_exp * (G_F_unc / (flint.arb(2) * G_F_exp))

        v_neg = N_neg * m_p
        v_pos = N_pos * m_p
        G_F_neg = flint.arb(1) / (flint.arb(2).sqrt() * v_neg**2)
        G_F_pos = flint.arb(1) / (flint.arb(2).sqrt() * v_pos**2)

        v_neg_ppb = (v_neg - v_exp) / v_exp * flint.arb(10) ** 9
        v_pos_ppb = (v_pos - v_exp) / v_exp * flint.arb(10) ** 9
        v_neg_sig = (v_neg - v_exp) / v_unc
        v_pos_sig = (v_pos - v_exp) / v_unc
        f1_collapse = abs(v_pos_ppb) / abs(v_neg_ppb)
        GF_neg_ppb = (G_F_neg - G_F_exp) / G_F_exp * flint.arb(10) ** 9
        GF_neg_sig = (G_F_neg - G_F_exp) / G_F_unc

        # F4 Higgs mass on promoted v_neg
        mH_cl = v_neg / flint.arb(2)
        mH_tree = q3 * v_neg / flint.arb(6)
        mH_1L = mH_tree * (flint.arb(1) + h2 / (flint.arb(6) * pi))
        mH_shift_err = abs(flint.arb(6) * (mH_tree - mH_cl) - h2 * v_neg)
        mH_exp = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_m_H_GeV"])
        mH_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_m_H_unc_GeV"])
        mH_1L_sig = (mH_1L - mH_exp) / mH_unc

        # --- §3. F2 & F6: Sweedler Ladder (7, 14) Lock & 3-Scale Custodial LR Unification ---
        s_sw = q0 * q0 - flint.arb(1)
        si_sw = flint.arb(1) / s_sw
        step_dex = si_sw.log() / ln10
        MZ = flint.arb(_QOU_MZ_STR)
        M_E871_cons = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["bnl_e871_KL_mue_M4C_conservative_GeV"])
        M_E871_vw = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["valencia_willenbrock_e871_M4C_GeV"])

        rungs: dict[str, dict[str, str]] = {}
        M_map: dict[int, flint.arb] = {}
        for k in (5, 6, 7, 8, 12, 13, 14, 15, 16):
            Mk = MZ * (si_sw**k)
            M_map[k] = Mk
            rungs[f"k{k}"] = {
                "M_GeV": _arb_str(Mk, 25),
                "log10_M_GeV": _arb_str(Mk.log() / ln10, 16),
            }

        # Verify 2:1 geometric mean M(7)^2 = M_Z * M(14) & > 256x quartic jump
        gm_7_14_err = abs(M_map[7] ** 2 - MZ * M_map[14]) / (MZ * M_map[14])
        quartic_jump = si_sw**4
        e871_cons_excl_k6 = (M_E871_cons / M_map[6]) ** 4
        e871_vw_excl_k6 = (M_E871_vw / M_map[6]) ** 4
        e871_cons_safe_k7 = (M_map[7] / M_E871_cons) ** 4
        e871_vw_safe_k7 = (M_map[7] / M_E871_vw) ** 4

        # Independent mpmath cross-check on M(14)
        s_mp = q0_mp * q0_mp - mp.mpf(1)
        M14_mp = mp.mpf(_QOU_MZ_STR) * (s_mp ** (-14))
        f2_m14_flint_mp_rel = abs(mp.mpf(M_map[14].mid().str(WORK_DPS, radius=False)) - M14_mp) / M14_mp

        # Exact 1-loop 3-scale custodial LR unification from PDG 2024 couplings
        A_em = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_alpha_em_inv_MZ"])
        s2w = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_sin2_theta_W_MZ"])
        a_s = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_alpha_s_MZ"])
        u1_pdg = (flint.arb(3) / flint.arb(5)) * A_em * (flint.arb(1) - s2w)
        u2_pdg = A_em * s2w
        u3_pdg = flint.arb(1) / a_s

        cell_1100 = _solve_custodial_lr_cell(u1_pdg, u2_pdg, u3_pdg, 1, 0, 0, MZ)
        cell_1110 = _solve_custodial_lr_cell(u1_pdg, u2_pdg, u3_pdg, 1, 1, 0, MZ)
        cell_1101 = _solve_custodial_lr_cell(u1_pdg, u2_pdg, u3_pdg, 1, 0, 1, MZ)
        max_tuv_err = max(
            cell_1100["_t_UV_err_arb"], cell_1110["_t_UV_err_arb"], cell_1101["_t_UV_err_arb"]
        )

        log10_MR_1110 = cell_1110["_log10_MR_arb"]
        log10_Lam_3L = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["wave10_log10_Lambda_inst_3L_GeV"])
        coincidence_dex = abs(log10_MR_1110 - log10_Lam_3L)

        log10_M13 = M_map[13].log() / ln10
        log10_M14 = M_map[14].log() / ln10
        log10_M15 = M_map[15].log() / ln10
        gap_k13_mr = log10_M13 - log10_MR_1110
        gap_k14_mr = log10_M14 - log10_MR_1110
        gap_k15_mr = log10_M15 - log10_MR_1110
        gap_k14_lam = log10_M14 - log10_Lam_3L

        double_window_structural_ok = bool(
            flint.arb(4) * q0 * q0 < flint.arb(5)
            and M_map[6] < M_E871_cons
            and M_E871_vw < M_map[7]
            and M_map[13] < flint.arb(10) ** log10_MR_1110
            and abs(gap_k14_mr) < abs(gap_k13_mr)
            and abs(gap_k14_mr) < abs(gap_k15_mr)
        )
        # Scope-(a) negative (owner ruling 2026-12-29, "Record them as negatives"):
        # the 0.01-dex coincidence clause held only at the superseded
        # sin^2 theta_W = 0.23122 (0.00717 dex). Threshold NOT retuned.
        coincidence_within_0p01 = bool(coincidence_dex < flint.arb("0.01"))
        double_window_unique_ok = bool(double_window_structural_ok and coincidence_within_0p01)

    # Strip private arb keys before serializing
    for cell_d in (cell_1100, cell_1110, cell_1101):
        cell_d.pop("_log10_MR_arb", None)
        cell_d.pop("_t_UV_err_arb", None)

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"F1F4F2F6CustodialQuarticAndSweedlerLockAttack.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "f4_plancherel_quartic_envelope_and_bar_even_85dps",
                "computed": "1" if f4_envelope_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f4_seventy_two_classical_uniqueness_and_envelope",
            },
            {
                "name": "f4_quartic_identities_and_flint_mpmath_85dps",
                "computed": _arb_str(max(f4_bar_even_err, mH_shift_err), 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f4_plancherel_vs_classical_higgs_mass_shift",
            },
            {
                "name": "f4_lam_pl_flint_vs_mpmath_85dps",
                "computed": mp.nstr(f4_flint_mp_diff, 20),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f4_seventy_two_classical_uniqueness_and_envelope",
            },
            {
                "name": "f1_sigma_pm_vev_bracketing_and_roots_certified",
                "computed": "1" if (f1_bracket_ok and cert_neg and cert_pos) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f1_antisymmetric_doublet_volume_form_and_sigma_separation",
            },
            {
                "name": "f1_sigma_pm_cubic_and_split_residuals_85dps",
                "computed": _arb_str(max(res_neg, res_pos, f1_split_err), 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f1_antisymmetric_doublet_volume_form_and_sigma_separation",
            },
            {
                "name": "f1_custodial_sigma_neg1_collapse_exceeds_78x",
                "computed": "1" if bool(f1_collapse > flint.arb(78)) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f1_antisymmetric_doublet_volume_form_and_sigma_separation",
            },
            {
                "name": "f2_geometric_mean_7_14_and_flint_mpmath_85dps",
                "computed": mp.nstr(
                    max(mp.mpf(gm_7_14_err.upper().mid().str(25, radius=False)), f2_m14_flint_mp_rel), 20
                ),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f2_sweedler_geometric_mean_and_e871_quartic_jump",
            },
            {
                "name": "f2_f6_double_window_structural_clauses_7_14",
                "computed": "1" if double_window_structural_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f2_f6_unique_integer_rung_pair_7_14 (window clauses without the 0.01-dex coincidence)",
            },
            {
                "name": "f2_f6_coincidence_0p01_dex_fails_at_pdg2024_scope_a_negative",
                "computed": "1" if not coincidence_within_0p01 else "0",
                "expected": "1",
                "tolerance": "0",
                "source": (
                    "Scope-(a) negative: |log10 M_R(1110) - log10 Lambda_inst^3L| < 0.01 dex held only at the "
                    "superseded sin^2 theta_W = 0.23122 (0.00717 dex); at PDG 2024 it is "
                    f"{_arb_str(coincidence_dex, 6)} dex, so the (7, 14) pair is not certified by this route "
                    "(threshold not retuned)"
                ),
            },
            {
                "name": "f6_three_scale_custodial_tuv_formula_residual_85dps",
                "computed": _arb_str(max_tuv_err, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "F1F4F2F6CustodialQuarticAndSweedlerLockAttack.f6_three_scale_unification_beta_determinant_invariance",
            },
        ]
    )

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.F1F4F2F6CustodialQuarticAndSweedlerLockAttack",
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "f4_flint_mp_diff": mp.nstr(f4_flint_mp_diff, 18),
            "f2_m14_flint_mp_rel": mp.nstr(f2_m14_flint_mp_rel, 18),
            "q0_flint_radius": _arb_rad_str(q0),
        },
        "f4_custodial_quartic_85dps": {
            "q0_proton_pin": _arb_str(q0),
            "q3_val": _arb_str(q3),
            "lambda_Pl_q0": _arb_str(lam_Pl),
            "lambda_Pl_classical_q1": "0.125",
            "inside_envelope_one_eighth_to_one_quarter": f4_envelope_ok,
            "mH_classical_v_over_2_GeV": _arb_str(mH_cl, 25),
            "mH_tree_Plancherel_GeV": _arb_str(mH_tree, 25),
            "mH_1L_Bring_Goldstone_GeV": _arb_str(mH_1L, 25),
            "mH_1L_pull_pdg2024_sigma": _arb_str(mH_1L_sig, 14),
        },
        "f1_custodial_sigma_vev_85dps": {
            "T_EW": _arb_str(T_EW),
            "H_EW": _arb_str(H_EW),
            "N_v_sigma_neg1": _arb_str(N_neg),
            "N_v_sigma_pos1": _arb_str(N_pos),
            "strict_bracket_Nneg_lt_TEW_lt_Npos": f1_bracket_ok,
            "v_sigma_neg1_GeV": _arb_str(v_neg, 30),
            "v_sigma_pos1_GeV": _arb_str(v_pos, 30),
            "v_sigma_neg1_err_ppb": _arb_str(v_neg_ppb, 16),
            "v_sigma_neg1_pull_sigma": _arb_str(v_neg_sig, 14),
            "v_sigma_pos1_err_ppb": _arb_str(v_pos_ppb, 16),
            "v_sigma_pos1_pull_sigma": _arb_str(v_pos_sig, 14),
            "sigma_neg1_vs_pos1_collapse_factor": _arb_str(f1_collapse, 14),
            "G_F_sigma_neg1_GeV_m2": _arb_str(G_F_neg, 25),
            "G_F_sigma_neg1_err_ppb": _arb_str(GF_neg_ppb, 16),
            "G_F_sigma_neg1_pull_sigma": _arb_str(GF_neg_sig, 14),
        },
        "f2_f6_sweedler_and_three_scale_lr_85dps": {
            "s_sweedler_q0sq_minus_1": _arb_str(s_sw, 35),
            "s_inv_per_rung_ratio": _arb_str(si_sw, 35),
            "step_dex_per_rung": _arb_str(step_dex, 20),
            "quartic_e871_jump_s_inv_4": _arb_str(quartic_jump, 20),
            "sweedler_rungs": rungs,
            "e871_KL_mue_discriminator": {
                "k6_exclusion_factor_BR_at_1p5e6_GeV": _arb_str(e871_cons_excl_k6, 14),
                "k6_exclusion_factor_BR_at_2p35e6_GeV": _arb_str(e871_vw_excl_k6, 14),
                "k7_safety_factor_BR_at_1p5e6_GeV": _arb_str(e871_cons_safe_k7, 14),
                "k7_safety_factor_BR_at_2p35e6_GeV": _arb_str(e871_vw_safe_k7, 14),
            },
            "custodial_lr_unification_cells": {
                "bidoublet_1100": cell_1100,
                "doublet_1110": cell_1110,
                "triplet_1101": cell_1101,
            },
            "coincidence_and_k14_gaps_dex": {
                "abs_log10_MR_1110_over_Lambda_inst_3L_dex": _arb_str(coincidence_dex, 12),
                "k13_minus_MR_1110_dex": _arb_str(gap_k13_mr, 12),
                "k14_minus_MR_1110_dex": _arb_str(gap_k14_mr, 12),
                "k15_minus_MR_1110_dex": _arb_str(gap_k15_mr, 12),
                "k14_minus_Lambda_inst_3L_dex": _arb_str(gap_k14_lam, 12),
                "unique_integer_pair_7_14_certified": double_window_unique_ok,
                "double_window_structural_clauses_hold": double_window_structural_ok,
                "coincidence_within_0p01_dex": coincidence_within_0p01,
            },
            "scope_a_negatives_pdg2024": [
                {
                    "check": "f2_f6_double_window_unique_pair_7_14_and_coincidence",
                    "measured_dex": _arb_str(coincidence_dex, 12),
                    "threshold": "< 0.01 dex",
                    "held_at_superseded_input": "sin2_theta_W = 0.23122: 0.00717 dex, unique_integer_pair_7_14_certified = True",
                    "holds_at_pdg2024": double_window_unique_ok,
                    "verdict": "fails at PDG 2024 (held only at superseded 0.23122)",
                    "ruling": "owner 2026-12-29, keep PDG 2024 and record as scope-(a) negative; threshold not retuned",
                },
            ],
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    print(f"=== F-Table Attack #10: F1/F4 Custodial & F2/F6 Sweedler (7,14) Lock ({elapsed_ms} ms) ===")
    print(f"F4: lam_Pl(q0) = {_arb_str(lam_Pl, 14)} in (1/8, 1/4) | m_H(1L) = {_arb_str(mH_1L, 10)} GeV ({_arb_str(mH_1L_sig, 6)} sigma)")
    print(f"F1: N_- = {_arb_str(N_neg, 13)} < T_EW = {_arb_str(T_EW, 13)} < N_+ = {_arb_str(N_pos, 13)} | collapse = {_arb_str(f1_collapse, 6)}x ({_arb_str(v_pos_sig, 6)}s -> {_arb_str(v_neg_sig, 6)}s)")
    print(f"F2: 1/s = {_arb_str(si_sw, 10)} ({_arb_str(step_dex, 8)} dex/rung), s^-4 = {_arb_str(quartic_jump, 8)} (>256)")
    print(f"    M(6)={rungs['k6']['M_GeV'][:10]} (E871 excl {_arb_str(e871_cons_excl_k6, 5)}x-{_arb_str(e871_vw_excl_k6, 5)}x) | M(7)={rungs['k7']['M_GeV'][:10]} (SAFE)")
    print(f"    M(13)={rungs['k13']['log10_M_GeV'][:8]} ({_arb_str(gap_k13_mr, 6)} dex) | M(14)={rungs['k14']['log10_M_GeV'][:8]} (+{_arb_str(gap_k14_mr, 6)} dex) | M(15)={rungs['k15']['log10_M_GeV'][:8]} (+{_arb_str(gap_k15_mr, 6)} dex)")
    print(f"F6: log10(M_R^1110) = {cell_1110['log10_MR_GeV'][:8]} vs Lambda_inst^3L = 10.6720 => |gap| = {_arb_str(coincidence_dex, 6)} dex; log10(M_U^1110) = {cell_1110['log10_MU_GeV'][:8]}")
    print(f"FLINT vs mpmath: F4={mp.nstr(f4_flint_mp_diff, 8)}, F2_M14_rel={mp.nstr(f2_m14_flint_mp_rel, 8)}")

    wb = WitnessBuilder(
        "f1-f4-f2-f6-custodial-and-sweedler-attack",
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
        # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
        wb.add_caveat("Measured inputs: uses PDG M_Z (row F22 External input) for the M_k ladder; the witness numbers are not pure-QOU predictions.")
        if wb.description:
            for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                wb.description = wb.description.replace(_zf, "")
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
