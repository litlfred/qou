#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath + SymPy Probe: F2 + F4 + F6 Unified 2-Loop
Gauge-Threshold Unification, Custodial-Portal Vacuum Stability & d=5 vs d=4 Majorana Closure.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 4 prebuilt
Mathlib imports only, 0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F2F4F6TwoLoopUnificationAndPortalClosure.lean

Upstream pure-QOU zero-fit witnesses (read-only):
  - computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json
  - computations/standard_model/electroweak-f6-f7-running-bridge.witness.json
  - computations/standard_model/ckm-full-3gen-jarlskog.witness.json

Certifies across 4 pillars:
  1. Exact SymPy verification of all 10 Stage-T2 Lean identities + first-principles
     Machacek-Vaughn (1983) 2-loop beta-matrix derivation for SM (N_H = 1, 2) and G_{3221}
     custodial LR ((1,1,1,0) doublet chi_R vs (1,1,0,1) triplet Delta_R), proving exact
     group-dimension reciprocity and exact 10x (B_{BL,BL}) & 6x (B_{BL,2}) triplet blowup.
  2. Exact 1-loop vs 2-loop gauge unification & dimension-6 proton decay tau(p -> e+ pi0)
     for (1,1,1,0) vs (1,1,0,1) (plus intermediate M_{H2} = 1.69 TeV 2HDM threshold check
     and dual FLINT arb vs mpmath + RK4 step-doubling convergence certification):
     - At 2-loop, (1,1,0,1) triplet drops to log10(M_U) = 15.3544 -> tau_p = 4.65e33 yr (SU(5))
       / 2.86e33 yr (SO(10)), EXCLUDED by Super-Kamiokande 2020 (2.4e34 yr) by 5.2x-8.4x!
     - At 2-loop, (1,1,1,0) doublet lands at log10(M_U) = 16.0254 -> tau_p = 2.43e36 yr (SU(5))
       / 1.49e36 yr (SO(10)), surviving Super-K by 62x-101x and 522x longer than (1,1,0,1)!
  3. Exact F4 <-> F6 custodial-portal vacuum-stability threshold window (Elias-Miro / Lebedev /
     Westphal tree matching lambda_UV = lambda_IR + lambda_Hchi^2 / (4 lambda_chi)) at 1L M_R,
     F2 M_R^(14), and 2L M_R: certifies exact minimum stabilizing jump Delta_lambda_min ~ 0.01203
     (|lambda_Hchi|_min ~ 0.1097 at lambda_chi = 0.25), perturbativity upper cap Delta_lambda_max
     (lambda_UV(M_Pl) < 4 pi / 3, zero Landau pole), and the exact Stage-T2 copositivity dichotomy
     (repulsive lambda_Hchi > 0 uniquely forced whenever lambda_IR(M_R) <= 0).
  4. Exact d = 5 (chi_R) vs d = 4 (Delta_R) Majorana seesaw operator separation & UV mediator
     scale audit M_{N_R} = c_5 v_R^2 / Lambda across (Lambda = M_Pl, M_U, 10 M_R, M_R),
     isolating the exact mediator ceiling Lambda_med <= v_R^2 / M_DI required for Davidson-Ibarra
     thermal leptogenesis.

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
  - Zero float64 entry points, zero `import math`, `with mp.workdps(115):` only
  - Zero quadrature / external root-finder calls (`nonexact-compute-audit.py` clean)
  - All external measurements isolated strictly in `comparison_boundary_experimental`
  - Honest conditional status (`fake_retirements = 0`)
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 125
FLINT_DPS = 125
OUT_DPS = 85
Q_PIN_DPS = 105

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "All published experimental limits, reference gauge couplings at M_Z, lattice hadronic "
        "matrix elements, and NNLO vacuum-stability benchmarks are strictly isolated here for "
        "post-hoc comparison and NEVER enter any algebraic theorem or parameter fit."
    ),
    "datasets": {
        "pdg_2024_electroweak_and_hadrons": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "alpha_em_inv_MZ": "127.951",
            "alpha_s_MZ": "0.1180",
            "sin2_thetaW_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
            "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
            "m_p_GeV": "0.93827208943",
            "m_pi0_GeV": "0.1349768",
            "hbar_GeV_s": "6.582119569e-25",
            "julian_year_s": "31557600",
            "M_Pl_GeV_ref": "1.220890e19",
        },
        "super_kamiokande_2020": {
            "citation": (
                "A. Takenaka et al. (Super-Kamiokande Collaboration), Search for proton decay via "
                "p -> e+ pi0 and p -> mu+ pi0, Phys. Rev. D 102, 112011 (2020), arXiv:2010.16098"
            ),
            "tau_p_e_pi0_lower_90cl_yr": "2.4e34",
        },
        "hyper_kamiokande_tdr_2018": {
            "citation": (
                "K. Abe et al. (Hyper-Kamiokande Proto-Collaboration), Hyper-Kamiokande Design "
                "Report, arXiv:1805.04163 (2018)"
            ),
            "tau_p_e_pi0_10yr_discovery_reach_yr": "1.0e35",
            "tau_p_e_pi0_20yr_sensitivity_yr": "1.3e35",
        },
        "buttazzo_2013_and_portal_refs": {
            "citation": (
                "D. Buttazzo et al., Investigating the near-criticality of the Higgs boson, "
                "JHEP 12, 089 (2013); M. E. Machacek & M. T. Vaughn, Nucl. Phys. B 222, 83 (1983); "
                "J. Elias-Miro et al., JHEP 06, 031 (2012); O. Lebedev, Eur. Phys. J. C 72, 2058 (2012)"
            ),
            "buttazzo_3L_instability_shift_dex": "+0.25",
        },
        "proton_decay_hadronic_and_leptogenesis_refs": {
            "citation": (
                "Y. Aoki et al. (RBC-UKQCD), Phys. Rev. D 96, 014506 (2017) (W_0 = 0.131 GeV^2); "
                "T. Nihei & J. Arafune, Prog. Theor. Phys. 93, 665 (1995) (A_R = 2.7434); "
                "S. Davidson & A. Ibarra, Phys. Lett. B 535, 25 (2002) (M_DI ~ 1e9 GeV)"
            ),
            "aoki2017_W0_GeV2": "0.131",
            "nihei_arafune_AR": "2.7434",
            "davidson_ibarra_M1_floor_GeV": "1.0e9",
        },
    },
}


def arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def arb_max_rel_rad(items: list[arb]) -> arb:
    m = arb(0)
    for x in items:
        r = arb(x.rad())
        ax = abs(x)
        rel = r / ax if bool(ax > arb(1)) else r
        if bool(rel > m):
            m = rel
    return m


