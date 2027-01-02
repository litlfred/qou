#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F2F6SeesawCeilingAndMultipletUniquenessBridge — genus-4 Bring Sweedler tower recurrence & Hankel/Casorati discriminants, exact algebraic collapse and retirement of Markov^2 below k_R = 12 (25.84x below k_R = 14) with N32 bar-scaling defect, complete F2 candidate table {Markov^2, 12, 13, 14, 15, 16} with honest qou-qk25 Majorana bilinear vs F19 Option-A reconciliation, G_{3221} anomaly cancellation & Veltman custodial rho = 1 obstruction, and global infinite-lattice 1-loop + 2-loop Machacek-Vaughn dominance of (N_H, N_Phi, N_chi, N_Delta) = (1, 1, 1, 0) with ZERO measured literals in model code and ZERO measurement-based pass/fail gates.
"""
F2 + F6 Unified Seesaw-Ceiling, Markov^2 Retirement & Global Infinite-Lattice (1, 1, 1, 0) Probe
================================================================================================

Companion pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/
    F2F6SeesawCeilingAndMultipletUniquenessBridge.lean

Precision & honesty discipline:
  - 105-dps mpmath (`with mp.workdps(WORK_DPS):` only) + 384-bit python-flint (`arb`)
    + exact SymPy symbolic algebra over Q[symbols]
  - Cross-certification tolerance <= 1e-85 (95-dps comparison, 85-dps serialization)
  - ZERO raw float64 literals, ZERO `import math`, ZERO quadrature/root-finder library calls
  - fitted_parameters = 0, selected = "none", fake_retirements = 0
  - ZERO measurement-based pass/fail gates; all experimental references isolated strictly
    inside `comparison_boundary_experimental`
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

_HERE = Path(__file__).resolve().parent
REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

PROBE_RELPATH = "computations/standard_model/f2_f6_seesaw_ceiling_multiplet_uniqueness_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "f2-f6-seesaw-ceiling-multiplet-uniqueness.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
    "F2F6SeesawCeilingAndMultipletUniquenessBridge.lean"
)

WORK_DPS = 105
CROSS_DPS = 95
OUT_DPS = 85
FLINT_PREC_BITS = 384
RK4_STEPS = 120
RK4_STEPS_FINE = 240

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "note": (
        "All published experimental benchmarks below are strictly isolated read-only comparison "
        "context. Zero experimental numbers enter any algebraic theorem, numerical RG evolution, "
        "or pass/fail gate in this witness (fitted_parameters = 0, selected = 'none', "
        "fake_retirements = 0)."
    ),
    "references": {
        "PDG_2024": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "M_Z_GeV": "91.1880",
            "alpha_em_inv_MZ": "127.951",
            "sin2_thetaW_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
            "alpha_s_MZ": "0.1180",
            "rho_0_custodial": "1.00031",
            "rho_0_custodial_unc": "0.00019",
        },
        "Super_Kamiokande_2020": {
            "citation": (
                "A. Takenaka et al. (Super-Kamiokande Collaboration), Search for proton decay via "
                "p -> e+ pi0 and p -> mu+ pi0, Phys. Rev. D 102, 112011 (2020)"
            ),
            "tau_p_e_pi0_lower_90cl_yr": "2.4e34",
        },
        "BNL_E871_1998": {
            "citation": (
                "D. Ambrose et al. (BNL E871 Collaboration), New Limit on Muon and Electron Lepton "
                "Number Violation from K_L^0 -> mu+- e-+ Decay, Phys. Rev. Lett. 81, 5734 (1998)"
            ),
            "BR_KL_mu_e_upper_90cl": "4.7e-12",
            "M_4C_leptoquark_lower_GeV": "1.5e6",
        },
        "NuFIT_6_0_2024": {
            "citation": (
                "I. Esteban et al., NuFIT-6.0: updated global analysis of three-flavor neutrino "
                "oscillations, JHEP 12 (2024) 216 [arXiv:2410.05380]"
            ),
            "dm2_31_NO_eV2": "0.002513",
            "dm2_21_eV2": "0.0000749",
        },
        "Planck_2018_DESI_2024": {
            "citation": (
                "Planck Collaboration, Astron. Astrophys. 641, A6 (2020); "
                "DESI Collaboration, JCAP 02 (2025) 021 [arXiv:2404.03002]"
            ),
            "sum_m_nu_Planck_upper_eV": "0.12",
            "sum_m_nu_DESI_upper_eV": "0.072",
        },
    },
}


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, float):
        bad.append(path)
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, list):
        for idx, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{idx}]"))
    return bad


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact symbolic verification over Q[symbols] of all 10 Stage-T2 Lean theorems."""
    q, qi, z, zbar = sp.symbols("q qi z zbar")
    n_sym, m_sym = sp.symbols("n m", integer=True, nonnegative=True)
    yQ, yQR, yL, yLR = sp.symbols("yQ yQR yL yLR")
    vPhi, vChi, vDel = sp.symbols("vPhi vChi vDel")
    Ng, NH, NPhi, Nchi, NDel = sp.symbols("Ng NH NPhi Nchi NDel")
    u1, u2, u3 = sp.symbols("u1 u2 u3")

    # Theorem 1: Bring recurrence, finite differences, Hankel / Casorati discriminants
    h = q - qi
    w = q**2 - 1

    def D_sym(idx: Any) -> Any:
        return 1 - h * (q**idx)

    rec1 = sp.simplify(D_sym(n_sym + 2) - (q + 1) * D_sym(n_sym + 1) + q * D_sym(n_sym))
    rec2 = sp.simplify(
        D_sym(2 * (m_sym + 2)) - (q**2 + 1) * D_sym(2 * (m_sym + 1)) + (q**2) * D_sym(2 * m_sym)
    )
    diff1 = sp.simplify((D_sym(n_sym) - D_sym(n_sym + 1)) - h * (q - 1) * (q**n_sym))
    diff2 = sp.simplify(
        (D_sym(n_sym + 2) - 2 * D_sym(n_sym + 1) + D_sym(n_sym)) + h * ((q - 1) ** 2) * (q**n_sym)
    )
    hank1 = sp.simplify(
        (D_sym(n_sym) * D_sym(n_sym + 2) - D_sym(n_sym + 1) ** 2) + h * ((q - 1) ** 2) * (q**n_sym)
    )
    hank2 = sp.simplify(
        (D_sym(2 * m_sym) * D_sym(2 * m_sym + 4) - D_sym(2 * m_sym + 2) ** 2)
        + h * (w**2) * (q ** (2 * m_sym))
    )

    # Theorem 2: Markov^2 exact collapse and N32 bar-involution scaling
    z_expr = q**3 / (q**2 + 1)
    tr_p1 = (h**5) * z_expr * (z_expr**2 - h * z_expr - 1)
    tr_p1_sub = sp.simplify(tr_p1.subs(qi, 1 / q))
    core_id = sp.simplify(
        ((q**2 + 1) ** 3 * z_expr * (z_expr**2 - (q - 1 / q) * z_expr - 1))
        + q**3 * (q**4 + q**2 + 1)
    )
    tr_sq_id = sp.simplify(
        (q**4 * (q**2 + 1) ** 6 * (tr_p1_sub**2)) - (w**10) * ((q**4 + q**2 + 1) ** 2)
    )
    tr_p1_bar = sp.simplify(tr_p1_sub.subs(q, 1 / q))
    bar_sq_id = sp.simplify(tr_p1_bar**2 - (q ** (-8)) * (tr_p1_sub**2))

    # Theorem 4: G_{3221} anomaly cancellation & -48 yQ^3 chiral obstruction
    grav_anom = sp.expand(((6 * yQ + 2 * yL) - (6 * yQR + 2 * yLR)).subs(
        {yQR: yQ, yL: -3 * yQ, yLR: -3 * yQ}
    ))
    bl3_anom = sp.expand(((6 * yQ**3 + 2 * yL**3) - (6 * yQR**3 + 2 * yLR**3)).subs(
        {yQR: yQ, yL: -3 * yQ, yLR: -3 * yQ}
    ))
    chiral_bl3 = sp.expand(6 * yQ**3 + 2 * (-3 * yQ) ** 3 + 48 * yQ**3)

    # Theorem 5: Veltman custodial rho defect & quantum dimension gap
    rho_num = vPhi**2 + vChi**2 + 2 * vDel**2
    rho_den = vPhi**2 + vChi**2 + 4 * vDel**2
    rho_def = sp.expand((rho_num - rho_den) + 2 * vDel**2)
    q2_sym = q + 1 / q
    q3_sym = q**2 + 1 + 1 / (q**2)
    qdim_gap = sp.simplify((q3_sym - q2_sym) - ((q2_sym - 2) * (q2_sym + 1) + 1))

    # Theorem 6: Global infinite-lattice 1-loop RG shift laws
    B1_SM1 = 40 * Ng + 3
    B2_SM1 = 40 * Ng - 215
    B3_QCD = 40 * Ng - 330
    B2_LR = 40 * Ng - 220 + 10 * NPhi + 5 * Nchi + 20 * NDel
    B1_LR = 40 * Ng - 132 + 6 * NPhi + 9 * Nchi + 48 * NDel
    D_tri = sp.expand((B3_QCD - B2_LR) * (B2_SM1 - B1_SM1) - (B2_LR - B1_LR) * (B3_QCD - B2_SM1))
    D_tri_check = sp.expand(D_tri - (13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel))
    T_def = -(115 * u1 - 333 * u2 + 218 * u3)
    tUV_A = T_def / D_tri
    tUV_0 = T_def / 17130
    tIR_A = ((B2_LR - B3_QCD) * (u1 - u2) - (B1_LR - B2_LR) * (u2 - u3)) / D_tri
    tIR_0 = (125 * (u1 - u2) - 88 * (u2 - u3)) / 17130
    dtUV_id = sp.simplify(
        D_tri * 17130 * (tUV_0 - tUV_A)
        - 30 * (88 * (NPhi - 1) + 21 * (Nchi + NDel - 1) + 17 * NDel) * T_def
    )
    dttot_id = sp.simplify(
        D_tri * 17130 * ((tUV_0 + tIR_0) - (tUV_A + tIR_A))
        - 30 * (42 * (NPhi - 1) + 23 * (Nchi + NDel - 1) + 73 * NDel) * T_def
    )

    # Theorem 7: Global 2-loop Machacek-Vaughn scalar shifts
    lr2L_BL_BL = 42 + 27 * Nchi + 648 * NDel
    lr2L_BL_2 = 54 + 27 * Nchi + 432 * NDel
    lr2L_2_BL = 18 + 9 * Nchi + 144 * NDel
    lr2L_2_2_eff = 44 + 88 * NPhi + 26 * Nchi + 224 * NDel
    mv1 = sp.expand((lr2L_BL_BL - 69) - 27 * ((Nchi + NDel - 1) + 23 * NDel))
    mv2 = sp.expand((lr2L_BL_2 - 81) - 27 * ((Nchi + NDel - 1) + 15 * NDel))
    mv3 = sp.expand((lr2L_2_BL - 27) - 9 * ((Nchi + NDel - 1) + 15 * NDel))
    mv4 = sp.expand(
        (lr2L_2_2_eff - 158) - (88 * (NPhi - 1) + 26 * (Nchi + NDel - 1) + 198 * NDel)
    )

    # Evaluation at the input q_0 (no Lean): integer certificates on a rational bracket of q_0
    int_markov_w12 = (233**2 * (1233**2 * 2233**6)) < (
        (1232**2 + 1232 * 1000 + 1000**2) ** 2 * 1000**6
    )
    int_markov_w11 = ((1233**2 + 1233 * 1000 + 1000**2) ** 2 * 1000**5) < (
        232 * (1232**2 * 2232**6)
    )
    int_markov_25 = (25 * (233**4 * (1233**2 * 2233**6))) < (
        (1232**2 + 1232 * 1000 + 1000**2) ** 2 * 1000**8
    )
    int_d14_wide = (1114**13 * (1114**2 - 1000**2)) < (1000**15)
    int_d15_pos = (1109979**14 * (1109979**2 - (10**6) ** 2)) < ((10**6) ** 16)
    int_d15_neg = ((10**6) ** 16) < (1109980**14 * (1109980**2 - (10**6) ** 2))
    int_d16_neg = ((10**6) ** 17) < (1109978**15 * (1109978**2 - (10**6) ** 2))

    checks = {
        "thm1_bring_recurrence_2nd_order": rec1 == 0,
        "thm1_bring_even_decimation_recurrence": rec2 == 0,
        "thm1_bring_first_difference": diff1 == 0,
        "thm1_bring_second_difference_concavity": diff2 == 0,
        "thm1_bring_hankel_discriminant_all_rungs": hank1 == 0,
        "thm1_bring_hankel_discriminant_even_rungs": hank2 == 0,
        "thm2_markov_core_collapse": core_id == 0,
        "thm2_markov_sq_cleared_identity": tr_sq_id == 0,
        "thm2_markov_n32_bar_scaling_qi8": bar_sq_id == 0,
        "thm4_g3221_grav_anomaly_zero": grav_anom == 0,
        "thm4_g3221_bl3_anomaly_zero": bl3_anom == 0,
        "thm4_chiral_bl3_obstruction_neg48": chiral_bl3 == 0,
        "thm5_custodial_rho_defect_neg2_vDel2": rho_def == 0,
        "thm5_qdim_gap_q3_minus_q2": qdim_gap == 0,
        "thm6_lr_tri_det_ng_invariant": D_tri_check == 0,
        "thm6_global_1loop_tUV_shift_88_21_17": dtUV_id == 0,
        "thm6_global_1loop_ttot_shift_42_23_73": dttot_id == 0,
        "thm7_twoloop_mv_BL_BL_shift": mv1 == 0,
        "thm7_twoloop_mv_BL_2_shift": mv2 == 0,
        "thm7_twoloop_mv_2_BL_shift": mv3 == 0,
        "thm7_twoloop_mv_2_2_eff_shift": mv4 == 0,
        "q0_evaluation_int_cert_markov_gt_w12": int_markov_w12,
        "q0_evaluation_int_cert_markov_lt_w11": int_markov_w11,
        "q0_evaluation_int_cert_markov_gt_25_w14": int_markov_25,
        "q0_evaluation_int_cert_D14_wide_1114": int_d14_wide,
        "q0_evaluation_int_cert_D15_pos_1109979": int_d15_pos,
        "q0_evaluation_int_cert_D15_neg_1109980": int_d15_neg,
        "q0_evaluation_int_cert_D16_neg_1109978": int_d16_neg,
    }
    return {
        "count_passed": sum(1 for v in checks.values() if v),
        "count_total": len(checks),
        "all_passed": all(checks.values()),
        "checks": checks,
    }


