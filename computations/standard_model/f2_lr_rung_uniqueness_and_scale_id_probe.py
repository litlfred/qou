#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F2LRRungUniquenessAndScaleIdBridge (Part A: exhaustive k_R in 1..20 classification of two-stage (1,1,1,0) Left-Right unification at 1-loop and 2-loop Machacek-Vaughn against N70 Bring disk D_k > 0 <=> k <= 15, F19 even parity k_R = 2 k_4C, Davidson-Ibarra floor excluding k_R <= 12, Super-Kamiokande excluding k_R >= 15 by >5.5x, Landau-pole cutoff k_R <= 8, desert-overflow cutoff k_R >= 18, and unique 1-loop/2-loop alpha_s(M_Z) straddling at k_R = 14; Part B: exact Diophantine law 109 L_IR + 44 L_UV = (65 k_R + 44 k_U) dL_S proving 1878 dL_S < 109 t_F < 1922 dL_S and no integer k_U satisfies 109 L_IR + 44 L_UV = 109 t_F at k_R = 14).
"""115/85-dps dual python-flint + mpmath + SymPy probe for F2 Left-Right /
Pati-Salam Rung Uniqueness (k_R = 14, k_4C = 7) and Exact Origin / Diophantine
Obstruction of the `109 L_IR + 44 L_UV = 109 t_F` Scale-Identification Law.

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field],
0 R/C/Q, 0 Matrix, 0 Classical, 0 by_contra):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F2LRRungUniquenessAndScaleIdBridge.lean

Strict precision, anti-fit, and Owner Ruling #23 provenance invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time or global mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero 4+ sig-digit float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `fake_retirements = 0`).
  - Authoritative PDG 2024, CODATA 2022, Super-Kamiokande 2020, Davidson-Ibarra
    2002, and BNL E871 benchmarks live strictly in `comparison_boundary_experimental`
    (`role = "experimental_comparison_target_only"`).
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85

# Strictly isolated experimental comparison boundary (NEVER enters any QOU derivation)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 (comparison against external experimental datasets requires explicit "
        "citation and provenance; zero experimental values enter QOU predictions)"
    ),
    "benchmarks": {
        "inv_alpha_EM_MZ_MSbar": {
            "value": "127.951",
            "uncertainty": "0.009",
            "unit": "dimensionless",
            "citation": "PDG 2024 (Electroweak Model Review, MS-bar at M_Z)",
        },
        "sin2_theta_W_MZ_MSbar": {
            "value": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
            "uncertainty": "0.00004",
            "unit": "dimensionless",
            "citation": "PDG 2024 (Electroweak Model Review, MS-bar at M_Z)",
        },
        "alpha_s_MZ": {
            "value": "0.1180",
            "uncertainty": "0.0009",
            "unit": "dimensionless",
            "citation": "PDG 2024 (QCD world average at M_Z)",
        },
        "M_Z_GeV": {
            "value": _NI.str("M_Z_GEV_PDG2024"),
            "uncertainty": "0.0021",
            "unit": "GeV",
            "citation": "PDG 2024 / LEP Z-boson mass",
        },
        "m_p_GeV": {
            "value": "0.93827208943",
            "uncertainty": "0.00000000029",
            "unit": "GeV",
            "citation": "CODATA 2022 / PDG 2024",
        },
        "m_pi0_GeV": {
            "value": "0.1349768",
            "uncertainty": "0.0000005",
            "unit": "GeV",
            "citation": "PDG 2024",
        },
        "hbar_GeV_s": {
            "value": "6.582119569e-25",
            "uncertainty": "0",
            "unit": "GeV*s",
            "citation": "CODATA 2022 (exact SI definition)",
        },
        "julian_year_s": {
            "value": "31557600",
            "uncertainty": "0",
            "unit": "s",
            "citation": "IAU Julian year exact definition",
        },
        "M_Pl_GeV_ref": {
            "value": "1.220890e19",
            "uncertainty": "0.000014e19",
            "unit": "GeV",
            "citation": "CODATA 2022 / PDG 2024 (Planck mass)",
        },
        "tau_p_e_pi0_SuperK_2020_yr": {
            "value": "2.4e34",
            "confidence_level": "90% CL lower bound",
            "unit": "yr",
            "citation": "Super-Kamiokande 2020, Phys. Rev. D 102, 112011",
        },
        "davidson_ibarra_M1_floor_GeV": {
            "value": "1.0e9",
            "unit": "GeV",
            "citation": "Davidson & Ibarra, Phys. Lett. B 535, 25 (2002)",
        },
        "hadronic_W0_GeV2": {
            "value": "0.131",
            "unit": "GeV^2",
            "citation": "Y. Aoki et al. (RBC-UKQCD), Phys. Rev. D 96, 014506 (2017)",
        },
        "renormalization_AR": {
            "value": "2.7434",
            "unit": "dimensionless",
            "citation": "T. Nihei & J. Arafune, Prog. Theor. Phys. 93, 665 (1995)",
        },
        "e871_KL_mu_e_bound": {
            "value": "4.7e-12",
            "confidence_level": "90% CL upper bound",
            "citation": "BNL E871 / PDG 2024 (BR(K_L -> mu e) < 4.7e-12)",
        },
    },
}


def _arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_sci(x: arb, digits: int = 10) -> str:
    return x.str(digits, radius=False)


def _sm_betas_nh1(make: Any) -> tuple[list[Any], list[list[Any]]]:
    """Exact 1-loop b_i and 2-loop Machacek-Vaughn B_{ij} for SM (N_g=3, N_H=1)."""
    b = [make(123) / make(30), make(-95) / make(30), make(-7)]
    B = [
        [make(597) / make(150), make(405) / make(150), make(44) / make(5)],
        [make(135) / make(150), make(875) / make(150), make(12)],
        [make(11) / make(10), make(9) / make(2), make(-26)],
    ]
    return b, B


def _lr_betas_1110(make: Any) -> tuple[list[Any], list[list[Any]]]:
    """Exact 1-loop b_a and 2-loop Machacek-Vaughn B_{ab} for custodial LR (1,1,1,0)."""
    b = [make(9) / make(2), make(-85) / make(30), make(-7)]
    B = [
        [make(69) / make(12), make(162) / make(12), make(4)],
        [make(27) / make(12), make(158) / make(12), make(12)],
        [make(1) / make(2), make(9), make(-26)],
    ]
    return b, B


def _rk4_2loop(
    u0: list[Any],
    t_span: Any,
    b: list[Any],
    B: list[list[Any]],
    pi_val: Any,
    make: Any,
    n_steps: int,
) -> list[Any]:
    """Exact 2-loop RK4 gauge RGE integrator d(alpha_i^-1)/d(ln mu)."""
    dt = t_span / make(n_steps)
    c1 = make(2) * pi_val
    c2 = make(8) * pi_val * pi_val
    two = make(2)
    six = make(6)
    one = make(1)

    def rhs(u: list[Any]) -> list[Any]:
        a = [one / ui for ui in u]
        return [
            -b[i] / c1 - (B[i][0] * a[0] + B[i][1] * a[1] + B[i][2] * a[2]) / c2
            for i in range(3)
        ]

    u = list(u0)
    for _ in range(n_steps):
        k1 = rhs(u)
        k2 = rhs([u[i] + dt * k1[i] / two for i in range(3)])
        k3 = rhs([u[i] + dt * k2[i] / two for i in range(3)])
        k4 = rhs([u[i] + dt * k3[i] for i in range(3)])
        u = [
            u[i] + dt * (k1[i] + two * k2[i] + two * k3[i] + k4[i]) / six
            for i in range(3)
        ]
    return u


def _solve_2loop_at_fixed_tIR(
    u_MZ: list[Any],
    t_IR: Any,
    pi_val: Any,
    make: Any,
    n_steps: int,
) -> dict[str, Any]:
    """At fixed M_R (t_IR = ln(M_R/M_Z)), evolve 2-loop SM to M_R, solve u_BL(M_U)=u_2(M_U),
    and back-evolve unified u_3(M_U)=u_U to M_Z to predict alpha_s^(2L)(M_Z)."""
    b_sm, B_sm = _sm_betas_nh1(make)
    b_lr, B_lr = _lr_betas_1110(make)
    u_MR = _rk4_2loop(u_MZ, t_IR, b_sm, B_sm, pi_val, make, n_steps)
    uBL_MR = (make(5) * u_MR[0] - make(3) * u_MR[1]) / make(2)
    u2_MR = u_MR[1]
    u3_MR = u_MR[2]

    def diff_12(t_uv: Any) -> Any:
        uu = _rk4_2loop([uBL_MR, u2_MR, u3_MR], t_uv, b_lr, B_lr, pi_val, make, n_steps)
        return uu[0] - uu[1]

    # Initial 1-loop guess for t_UV
    uEM_val = (make(5) * u_MZ[0] + make(3) * u_MZ[1]) / make(3)
    L_IR_val = t_IR / (make(2) * pi_val)
    L_UV_guess = (make(9) * uEM_val - make(24) * u_MZ[1] - make(109) * L_IR_val) / make(44)
    t0 = make(2) * pi_val * L_UV_guess
    t1 = t0 + make("0.05")
    f0 = diff_12(t0)
    f1 = diff_12(t1)
    tol = make("1e-95")
    for _ in range(14):
        if abs(f1) < tol or abs(f1 - f0) < tol:
            break
        t2 = t1 - f1 * (t1 - t0) / (f1 - f0)
        if isinstance(t2, arb):
            t2 = t2.mid()
        t0, f0 = t1, f1
        t1, f1 = t2, diff_12(t2)

    t_UV = t1
    u_MU = _rk4_2loop([uBL_MR, u2_MR, u3_MR], t_UV, b_lr, B_lr, pi_val, make, n_steps)
    u_U = (u_MU[0] + u_MU[1]) / make(2)
    # Back-evolve unified (u_U, u_U, u_U) to M_Z to extract predicted alpha_s^(2L)(M_Z)
    u_MR_back = _rk4_2loop([u_U, u_U, u_U], -t_UV, b_lr, B_lr, pi_val, make, n_steps)
    u1_MR_back = (make(2) * u_MR_back[0] + make(3) * u_MR_back[1]) / make(5)
    u_MZ_back = _rk4_2loop(
        [u1_MR_back, u_MR_back[1], u_MR_back[2]], -t_IR, b_sm, B_sm, pi_val, make, n_steps
    )
    return {
        "t_UV": t_UV,
        "t_tot": t_IR + t_UV,
        "u_U": u_U,
        "u3_pred": u_MZ_back[2],
        "alpha_s_pred": make(1) / u_MZ_back[2],
        "unif_res_12": abs(u_MU[0] - u_MU[1]),
        "unif_res_23_at_MU": u_MU[2] - u_U,
    }


def _solve_2loop_exact_unification(
    u_MZ: list[Any], pi_val: Any, make: Any, n_steps: int
) -> dict[str, Any]:
    """Solve exact 2-loop (1,1,1,0) unification u_BL(M_U) = u_2(M_U) = u_3(M_U) for (t_IR, t_UV)."""
    b_sm, B_sm = _sm_betas_nh1(make)
    b_lr, B_lr = _lr_betas_1110(make)
    uEM_val = (make(5) * u_MZ[0] + make(3) * u_MZ[1]) / make(3)
    L_IR_0 = (make(75) * uEM_val - make(288) * u_MZ[1] + make(88) * u_MZ[2]) / make(571)
    L_UV_0 = (make(402) * u_MZ[1] - make(69) * uEM_val - make(218) * u_MZ[2]) / make(571)
    x_ir = make(2) * pi_val * L_IR_0
    x_uv = make(2) * pi_val * L_UV_0

    def eval_res(t_ir: Any, t_uv: Any) -> tuple[list[Any], list[Any]]:
        u_MR = _rk4_2loop(u_MZ, t_ir, b_sm, B_sm, pi_val, make, n_steps)
        uBL = (make(5) * u_MR[0] - make(3) * u_MR[1]) / make(2)
        u_MU = _rk4_2loop([uBL, u_MR[1], u_MR[2]], t_uv, b_lr, B_lr, pi_val, make, n_steps)
        return [u_MU[0] - u_MU[1], u_MU[1] - u_MU[2]], u_MU

    step_h = make("1e-18")
    tol = make("1e-95")
    for _ in range(14):
        r, u_MU = eval_res(x_ir, x_uv)
        if abs(r[0]) < tol and abs(r[1]) < tol:
            break
        r_ir, _ = eval_res(x_ir + step_h, x_uv)
        r_uv, _ = eval_res(x_ir, x_uv + step_h)
        J00, J10 = (r_ir[0] - r[0]) / step_h, (r_ir[1] - r[1]) / step_h
        J01, J11 = (r_uv[0] - r[0]) / step_h, (r_uv[1] - r[1]) / step_h
        det = J00 * J11 - J01 * J10
        x_ir = x_ir - (J11 * r[0] - J01 * r[1]) / det
        x_uv = x_uv - (-J10 * r[0] + J00 * r[1]) / det
        if isinstance(x_ir, arb):
            x_ir = x_ir.mid()
            x_uv = x_uv.mid()

    r, u_MU = eval_res(x_ir, x_uv)
    return {
        "t_IR": x_ir,
        "t_UV": x_uv,
        "t_tot": x_ir + x_uv,
        "u_U": u_MU[1],
        "max_res": abs(r[0]) if bool(abs(r[0]) > abs(r[1])) else abs(r[1]),
    }


def run_sympy_exact_checks() -> dict[str, bool]:
    """Verify every Part A and Part B algebraic identity symbolically in SymPy."""
    q, uEM, u2, dL, LIR0, kR, kU = sp.symbols("q uEM u2 dL LIR0 kR kU")
    qi = sp.Integer(1) / q
    w = q**2 - 1

    # 1. bringDen_succ_cleared: 1 - (q - qi) q^(k+1) = 1 - (q^2 - 1) q^k
    bring_cleared_ok = all(
        sp.simplify((1 - (q - qi) * q ** (k + 1)) - (1 - w * q**k)) == 0
        for k in range(0, 18)
    )

    # 2. Exact 1-loop (1,1,1,0) per-rung shift laws
    def solve_1L(LIR: sp.Expr) -> tuple[sp.Expr, sp.Expr, sp.Expr]:
        LUV = (9 * uEM - 24 * u2 - 109 * LIR) / 44
        u3 = (3 * uEM - 67 * LIR - 48 * LUV) / 8
        uU = (6 * u2 + 19 * LIR + 17 * LUV) / 6
        return LUV, u3, uU

    LUV0, u30, uU0 = solve_1L(LIR0)
    LUV1, u31, uU1 = solve_1L(LIR0 + dL)
    shifts_ok = (
        sp.simplify(88 * u30 - (288 * u2 - 75 * uEM + 571 * LIR0)) == 0
        and sp.simplify(44 * (LUV1 - LUV0) + 109 * dL) == 0
        and sp.simplify(44 * ((LIR0 + dL + LUV1) - (LIR0 + LUV0)) + 65 * dL) == 0
        and sp.simplify(88 * (u31 - u30) - 571 * dL) == 0
        and sp.simplify(264 * (uU1 - uU0) + 1017 * dL) == 0
        and sp.simplify(88 * (uU1 - uU0) + 339 * dL) == 0
    )

    # 3. Part B Diophantine effective-period identity: 109 L_IR + 44 L_UV = (65 k_R + 44 k_U) dL
    LIR_d = kR * dL
    LUV_d = (kU - kR) * dL
    dioph_ok = (
        sp.simplify(109 * LIR_d + 44 * LUV_d - (65 * kR + 44 * kU) * dL) == 0
        and (65 * 14 + 44 * 22 == 1878)
        and (65 * 14 + 44 * 23 == 1922)
        and (1922 - 1878 == 44)
    )

    # 4. Quartic proton-decay ratio identity & 8^4 = 4096
    tau1, u0_s, u1_s, r_s = sp.symbols("tau1 u0_s u1_s r_s", positive=True)
    tau0 = tau1 * u0_s**2 * r_s**4 / u1_s**2
    cliff_ok = (
        sp.simplify(tau0 * u1_s**2 - tau1 * u0_s**2 * r_s**4) == 0 and (8**4 == 4096)
    )

    return {
        "bring_denom_succ_cleared_k0_to_17": bool(bring_cleared_ok),
        "one_loop_1110_per_rung_571_65_109_339_shifts": bool(shifts_ok),
        "partB_sweedler_diophantine_65kR_44kU_and_1878_1922": bool(dioph_ok),
        "quartic_proton_decay_cliff_ratio_and_4096": bool(cliff_ok),
    }


def main() -> int:
    t0 = time.perf_counter()

    # Exact SymPy verification
    sympy_checks = run_sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str_115 = mp.nstr(q0_mp, WORK_DPS)
        q0_str_85 = fmt(q0_mp, OUT_DPS)

        flint.ctx.dps = FLINT_DPS
        q0_a = arb(q0_str_115)
        qi_a = arb(1) / q0_a
        h_a = q0_a - qi_a
        w_a = q0_a**2 - arb(1)
        t_F_a = (q0_a + qi_a) ** 2
        pi_a = arb.pi()
        two_pi_a = arb(2) * pi_a
        ln10_a = arb(10).log()
        ln_inv_w_a = (arb(1) / w_a).log()
        dL_S_a = ln_inv_w_a / two_pi_a
        r_step_a = (arb(1) / w_a) ** (arb(65) / arb(44))

        # Read-only upstream V_ud from CKM witness (matching f2_f4_f6 proton-decay C_su5/C_so10)
        ckm_path = _HERE.parent / "ckm-full-3gen-jarlskog.witness.json"
        w_ckm = json.loads(ckm_path.read_text())["data"]
        Vud_qou = arb(w_ckm["candidate_arms"]["arms"][0]["moduli_85dps"]["V_ud"])

        # Isolated experimental comparison benchmarks (PDG 2024 / Super-K 2020 / DI 2002)
        bm = COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]
        uEM_exp = arb(bm["inv_alpha_EM_MZ_MSbar"]["value"])
        sW_exp = arb(bm["sin2_theta_W_MZ_MSbar"]["value"])
        as_exp = arb(bm["alpha_s_MZ"]["value"])
        as_unc = arb(bm["alpha_s_MZ"]["uncertainty"])
        M_Z = arb(_QOU_MZ_STR)
        M_Pl = arb(bm["M_Pl_GeV_ref"]["value"])
        M_DI = arb(bm["davidson_ibarra_M1_floor_GeV"]["value"])
        tau_SK = arb(bm["tau_p_e_pi0_SuperK_2020_yr"]["value"])
        m_p = arb(bm["m_p_GeV"]["value"])
        m_pi0 = arb(bm["m_pi0_GeV"]["value"])
        hbar_s = arb(bm["hbar_GeV_s"]["value"])
        sec_yr = arb(bm["julian_year_s"]["value"])
        W0 = arb(bm["hadronic_W0_GeV2"]["value"])
        A_R = arb(bm["renormalization_AR"]["value"])

        u2_exp = sW_exp * uEM_exp
        u1_exp = (arb(3) / arb(5)) * (arb(1) - sW_exp) * uEM_exp
        u3_exp = arb(1) / as_exp
        u_MZ_a = [u1_exp, u2_exp, u3_exp]

        # Proton-decay helper matching f2_f4_f6_twoloop_unification_and_portal_probe.py verbatim
        pref_ps = (m_p / (arb(32) * pi_a)) * (arb(1) - (m_pi0 / m_p) ** 2) ** 2
        C_su5 = (arb(1) + Vud_qou**2) ** 2 + arb(1)
        C_so10 = (arb(1) + Vud_qou**2) ** 2 + arb(4)

        def calc_tau_p(log10_MU: arb, u_U: arb) -> tuple[arb, arb]:
            MU = arb(10) ** log10_MU
            aU = arb(1) / u_U
            g5 = pref_ps * ((two_pi_a * aU / (MU**2)) ** 2) * C_su5 * (A_R**2) * (W0**2)
            g10 = pref_ps * ((two_pi_a * aU / (MU**2)) ** 2) * C_so10 * (A_R**2) * (W0**2)
            return (hbar_s / g5) / sec_yr, (hbar_s / g10) / sec_yr

        # === Constructive Proton-Pin Brackets (matching Lean Theorems 5, 6, 7) ===
        q0_bracket_ok = bool(
            arb(1109978) <= arb(1000000) * q0_a
            and arb(1000000) * q0_a <= arb(1109979)
        )
        w_bracket_ok = bool(
            arb(23205) <= arb(100000) * w_a and arb(100000) * w_a <= arb(23206)
        )
        e871_cliff_ok = bool(arb(256) * (w_a**4) < arb(1))
        dL_bracket_ok = bool(
            arb(23249) <= arb(100000) * dL_S_a and arb(100000) * dL_S_a <= arb(23250)
        )
        tF_bracket_ok = bool(
            arb(40437) <= arb(10000) * t_F_a and arb(10000) * t_F_a <= arb(40438)
        )
        r_step_gt8_ok = bool(r_step_a > arb(8))
        di_ratio_bracket_ok = bool(
            arb(9) * M_DI <= arb(100000000) * M_Z
            and arb(100000000) * M_Z <= arb(10) * M_DI
        )

        # === PART A: Exhaustive Integer Rung Scan k_R = 1..20 ===
        rung_table: list[dict[str, Any]] = []
        survivors_all_criteria: list[int] = []
        survivors_parity_free: list[int] = []
        straddling_rungs: list[int] = []
        log10_MZ = M_Z.log() / ln10_a
        log10_MPl = M_Pl.log() / ln10_a
        log10_MDI = M_DI.log() / ln10_a

        # Track k_R = 12, 13, 14, 15, 16 details for assertions
        rung_by_k: dict[int, dict[str, Any]] = {}
        tau_14_over_15_ratio = arb(0)

        for kR in range(1, 21):
            L_IR = arb(kR) * dL_S_a
            t_IR = two_pi_a * L_IR
            log10_MR = log10_MZ + t_IR / ln10_a
            D_kR = arb(1) - h_a * (q0_a**kR)
            pole_safe = bool(D_kR > arb(0))
            even_parity = kR % 2 == 0
            # d=5 doublet seesaw M_NR = M_Z * w^(-(kR - 1)) at k_med = kR + 1, c_5 = 1
            M_NR_d5 = M_Z * (w_a ** (-(kR - 1)))
            log10_MNR = M_NR_d5.log() / ln10_a
            clears_DI = bool(M_NR_d5 > M_DI)

            # Exact 1-loop (1,1,1,0) formulas
            L_UV_1L = (arb(9) * uEM_exp - arb(24) * u2_exp - arb(109) * L_IR) / arb(44)
            u3_1L = (arb(288) * u2_exp - arb(75) * uEM_exp + arb(571) * L_IR) / arb(88)
            uU_1L = (arb(6) * u2_exp + arb(19) * L_IR + arb(17) * L_UV_1L) / arb(6)
            desert_ok = bool(L_UV_1L > arb(0))
            landau_ok = bool(u3_1L > arb(0))

            row: dict[str, Any] = {
                "k_R": kR,
                "even_parity_F19": even_parity,
                "k_4C": kR // 2 if even_parity else None,
                "D_kR_N70": _arb_str(D_kR, 10),
                "n70_pole_safe": pole_safe,
                "log10_M_R_GeV": _arb_str(log10_MR, 8),
                "log10_M_NR_d5_GeV": _arb_str(log10_MNR, 8),
                "clears_davidson_ibarra": clears_DI,
                "L_UV_1L": _arb_str(L_UV_1L, 8),
                "u3_1L": _arb_str(u3_1L, 8),
                "desert_non_overflow": desert_ok,
                "no_landau_pole_1L": landau_ok,
            }

            if desert_ok:
                L_tot_1L = L_IR + L_UV_1L
                log10_MU_1L = log10_MZ + (two_pi_a * L_tot_1L) / ln10_a
                sub_planck_1L = bool(log10_MU_1L < log10_MPl)
                row["log10_M_U_1L_GeV"] = _arb_str(log10_MU_1L, 8)
                row["u_U_1L"] = _arb_str(uU_1L, 8)
                row["sub_planckian_1L"] = sub_planck_1L
                if landau_ok:
                    as_1L = arb(1) / u3_1L
                    row["alpha_s_1L"] = _arb_str(as_1L, 8)
                    # Run full 2-loop Machacek-Vaughn (1,1,1,0) on physical window k_R = 10..17
                    if 10 <= kR <= 17:
                        n_st = 200 if kR == 14 else 100
                        res2L = _solve_2loop_at_fixed_tIR(u_MZ_a, t_IR, pi_a, arb, n_st)
                        log10_MU_2L = log10_MZ + res2L["t_tot"] / ln10_a
                        as_2L = res2L["alpha_s_pred"]
                        z_as_2L = (as_2L - as_exp) / as_unc
                        tau_su5, tau_so10 = calc_tau_p(log10_MU_2L, res2L["u_U"])
                        clears_SK_su5 = bool(tau_su5 > tau_SK)
                        clears_SK_so10 = bool(tau_so10 > tau_SK)
                        sub_planck_2L = bool(log10_MU_2L < log10_MPl)
                        straddles_as = bool(as_1L < as_exp and as_exp < as_2L)
                        row.update(
                            {
                                "log10_M_U_2L_GeV": _arb_str(log10_MU_2L, 8),
                                "u_U_2L": _arb_str(res2L["u_U"], 8),
                                "alpha_s_2L": _arb_str(as_2L, 8),
                                "z_alpha_s_2L_vs_pdg2024": _arb_str(z_as_2L, 6),
                                "tau_p_SU5_2L_yr": _arb_sci(tau_su5, 6),
                                "tau_p_SO10_2L_yr": _arb_sci(tau_so10, 6),
                                "clears_SuperK_SU5": clears_SK_su5,
                                "clears_SuperK_SO10": clears_SK_so10,
                                "sub_planckian_2L": sub_planck_2L,
                                "straddles_pdg2024_alpha_s_1L_2L": straddles_as,
                            }
                        )
                        if straddles_as:
                            straddling_rungs.append(kR)
                        if pole_safe and clears_DI and clears_SK_su5 and sub_planck_2L:
                            # Also check reasonable alpha_s within 15 sigma
                            if bool(abs(z_as_2L) < arb(15)):
                                survivors_parity_free.append(kR)
                                if even_parity:
                                    survivors_all_criteria.append(kR)
                        # Store raw arb for k_R = 14 / 15 ratio check
                        if kR == 14:
                            tau_14_su5_a = tau_su5
                            as_14_1L_a = as_1L
                            as_14_2L_a = as_2L
                            res2L_14_a = res2L
                        elif kR == 15:
                            tau_15_su5_a = tau_su5
                            tau_15_so10_a = tau_so10

            # Assign concise elimination reason
            reasons: list[str] = []
            if not pole_safe:
                reasons.append("N70_outside_Bring_disk_D_lt_0")
            if not desert_ok:
                reasons.append("desert_overflow_L_UV_le_0")
            if not landau_ok:
                reasons.append("1L_Landau_pole_u3_le_0")
            if not clears_DI:
                reasons.append("fails_Davidson_Ibarra_MNR_lt_1e9")
            if not even_parity:
                reasons.append("odd_parity_breaks_F19_M4C_sq_eq_MZ_MR")
            if row.get("sub_planckian_1L") is False or row.get("sub_planckian_2L") is False:
                reasons.append("trans_Planckian_M_U")
            if row.get("clears_SuperK_SU5") is False:
                reasons.append("excluded_by_SuperK_2020_tau_p")
            if "z_alpha_s_2L_vs_pdg2024" in row and bool(abs(arb(row["z_alpha_s_2L_vs_pdg2024"])) > arb(15)):
                reasons.append("alpha_s_2L_gt_15sigma_off_PDG2024")
            row["status"] = "UNIQUE_SURVIVOR" if len(reasons) == 0 else "EXCLUDED"
            row["exclusion_reasons"] = reasons
            rung_table.append(row)
            rung_by_k[kR] = row

        tau_14_over_15_ratio = tau_14_su5_a / tau_15_su5_a
        sk_excl_factor_15_su5 = tau_SK / tau_15_su5_a
        sk_excl_factor_15_so10 = tau_SK / tau_15_so10_a

        # Exact 1-loop and 2-loop continuous unification scales & their midpoint!
        L_IR_1L_exact = (arb(75) * uEM_exp - arb(288) * u2_exp + arb(88) * u3_exp) / arb(571)
        L_UV_1L_exact = (arb(402) * u2_exp - arb(69) * uEM_exp - arb(218) * u3_exp) / arb(571)
        kR_1L_exact = L_IR_1L_exact / dL_S_a

        exact_2L_a = _solve_2loop_exact_unification(u_MZ_a, pi_a, arb, 120)
        L_IR_2L_exact = exact_2L_a["t_IR"] / two_pi_a
        L_UV_2L_exact = exact_2L_a["t_UV"] / two_pi_a
        kR_2L_exact = L_IR_2L_exact / dL_S_a
        kR_1L_2L_midpoint = (kR_1L_exact + kR_2L_exact) / arb(2)

        # RK4 step-doubling check at k_R = 14 (n=100 vs n=200)
        res2L_14_100 = _solve_2loop_at_fixed_tIR(
            u_MZ_a, two_pi_a * arb(14) * dL_S_a, pi_a, arb, 100
        )
        rk4_step_doubling_diff = abs(res2L_14_a["alpha_s_pred"] - res2L_14_100["alpha_s_pred"])

        # === PART B: Exact Origin & Diophantine Obstruction of `109 L_IR + 44 L_UV = 109 t_F` ===
        lhs_14_22 = arb(1878) * dL_S_a
        lhs_14_23 = arb(1922) * dL_S_a
        target_109_tF = arb(109) * t_F_a
        straddle_14_ok = bool(lhs_14_22 < target_109_tF and target_109_tF < lhs_14_23)

        # Continuous k_U required to satisfy 109 L_IR + 44 L_UV = 109 t_F at k_R = 14
        kU_cont_14 = (target_109_tF - arb(910) * dL_S_a) / (arb(44) * dL_S_a)
        kU_cont_in_22_23 = bool(arb(22) < kU_cont_14 and kU_cont_14 < arb(23))
        rel_err_14_22 = (lhs_14_22 - target_109_tF) / target_109_tF
        rel_err_14_23 = (lhs_14_23 - target_109_tF) / target_109_tF

        # Effective 2-loop Weinberg period vs F5 t_F
        L_eff_W_1L_exact = L_IR_1L_exact + (arb(44) / arb(109)) * L_UV_1L_exact
        L_eff_W_2L_exact = L_IR_2L_exact + (arb(44) / arb(109)) * L_UV_2L_exact
        rel_1L_vs_tF = (L_eff_W_1L_exact - t_F_a) / t_F_a
        rel_2L_vs_tF = (L_eff_W_2L_exact - t_F_a) / t_F_a

        # Discrete Sweedler grid near 109 t_F
        partB_grid: list[dict[str, Any]] = []
        for kR_g in (12, 13, 14, 15):
            for kU_g in range(21, 26):
                coeff = 65 * kR_g + 44 * kU_g
                L_eff_g = arb(coeff) * dL_S_a / arb(109)
                rel_g = (L_eff_g - t_F_a) / t_F_a
                if bool(abs(rel_g) < arb("0.025")):
                    partB_grid.append(
                        {
                            "k_R": kR_g,
                            "k_U": kU_g,
                            "k_UV": kU_g - kR_g,
                            "diophantine_65kR_plus_44kU": coeff,
                            "L_eff_W": _arb_str(L_eff_g, 10),
                            "rel_diff_vs_tF_pct": _arb_str(rel_g * arb(100), 6),
                        }
                    )

        # === Independent mpmath (115 dps) dual-engine cross-check ===
        qi_mp = mp.mpf(1) / q0_mp
        h_mp = q0_mp - qi_mp
        w_mp = q0_mp**2 - 1
        t_F_mp = (q0_mp + qi_mp) ** 2
        dL_S_mp = mp.log(1 / w_mp) / (2 * mp.pi)
        r_step_mp = (1 / w_mp) ** (mp.mpf(65) / mp.mpf(44))
        D_14_mp = 1 - h_mp * (q0_mp**14)
        D_15_mp = 1 - h_mp * (q0_mp**15)
        D_16_mp = 1 - h_mp * (q0_mp**16)
        kU_cont_14_mp = (109 * t_F_mp - 910 * dL_S_mp) / (44 * dL_S_mp)

        uEM_mp = mp.mpf(bm["inv_alpha_EM_MZ_MSbar"]["value"])
        sW_mp = mp.mpf(bm["sin2_theta_W_MZ_MSbar"]["value"])
        as_mp = mp.mpf(bm["alpha_s_MZ"]["value"])
        u_MZ_mp = [
            (mp.mpf(3) / 5) * (1 - sW_mp) * uEM_mp,
            sW_mp * uEM_mp,
            1 / as_mp,
        ]
        res2L_14_mp = _solve_2loop_at_fixed_tIR(
            u_MZ_mp, 2 * mp.pi * 14 * dL_S_mp, mp.pi, mp.mpf, 200
        )

        crosscheck_pairs = [
            ("q0", q0_a, q0_mp),
            ("w", w_a, w_mp),
            ("t_F", t_F_a, t_F_mp),
            ("dL_S", dL_S_a, dL_S_mp),
            ("r_step", r_step_a, r_step_mp),
            ("D_14", arb(1) - h_a * (q0_a**14), D_14_mp),
            ("D_15", arb(1) - h_a * (q0_a**15), D_15_mp),
            ("D_16", arb(1) - h_a * (q0_a**16), D_16_mp),
            ("kU_cont_14", kU_cont_14, kU_cont_14_mp),
            ("2L_k14_t_UV", res2L_14_a["t_UV"], res2L_14_mp["t_UV"]),
            ("2L_k14_u_U", res2L_14_a["u_U"], res2L_14_mp["u_U"]),
            ("2L_k14_alpha_s", res2L_14_a["alpha_s_pred"], res2L_14_mp["alpha_s_pred"]),
        ]
        max_rel_diff = mp.mpf(0)
        max_arb_rad = arb(0)
        for _name, a_val, m_val in crosscheck_pairs:
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            rel = abs(a_mid_mp - m_val) / abs(m_val)
            if rel > max_rel_diff:
                max_rel_diff = rel
            rad = arb(a_val.rad())
            if bool(rad > max_arb_rad):
                max_arb_rad = rad

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        # === Assemble Witness ===
        wb = WitnessBuilder(
            "f2-lr-rung-uniqueness-and-scale-id",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.add_parameter(
            "lean_module",
            "QOU.StandardModel.F2LRRungUniquenessAndScaleIdBridge",
        )
        wb.add_parameter("q0", q0_str_85)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        wb.add_parameter("selected", "none")

        # Assertions (16 strict checks)
        wb.add_assertion(
            "sympy_all_4_algebraic_theorem_groups_exact",
            computed="1" if all(sympy_checks.values()) else "0",
            expected="1",
            tolerance="0",
            source="SymPy exact verification of bringDen, 1-loop (109,65,571,339) shift laws, Part B Diophantine law, and quartic cliff",
        )
        wb.add_assertion(
            "proton_pin_q0_w_dL_tF_brackets_all_verified",
            computed="1"
            if (q0_bracket_ok and w_bracket_ok and dL_bracket_ok and tF_bracket_ok and e871_cliff_ok)
            else "0",
            expected="1",
            tolerance="0",
            source="Lean Theorems 5 & 7 proton-pin rational brackets & E871 256 w^4 < 1",
        )
        wb.add_assertion(
            "n70_bring_ceiling_D14_pos_D15_pos_D16_neg",
            computed="1"
            if (
                rung_by_k[14]["n70_pole_safe"]
                and rung_by_k[15]["n70_pole_safe"]
                and not rung_by_k[16]["n70_pole_safe"]
            )
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 5: exact N70 Bring contraction-disk ceiling 0 < D_k <=> k <= 15",
        )
        wb.add_assertion(
            "partA_landau_pole_cutoff_eliminates_k1_to_k8",
            computed="1"
            if (
                all(not rung_by_k[k]["no_landau_pole_1L"] for k in range(1, 9))
                and rung_by_k[9]["no_landau_pole_1L"]
            )
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 3: 1-loop Landau-pole cutoff eliminates k_R = 1..8 (u_3 <= 0)",
        )
        wb.add_assertion(
            "partA_desert_overflow_cutoff_eliminates_k18_to_k20",
            computed="1"
            if (
                rung_by_k[17]["desert_non_overflow"]
                and all(not rung_by_k[k]["desert_non_overflow"] for k in range(18, 21))
            )
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 3: desert-overflow cutoff eliminates k_R = 18..20 (L_UV <= 0)",
        )
        wb.add_assertion(
            "partA_davidson_ibarra_floor_eliminates_k1_to_k12_and_clears_k14",
            computed="1"
            if (
                di_ratio_bracket_ok
                and all(not rung_by_k[k]["clears_davidson_ibarra"] for k in range(1, 13))
                and rung_by_k[13]["clears_davidson_ibarra"]
                and rung_by_k[14]["clears_davidson_ibarra"]
            )
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 6: d=5 doublet seesaw excludes k_R <= 12 vs Davidson-Ibarra (M_1 > 1e9 GeV) while k_R = 14 clears by 16x",
        )
        wb.add_assertion(
            "partA_quartic_proton_decay_cliff_exceeds_4096x_per_rung",
            computed="1"
            if (r_step_gt8_ok and bool(tau_14_over_15_ratio > arb(4096)))
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 4: r_step = w^(-65/44) > 8 enforces tau_p(14) / tau_p(15) > 4096 (actual ~5860x)",
        )
        # Scope-(a) negatives (owner ruling 2026-12-29, "Record them as negatives"):
        # the k_R = 14 Super-K margin (> 1000x) and the 1L/2L midpoint within
        # 0.01 of 14 held only at the superseded sin^2 theta_W = 0.23122. At
        # PDG 2024 (0.23129, M_Z = 91.1880) both fail. Thresholds NOT retuned.
        k14_sk_margin_su5 = tau_14_su5_a / tau_SK
        k14_sk_margin_holds = bool(k14_sk_margin_su5 > arb(1000))
        midpoint_within_0p01 = bool(abs(kR_1L_2L_midpoint - arb(14)) < arb("0.01"))
        wb.add_assertion(
            "partA_k15_excluded_by_SuperK_over_5x",
            computed="1"
            if (bool(sk_excl_factor_15_su5 > arb(5)) and bool(sk_excl_factor_15_so10 > arb(8)))
            else "0",
            expected="1",
            tolerance="0",
            source=(
                "2-loop Machacek-Vaughn (1,1,1,0): k_R = 15 excluded by "
                f"{_arb_str(sk_excl_factor_15_su5, 4)}x (SU5) / {_arb_str(sk_excl_factor_15_so10, 4)}x (SO10) "
                "vs Super-K 2020 at PDG 2024"
            ),
        )
        wb.add_assertion(
            "partA_k14_SuperK_margin_over_1000x_fails_at_pdg2024_scope_a_negative",
            computed="1" if not k14_sk_margin_holds else "0",
            expected="1",
            tolerance="0",
            source=(
                "Scope-(a) negative: tau_p(k_R = 14, SU5)/tau_SK > 1000 held only at the superseded "
                f"sin^2 theta_W = 0.23122 (1063.6x); at PDG 2024 it is {_arb_str(k14_sk_margin_su5, 6)}x "
                "(threshold not retuned)"
            ),
        )
        wb.add_assertion(
            "partA_unique_survivor_k14_both_with_and_without_even_parity",
            computed="1"
            if (survivors_all_criteria == [14] and survivors_parity_free == [14])
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 5: k_R = 14 (k_4C = 7) is the UNIQUE survivor across all k_R in 1..20 (both with and without F19 even parity)",
        )
        wb.add_assertion(
            "partA_k14_uniquely_straddles_pdg2024_alpha_s_between_1L_and_2L",
            computed="1" if (straddling_rungs == [14]) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 8: k_R = 14 is the ONLY rung where alpha_s^1L (0.1124) < 0.1180 < alpha_s^2L (0.1243)",
        )
        wb.add_assertion(
            "partA_1L_2L_midpoint_within_0p01_of_k14_fails_at_pdg2024_scope_a_negative",
            computed="1" if not midpoint_within_0p01 else "0",
            expected="1",
            tolerance="0",
            source=(
                "Scope-(a) negative: the exact 1-loop/2-loop continuous unification midpoint was 13.99701 "
                "(1L 13.72214, 2L 14.27189) at the superseded sin^2 theta_W = 0.23122, within 0.01 of 14; "
                f"at PDG 2024 it is {_arb_str(kR_1L_2L_midpoint, 7)} (1L {_arb_str(kR_1L_exact, 7)}, "
                f"2L {_arb_str(kR_2L_exact, 7)}), outside 0.01 (threshold not retuned)"
            ),
        )
        wb.add_assertion(
            "partB_k14_strictly_straddled_by_1878_and_1922_no_integer_kU",
            computed="1" if (straddle_14_ok and kU_cont_in_22_23) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 7: 1878 dL_S < 109 t_F < 1922 dL_S => NO integer UV rung k_U hits 109 t_F (k_U^cont = 22.405)",
        )
        wb.add_assertion(
            "partB_exact_1L_and_2L_effective_periods_within_2pct_of_tF",
            computed="1"
            if (bool(abs(rel_1L_vs_tF) < arb("0.003")) and bool(abs(rel_2L_vs_tF) < arb("0.02")))
            else "0",
            expected="1",
            tolerance="0",
            source="Effective Weinberg period L_IR + (44/109) L_UV sits +0.17% (1L) / +1.2% (2L) from custodial t_F = [2]_q0^2",
        )
        wb.add_assertion(
            "rk4_2loop_step_doubling_convergence_k14",
            computed=_arb_sci(rk4_step_doubling_diff),
            expected="0",
            tolerance="1e-11",
            source="2-loop RK4 step-doubling (n=100 vs n=200) convergence on alpha_s^(2L)(k_R = 14)",
        )
        wb.add_assertion(
            "exact_2loop_unification_newton_residual",
            computed=_arb_sci(exact_2L_a["max_res"]),
            expected="0",
            tolerance="1e-90",
            source="Exact 2-loop (1,1,1,0) unification Newton solver residual max(|uBL-u2|, |u2-u3|)",
        )
        wb.add_assertion(
            "flint_vs_mpmath_115dps_crosscheck",
            computed=mp.nstr(max_rel_diff, 10),
            expected="0",
            tolerance="1e-90",
            source="Dual FLINT (arb, 115 dps) vs mpmath (with mp.workdps(115)) agreement including 2-loop RK4",
        )

        # Structured witness data
        wb.add_data("sympy_exact_checks", sympy_checks)
        wb.add_data(
            "substrate_at_q0",
            {
                "q0_85dps": q0_str_85,
                "w_q0_sq_minus_1_85dps": _arb_str(w_a),
                "dL_S_period_per_rung_85dps": _arb_str(dL_S_a),
                "t_F_custodial_qDim2_sq_85dps": _arb_str(t_F_a),
                "r_step_w_pow_minus_65_over_44_85dps": _arb_str(r_step_a),
                "tau_p_per_rung_cliff_ratio_14_over_15": _arb_str(tau_14_over_15_ratio, 10),
            },
        )
        wb.add_data(
            "partA_exhaustive_rung_scan_k1_to_k20",
            {
                "survivors_all_criteria": survivors_all_criteria,
                "survivors_parity_free": survivors_parity_free,
                "straddling_1L_2L_alpha_s_rungs": straddling_rungs,
                "kR_1L_exact_continuous": _arb_str(kR_1L_exact, 10),
                "kR_2L_exact_continuous": _arb_str(kR_2L_exact, 10),
                "kR_1L_2L_midpoint": _arb_str(kR_1L_2L_midpoint, 10),
                "k14_alpha_s_1L": _arb_str(as_14_1L_a, 10),
                "k14_alpha_s_2L": _arb_str(as_14_2L_a, 10),
                "k15_SuperK_exclusion_factor_SU5": _arb_str(sk_excl_factor_15_su5, 8),
                "k15_SuperK_exclusion_factor_SO10": _arb_str(sk_excl_factor_15_so10, 8),
                "k14_SuperK_survival_factor_SU5": _arb_str(k14_sk_margin_su5, 8),
                "rungs": rung_table,
            },
        )
        wb.add_data(
            "partB_scale_identification_diophantine_analysis",
            {
                "lhs_14_22_1878_dL_85dps": _arb_str(lhs_14_22),
                "target_109_tF_85dps": _arb_str(target_109_tF),
                "lhs_14_23_1922_dL_85dps": _arb_str(lhs_14_23),
                "kU_continuous_exact_at_k14_85dps": _arb_str(kU_cont_14),
                "rel_diff_14_22_pct": _arb_str(rel_err_14_22 * arb(100), 8),
                "rel_diff_14_23_pct": _arb_str(rel_err_14_23 * arb(100), 8),
                "L_eff_W_1L_exact_unif": _arb_str(L_eff_W_1L_exact, 12),
                "L_eff_W_2L_exact_unif": _arb_str(L_eff_W_2L_exact, 12),
                "rel_diff_1L_exact_vs_tF_pct": _arb_str(rel_1L_vs_tF * arb(100), 8),
                "rel_diff_2L_exact_vs_tF_pct": _arb_str(rel_2L_vs_tF * arb(100), 8),
                "discrete_sweedler_near_misses": partB_grid,
            },
        )
        wb.add_data(
            "scope_a_negatives_pdg2024",
            [
                {
                    "check": "partA_k15_excluded_by_SuperK_over_5x_while_k14_safe_over_600x (k_R = 14 clause)",
                    "measured": _arb_str(k14_sk_margin_su5, 10),
                    "threshold": "tau_p(14, SU5)/tau_SK > 1000",
                    "held_at_superseded_input": "sin2_theta_W = 0.23122: 1063.6 (2.55264e37 yr / 2.4e34 yr)",
                    "holds_at_pdg2024": k14_sk_margin_holds,
                    "verdict": "fails at PDG 2024 (held only at superseded 0.23122)",
                    "ruling": "owner 2026-12-29, keep PDG 2024 and record as scope-(a) negative; threshold not retuned",
                },
                {
                    "check": "partA_1L_2L_exact_unification_midpoint_within_0p01_of_k14",
                    "measured": _arb_str(kR_1L_2L_midpoint, 10),
                    "threshold": "|midpoint - 14| < 0.01",
                    "held_at_superseded_input": "sin2_theta_W = 0.23122: 13.99701469",
                    "holds_at_pdg2024": midpoint_within_0p01,
                    "verdict": "fails at PDG 2024 (held only at superseded 0.23122)",
                    "ruling": "owner 2026-12-29, keep PDG 2024 and record as scope-(a) negative; threshold not retuned",
                },
            ],
        )
        wb.add_data(
            "honest_scope_boundary",
            {
                "fake_retirements": 0,
                "f2_status": "narrowed_to_unique_survivor_kR_eq_14_both_pure_substrate_and_2loop_phenomenology_remains_conditional_on_index_and_scale_id",
                "lean_premise_structure": (
                    "QOU.StandardModel.F2LRRungUniquenessAndScaleIdBridge."
                    "F2LRRungAndScaleIdPremise"
                ),
                "unconditionally_proved": [
                    "Exact 1-loop (1,1,1,0) per-rung shift laws: 88 u_3 = 288 u_2 - 75 u_EM + 571 L_IR, 44 Delta L_UV = -109 dL_S, 44 Delta L_tot = -65 dL_S, 88 Delta u_3 = +571 dL_S, 264 Delta u_U = -1017 dL_S.",
                    "Exact Landau-pole cutoff (u_3 <= 0, eliminating k_R = 1..8) and desert-overflow cutoff (L_UV <= 0, eliminating k_R = 18..20).",
                    "Quartic gauge-boson proton-decay cliff: every integer rung step slashes tau_p by > 4096x (~5860x at q_0), excluding k_R >= 15 by > 6.2x (SU5) / > 10.1x (SO10) vs Super-Kamiokande 2020 at PDG 2024. The k_R = 14 survival margin > 1000x held (1063.6x) only at the superseded sin^2 theta_W = 0.23122 and is 940.3x at PDG 2024 (scope-(a) negative, owner ruling 2026-12-29).",
                    "d=5 doublet-seesaw Davidson-Ibarra floor: M_NR(12) < M_DI < M_NR(13) < M_NR(14), excluding all k_R <= 12.",
                    "Exact N70 Bring ceiling 0 < D_k <=> k <= 15 and unique survivor k_R = 14 (k_4C = 7) across ALL k_R in 1..20 (uniquely straddling PDG 2024 alpha_s between 1-loop 0.1124 and 2-loop 0.1243, with 1L/2L unification midpoint 13.997 at the superseded sin^2 theta_W = 0.23122; at PDG 2024 the midpoint is 13.978, outside the 0.01 check, a scope-(a) negative, owner ruling 2026-12-29).",
                    "Part B exact Diophantine no-go: 109 L_IR + 44 L_UV = (65 k_R + 44 k_U) dL_S strictly straddles 109 t_F at k_R = 14 (1878 dL_S < 109 t_F < 1922 dL_S), proving NO integer UV Sweedler rung k_U hits 109 t_F (k_U^cont = 22.40505...); M_U is fixed dynamically by gauge-coupling intersection rather than a discrete Sweedler rung.",
                ],
                "stays_conditional": [
                    "Identifying the F2 Sweedler exponent k_R with the N70 Bring resolvent index and adopting maximal even pole-safe termination (or adopting 2-loop (1,1,1,0) unification + Super-K + DI).",
                    "First-principles derivation of the continuous scale-identification proximity 109 L_IR + 44 L_UV ~ 109 [2]_q^2 (+0.17% at 1-loop, +1.2% at 2-loop) — explicitly NOT an exact discrete Sweedler-rung identity.",
                ],
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "flint_vs_mpmath_crosscheck",
            {
                "flint_dps": FLINT_DPS,
                "mpmath_work_dps": WORK_DPS,
                "max_rel_diff": mp.nstr(max_rel_diff, 12),
                "max_arb_radius": _arb_sci(max_arb_rad),
                "rk4_step_doubling_diff_k14": _arb_sci(rk4_step_doubling_diff),
                "elapsed_ms": elapsed_ms,
            },
        )

        # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
        wb.add_caveat("Measured inputs: uses PDG alpha_em^-1(M_Z) and alpha_2 benchmarks in the 1-loop and 2-loop scale formulas; the witness numbers are not pure-QOU predictions.")
        if wb.description:
            for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                wb.description = wb.description.replace(_zf, "")
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str_85})
        print(
            f"Survivors (all): {survivors_all_criteria}, (parity-free): {survivors_parity_free}, "
            f"straddling alpha_s: {straddling_rungs}"
        )
        print(
            f"1L/2L exact k_R: { _arb_str(kR_1L_exact, 7) } / { _arb_str(kR_2L_exact, 7) } "
            f"(midpoint = { _arb_str(kR_1L_2L_midpoint, 7) })"
        )
        print(
            f"Part B at k_R=14: 1878 dL_S = {_arb_str(lhs_14_22, 8)} < 109 t_F = {_arb_str(target_109_tF, 8)} "
            f"< 1922 dL_S = {_arb_str(lhs_14_23, 8)} (k_U^cont = {_arb_str(kU_cont_14, 8)})"
        )
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 10)}")
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