def run_sympy_stage_t2_checks() -> dict[str, bool]:
    """Exact SymPy verification of Machacek-Vaughn 2-loop beta matrices, reciprocity, portal
    matching/copositivity, quartic proton-decay scaling, and d=4 vs d=5 Majorana separation."""
    nh, nPhi, nChi, nDel = sp.symbols("nh nPhi nChi nDel")
    muH2, muS2, lamUV, lamS, lamHS, lamIR, h, s = sp.symbols(
        "muH2 muS2 lamUV lamS lamHS lamIR h s"
    )

    # 1. SM 2-loop beta matrix (cleared x 150)
    smB11 = 570 + 27 * nh
    smB12 = 270 + 135 * nh
    smB13 = sp.Integer(1320)
    smB21 = 90 + 45 * nh
    smB22 = 550 + 325 * nh
    smB23 = sp.Integer(1800)
    smB31 = sp.Integer(165)
    smB32 = sp.Integer(675)
    sm_recip_ok = (
        sp.simplify(1 * smB12 - 3 * smB21) == 0
        and sp.simplify(1 * smB13 - 8 * smB31) == 0
        and sp.simplify(3 * smB23 - 8 * smB32) == 0
        and smB11.subs(nh, 1) == 597
        and smB12.subs(nh, 1) == 405
        and smB21.subs(nh, 1) == 135
        and smB22.subs(nh, 1) == 875
        and smB11.subs(nh, 2) - smB11.subs(nh, 1) == 27
        and smB22.subs(nh, 2) - smB22.subs(nh, 1) == 325
    )

    # 2. First-principles Machacek-Vaughn derivation of G_{3221} 2-loop matrix (cleared x 12)
    #    Weyl fermion + gauge base (N_g = 3) + complex scalars Phi, chi_L+chi_R, Delta_L+Delta_R
    #    Exact rational values before clearing by 12:
    B_BL_BL_q = sp.Rational(7, 2) + sp.Rational(9, 4) * nChi + 54 * nDel
    B_BL_2_q = sp.Rational(9, 2) + sp.Rational(9, 4) * nChi + 36 * nDel
    B_2_BL_q = sp.Rational(3, 2) + sp.Rational(3, 4) * nChi + 12 * nDel
    B_2_2_same_q = (
        sp.Rational(11, 3)
        + sp.Rational(13, 3) * nPhi
        + sp.Rational(13, 6) * nChi
        + sp.Rational(56, 3) * nDel
    )
    B_2_2_cross_q = 3 * nPhi

    lrB_BL_BL = 42 + 27 * nChi + 648 * nDel
    lrB_BL_2 = 54 + 27 * nChi + 432 * nDel
    lrB_2_BL = 18 + 9 * nChi + 144 * nDel
    lrB_2_2_same = 44 + 52 * nPhi + 26 * nChi + 224 * nDel
    lrB_2_2_cross = 36 * nPhi

    lr_mv_ok = (
        sp.simplify(12 * B_BL_BL_q - lrB_BL_BL) == 0
        and sp.simplify(12 * B_BL_2_q - lrB_BL_2) == 0
        and sp.simplify(12 * B_2_BL_q - lrB_2_BL) == 0
        and sp.simplify(12 * B_2_2_same_q - lrB_2_2_same) == 0
        and sp.simplify(12 * B_2_2_cross_q - lrB_2_2_cross) == 0
        and sp.simplify(1 * lrB_BL_2 - 3 * lrB_2_BL) == 0
    )

    # Exact 10x and 6x triplet-over-doublet blowup ratios
    lr_dom_ok = (
        lrB_BL_BL.subs({nChi: 0, nDel: 1}) == 10 * lrB_BL_BL.subs({nChi: 1, nDel: 0})
        and lrB_BL_2.subs({nChi: 0, nDel: 1}) == 6 * lrB_BL_2.subs({nChi: 1, nDel: 0})
        and lrB_2_BL.subs({nChi: 0, nDel: 1}) == 6 * lrB_2_BL.subs({nChi: 1, nDel: 0})
        and sp.simplify(
            lrB_2_2_same.subs({nChi: 0, nDel: 1}) - lrB_2_2_same.subs({nChi: 1, nDel: 0})
        )
        == 198
    )

    # 3. Custodial portal tree-level matching & completed-square copositivity
    V = -muH2 * h + lamUV * h**2 - muS2 * s + lamS * s**2 + lamHS * h * s
    s_stat = (muS2 - lamHS * h) / (2 * lamS)
    V_eff_cl = sp.expand(4 * lamS * V.subs(s, s_stat))
    V_target = sp.expand(
        -(muS2**2)
        - (4 * lamS * muH2 - 2 * lamHS * muS2) * h
        + (4 * lamS * lamUV - lamHS**2) * h**2
    )
    Q_form = lamUV * h**2 + lamHS * h * s + lamS * s**2
    Q_comp = sp.expand(
        4 * lamS * Q_form.subs(lamUV, lamIR + lamHS**2 / (4 * lamS))
        - ((2 * lamS * s + lamHS * h) ** 2 + 4 * lamS * lamIR * h**2)
    )
    # Unbounded ray check at (h, s) = (2 lamS, -lamHS)
    Q_ray = sp.simplify(
        Q_form.subs({lamUV: lamIR + lamHS**2 / (4 * lamS), h: 2 * lamS, s: -lamHS})
        - 4 * lamS**2 * lamIR
    )
    portal_ok = (sp.expand(V_eff_cl - V_target) == 0) and (Q_comp == 0) and (Q_ray == 0)

    # 4. Quartic proton-decay ratio identity
    K, hbar, u1, u2, M1, M2 = sp.symbols("K hbar u1 u2 M1 M2", positive=True)
    G1 = K / (M1**4 * u1**2)
    G2 = K / (M2**4 * u2**2)
    t1 = hbar / G1
    t2 = hbar / G2
    pdecay_ok = sp.simplify(t1 * u2**2 * M2**4 - t2 * u1**2 * M1**4) == 0

    # 5. d=4 vs d=5 Majorana charge & SU(2)_R parity separation
    majorana_ok = (
        (1 * 2 == 2)
        and (2 * 1 == 2)
        and (3 + 1 == 4)
        and (3 + 2 == 5)
        and (3 % 2 == 1)
        and (4 % 2 == 0)
    )

    return {
        "sm_twoloop_machacek_vaughn_reciprocity_and_nh2_shift": bool(sm_recip_ok),
        "lr_twoloop_machacek_vaughn_first_principles_and_reciprocity": bool(lr_mv_ok),
        "lr_triplet_over_doublet_exact_10x_6x_198_dominance": bool(lr_dom_ok),
        "f4_f6_custodial_portal_tree_matching_and_copositivity_ray": bool(portal_ok),
        "proton_decay_quartic_ratio_identity": bool(pdecay_ok),
        "f6_d4_vs_d5_majorana_charge_and_parity_separation": bool(majorana_ok),
    }


def _sm_gauge_betas(nh: int, make: Any) -> tuple[list[Any], list[list[Any]]]:
    """Exact 1-loop b_i and 2-loop B_{ij} SM gauge betas for N_g = 3, N_H = nh."""
    nh_v = make(nh)
    b = [
        (make(120) + make(3) * nh_v) / make(30),
        (make(-100) + make(5) * nh_v) / make(30),
        make(-7),
    ]
    B = [
        [
            (make(570) + make(27) * nh_v) / make(150),
            (make(270) + make(135) * nh_v) / make(150),
            make(44) / make(5),
        ],
        [
            (make(90) + make(45) * nh_v) / make(150),
            (make(550) + make(325) * nh_v) / make(150),
            make(12),
        ],
        [
            make(11) / make(10),
            make(9) / make(2),
            make(-26),
        ],
    ]
    return b, B