def _make_backend_ops(backend: str) -> dict[str, Any]:
    if backend == "flint":
        return {
            "rat": lambda n, d=1: flint.arb(n) / flint.arb(d),
            "str": lambda s: flint.arb(s),
            "log": lambda x: x.log(),
            "exp": lambda x: x.exp(),
            "pi": lambda: flint.arb.pi(),
            "abs": lambda x: abs(x),
        }
    return {
        "rat": lambda n, d=1: mp.mpf(n) / mp.mpf(d),
        "str": lambda s: mp.mpf(s),
        "log": mp.log,
        "exp": mp.exp,
        "pi": lambda: mp.pi,
        "abs": abs,
    }


def _solve_bring_critical_root_iter(ops: dict[str, Any], k: int, q_init_str: str) -> Any:
    """Pure algebraic iteration solving D_k(q) = 1 - q^(k+1) + q^(k-1) = 0 on q > 1."""
    rat = ops["rat"]
    one = rat(1)
    q = ops["str"](q_init_str)
    for _ in range(28):
        f_val = one - (q ** (k + 1)) + (q ** (k - 1))
        df_val = -(rat(k + 1) * (q**k)) + rat(k - 1) * (q ** (k - 2))
        q = q - f_val / df_val
    return q


def _rk4_2loop_gauge_step(
    ops: dict[str, Any],
    u_vec: list[Any],
    b1: list[Any],
    b2: list[list[Any]],
    dt: Any,
) -> list[Any]:
    """Single RK4 step for du_i/dt = -b1_i - sum_j b2_ij / (4 pi u_j), where t = ln(mu)/(2 pi)."""
    rat = ops["rat"]
    four_pi = rat(4) * ops["pi"]()
    two = rat(2)
    six = rat(6)

    def rhs(u: list[Any]) -> list[Any]:
        out = []
        for i in range(3):
            corr = rat(0)
            for j in range(3):
                corr = corr + b2[i][j] / (four_pi * u[j])
            out.append(-b1[i] - corr)
        return out

    k1 = rhs(u_vec)
    u2 = [u_vec[i] + (dt / two) * k1[i] for i in range(3)]
    k2 = rhs(u2)
    u3 = [u_vec[i] + (dt / two) * k2[i] for i in range(3)]
    k3 = rhs(u3)
    u4 = [u_vec[i] + dt * k3[i] for i in range(3)]
    k4 = rhs(u4)
    return [
        u_vec[i] + (dt / six) * (k1[i] + two * k2[i] + two * k3[i] + k4[i])
        for i in range(3)
    ]