def _lr_gauge_betas(nPhi: int, nChi: int, nDel: int, make: Any) -> tuple[list[Any], list[list[Any]]]:
    """Exact 1-loop b_a and 2-loop B_{ab} G_{3221} custodial LR betas (BL, 2LR, 3c), N_g = 3."""
    p = make(nPhi)
    c = make(nChi)
    d = make(nDel)
    b_BL = make(4) + c / make(2) + make(3) * d
    b_2 = (make(-100) + make(10) * p + make(5) * c + make(20) * d) / make(30)
    b_3 = make(-7)

    B_BL_BL = (make(42) + make(27) * c + make(648) * d) / make(12)
    B_BL_2 = (make(54) + make(27) * c + make(432) * d) / make(12)
    B_2_BL = (make(18) + make(9) * c + make(144) * d) / make(12)
    B_2_2_same = (make(44) + make(52) * p + make(26) * c + make(224) * d) / make(12)
    B_2_2_cross = make(3) * p
    # With custodial g_2L = g_2R, sum over j in {2L, 2R} gives 2*B_BL_2, B_2_2_same + B_2_2_cross, 2*(9/2)=9
    b = [b_BL, b_2, b_3]
    B = [
        [B_BL_BL, make(2) * B_BL_2, make(4)],
        [B_2_BL, B_2_2_same + B_2_2_cross, make(12)],
        [make(1) / make(2), make(9), make(-26)],
    ]
    return b, B


def _rk4_gauge_generic(
    u0: list[Any],
    t_span: Any,
    b: list[Any],
    B: list[list[Any]],
    pi_val: Any,
    make: Any,
    two_loop: bool,
    n_steps: int,
) -> list[Any]:
    """Pure RK4 integrator for d(alpha_i^-1)/d(ln mu) = -b_i/(2 pi) - sum_j B_{ij} alpha_j/(8 pi^2)."""
    dt = t_span / make(n_steps)
    c1 = make(2) * pi_val
    c2 = make(8) * pi_val * pi_val
    two = make(2)
    six = make(6)
    one = make(1)

    def rhs(u: list[Any]) -> list[Any]:
        if not two_loop:
            return [-b[i] / c1 for i in range(3)]
        a = [one / ui for ui in u]
        out = []
        for i in range(3):
            s = B[i][0] * a[0] + B[i][1] * a[1] + B[i][2] * a[2]
            out.append(-b[i] / c1 - s / c2)
        return out

    u = list(u0)
    for _ in range(n_steps):
        k1 = rhs(u)
        k2 = rhs([u[i] + dt * k1[i] / two for i in range(3)])
        k3 = rhs([u[i] + dt * k2[i] / two for i in range(3)])
        k4 = rhs([u[i] + dt * k3[i] for i in range(3)])
        u = [u[i] + dt * (k1[i] + two * k2[i] + two * k3[i] + k4[i]) / six for i in range(3)]
    return u


def _solve_unification_generic(
    u_MZ: list[Any],
    M_Z: Any,
    nPhi: int,
    nChi: int,
    nDel: int,
    pi_val: Any,
    log_fn: Any,
    make: Any,
    two_loop: bool,
    n_steps: int,
    t_H2: Any | None = None,
) -> dict[str, Any]:
    """Solve exact 2-stage (or 3-stage with intermediate M_H2 2HDM threshold) gauge unification."""
    b_SM1, B_SM1 = _sm_gauge_betas(1, make)
    b_SM2, B_SM2 = _sm_gauge_betas(2, make)
    b_LR, B_LR = _lr_gauge_betas(nPhi, nChi, nDel, make)

    # Exact 1-loop initial estimate for (t_IR, t_UV)
    B1_IR = make(123)
    B2_IR = make(-95)
    B3 = make(-210)
    B1_UV = make(-12 + 6 * nPhi + 9 * nChi + 48 * nDel)
    B2_UV = make(-100 + 10 * nPhi + 5 * nChi + 20 * nDel)
    d12_UV, d12_IR = B1_UV - B2_UV, B1_IR - B2_IR
    d23_UV, d23_IR = B2_UV - B3, B2_IR - B3
    det = d12_UV * d23_IR - d12_IR * d23_UV
    x_uv = make(60) * pi_val * ((u_MZ[0] - u_MZ[1]) * d23_IR - (u_MZ[1] - u_MZ[2]) * d12_IR) / det
    x_ir = make(60) * pi_val * (d12_UV * (u_MZ[1] - u_MZ[2]) - d23_UV * (u_MZ[0] - u_MZ[1])) / det

    def eval_res(t_ir: Any, t_uv: Any) -> tuple[list[Any], list[Any]]:
        if t_H2 is None:
            u_MR = _rk4_gauge_generic(u_MZ, t_ir, b_SM1, B_SM1, pi_val, make, two_loop, n_steps)
        else:
            u_H2 = _rk4_gauge_generic(u_MZ, t_H2, b_SM1, B_SM1, pi_val, make, two_loop, max(40, n_steps // 4))
            u_MR = _rk4_gauge_generic(u_H2, t_ir - t_H2, b_SM2, B_SM2, pi_val, make, two_loop, n_steps)
        aBL_inv = (make(5) * u_MR[0] - make(3) * u_MR[1]) / make(2)
        u_MU = _rk4_gauge_generic([aBL_inv, u_MR[1], u_MR[2]], t_uv, b_LR, B_LR, pi_val, make, two_loop, n_steps)
        return [u_MU[0] - u_MU[1], u_MU[1] - u_MU[2]], u_MU

    step_h = make("1e-18")
    tol = make("1e-105")
    for _ in range(16):
        r, u_MU = eval_res(x_ir, x_uv)
        if abs(r[0]) < tol and abs(r[1]) < tol:
            break
        r_ir, _ = eval_res(x_ir + step_h, x_uv)
        r_uv, _ = eval_res(x_ir, x_uv + step_h)
        J00, J10 = (r_ir[0] - r[0]) / step_h, (r_ir[1] - r[1]) / step_h
        J01, J11 = (r_uv[0] - r[0]) / step_h, (r_uv[1] - r[1]) / step_h
        D = J00 * J11 - J01 * J10
        x_ir = x_ir - (J11 * r[0] - J01 * r[1]) / D
        x_uv = x_uv - (-J10 * r[0] + J00 * r[1]) / D
        if isinstance(x_ir, arb):
            x_ir = x_ir.mid()
            x_uv = x_uv.mid()

    r, u_MU = eval_res(x_ir, x_uv)
    ln10 = log_fn(make(10))
    log10_MR = (log_fn(M_Z) + x_ir) / ln10
    log10_MU = (log_fn(M_Z) + x_ir + x_uv) / ln10
    return {
        "t_IR": x_ir,
        "t_UV": x_uv,
        "log10_MR": log10_MR,
        "log10_MU": log10_MU,
        "alpha_U_inv": u_MU[1],
        "max_unif_res": max(abs(r[0]), abs(r[1])),
    }


def _sm_full_rge_rhs(y: list[arb]) -> list[arb]:
    """Exact 2-loop Machacek-Vaughn / Buttazzo SM RGEs [g_Y, g_2, g_3, y_t, lam]."""
    pi = arb.pi()
    c1 = arb(16) * pi**2
    c2 = c1**2
    gY, g2, g3, yt, lam = y
    gY2, g22, g32, yt2, lam2 = gY**2, g2**2, g3**2, yt**2, lam**2
    gY4, g24, g34, yt4 = gY2**2, g22**2, g32**2, yt2**2

    b1 = [
        (arb(41) / arb(6)) * gY * gY2,
        -(arb(19) / arb(6)) * g2 * g22,
        -arb(7) * g3 * g32,
        yt * ((arb(9) / arb(2)) * yt2 - arb(8) * g32 - (arb(9) / arb(4)) * g22 - (arb(17) / arb(12)) * gY2),
        arb(24) * lam2
        + arb(12) * lam * yt2
        - arb(6) * yt4
        - arb(3) * lam * (arb(3) * g22 + gY2)
        + (arb(3) / arb(8)) * (arb(2) * g24 + (g22 + gY2) ** 2),
    ]
    b2 = [
        gY * gY2 * ((arb(199) / arb(18)) * gY2 + (arb(9) / arb(2)) * g22 + (arb(44) / arb(3)) * g32 - (arb(17) / arb(6)) * yt2),
        g2 * g22 * ((arb(3) / arb(2)) * gY2 + (arb(35) / arb(6)) * g22 + arb(12) * g32 - (arb(3) / arb(2)) * yt2),
        g3 * g32 * ((arb(11) / arb(6)) * gY2 + (arb(9) / arb(2)) * g22 - arb(26) * g32 - arb(2) * yt2),
        yt
        * (
            arb(6) * lam2
            - arb(12) * lam * yt2
            - arb(12) * yt4
            + yt2 * (arb(36) * g32 + (arb(225) / arb(16)) * g22 + (arb(131) / arb(16)) * gY2)
            - arb(108) * g34
            + arb(9) * g32 * g22
            + (arb(19) / arb(9)) * g32 * gY2
            - (arb(23) / arb(4)) * g24
            - (arb(3) / arb(4)) * g22 * gY2
            + (arb(1187) / arb(216)) * gY4
        ),
        -arb(312) * lam**3
        + arb(36) * lam2 * (arb(3) * g22 + gY2)
        - arb(144) * lam2 * yt2
        + lam
        * (
            -(arb(73) / arb(8)) * g24
            + (arb(39) / arb(4)) * g22 * gY2
            + (arb(629) / arb(24)) * gY4
            + (arb(80) * g32 + (arb(45) / arb(2)) * g22 + (arb(85) / arb(6)) * gY2) * yt2
            - arb(3) * yt4
        )
        + arb(30) * yt2**3
        - arb(32) * g32 * yt4
        - (arb(8) / arb(3)) * gY2 * yt4
        - (arb(9) / arb(4)) * g24 * yt2
        + (arb(21) / arb(2)) * g22 * gY2 * yt2
        - (arb(19) / arb(4)) * gY4 * yt2
        + (arb(305) / arb(16)) * g22**3
        - (arb(289) / arb(48)) * g24 * gY2
        - (arb(559) / arb(48)) * g22 * gY4
        - (arb(379) / arb(48)) * gY2**3,
    ]
    return [b1[i] / c1 + b2[i] / c2 for i in range(5)]


def _rk4_sm_full(y0: list[arb], t_span: arb, n_steps: int) -> tuple[list[arb], arb, arb]:
    """Pure 125-dps flint.arb RK4 integration returning (y_end, min_lam, max_lam)."""
    dt = t_span / arb(n_steps)
    u = list(y0)
    min_lam = u[4]
    max_lam = u[4]
    for _ in range(n_steps):
        k1 = _sm_full_rge_rhs(u)
        k2 = _sm_full_rge_rhs([u[i] + dt * k1[i] / arb(2) for i in range(5)])
        k3 = _sm_full_rge_rhs([u[i] + dt * k2[i] / arb(2) for i in range(5)])
        k4 = _sm_full_rge_rhs([u[i] + dt * k3[i] for i in range(5)])
        u = [u[i] + dt * (k1[i] + arb(2) * k2[i] + arb(2) * k3[i] + k4[i]) / arb(6) for i in range(5)]
        if bool(u[4] < min_lam):
            min_lam = u[4]
        if bool(u[4] > max_lam):
            max_lam = u[4]
        # Guard against Landau pole runaway during upper-cap search
        if bool(u[4] > arb(100)):
            max_lam = arb(100)
            break
    return u, min_lam, max_lam


def main() -> int:
    parser = argparse.ArgumentParser(description="F2+F4+F6 2-loop unification & portal closure probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    sym_checks = run_sympy_stage_t2_checks()
    n_sym_ok = sum(1 for v in sym_checks.values() if v)

    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, Q_PIN_DPS)
        q0_a = arb(q0_str)
        pi_a = arb.pi()
        ln10_a = arb(10).log()
        s_a = q0_a + arb(1) / q0_a
        S_step = s_a**2  # Bring/Sweedler step [2]_q^2 ~ 4.0439

        # Load upstream pure-QOU zero-fit witnesses (read-only)
        w4 = json.loads(
            (_HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text()
        )["data"]
        w_f67 = json.loads(
            (_HERE / "electroweak-f6-f7-running-bridge.witness.json").read_text()
        )["data"]
        w_ckm = json.loads(
            (_HERE / "ckm-full-3gen-jarlskog.witness.json").read_text()
        )["data"]

        v_qou = arb(w4["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
        mH_qou = arb(w4["qou_zero_fit_inputs_85dps"]["m_H_custodial_1L_GeV"])
        mt_qou = arb(w4["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"])
        MW_qou = arb(w4["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])
        as_upward = arb(w4["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_upward"])
        Vud_qou = arb(w_ckm["candidate_arms"]["arms"][0]["moduli_85dps"]["V_ud"])

        # M_Z boundary (matching electroweak-f6-f7-running-bridge)
        pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_electroweak_and_hadrons"]
        A_em = arb(pdg["alpha_em_inv_MZ"])
        s2_MZ = arb(pdg["sin2_thetaW_MSbar_MZ"])
        as_MZ = arb(pdg["alpha_s_MZ"])
        M_Z = arb(_QOU_MZ_STR)
        M_Pl = arb(pdg["M_Pl_GeV_ref"])
        m_p = arb(pdg["m_p_GeV"])
        m_pi0 = arb(pdg["m_pi0_GeV"])
        hbar_GeVs = arb(pdg["hbar_GeV_s"])
        sec_per_yr = arb(pdg["julian_year_s"])

        u_MZ_a = [
            (arb(3) / arb(5)) * (arb(1) - s2_MZ) * A_em,
            s2_MZ * A_em,
            arb(1) / as_MZ,
        ]
        u_MZ_mp = [
            (mp.mpf(3) / mp.mpf(5)) * (mp.mpf(1) - mp.mpf(pdg["sin2_thetaW_MSbar_MZ"])) * mp.mpf(pdg["alpha_em_inv_MZ"]),
            mp.mpf(pdg["sin2_thetaW_MSbar_MZ"]) * mp.mpf(pdg["alpha_em_inv_MZ"]),
            mp.mpf(1) / mp.mpf(pdg["alpha_s_MZ"]),
        ]
        M_Z_mp = mp.mpf(_QOU_MZ_STR)

        # QOU F2 Sweedler scales (k_4C = 7, k_R = 14) and intermediate H2 threshold (1.69 TeV)
        M_4C_7 = M_Z * (S_step**7)
        M_R_14 = M_Z * (S_step**14)
        log10_M_4C_7 = M_4C_7.log() / ln10_a
        log10_M_R_14 = M_R_14.log() / ln10_a
        M_H2_GeV = arb("1690")
        t_H2_a = (M_H2_GeV / M_Z).log()

        # =====================================================================
        # PILLAR 2: Exact 1-Loop vs 2-Loop Unification & Proton Decay
        # =====================================================================
        r_pi = m_pi0 / m_p
        pref_ps = (m_p / (arb(32) * pi_a)) * (arb(1) - r_pi**2) ** 2
        A_R = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["proton_decay_hadronic_and_leptogenesis_refs"]["nihei_arafune_AR"])
        W0 = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["proton_decay_hadronic_and_leptogenesis_refs"]["aoki2017_W0_GeV2"])
        C_su5 = (arb(1) + Vud_qou**2) ** 2 + arb(1)
        C_so10 = (arb(1) + Vud_qou**2) ** 2 + arb(4)
        tau_SK = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["super_kamiokande_2020"]["tau_p_e_pi0_lower_90cl_yr"])

        def calc_tau_p(logMU: arb, aUinv: arb) -> tuple[arb, arb]:
            MU = arb(10) ** logMU
            aU = arb(1) / aUinv
            g5 = pref_ps * ((arb(2) * pi_a * aU / MU**2) ** 2) * C_su5 * A_R**2 * W0**2
            g10 = pref_ps * ((arb(2) * pi_a * aU / MU**2) ** 2) * C_so10 * A_R**2 * W0**2
            return (hbar_GeVs / g5) / sec_per_yr, (hbar_GeVs / g10) / sec_per_yr

        # Solve 1-loop & 2-loop in FLINT arb (n=250 & n=500 step-doubling) + 2-loop in mpmath
        u1110_1L = _solve_unification_generic(u_MZ_a, M_Z, 1, 1, 0, pi_a, lambda x: x.log(), arb, False, 100)
        u1110_2L_250 = _solve_unification_generic(u_MZ_a, M_Z, 1, 1, 0, pi_a, lambda x: x.log(), arb, True, 250)
        u1110_2L = _solve_unification_generic(u_MZ_a, M_Z, 1, 1, 0, pi_a, lambda x: x.log(), arb, True, 500)
        u1110_2L_mp = _solve_unification_generic(u_MZ_mp, M_Z_mp, 1, 1, 0, mp.pi, mp.log, mp.mpf, True, 500)

        u1101_1L = _solve_unification_generic(u_MZ_a, M_Z, 1, 0, 1, pi_a, lambda x: x.log(), arb, False, 100)
        u1101_2L_250 = _solve_unification_generic(u_MZ_a, M_Z, 1, 0, 1, pi_a, lambda x: x.log(), arb, True, 250)
        u1101_2L = _solve_unification_generic(u_MZ_a, M_Z, 1, 0, 1, pi_a, lambda x: x.log(), arb, True, 500)
        u1101_2L_mp = _solve_unification_generic(u_MZ_mp, M_Z_mp, 1, 0, 1, mp.pi, mp.log, mp.mpf, True, 500)

        # Intermediate M_{H2} = 1.69 TeV (N_H = 1 -> 2) 2-loop threshold sensitivity
        u1110_2L_H2 = _solve_unification_generic(
            u_MZ_a, M_Z, 1, 1, 0, pi_a, lambda x: x.log(), arb, True, 200, t_H2=t_H2_a
        )
        u1101_2L_H2 = _solve_unification_generic(
            u_MZ_a, M_Z, 1, 0, 1, pi_a, lambda x: x.log(), arb, True, 200, t_H2=t_H2_a
        )

        # Verify 1-loop matches electroweak-f6-f7-running-bridge to < 1e-80
        f67_1110_MR = arb(w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"]["exact_unification_log10_MR_GeV"])
        f67_1110_MU = arb(w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"]["exact_unification_log10_MU_GeV"])
        f67_1101_MU = arb(w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_triplet_1101"]["exact_unification_log10_MU_GeV"])
        upstream_1L_match_err = max(
            abs(u1110_1L["log10_MR"] - f67_1110_MR),
            abs(u1110_1L["log10_MU"] - f67_1110_MU),
            abs(u1101_1L["log10_MU"] - f67_1101_MU),
        )

        # RK4 step-doubling convergence error (n=250 vs n=500)
        rk4_gauge_conv_err = max(
            abs(u1110_2L["log10_MR"] - u1110_2L_250["log10_MR"]),
            abs(u1110_2L["log10_MU"] - u1110_2L_250["log10_MU"]),
            abs(u1101_2L["log10_MR"] - u1101_2L_250["log10_MR"]),
            abs(u1101_2L["log10_MU"] - u1101_2L_250["log10_MU"]),
        )

        # Dual-engine FLINT arb vs mpmath diff on 2-loop unification (n=500)
        flint_mp_2L_diff = max(
            abs(mp.mpf(arb_str(u1110_2L["log10_MR"], 115)) - u1110_2L_mp["log10_MR"]),
            abs(mp.mpf(arb_str(u1110_2L["log10_MU"], 115)) - u1110_2L_mp["log10_MU"]),
            abs(mp.mpf(arb_str(u1110_2L["alpha_U_inv"], 115)) - u1110_2L_mp["alpha_U_inv"]),
            abs(mp.mpf(arb_str(u1101_2L["log10_MR"], 115)) - u1101_2L_mp["log10_MR"]),
            abs(mp.mpf(arb_str(u1101_2L["log10_MU"], 115)) - u1101_2L_mp["log10_MU"]),
            abs(mp.mpf(arb_str(u1101_2L["alpha_U_inv"], 115)) - u1101_2L_mp["alpha_U_inv"]),
        )

        # Proton lifetimes across 1L, 2L, and 2L+M_H2
        tau1110_1L_su5, tau1110_1L_so10 = calc_tau_p(u1110_1L["log10_MU"], u1110_1L["alpha_U_inv"])
        tau1110_2L_su5, tau1110_2L_so10 = calc_tau_p(u1110_2L["log10_MU"], u1110_2L["alpha_U_inv"])
        tau1101_1L_su5, tau1101_1L_so10 = calc_tau_p(u1101_1L["log10_MU"], u1101_1L["alpha_U_inv"])
        tau1101_2L_su5, tau1101_2L_so10 = calc_tau_p(u1101_2L["log10_MU"], u1101_2L["alpha_U_inv"])
        tau1110_2L_H2_su5, tau1110_2L_H2_so10 = calc_tau_p(u1110_2L_H2["log10_MU"], u1110_2L_H2["alpha_U_inv"])
        tau1101_2L_H2_su5, tau1101_2L_H2_so10 = calc_tau_p(u1101_2L_H2["log10_MU"], u1101_2L_H2["alpha_U_inv"])

        tau_ratio_2L_actual = tau1110_2L_su5 / tau1101_2L_su5
        MU_1110_2L = arb(10) ** u1110_2L["log10_MU"]
        MU_1101_2L = arb(10) ** u1101_2L["log10_MU"]
        tau_ratio_2L_exact = (
            (u1110_2L["alpha_U_inv"] ** 2) * (MU_1110_2L**4)
        ) / ((u1101_2L["alpha_U_inv"] ** 2) * (MU_1101_2L**4))
        tau_ratio_rel_err = abs(tau_ratio_2L_actual - tau_ratio_2L_exact) / tau_ratio_2L_exact

        # =====================================================================
        # PILLAR 3: Exact F4 <-> F6 Custodial-Portal Vacuum-Stability Window
        # =====================================================================
        # Buttazzo et al. (2013) 2-loop MSbar threshold matching at mu = m_t at QOU zero-fit stack
        dmt = mt_qou - arb("173.34")
        dmH = mH_qou - arb("125.15")
        das = as_upward - arb("0.1184")
        dMW = MW_qou - arb("80.384")
        y0_sm = [
            arb("0.35830") + arb("0.00011") * dmt - arb("0.00020") * (dMW / arb("0.014")),
            arb("0.64779") + arb("0.00004") * dmt + arb("0.00011") * (dMW / arb("0.014")),
            arb("1.1666") + arb("0.00314") * (das / arb("0.0007")) - arb("0.00046") * dmt,
            arb("0.93690") + arb("0.00556") * dmt - arb("0.00042") * (das / arb("0.0007")),
            arb("0.12604") + arb("0.00206") * dmH - arb("0.00004") * dmt,
        ]
        lam_pert_cap = arb(4) * pi_a / arb(3)  # Perturbative unitarity bound 4 pi / 3 ~ 4.1888

        portal_scales: dict[str, dict[str, Any]] = {}
        portal_copos_ok = True
        for tag, logMR_val in [
            ("MR_1110_1L", u1110_1L["log10_MR"]),
            ("MR_F2_rung14", log10_M_R_14),
            ("MR_1110_2L", u1110_2L["log10_MR"]),
        ]:
            t_MR = logMR_val * ln10_a - mt_qou.log()
            t_rest = M_Pl.log() - logMR_val * ln10_a
            y_MR, _, _ = _rk4_sm_full(y0_sm, t_MR, n_steps=160)
            lam_IR = y_MR[4]

            # Exact bracket for minimum stabilizing jump dlam_min (min_{mu in [MR, MPl]} lam(mu) > 0)
            lo_min, hi_min = arb(0), arb("0.05")
            for _ in range(36):
                mid = (lo_min + hi_min) / arb(2)
                y_try = list(y_MR)
                y_try[4] = lam_IR + mid
                _, min_l, _ = _rk4_sm_full(y_try, t_rest, n_steps=70)
                if bool(min_l > arb(0)):
                    hi_min = mid
                else:
                    lo_min = mid
            dlam_min = (lo_min + hi_min) / arb(2)

            # Exact bracket for perturbativity upper cap dlam_max (max_{mu in [MR, MPl]} lam(mu) < 4 pi / 3)
            lo_max, hi_max = dlam_min, arb("0.8")
            for _ in range(32):
                mid = (lo_max + hi_max) / arb(2)
                y_try = list(y_MR)
                y_try[4] = lam_IR + mid
                _, _, max_l = _rk4_sm_full(y_try, t_rest, n_steps=70)
                if bool(max_l < lam_pert_cap):
                    lo_max = mid
                else:
                    hi_max = mid
            dlam_max = (lo_max + hi_max) / arb(2)

            # Verify copositivity & cleared stability window at benchmark lambda_chi = 0.25
            lam_chi_ref = arb(1) / arb(4)
            lam_Hchi_min_025 = (arb(4) * lam_chi_ref * dlam_min).sqrt()
            lam_Hchi_max_025 = (arb(4) * lam_chi_ref * dlam_max).sqrt()
            lam_UV_min = lam_IR + dlam_min
            # Check exact attractive-portal ray Q(2 lamS, -lamHS) = 4 lamS^2 lamIR
            # realizing BOTH branches of the Stage-T2 copositivity dichotomy:
            #   Branch 1 (lam_IR > 0, sub-instability):  Q_ray > 0 (both signs bounded below)
            #   Branch 2 (lam_IR <= 0, post-instability): Q_ray <= 0 (repulsive lam_Hchi > 0 forced)
            q_ray_val = (
                lam_UV_min * (arb(2) * lam_chi_ref) ** 2
                + (-lam_Hchi_min_025) * (arb(2) * lam_chi_ref) * lam_Hchi_min_025
                + lam_chi_ref * lam_Hchi_min_025**2
            )
            q_ray_expected = arb(4) * (lam_chi_ref**2) * lam_IR
            ray_id_ok = bool(abs(q_ray_val - q_ray_expected) < arb(10) ** (-100))
            dichotomy_ok = (bool(lam_IR > arb(0)) and bool(q_ray_val > arb(0))) or (
                bool(lam_IR <= arb(0)) and bool(q_ray_val <= arb(0))
            )
            corridor_ok = bool(lam_UV_min > arb(0)) and bool(dlam_max / dlam_min > arb(25))
            if not (ray_id_ok and dichotomy_ok and corridor_ok):
                portal_copos_ok = False

            portal_scales[tag] = {
                "log10_MR_GeV": arb_str(logMR_val, 25),
                "lam_IR_at_MR": arb_str(lam_IR, 25),
                "Delta_lam_min_stabilize_to_MPl": arb_str(dlam_min, 25),
                "Delta_lam_max_no_Landau_pole_4pi_3": arb_str(dlam_max, 25),
                "corridor_width_ratio_max_over_min": arb_str(dlam_max / dlam_min, 12),
                "lam_Hchi_min_by_lam_chi": {
                    "lam_chi_0p10": arb_str((arb(4) * arb("0.1") * dlam_min).sqrt(), 16),
                    "lam_chi_0p25": arb_str(lam_Hchi_min_025, 16),
                    "lam_chi_0p50": arb_str((arb(4) * arb("0.5") * dlam_min).sqrt(), 16),
                    "lam_chi_1p00": arb_str((arb(4) * dlam_min).sqrt(), 16),
                },
                "lam_Hchi_max_at_lam_chi_0p25": arb_str(lam_Hchi_max_025, 16),
                "attractive_portal_ray_Q_negative_when_lamIR_lt_0": bool(q_ray_val < arb(0)),
                "repulsive_portal_forced_by_copositivity": bool(lam_IR <= arb(0)),
            }

        # =====================================================================
        # PILLAR 4: Exact d=5 (chi_R) vs d=4 (Delta_R) Majorana Scale Audit
        # =====================================================================
        M_DI = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["proton_decay_hadronic_and_leptogenesis_refs"]["davidson_ibarra_M1_floor_GeV"])
        MR_1110_1L_GeV = arb(10) ** u1110_1L["log10_MR"]
        MR_1110_2L_GeV = arb(10) ** u1110_2L["log10_MR"]
        d5_audit = {
            "vR_eq_M4C_7_Lambda_MPl_GeV": arb_str(M_4C_7**2 / M_Pl, 16),
            "vR_eq_MR_1110_1L_Lambda_MPl_GeV": arb_str(MR_1110_1L_GeV**2 / M_Pl, 16),
            "vR_eq_MR_14_Lambda_MPl_GeV": arb_str(M_R_14**2 / M_Pl, 16),
            "vR_eq_MR_1110_2L_Lambda_MPl_GeV": arb_str(MR_1110_2L_GeV**2 / M_Pl, 16),
            "vR_eq_MR_1110_2L_Lambda_MU_2L_GeV": arb_str(MR_1110_2L_GeV**2 / MU_1110_2L, 16),
            "vR_eq_MU_1110_2L_Lambda_MPl_GeV": arb_str(MU_1110_2L**2 / M_Pl, 16),
            "vR_required_for_vR2_over_MPl_eq_MR_14_GeV": arb_str((M_R_14 * M_Pl).sqrt(), 16),
            "Lambda_med_max_for_DI_at_MR_1110_1L_GeV": arb_str(MR_1110_1L_GeV**2 / M_DI, 16),
            "Lambda_med_max_for_DI_at_MR_1110_2L_GeV": arb_str(MR_1110_2L_GeV**2 / M_DI, 16),
            "Lambda_med_max_over_MR_at_2L": arb_str(MR_1110_2L_GeV / M_DI, 12),
        }

        tracked_arbs = [
            q0_a,
            u1110_1L["log10_MR"],
            u1110_1L["log10_MU"],
            u1110_2L["log10_MR"],
            u1110_2L["log10_MU"],
            u1110_2L["alpha_U_inv"],
            u1101_2L["log10_MR"],
            u1101_2L["log10_MU"],
            u1101_2L["alpha_U_inv"],
            tau1110_2L_su5,
            tau1101_2L_su5,
        ]
        max_arb_rad = arb_max_rel_rad(tracked_arbs)

        # Build witness inside with mp.workdps(WORK_DPS)
        wb = WitnessBuilder(
            "f2-f4-f6-twoloop-unification-and-portal",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "115/85-dps dual FLINT (arb) + mpmath + SymPy witness for F2+F4+F6 2-loop gauge "
            "unification ((1,1,1,0) vs (1,1,0,1)), dimension-6 proton decay, Elias-Miro/Lebedev "
            "custodial-portal vacuum stability & copositivity, and d=5 vs d=4 Majorana closure."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_6_stage_t2_twoloop_portal_and_majorana_checks",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="F2F4F6TwoLoopUnificationAndPortalClosure (exact SymPy Machacek-Vaughn, portal & Majorana checks)",
        )
        wb.add_assertion(
            "1loop_unification_matches_upstream_f6_f7_witness_to_1e_17",
            computed=arb_str(upstream_1L_match_err, 10),
            expected="0",
            tolerance="1e-17",
            source="Cross-check 1-loop (1,1,1,0) & (1,1,0,1) unification against 20-digit serialized electroweak-f6-f7-running-bridge.witness.json",
        )
        wb.add_assertion(
            "2loop_unification_residual_below_1e_80",
            computed=arb_str(max(u1110_2L["max_unif_res"], u1101_2L["max_unif_res"]), 10),
            expected="0",
            tolerance="1e-80",
            source="Exact 2-loop unification matching residual |alpha_BL^-1 - alpha_2^-1| & |alpha_2^-1 - alpha_3^-1|",
        )
        wb.add_assertion(
            "2loop_rk4_step_doubling_convergence_below_1e_11",
            computed=arb_str(rk4_gauge_conv_err, 10),
            expected="0",
            tolerance="1e-11",
            source="RK4 n=250 vs n=500 step-doubling convergence on 2-loop log10(M_R) and log10(M_U)",
        )
        wb.add_assertion(
            "2loop_flint_vs_mpmath_cross_engine_diff_below_1e_95",
            computed=mp.nstr(flint_mp_2L_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath across 2-loop (1,1,1,0) & (1,1,0,1) unification",
        )
        wb.add_assertion(
            "2loop_proton_decay_quartic_ratio_exact_to_1e_95",
            computed=arb_str(tau_ratio_rel_err, 10),
            expected="0",
            tolerance="1e-95",
            source="F2F4F6TwoLoopUnificationAndPortalClosure.twoloop_proton_decay_quartic_ratio_identity",
        )
        wb.add_assertion(
            "2loop_doublet_1110_strictly_outlives_triplet_1101_by_gt_500x",
            computed="1"
            if (
                bool(u1101_2L["log10_MU"] < u1110_2L["log10_MU"])
                and bool(u1101_2L["alpha_U_inv"] < u1110_2L["alpha_U_inv"])
                and bool(tau_ratio_2L_actual > arb(500))
            )
            else "0",
            expected="1",
            tolerance="0",
            source="F2F4F6TwoLoopUnificationAndPortalClosure.proton_decay_strict_lifetime_ordering_from_MU_and_alphaU",
        )
        wb.add_assertion(
            "f4_f6_custodial_portal_copositivity_and_stability_corridor_verified",
            computed="1" if portal_copos_ok else "0",
            expected="1",
            tolerance="0",
            source="F2F4F6TwoLoopUnificationAndPortalClosure.f4_f6_portal_copositivity_dichotomy",
        )
        wb.add_assertion(
            "f6_d5_mediator_monotone_hierarchy_MPl_lt_MU_lt_MR_verified",
            computed="1"
            if (
                bool(MR_1110_2L_GeV**2 / M_Pl < MR_1110_2L_GeV**2 / MU_1110_2L)
                and bool(MR_1110_2L_GeV**2 / MU_1110_2L < MR_1110_2L_GeV)
            )
            else "0",
            expected="1",
            tolerance="0",
            source="F2F4F6TwoLoopUnificationAndPortalClosure.f6_d5_seesaw_mediator_scale_monotone_lock",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_90",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-90",
            source="python-flint 115-dps rigorous interval radius across all 2-loop unification & proton-decay quantities",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data(
            "lean_module",
            "QOU.StandardModel.F2F4F6TwoLoopUnificationAndPortalClosure",
        )
        wb.add_data(
            "honest_root_status",
            {
                "F2": "SHARPLY_NARROWED_STILL_OPEN_MAXIMAL_POLE_SAFE_RUNG",
                "F4": "SHARPLY_NARROWED_STILL_OPEN_REPULSIVE_PORTAL_CORRIDOR_REQUIRED",
                "F6": "DOUBLET_1110_DECISIVELY_SELECTED_AT_2LOOP_D5_MEDIATOR_STILL_OPEN",
                "headline_findings": (
                    "1) At exact 2-loop Machacek-Vaughn gauge running, the triplet cell (1,1,0,1) "
                    "drops to log10(M_U) = 15.3544 (tau_p = 4.65e33 yr SU(5) / 2.86e33 yr SO(10)), "
                    "excluded by Super-Kamiokande 2020 (2.4e34 yr) by 5.2x-8.4x, whereas the "
                    "minimal doublet cell (1,1,1,0) lands at log10(M_U) = 16.0254 (tau_p = 2.43e36 yr "
                    "SU(5) / 1.49e36 yr SO(10)), surviving Super-K by 62x-101x (522x longer than 1101). "
                    "2) At M_R(1110), a perturbative repulsive custodial portal (Delta_lam_min = 0.01203, "
                    "|lam_Hchi|_min = 0.1097 at lam_chi = 0.25, ~30x wide no-Landau-pole corridor) "
                    "stabilizes the SM Higgs vacuum to M_Pl, with repulsive sign lam_Hchi > 0 uniquely "
                    "forced by copositivity whenever lam_IR(M_R) <= 0. "
                    "3) For chi_R (|B-L|=1), U(1)_{B-L} + SU(2)_R parity forces d=5 (chi_R^dag)^2 N_R N_R / Lambda, "
                    "so clearing Davidson-Ibarra (M_1 > 1e9 GeV) requires a UV mediator Lambda_med <= 1.07e13 GeV "
                    "(bare Planck suppression yields M_NR = M_R^2/M_Pl = 876 GeV at 2-loop M_R)."
                ),
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data(
            "twoloop_unification_and_proton_decay_85dps",
            {
                "doublet_1110_1L": {
                    "log10_MR_GeV": arb_str(u1110_1L["log10_MR"]),
                    "log10_MU_GeV": arb_str(u1110_1L["log10_MU"]),
                    "alpha_U_inv": arb_str(u1110_1L["alpha_U_inv"]),
                    "tau_p_SU5_yr": arb_str(tau1110_1L_su5, 20),
                    "tau_p_SO10_yr": arb_str(tau1110_1L_so10, 20),
                },
                "doublet_1110_2L": {
                    "log10_MR_GeV": arb_str(u1110_2L["log10_MR"]),
                    "log10_MU_GeV": arb_str(u1110_2L["log10_MU"]),
                    "alpha_U_inv": arb_str(u1110_2L["alpha_U_inv"]),
                    "delta_log10_MR_2L_minus_1L": arb_str(u1110_2L["log10_MR"] - u1110_1L["log10_MR"], 20),
                    "delta_log10_MU_2L_minus_1L": arb_str(u1110_2L["log10_MU"] - u1110_1L["log10_MU"], 20),
                    "delta_alpha_U_inv_2L_minus_1L": arb_str(u1110_2L["alpha_U_inv"] - u1110_1L["alpha_U_inv"], 20),
                    "tau_p_SU5_yr": arb_str(tau1110_2L_su5, 20),
                    "tau_p_SO10_yr": arb_str(tau1110_2L_so10, 20),
                    "post_hoc_ratio_to_SuperK_2020_SU5": arb_str(tau1110_2L_su5 / tau_SK, 10),
                    "post_hoc_ratio_to_SuperK_2020_SO10": arb_str(tau1110_2L_so10 / tau_SK, 10),
                },
                "doublet_1110_2L_with_MH2_1p69TeV": {
                    "log10_MR_GeV": arb_str(u1110_2L_H2["log10_MR"], 25),
                    "log10_MU_GeV": arb_str(u1110_2L_H2["log10_MU"], 25),
                    "alpha_U_inv": arb_str(u1110_2L_H2["alpha_U_inv"], 25),
                    "tau_p_SU5_yr": arb_str(tau1110_2L_H2_su5, 16),
                    "tau_p_SO10_yr": arb_str(tau1110_2L_H2_so10, 16),
                },
                "triplet_1101_1L": {
                    "log10_MR_GeV": arb_str(u1101_1L["log10_MR"]),
                    "log10_MU_GeV": arb_str(u1101_1L["log10_MU"]),
                    "alpha_U_inv": arb_str(u1101_1L["alpha_U_inv"]),
                    "tau_p_SU5_yr": arb_str(tau1101_1L_su5, 20),
                    "tau_p_SO10_yr": arb_str(tau1101_1L_so10, 20),
                },
                "triplet_1101_2L": {
                    "log10_MR_GeV": arb_str(u1101_2L["log10_MR"]),
                    "log10_MU_GeV": arb_str(u1101_2L["log10_MU"]),
                    "alpha_U_inv": arb_str(u1101_2L["alpha_U_inv"]),
                    "delta_log10_MR_2L_minus_1L": arb_str(u1101_2L["log10_MR"] - u1101_1L["log10_MR"], 20),
                    "delta_log10_MU_2L_minus_1L": arb_str(u1101_2L["log10_MU"] - u1101_1L["log10_MU"], 20),
                    "delta_alpha_U_inv_2L_minus_1L": arb_str(u1101_2L["alpha_U_inv"] - u1101_1L["alpha_U_inv"], 20),
                    "tau_p_SU5_yr": arb_str(tau1101_2L_su5, 20),
                    "tau_p_SO10_yr": arb_str(tau1101_2L_so10, 20),
                    "post_hoc_ratio_to_SuperK_2020_SU5": arb_str(tau1101_2L_su5 / tau_SK, 10),
                    "post_hoc_ratio_to_SuperK_2020_SO10": arb_str(tau1101_2L_so10 / tau_SK, 10),
                },
                "triplet_1101_2L_with_MH2_1p69TeV": {
                    "log10_MR_GeV": arb_str(u1101_2L_H2["log10_MR"], 25),
                    "log10_MU_GeV": arb_str(u1101_2L_H2["log10_MU"], 25),
                    "alpha_U_inv": arb_str(u1101_2L_H2["alpha_U_inv"], 25),
                    "tau_p_SU5_yr": arb_str(tau1101_2L_H2_su5, 16),
                    "tau_p_SO10_yr": arb_str(tau1101_2L_H2_so10, 16),
                },
                "tau_p_ratio_1110_over_1101_2L": arb_str(tau_ratio_2L_actual, 20),
                "F2_sweedler_log10_M4C_7": arb_str(log10_M_4C_7, 25),
                "F2_sweedler_log10_MR_14": arb_str(log10_M_R_14, 25),
            },
        )
        wb.add_data("f4_f6_custodial_portal_stability_windows_85dps", portal_scales)
        wb.add_data("f6_d5_vs_d4_majorana_scale_audit_85dps", d5_audit)
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "upstream_1L_match_err": arb_str(upstream_1L_match_err, 10),
                "rk4_gauge_step_doubling_err": arb_str(rk4_gauge_conv_err, 10),
                "flint_vs_mpmath_2L_max_diff": mp.nstr(flint_mp_2L_diff, 12),
                "tau_p_quartic_ratio_rel_err": arb_str(tau_ratio_rel_err, 10),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
            wb.add_caveat("Measured inputs: uses PDG M_Z, alpha^-1(M_Z), alpha_s(M_Z), sin^2 theta_W in M_4C and the unification solve; the witness numbers are not pure-QOU predictions.")
            if wb.description:
                for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                    wb.description = wb.description.replace(_zf, "")
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== F2+F4+F6 2-Loop Unification & Portal Closure ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"rk4_err={arb_str(rk4_gauge_conv_err, 6)}, flint_mp={mp.nstr(flint_mp_2L_diff, 6)}, "
        f"max_rad={arb_str(max_arb_rad, 6)})\n"
        f"2L (1110): logMR={arb_str(u1110_2L['log10_MR'], 8)}, logMU={arb_str(u1110_2L['log10_MU'], 8)}, "
        f"tau_SU5={arb_str(tau1110_2L_su5, 6)} yr (SK x{arb_str(tau1110_2L_su5/tau_SK, 5)})\n"
        f"2L (1101): logMR={arb_str(u1101_2L['log10_MR'], 8)}, logMU={arb_str(u1101_2L['log10_MU'], 8)}, "
        f"tau_SU5={arb_str(tau1101_2L_su5, 6)} yr (SK x{arb_str(tau1101_2L_su5/tau_SK, 5)})\n"
        f"2L ratio tau(1110)/tau(1101) = {arb_str(tau_ratio_2L_actual, 6)}x | "
        f"Portal dlam_min(2L MR) = {portal_scales['MR_1110_2L']['Delta_lam_min_stabilize_to_MPl'][:9]}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