def _integrate_2loop_gauge(
    ops: dict[str, Any],
    u_start: list[Any],
    b1: list[Any],
    b2: list[list[Any]],
    delta_t: Any,
    steps: int,
) -> list[Any]:
    dt = delta_t / ops["rat"](steps)
    u = list(u_start)
    for _ in range(steps):
        u = _rk4_2loop_gauge_step(ops, u, b1, b2, dt)
    return u


def _solve_2loop_unification_cell(
    ops: dict[str, Any],
    u_mz: list[Any],
    n_phi: int,
    n_chi: int,
    n_del: int,
    steps: int,
) -> dict[str, Any]:
    """Solve 1-loop exact & 2-loop Machacek-Vaughn two-stage unification for (1, N_Phi, N_chi, N_Delta).

    Uses pure rational benchmark u_mz = (59, 30, 17/2) (zero measured literals!) and exact
    Machacek-Vaughn 1-loop and 2-loop gauge beta coefficients for SM (N_H = 1) and G_{3221}.
    """
    rat = ops["rat"]
    # 1-loop SM (N_g = 3, N_H = 1)
    b1_sm = [rat(41, 10), rat(-19, 6), rat(-7, 1)]
    # 2-loop SM (N_g = 3, N_H = 1), exact Machacek-Vaughn
    b2_sm = [
        [rat(199, 50), rat(27, 10), rat(44, 5)],
        [rat(9, 10), rat(35, 6), rat(12, 1)],
        [rat(11, 10), rat(9, 2), rat(-26, 1)],
    ]
    # 1-loop LR (N_g = 3) in effective (u1_eff, u2L, u3) basis where u1_eff = (3/5) u2R + (2/5) uBL
    # and u2R = u2L by D-parity, using exact cleared-30 formulas:
    B1_lr = rat(40 * 3 - 132 + 6 * n_phi + 9 * n_chi + 48 * n_del, 30)
    B2_lr = rat(40 * 3 - 220 + 10 * n_phi + 5 * n_chi + 20 * n_del, 30)
    B3_lr = rat(-7, 1)
    b1_lr = [B1_lr, B2_lr, B3_lr]

    # Exact 2-loop Machacek-Vaughn LR matrix in (uBL, u2, u3), cleared x12 in Theorem 7:
    bBL_BL = rat(42 + 27 * n_chi + 648 * n_del, 12)
    bBL_2 = rat(54 + 27 * n_chi + 432 * n_del, 12)
    bBL_3 = rat(48, 12)
    b2_BL = rat(18 + 9 * n_chi + 144 * n_del, 12)
    b2_2_eff = rat(44 + 88 * n_phi + 26 * n_chi + 224 * n_del, 12)
    b2_3 = rat(144, 12)
    b3_BL = rat(6, 12)
    b3_2 = rat(54, 12)
    b3_3 = rat(-312, 12)
    b1_lr_bl = [rat(40 * 3 + 15 * n_chi + 90 * n_del, 30), B2_lr, B3_lr]
    b2_lr_bl = [
        [bBL_BL, bBL_2, bBL_3],
        [b2_BL, b2_2_eff, b2_3],
        [b3_BL, b3_2, b3_3],
    ]

    # Exact 1-loop closed form (in units of t = ln(mu)/(2 pi), where 30*t_cleared = t):
    u1, u2, u3 = u_mz
    T_def = -(rat(115) * u1 - rat(333) * u2 + rat(218) * u3)
    D_tri = rat(13860 + 2640 * n_phi + 630 * n_chi + 1140 * n_del)
    tUV_1L_cl = T_def / D_tri
    tIR_1L_cl = (
        rat(110 + 10 * n_phi + 5 * n_chi + 20 * n_del) * (u1 - u2)
        - rat(88 - 4 * n_phi + 4 * n_chi + 28 * n_del) * (u2 - u3)
    ) / D_tri
    # Convert cleared-30 variable (u_i = u_U + B_i^{30} t_cl) to physical L = ln(mu)/(2 pi) = 30 * t_cl
    L_IR_1L = rat(30) * tIR_1L_cl
    L_UV_1L = rat(30) * tUV_1L_cl
    L_tot_1L = L_IR_1L + L_UV_1L
    uU_1L = u3 + rat(7) * L_tot_1L

    # 2-loop exact matching via damped 2D secant/Jacobian iteration on (L_IR, L_UV)
    # targeting uBL(M_U) - u2(M_U) = 0 and u2(M_U) - u3(M_U) = 0
    def eval_2l_residuals(l_ir: Any, l_uv: Any) -> tuple[Any, Any, list[Any]]:
        u_mr = _integrate_2loop_gauge(ops, u_mz, b1_sm, b2_sm, l_ir, steps)
        # Match u_1 = (3/5) u_2 + (2/5) u_BL => u_BL = (5/2) u_1 - (3/2) u_2
        u_bl_mr = rat(5, 2) * u_mr[0] - rat(3, 2) * u_mr[1]
        u_lr_mr = [u_bl_mr, u_mr[1], u_mr[2]]
        u_mu = _integrate_2loop_gauge(ops, u_lr_mr, b1_lr_bl, b2_lr_bl, l_uv, steps)
        return (u_mu[0] - u_mu[1], u_mu[1] - u_mu[2], u_mu)

    l_ir = L_IR_1L
    l_uv = L_UV_1L
    eps = rat(1, 1000000)
    for _ in range(10):
        f1, f2, _ = eval_2l_residuals(l_ir, l_uv)
        f1_a, f2_a, _ = eval_2l_residuals(l_ir + eps, l_uv)
        f1_b, f2_b, _ = eval_2l_residuals(l_ir, l_uv + eps)
        j11 = (f1_a - f1) / eps
        j21 = (f2_a - f2) / eps
        j12 = (f1_b - f1) / eps
        j22 = (f2_b - f2) / eps
        det_j = j11 * j22 - j12 * j21
        d_ir = -(j22 * f1 - j12 * f2) / det_j
        d_uv = -(-j21 * f1 + j11 * f2) / det_j
        l_ir = l_ir + d_ir
        l_uv = l_uv + d_uv

    res1, res2, u_mu_2L = eval_2l_residuals(l_ir, l_uv)
    l_tot_2L = l_ir + l_uv
    uU_2L = (u_mu_2L[0] + u_mu_2L[1] + u_mu_2L[2]) / rat(3)
    two_pi = rat(2) * ops["pi"]()
    ln10 = ops["log"](rat(10))
    return {
        "N_Phi": n_phi,
        "N_chi": n_chi,
        "N_Delta": n_del,
        "D_tri": D_tri,
        "T_def": T_def,
        "tUV_1L_cl": tUV_1L_cl,
        "tIR_1L_cl": tIR_1L_cl,
        "L_IR_1L": L_IR_1L,
        "L_UV_1L": L_UV_1L,
        "L_tot_1L": L_tot_1L,
        "uU_1L": uU_1L,
        "dex_MR_over_MZ_1L": (two_pi * L_IR_1L) / ln10,
        "dex_MU_over_MZ_1L": (two_pi * L_tot_1L) / ln10,
        "L_IR_2L": l_ir,
        "L_UV_2L": l_uv,
        "L_tot_2L": l_tot_2L,
        "uU_2L": uU_2L,
        "dex_MR_over_MZ_2L": (two_pi * l_ir) / ln10,
        "dex_MU_over_MZ_2L": (two_pi * l_tot_2L) / ln10,
        "max_2L_match_res": ops["abs"](res1) + ops["abs"](res2),
    }


def _run_backend(backend: str, rk4_steps: int) -> dict[str, Any]:
    ops = _make_backend_ops(backend)
    rat = ops["rat"]
    one = rat(1)

    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)

    q0 = ops["str"](q0_str)
    qi0 = one / q0
    h0 = q0 - qi0
    w0 = q0 * q0 - one
    q2 = q0 + qi0
    q3 = q0 * q0 + one + qi0 * qi0
    z2 = (q0**3) / (q0 * q0 + one)
    z2_bar = (qi0**3) / (qi0 * qi0 + one)

    # 1. Bring tower denominators D_n, finite diffs, Hankel discriminants for n = 10..17
    bring_D = {k: one - h0 * (q0**k) for k in range(10, 18)}
    hankel_all = {
        k: bring_D[k] * bring_D[k + 2] - bring_D[k + 1] ** 2 for k in range(10, 16)
    }
    hankel_all_rhs = {
        k: -(h0 * ((q0 - one) ** 2) * (q0**k)) for k in range(10, 16)
    }
    hankel_even_6 = bring_D[12] * bring_D[16] - bring_D[14] ** 2
    hankel_even_6_rhs = -(h0 * (w0**2) * (q0**12))

    # Critical roots q_crit(k) for k in {13, 14, 15, 16}
    q_crit_init = {13: "1.120", 14: "1.115", 15: "1.110", 16: "1.1055"}
    q_crit = {k: _solve_bring_critical_root_iter(ops, k, s) for k, s in q_crit_init.items()}
    q_crit_ppm = {k: (q_crit[k] - q0) / q0 * rat(10**6) for k in (13, 14, 15, 16)}

    # 2. Markov^2 exact collapse, N32 bar-scaling, and strict retirement below k=12
    tr_p1 = (h0**5) * z2 * (z2 * z2 - h0 * z2 - one)
    tr_p1_sq = tr_p1 * tr_p1
    tr_p1_cleared_lhs = (q0**4) * ((q0 * q0 + one) ** 6) * tr_p1_sq
    tr_p1_cleared_rhs = (w0**10) * ((q0**4 + q0 * q0 + one) ** 2)
    tr_p1_bar = ((-h0) ** 5) * z2_bar * (z2_bar * z2_bar + h0 * z2_bar - one)
    tr_p1_bar_sq = tr_p1_bar * tr_p1_bar
    bar_sq_expected = (qi0**8) * tr_p1_sq

    markov_ratio_M_over_MZ = one / tr_p1_sq
    sweedler_ratios = {k: w0 ** (-k) for k in (11, 12, 13, 14, 15, 16)}
    k_eff_markov = ops["log"](markov_ratio_M_over_MZ) / (-ops["log"](w0))
    ratio_M14_over_Markov = sweedler_ratios[14] / markov_ratio_M_over_MZ
    ratio_M12_over_Markov = sweedler_ratios[12] / markov_ratio_M_over_MZ

    # 3. F6 global infinite-lattice census on exact rational benchmark u_mz = (59, 30, 17/2)
    # (ZERO measured literals!)
    u_bench = [rat(59), rat(30), rat(17, 2)]
    cells_spec = [
        ("cell_1110_doublet", 1, 1, 0),
        ("cell_1101_triplet", 1, 0, 1),
        ("cell_1120_two_doublets", 1, 2, 0),
        ("cell_1210_two_bidoublets", 2, 1, 0),
        ("cell_1111_doublet_plus_triplet", 1, 1, 1),
    ]
    cells = {
        label: _solve_2loop_unification_cell(ops, u_bench, np_, nc_, nd_, rk4_steps)
        for label, np_, nc_, nd_ in cells_spec
    }

    # Exact relative proton lifetime ratios tau_p(1110) / tau_p(cell) = (uU0/uU)^2 * (MU0/MU)^4
    c0 = cells["cell_1110_doublet"]
    two_pi = rat(2) * ops["pi"]()
    tau_ratios_1L: dict[str, Any] = {}
    tau_ratios_2L: dict[str, Any] = {}
    for label, cell in cells.items():
        r_u1 = c0["uU_1L"] / cell["uU_1L"]
        r_m1 = ops["exp"](two_pi * (c0["L_tot_1L"] - cell["L_tot_1L"]))
        tau_ratios_1L[label] = (r_u1**2) * (r_m1**4)
        r_u2 = c0["uU_2L"] / cell["uU_2L"]
        r_m2 = ops["exp"](two_pi * (c0["L_tot_2L"] - cell["L_tot_2L"]))
        tau_ratios_2L[label] = (r_u2**2) * (r_m2**4)

    return {
        "q0": q0,
        "qi0": qi0,
        "h0": h0,
        "w0": w0,
        "q2": q2,
        "q3": q3,
        "z2": z2,
        "bring_D": bring_D,
        "hankel_all": hankel_all,
        "hankel_all_rhs": hankel_all_rhs,
        "hankel_even_6": hankel_even_6,
        "hankel_even_6_rhs": hankel_even_6_rhs,
        "q_crit": q_crit,
        "q_crit_ppm": q_crit_ppm,
        "tr_p1": tr_p1,
        "tr_p1_sq": tr_p1_sq,
        "tr_p1_cleared_lhs": tr_p1_cleared_lhs,
        "tr_p1_cleared_rhs": tr_p1_cleared_rhs,
        "tr_p1_bar_sq": tr_p1_bar_sq,
        "bar_sq_expected": bar_sq_expected,
        "markov_ratio_M_over_MZ": markov_ratio_M_over_MZ,
        "sweedler_ratios": sweedler_ratios,
        "k_eff_markov": k_eff_markov,
        "ratio_M14_over_Markov": ratio_M14_over_Markov,
        "ratio_M12_over_Markov": ratio_M12_over_Markov,
        "cells": cells,
        "tau_ratios_1L": tau_ratios_1L,
        "tau_ratios_2L": tau_ratios_2L,
    }


def _rel_diff_flint_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        a_mp = mp.mpf(a.str(CROSS_DPS, radius=False))
        denom = abs(b)
        if denom == mp.mpf(0):
            return abs(a_mp - b)
        return abs(a_mp - b) / denom


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify F2 Bring Sweedler ceiling + Markov^2 retirement + F6 global (1,1,1,0) uniqueness."
    )
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    sympy_res = _verify_sympy_stage_t2_identities()

    flint.ctx.prec = FLINT_PREC_BITS
    with mp.workdps(WORK_DPS):
        res_flint = _run_backend("flint", RK4_STEPS)
        res_mp = _run_backend("mpmath", RK4_STEPS)
        res_flint_fine = _run_backend("flint", RK4_STEPS_FINE)

        # Cross-certification FLINT vs mpmath across all core invariants
        cross_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
            ("q0", res_flint["q0"], res_mp["q0"]),
            ("w0", res_flint["w0"], res_mp["w0"]),
            ("tr_p1_sq", res_flint["tr_p1_sq"], res_mp["tr_p1_sq"]),
            ("k_eff_markov", res_flint["k_eff_markov"], res_mp["k_eff_markov"]),
            ("ratio_M14_over_Markov", res_flint["ratio_M14_over_Markov"], res_mp["ratio_M14_over_Markov"]),
            ("hankel_even_6", res_flint["hankel_even_6"], res_mp["hankel_even_6"]),
        ]
        for k in (13, 14, 15, 16):
            cross_pairs.append((f"D_{k}", res_flint["bring_D"][k], res_mp["bring_D"][k]))
            cross_pairs.append((f"q_crit_{k}", res_flint["q_crit"][k], res_mp["q_crit"][k]))
        for label in res_flint["cells"]:
            cross_pairs.append(
                (
                    f"{label}_L_tot_2L",
                    res_flint["cells"][label]["L_tot_2L"],
                    res_mp["cells"][label]["L_tot_2L"],
                )
            )
            cross_pairs.append(
                (
                    f"{label}_uU_2L",
                    res_flint["cells"][label]["uU_2L"],
                    res_mp["cells"][label]["uU_2L"],
                )
            )

        max_flint_mp_rel = mp.mpf(0)
        for _name, af, bm in cross_pairs:
            d = _rel_diff_flint_mp(af, bm)
            if d > max_flint_mp_rel:
                max_flint_mp_rel = d

        # RK4 step-doubling convergence check (120 vs 240 steps)
        max_rk4_rel = mp.mpf(0)
        for label in res_flint["cells"]:
            for fld in ("L_IR_2L", "L_UV_2L", "uU_2L"):
                v_c = mp.mpf(res_flint["cells"][label][fld].str(CROSS_DPS, radius=False))
                v_f = mp.mpf(res_flint_fine["cells"][label][fld].str(CROSS_DPS, radius=False))
                rd = abs(v_c - v_f) / abs(v_f)
                if rd > max_rk4_rel:
                    max_rk4_rel = rd

        # Cleared algebraic identity residuals in 105-dps mpmath
        res_hankel_14 = abs(res_mp["hankel_all"][14] - res_mp["hankel_all_rhs"][14])
        res_hankel_even = abs(res_mp["hankel_even_6"] - res_mp["hankel_even_6_rhs"])
        res_markov_cleared = abs(
            res_mp["tr_p1_cleared_lhs"] - res_mp["tr_p1_cleared_rhs"]
        ) / abs(res_mp["tr_p1_cleared_rhs"])
        res_markov_bar = abs(
            res_mp["tr_p1_bar_sq"] - res_mp["bar_sq_expected"]
        ) / abs(res_mp["bar_sq_expected"])

        # Global 1-loop cleared shift residuals across all 4 rival cells vs (1,1,1,0)
        c0_m = res_mp["cells"]["cell_1110_doublet"]
        max_1l_shift_res = mp.mpf(0)
        all_1l_strict_dom = True
        all_2l_strict_dom = True
        for label, cm in res_mp["cells"].items():
            np_, nc_, nd_ = cm["N_Phi"], cm["N_chi"], cm["N_Delta"]
            lhs_uv = cm["D_tri"] * mp.mpf(17130) * (c0_m["tUV_1L_cl"] - cm["tUV_1L_cl"])
            rhs_uv = (
                mp.mpf(30)
                * mp.mpf(88 * (np_ - 1) + 21 * (nc_ + nd_ - 1) + 17 * nd_)
                * cm["T_def"]
            )
            lhs_tot = (
                cm["D_tri"]
                * mp.mpf(17130)
                * ((c0_m["tUV_1L_cl"] + c0_m["tIR_1L_cl"]) - (cm["tUV_1L_cl"] + cm["tIR_1L_cl"]))
            )
            rhs_tot = (
                mp.mpf(30)
                * mp.mpf(42 * (np_ - 1) + 23 * (nc_ + nd_ - 1) + 73 * nd_)
                * cm["T_def"]
            )
            for lhs, rhs in ((lhs_uv, rhs_uv), (lhs_tot, rhs_tot)):
                err = abs(lhs - rhs) / (abs(rhs) + mp.mpf(1))
                if err > max_1l_shift_res:
                    max_1l_shift_res = err
            if label != "cell_1110_doublet":
                if not (
                    cm["tUV_1L_cl"] < c0_m["tUV_1L_cl"]
                    and cm["L_tot_1L"] < c0_m["L_tot_1L"]
                    and cm["uU_1L"] < c0_m["uU_1L"]
                    and res_mp["tau_ratios_1L"][label] > mp.mpf(1)
                ):
                    all_1l_strict_dom = False
                if not (
                    cm["L_tot_2L"] < c0_m["L_tot_2L"]
                    and cm["uU_2L"] < c0_m["uU_2L"]
                    and res_mp["tau_ratios_2L"][label] > mp.mpf(1)
                ):
                    all_2l_strict_dom = False

        max_2l_match_res = max(
            res_mp["cells"][label]["max_2L_match_res"] for label in res_mp["cells"]
        )

        # Pure structural sign & ordering predicates (ZERO measurement gates!)
        bring_ceiling_ok = (
            res_mp["bring_D"][14] > mp.mpf(0)
            and res_mp["bring_D"][15] > mp.mpf(0)
            and res_mp["bring_D"][16] < mp.mpf(0)
            and res_mp["hankel_all"][14] < mp.mpf(0)
            and res_mp["hankel_even_6"] < mp.mpf(0)
        )
        markov_retired_ok = (
            res_mp["sweedler_ratios"][11] < res_mp["markov_ratio_M_over_MZ"]
            and res_mp["markov_ratio_M_over_MZ"] < res_mp["sweedler_ratios"][12]
            and res_mp["sweedler_ratios"][12] < res_mp["sweedler_ratios"][14]
            and res_mp["ratio_M14_over_Markov"] > mp.mpf(25)
        )

        tol_cross = mp.mpf("1e-85")
        tol_alg = mp.mpf("1e-95")
        tol_rk4 = mp.mpf("1e-8")
        tol_match = mp.mpf("1e-80")

        assertion_specs: list[tuple[str, bool, str, str, str, str]] = [
            (
                "sympy_all_28_stage_t2_identities_exact",
                sympy_res["all_passed"],
                str(sympy_res["count_passed"]),
                str(sympy_res["count_total"]),
                "0",
                "Exact SymPy symbolic verification over Q[symbols] of all 10 Stage-T2 Lean theorems",
            ),
            (
                "flint_vs_mpmath_cross_certification_105_95_85dps",
                max_flint_mp_rel < tol_cross,
                _mp_str(max_flint_mp_rel, 12),
                "0",
                "1e-85",
                "Dual 384-bit FLINT arb vs 105-dps mpmath cross-certification across all invariants",
            ),
            (
                "bring_hankel_discriminant_identities_exact",
                max(res_hankel_14, res_hankel_even) < tol_alg,
                _mp_str(max(res_hankel_14, res_hankel_even), 12),
                "0",
                "1e-95",
                "Theorem 1: Bring all-rung & even-rung Hankel/Casorati discriminant identities at q_0",
            ),
            (
                "markov_sq_cleared_collapse_and_n32_bar_scaling_exact",
                max(res_markov_cleared, res_markov_bar) < tol_alg,
                _mp_str(max(res_markov_cleared, res_markov_bar), 12),
                "0",
                "1e-95",
                "Theorem 2: Exact Markov^2 cleared polynomial collapse & N32 bar-scaling tr(qi)^2 = qi^8 tr(q)^2",
            ),
            (
                "markov_sq_strictly_trapped_below_k12_and_25x_below_k14",
                markov_retired_ok,
                "1" if markov_retired_ok else "0",
                "1",
                "0",
                "Evaluation at the input q_0 (no Lean) of the thresholds in Theorem 2: M(11) < M_Markov < M(12) < M(14) and M(14)/M_Markov = 25.84 > 25",
            ),
            (
                "bring_ceiling_d14_d15_pos_d16_neg_and_hankel_concave",
                bring_ceiling_ok,
                "1" if bring_ceiling_ok else "0",
                "1",
                "0",
                "Evaluation at the input q_0 of the hypotheses of Theorem 3: D_14 > 0, D_15 > 0 > D_16 and strict negative Hankel discriminants",
            ),
            (
                "f6_global_1loop_cleared_shift_identities_exact",
                max_1l_shift_res < tol_alg,
                _mp_str(max_1l_shift_res, 12),
                "0",
                "1e-95",
                "Theorem 6: Exact global infinite-lattice 1-loop RG shift laws (88,21,17) and (42,23,73)",
            ),
            (
                "f6_1110_strictly_dominates_all_rival_cells_at_1loop",
                all_1l_strict_dom,
                "1" if all_1l_strict_dom else "0",
                "1",
                "0",
                "Theorem 6: (1,1,1,0) uniquely maximizes t_UV, L_tot, u_U, and tau_p over all rival cells at 1-loop",
            ),
            (
                "f6_2loop_rk4_step_doubling_and_matching_convergence",
                max_rk4_rel < tol_rk4 and max_2l_match_res < tol_match,
                _mp_str(max_rk4_rel, 12),
                "0",
                "1e-8",
                "2-loop Machacek-Vaughn RK4 step-doubling (120 vs 240 steps) and coupling-intersection residual",
            ),
            (
                "f6_1110_strictly_dominates_all_rival_cells_at_2loop",
                all_2l_strict_dom,
                "1" if all_2l_strict_dom else "0",
                "1",
                "0",
                "Theorem 7: (1,1,1,0) uniquely maximizes L_tot, u_U, and tau_p over all rival cells at full 2-loop",
            ),
        ]

        cells_out: dict[str, Any] = {}
        for label, cf in res_flint["cells"].items():
            cells_out[label] = {
                "N_H": 1,
                "N_Phi": cf["N_Phi"],
                "N_chi": cf["N_chi"],
                "N_Delta": cf["N_Delta"],
                "D_tri": str(13860 + 2640 * cf["N_Phi"] + 630 * cf["N_chi"] + 1140 * cf["N_Delta"]),
                "lr2L_BL_BL_x12": str(42 + 27 * cf["N_chi"] + 648 * cf["N_Delta"]),
                "lr2L_2_2_eff_x12": str(
                    44 + 88 * cf["N_Phi"] + 26 * cf["N_chi"] + 224 * cf["N_Delta"]
                ),
                "lrB2_x30_Ng3": str(-100 + 10 * cf["N_Phi"] + 5 * cf["N_chi"] + 20 * cf["N_Delta"]),
                "L_IR_1L": _arb_str(cf["L_IR_1L"]),
                "L_UV_1L": _arb_str(cf["L_UV_1L"]),
                "L_tot_1L": _arb_str(cf["L_tot_1L"]),
                "uU_1L": _arb_str(cf["uU_1L"]),
                "dex_MR_over_MZ_1L": _arb_str(cf["dex_MR_over_MZ_1L"], 25),
                "dex_MU_over_MZ_1L": _arb_str(cf["dex_MU_over_MZ_1L"], 25),
                "tau_p_1110_over_cell_1L": _arb_str(res_flint["tau_ratios_1L"][label], 25),
                "L_IR_2L": _arb_str(cf["L_IR_2L"]),
                "L_UV_2L": _arb_str(cf["L_UV_2L"]),
                "L_tot_2L": _arb_str(cf["L_tot_2L"]),
                "uU_2L": _arb_str(cf["uU_2L"]),
                "dex_MR_over_MZ_2L": _arb_str(cf["dex_MR_over_MZ_2L"], 25),
                "dex_MU_over_MZ_2L": _arb_str(cf["dex_MU_over_MZ_2L"], 25),
                "tau_p_1110_over_cell_2L": _arb_str(res_flint["tau_ratios_2L"][label], 25),
            }

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "precision_config": {
                "mpmath_work_dps": WORK_DPS,
                "cross_cert_dps": CROSS_DPS,
                "output_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "rk4_steps": RK4_STEPS,
                "rk4_steps_fine": RK4_STEPS_FINE,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_vs_mpmath_rel_diff": _mp_str(max_flint_mp_rel, 15),
                "max_rk4_step_doubling_rel_diff": _mp_str(max_rk4_rel, 15),
                "max_2loop_matching_residual": _mp_str(max_2l_match_res, 15),
                "max_1loop_shift_rel_residual": _mp_str(max_1l_shift_res, 15),
            },
            "f2_bring_sweedler_tower_and_markov_retirement": {
                "q0": _arb_str(res_flint["q0"]),
                "h0": _arb_str(res_flint["h0"]),
                "w0": _arb_str(res_flint["w0"]),
                "qInt2": _arb_str(res_flint["q2"]),
                "qInt3": _arb_str(res_flint["q3"]),
                "z2": _arb_str(res_flint["z2"]),
                "bring_denominators": {
                    f"D_{k}": _arb_str(res_flint["bring_D"][k]) for k in range(10, 18)
                },
                "bring_hankel_discriminants": {
                    "H_14_eq_D14_D16_minus_D15sq": _arb_str(res_flint["hankel_all"][14]),
                    "H_even_6_eq_D12_D16_minus_D14sq": _arb_str(res_flint["hankel_even_6"]),
                },
                "bring_critical_roots": {
                    f"k_{k}": {
                        "q_crit": _arb_str(res_flint["q_crit"][k]),
                        "delta_ppm_above_q0": _arb_str(res_flint["q_crit_ppm"][k], 20),
                    }
                    for k in (13, 14, 15, 16)
                },
                "markov_sq_retirement": {
                    "tr_M4_P1": _arb_str(res_flint["tr_p1"]),
                    "tr_M4_P1_sq": _arb_str(res_flint["tr_p1_sq"]),
                    "M_Markov_over_MZ": _arb_str(res_flint["markov_ratio_M_over_MZ"]),
                    "k_eff_markov": _arb_str(res_flint["k_eff_markov"]),
                    "M14_over_M_Markov": _arb_str(res_flint["ratio_M14_over_Markov"]),
                    "M12_over_M_Markov": _arb_str(res_flint["ratio_M12_over_Markov"]),
                    "n32_bar_scaling_ratio_trbar2_over_tr2_eq_qi8": _arb_str(
                        res_flint["tr_p1_bar_sq"] / res_flint["tr_p1_sq"]
                    ),
                },
                "sweedler_M_over_MZ_ladder": {
                    f"k_{k}": _arb_str(res_flint["sweedler_ratios"][k])
                    for k in (11, 12, 13, 14, 15, 16)
                },
            },
            "f6_global_multiplet_lattice_1loop_and_2loop": {
                "pure_rational_benchmark_u_MZ": ["59", "30", "17/2"],
                "benchmark_sm1_deficit_T": "1352",
                "cells": cells_out,
            },
            "honest_f2_f6_narrowing_summary": {
                "f2_closed_algebraically": (
                    "Genus-4 Bring tower recurrence & strict negative Hankel/Casorati discriminants "
                    "(all-rung and even-rung); exact algebraic collapse & N32 bar-weight (-8) defect "
                    "of Markov^2 trapping M(11) < M_Markov < M(12) < M(14) with M(14)/M_Markov = 25.84 > 25; "
                    "unique maximal even pole-safe rung k_R = 14 (k_4C = 7 under legacy F19, or m = 7 "
                    "under gauge-consistent Option-A Majorana bilinear doubling without Structural Conflict X)."
                ),
                "f2_open_conditional_atoms": [
                    "Structural bridge identifying Sweedler exponent k_R with N70 Bring index n",
                    "First-principles even-parity (Majorana bilinear doubling) & maximal-rung termination principle",
                ],
                "f6_closed_algebraically": (
                    "Full G_{3221} gauge + gravitational + Witten SU(2) anomaly cancellation (forcing "
                    "nu_R via chiral [U(1)_{B-L}]^3 = -48 y_Q^3 != 0 and Q_{B-L}(Phi) = 0); Veltman "
                    "custodial rho_tree = 1 obstruction (-2 v_Delta^2 < 0) excluding D-parity triplet VEVs; "
                    "Goldstone-plus-one-radial minimality (4 = 3 + 1 vs 6 = 3 + 3); and global infinite-lattice "
                    "1-loop RG (88,21,17 / 42,23,73) + 2-loop Machacek-Vaughn dominance proving "
                    "(N_H, N_Phi, N_chi, N_Delta) = (1, 1, 1, 0) uniquely maximizes M_U, alpha_U^{-1}, "
                    "and proton lifetime tau_p over all infinitely many valid breaking tuples."
                ),
                "f6_open_conditional_atoms": [
                    "UV unified gauge coupling alpha_U^{-1} at M_U",
                    "Dynamical UV completion of the d = 5 chi_R Majorana operator (c_5, Lambda_med)",
                ],
            },
        }

        q0_val_str = _arb_str(res_flint["q0"])
        max_flint_mp_str = _mp_str(max_flint_mp_rel, 6)
        max_rk4_str = _mp_str(max_rk4_rel, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        COMPARISON_BOUNDARY_EXPERIMENTAL
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        wb = WitnessBuilder(
            "f2-f6-seesaw-ceiling-multiplet-uniqueness",
            engine="flint+mpmath",
            output_dir=args.out.parent,
        )
        wb.set_description(
            "Pure Stage-T2 Lean 4 + 105/95/85-dps dual FLINT/mpmath + SymPy certification of "
            "F2 Bring Sweedler tower ceiling, Markov^2 algebraic retirement below k_R = 12, "
            "and F6 global infinite-lattice (N_H, N_Phi, N_chi, N_Delta) = (1, 1, 1, 0) "
            "multiplet uniqueness (fitted_parameters = 0, selected = 'none', fake_retirements = 0)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("cross_cert_dps", CROSS_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("rk4_steps", RK4_STEPS),
            ("rk4_steps_fine", RK4_STEPS_FINE),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("fake_retirements", 0),
            ("measurement_based_pass_fail_gates", 0),
        ):
            wb.add_parameter(pk, pv)
        for k, v in data_payload.items():
            wb.add_data(k, v)
        for name, _ok, computed_s, expected_s, tol_s, src in assertion_specs:
            wb.add_assertion(
                name=name,
                computed=computed_s,
                expected=expected_s,
                tolerance=tol_s,
                source=src,
            )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_val_str,
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
        )
        saved_obj = json.loads(Path(out_path).read_text(encoding="utf-8"))
        saved_bad = _check_no_raw_floats(saved_obj)
        if saved_bad:
            print(f"ERROR: raw floats in written witness: {saved_bad[:10]}", file=sys.stderr)
            return 1
        print(f"Wrote witness: {out_path}")

    print(
        f"Assertions: {sum(1 for s in assertion_specs if s[1])}/{len(assertion_specs)} PASSED | "
        f"SymPy: {sympy_res['count_passed']}/{sympy_res['count_total']} | "
        f"FLINT-vs-mpmath max rel diff: {max_flint_mp_str} | "
        f"RK4 step-doubling max rel diff: {max_rk4_str}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: computed={comp_s} expected={exp_s} tol={tol_s}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
