#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps certified flint.arb + mpmath (with mp.workdps) proton-pinned zero-fit F23 strangler derivation of heavy-light decay constants (f_D, f_Ds, f_B, f_Bs), RGI bag parameters (B_hat_Bd, B_hat_Bs), mixing ratio xi, and short-distance NLO QCD factor eta_B from QOU Cloudy-Bag Dirac cavity, QOU static Cornell Laguerre potential, QOU f_pi chiral cloud, and exact 1-loop/2-loop HQET & Delta B = 2 QCD RG matching.
"""Strangler Drain F23 (Part 2) — First-Principles QOU Heavy-Light Decay Constants
(f_D^QOU, f_Ds^QOU, f_B^QOU, f_Bs^QOU) & RGI Bag Parameters (B_hat_Bd^QOU, B_hat_Bs^QOU).

Derives heavy-light pseudoscalar decay constants and Delta B = 2 RGI bag factors directly
from QOU's own hadronic & heavy-quark witnesses (no lattice inputs fed into any prediction,
selected = "none").

Measured inputs (tier-1 remedy #11, owner ruling 2026-12-25): the PDG meson masses
M_D, M_Ds, M_B, M_Bs enter the HQET normalisation f_P = F_stat / sqrt(M_P) and the binding
Lambda-bar = M_B - m_b, and the PDG M_Z enters the running; this is not phase space only, so the
f_P are not zero-fit (row F23, External input):
  1. QOU Cloudy-Bag 1S_{1/2} Dirac cavity wavefunction at the origin |psi_q(0)|^2:
     - Bag pressure B_bag fixed by Borromean nucleon virial equilibrium 4 pi B_bag R_Bor^4 = 3 x_0
       (B_bag^{1/4} = 213.83 MeV), giving exact heavy-light cavity contraction R_HL^(0) = 3^(-1/4) R_Bor
       and exact Hellmann-Feynman pressure balance for m_s(2 GeV) = 95.84 MeV.
     - Exact rational-algebraic origin density (zero trigonometric functions, zero quadrature):
       |psi_q(0)|^2 = x^2 (2 (w - 1)(w + mR) + 1) / (4 pi R^3 (2 w (w - 1) + mR)).
     - QOU Cloudy-Bag pion/kaon-cloud SU(3) ratio from QOU f_pi = hbar_{q0} M_p = 92.966 MeV,
       GMO m_eta, and exact MIT-bag single-quark axial coupling g_bag = x_0 / (3 (x_0 - 1)) = 0.6530.
     - Exact 2-loop HQET Politzer-Wise RG running (n_f = 3 -> 4) + 1-loop Broadhurst-Grozin
       axial matching (1 - 2 alpha_s / (3 pi)) + exact Pade 1/m_Q binding resummation
       1 / (1 + bar_Lambda / m_Q), yielding (MSbar + Wave-9 bar_Lambda arm):
         f_D^QOU  = 209.84 MeV (-1.02% vs FLAG 2024),
         f_Ds^QOU = 246.61 MeV (-1.31% vs FLAG 2024),
         f_B^QOU  = 188.72 MeV (-0.67% vs FLAG 2024),
         f_Bs^QOU = 225.71 MeV (-1.99% vs FLAG 2024),
         f_B/f_D  = 0.8994 (+0.35%), f_Ds/f_D = 1.1753 (-0.30%), f_Bs/f_B = 1.1960 (-1.33%).
  2. Independent QOU Static Cornell Potential Laguerre Solver (N = 18, zero quadrature) using
     QOU Wilson string tensions sigma_{S3}, sigma_{S5b} and Wave-19 constituent masses m_u, m_s
     at the geometric HQET scale mu_geom = sqrt(m_b bar_Lambda), cross-checking all four decay
     constants across models.
  3. First-principles Delta B = 2 RGI bag parameters (B_hat_Bd^QOU, B_hat_Bs^QOU), SU(3) mixing
     ratio xi^QOU, and NLO short-distance factor eta_B^QOU:
     - Exact 2-loop NDR Delta B = 2 anomalous dimensions (gamma_0 = 4, gamma_1(n_f) = -7 + (4/9) n_f)
       giving exact rational NLO RGI constants J_5 = 5165/3174 and J_4 = 6719/3750.
     - Hadronic-scale NLO-QCD VIA at QOU scales mu_d = M_N = 938.91 MeV and
       mu_s = M_Lambda = M_N + Delta_s = 1115.96 MeV:
         B_hat_Bd^QOU = 1.3214 (+0.21 sigma vs FLAG 1.30 +/- 0.10),
         B_hat_Bs^QOU = 1.3590 (+0.15 sigma vs FLAG 1.35 +/- 0.06),
         B_hat_Bs / B_hat_Bd = 1.0285 (-0.09 sigma vs FLAG 1.032 +/- 0.038),
         xi^QOU = 1.2129 (+0.41% / +0.49 sigma vs FLAG 1.208 +/- 0.010),
         f_Bd sqrt(B_hat_Bd) = 216.94 MeV (-0.90 sigma vs FLAG 225 +/- 9 MeV),
         f_Bs sqrt(B_hat_Bs) = 263.13 MeV (-1.36 sigma vs FLAG 274 +/- 8 MeV).
     - Independent 1-loop HQET-to-QCD static matching arm B_B(m_b) = 1 - (11/3) alpha_s(m_b)/(4 pi)
       -> B_hat_B^{HQET,1L} = 1.4215, plus NLO short-distance eta_B^QOU = 0.55250 (+0.27%).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/QOUHeavyLightDecayConstantsAndBagFactors.lean

Strict provenance & precision contract:
  - Internal flint.arb precision 110 dps, cross-checked against mpmath inside `with mp.workdps(110):`,
    witness serialized at 85 dps, zero float64 literals, zero math stdlib, zero precision mutation.
  - fitted_parameters = 0, selected = "none".
  - All FLAG 2024 and PDG 2024 benchmarks reside strictly inside `comparison_boundary_experimental`
    with explicit citations, never entering any QOU prediction.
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

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 110
OUT_DPS = 85
LAGUERRE_N = 18

# Strictly isolated experimental / lattice comparison targets (NEVER used inside QOU formulas)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "citation_lattice": "FLAG 2024 Review (Aoki et al., arXiv:2411.04268, N_f = 2+1+1 averages)",
    "citation_pdg": "PDG 2024 Review of Particle Physics (Phys. Rev. D 110, 030001)",
    "citation_eta_B": "NLO QCD Delta B = 2 short-distance factor (Nucl. Phys. B 347 (1990) 491; PDG 2024)",
    "flag2024_f_D_MeV": "212.0",
    "flag2024_f_D_unc_MeV": "0.7",
    "flag2024_f_Ds_MeV": "249.9",
    "flag2024_f_Ds_unc_MeV": "0.5",
    "flag2024_f_B_MeV": "190.0",
    "flag2024_f_B_unc_MeV": "1.3",
    "flag2024_f_Bs_MeV": "230.3",
    "flag2024_f_Bs_unc_MeV": "1.3",
    "flag2024_f_Ds_over_f_D": "1.1783",
    "flag2024_f_Ds_over_f_D_unc": "0.0016",
    "flag2024_f_Bs_over_f_B": "1.209",
    "flag2024_f_Bs_over_f_B_unc": "0.005",
    "flag2024_B_Bd_hat": "1.30",
    "flag2024_B_Bd_hat_unc": "0.10",
    "flag2024_B_Bs_hat": "1.35",
    "flag2024_B_Bs_hat_unc": "0.06",
    "flag2024_B_Bs_over_B_Bd": "1.032",
    "flag2024_B_Bs_over_B_Bd_unc": "0.038",
    "flag2024_fBd_sqrtBBd_MeV": "225.0",
    "flag2024_fBd_sqrtBBd_unc_MeV": "9.0",
    "flag2024_fBs_sqrtBBs_MeV": "274.0",
    "flag2024_fBs_sqrtBBs_unc_MeV": "8.0",
    "flag2024_xi": "1.208",
    "flag2024_xi_unc": "0.010",
    "nlo_eta_B_ref": "0.551",
    "nlo_eta_B_unc": "0.002",
}

# Measured meson masses (PDG 2024, GeV): they set the HQET normalisation f_P = F_stat/sqrt(M_P) and
# Lambda-bar = M_B - m_b, so they enter the published f_P (row F23, External input; tier-1 remedy #11)
MESON_MASSES_GEV: dict[str, str] = {
    "M_D": "1.86966",
    "M_Ds": "1.96835",
    "M_B": "5.27941",
    "M_Bs": "5.36693",
    "M_Z": _NI.str("M_Z_GEV_PDG2024"),
}


def load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    return val.str(digits, radius=False)


def arb_short(val: flint.arb, digits: int = 8) -> str:
    return val.str(digits, radius=False)


def rel_pct_arb(pred: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (pred - ref) / ref


def sigma_pull_arb(pred: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (pred - ref) / unc


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Exact SymPy verification of all Stage-T2 polynomial identities matching
    QOU/StandardModel/QOUHeavyLightDecayConstantsAndBagFactors.lean."""
    x, mR, w, cB, x0, R_Bor, R_HL = sp.symbols("x mR w cB x0 R_Bor R_HL", positive=True)
    mQ, mc, mb, barLam = sp.symbols("mQ mc mb barLam", positive=True)
    f1, f2, M1, M2, p1, p2, C1, C2 = sp.symbols("f1 f2 M1 M2 p1 p2 C1 C2", positive=True)

    # 1. Exact Dirac cavity boundary elimination (x^2 = w^2 - mR^2)
    d_cav_elim = sp.simplify(
        (w**2 - mR**2) + (1 - mR - w) ** 2 - (2 * (w - 1) * (w + mR) + 1)
    )
    # 2. Exact Hellmann-Feynman cavity virial numerator
    d_hf_vir = sp.simplify(
        w * (2 * w * (w - 1) + mR) - mR * (2 * mR * (w - 1) + w) - 2 * (w**2 - mR**2) * (w - 1)
    )
    # 3. Exact 1-quark vs 3-quark cavity virial ratio
    d_hl_bor = sp.simplify(
        cB * (R_Bor**4 - 3 * R_HL**4)
        - (cB * R_Bor**4 - 3 * x0)
        + 3 * (cB * R_HL**4 - x0)
    )
    # 4. Exact heavy-light origin-density ratio cancellation
    d_hl_rat = sp.simplify(
        (12 * p1 * C1**2) * (p2 * C2**2) - (12 * p2 * C2**2) * (p1 * C1**2)
    )
    # 5. Exact Pade 1/m_Q excess over 1st-order Taylor
    d_pade_tay = sp.simplify(mQ**2 - (mQ - barLam) * (mQ + barLam) - barLam**2)
    # 6. Exact Pade mass-monotonicity gap
    d_pade_gap = sp.simplify(mb * (mc + barLam) - mc * (mb + barLam) - barLam * (mb - mc))
    # 7. Exact NLO RGI Delta B = 2 constants J_5 = 5165/3174 and J_4 = 6719/3750
    b0_5, b1_5 = sp.Rational(23, 3), sp.Rational(116, 3)
    b0_4, b1_4 = sp.Rational(25, 3), sp.Rational(154, 3)
    g0_dB2 = sp.Integer(4)
    g1_5 = -7 + sp.Rational(4, 9) * 5
    g1_4 = -7 + sp.Rational(4, 9) * 4
    J5_exact = (g0_dB2 * b1_5) / (2 * b0_5**2) - g1_5 / (2 * b0_5)
    J4_exact = (g0_dB2 * b1_4) / (2 * b0_4**2) - g1_4 / (2 * b0_4)
    d_J5 = sp.simplify(J5_exact - sp.Rational(5165, 3174))
    d_J4 = sp.simplify(J4_exact - sp.Rational(6719, 3750))
    # 8. Exact 1-loop HQET-to-QCD Delta B = 2 matching coefficient -11/3
    d_hqet_match = sp.simplify(-14 - sp.Rational(5, 8) * (-8) - 2 * sp.Rational(-8, 3) + sp.Rational(11, 3))

    defects = {
        "cavity_psi0_boundary_elimination_defect": str(d_cav_elim),
        "cavity_hellmann_feynman_virial_numerator_defect": str(d_hf_vir),
        "heavy_light_vs_nucleon_virial_cleared_defect": str(d_hl_bor),
        "heavy_light_origin_ratio_cancellation_defect": str(d_hl_rat),
        "hqet_pade_minus_taylor_identity_defect": str(d_pade_tay),
        "hqet_pade_mass_gap_identity_defect": str(d_pade_gap),
        "deltaB2_nlo_rgi_J5_5165_over_3174_defect": str(d_J5),
        "deltaB2_nlo_rgi_J4_6719_over_3750_defect": str(d_J4),
        "hqet_deltaB2_1loop_matching_minus_11_over_3_defect": str(d_hqet_match),
    }
    return {
        "total_symbolic_defects": sum(1 for v in defects.values() if v != "0"),
        "identities": defects,
    }


def _refine_cavity_eigenvalue_arb(mR: flint.arb, x0_arb: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Solve exact 1S_{1/2} Dirac cavity condition x cos(x) - (1 - mR - sqrt(x^2 + mR^2)) sin(x) = 0
    in flint.arb via analytic quadratic iteration. Returns (x, omega, residual)."""
    arb = flint.arb
    one = arb(1)
    x = x0_arb if mR == arb(0) else x0_arb + mR / arb(2)
    for _ in range(18):
        xm = x.mid()
        w = xm if mR == arb(0) else (xm * xm + mR * mR).sqrt()
        s = xm.sin()
        c = xm.cos()
        fx = xm * c - (one - mR - w) * s
        dfx = (mR + w) * c + xm * (one / w - one) * s
        x = xm - fx / dfx
    w = x if mR == arb(0) else (x * x + mR * mR).sqrt()
    res = abs(x * x.cos() - (one - mR - w) * x.sin())
    return x, w, res


def _refine_bag_equilibrium_arb(
    B_bag: flint.arb, m_q: flint.arb, R_init: flint.arb, x0_arb: flint.arb
) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]:
    """Solve exact Hellmann-Feynman heavy-light cavity pressure balance
    4 pi B_bag R^4 = 2 x^2 (w - 1) / (2 w (w - 1) + m_q R) in flint.arb.
    Returns (R_eq, x_eq, w_eq, eig_resid, pressure_resid)."""
    arb = flint.arb
    pi = arb.pi()
    one, two, four = arb(1), arb(2), arb(4)
    if m_q == arb(0):
        x_ref, _, eig_res = _refine_cavity_eigenvalue_arb(arb(0), x0_arb)
        R_eq = (x_ref / (four * pi * B_bag)) ** (one / four)
        p_res = abs(four * pi * B_bag * (R_eq**4) - x_ref)
        return R_eq, x_ref, x_ref, eig_res, p_res

    R = R_init
    for _ in range(45):
        Rm = R.mid()
        mR = m_q * Rm
        xx, ww, _ = _refine_cavity_eigenvalue_arb(mR, x0_arb)
        rhs = (two * xx * xx * (ww - one)) / (two * ww * (ww - one) + mR)
        R = (rhs / (four * pi * B_bag)) ** (one / four)
    mR = m_q * R
    xx, ww, eig_res = _refine_cavity_eigenvalue_arb(mR, x0_arb)
    rhs = (two * xx * xx * (ww - one)) / (two * ww * (ww - one) + mR)
    p_res = abs(four * pi * B_bag * (R**4) - rhs)
    return R, xx, ww, eig_res, p_res


def _cavity_origin_density_arb(R: flint.arb, x: flint.arb, w: flint.arb, mR: flint.arb) -> flint.arb:
    """Exact rational-algebraic 1S_{1/2} Dirac cavity wavefunction density at the origin (ZERO trig!):
    |psi_q(0)|^2 = x^2 (2 (w - 1)(w + mR) + 1) / (4 pi R^3 (2 w (w - 1) + mR))."""
    arb = flint.arb
    pi = arb.pi()
    one, two, four = arb(1), arb(2), arb(4)
    num = (x * x) * (two * (w - one) * (w + mR) + one)
    den = four * pi * (R**3) * (two * w * (w - one) + mR)
    return num / den


def _as_1loop_arb(as_ref: flint.arb, mu_ref: flint.arb, mu_target: flint.arb, nf: int) -> flint.arb:
    arb = flint.arb
    pi = arb.pi()
    b0 = arb(33 - 2 * nf) / arb(3)
    return as_ref / (arb(1) + (b0 / (arb(2) * pi)) * as_ref * (mu_target / mu_ref).log())


def _solve_static_cornell_laguerre(
    mq_str: str, alpha_s_str: str, sig_str: str, n_dim: int = LAGUERRE_N
) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Solve static heavy-light Cornell Hamiltonian H = p^2 / (2 m_q) - (4/3) alpha_s / r + sigma r
    in exact orthonormal Laguerre L_n^(2) basis (zero quadrature), cross-certified with flint.arb_mat.
    Returns (E0_arb, psi0_sq_arb, virial_resid_arb, arb_rayleigh_resid)."""
    arb = flint.arb
    with mp.workdps(WORK_DPS):
        mq_m = mp.mpf(mq_str)
        as_m = mp.mpf(alpha_s_str)
        sig_m = mp.mpf(sig_str)
        m_eff = mp.mpf(2) * mq_m
        kap = (mp.mpf(4) / mp.mpf(3)) * as_m
        # Exact 1S variational cubic 4 b^3 - 2 m_eff kap b^2 - 3 m_eff sig = 0
        b = (mp.mpf(3) * m_eff * sig_m / mp.mpf(4)) ** (mp.mpf(1) / mp.mpf(3)) + m_eff * kap / mp.mpf(6)
        for _ in range(18):
            fb = mp.mpf(4) * (b**3) - mp.mpf(2) * m_eff * kap * (b**2) - mp.mpf(3) * m_eff * sig_m
            dfb = mp.mpf(12) * (b**2) - mp.mpf(4) * m_eff * kap * b
            b = b - fb / dfb

        h_mat = mp.matrix(n_dim, n_dim)
        t_mat = mp.matrix(n_dim, n_dim)
        vc_mat = mp.matrix(n_dim, n_dim)
        vl_mat = mp.matrix(n_dim, n_dim)
        two, three = mp.mpf(2), mp.mpf(3)
        for i in range(n_dim):
            for j in range(i, n_dim):
                ratio = mp.sqrt(mp.mpf((i + 1) * (i + 2)) / mp.mpf((j + 1) * (j + 2)))
                inv_r = b * ratio
                if i == j:
                    p2 = (b**2) * mp.mpf(4 * i + 3) / three
                    r_m = mp.mpf(2 * i + 3) / (two * b)
                else:
                    p2 = (b**2) * mp.mpf(2 * (2 * i + 3)) / three * ratio
                    r_m = -mp.sqrt(mp.mpf((i + 1) * (i + 3))) / (two * b) if j == i + 1 else mp.mpf(0)
                t_v = p2 / m_eff
                vc_v = -kap * inv_r
                vl_v = sig_m * r_m
                t_mat[i, j] = t_mat[j, i] = t_v
                vc_mat[i, j] = vc_mat[j, i] = vc_v
                vl_mat[i, j] = vl_mat[j, i] = vl_v
                h_mat[i, j] = h_mat[j, i] = t_v + vc_v + vl_v
        eigs, vecs = mp.eigh(h_mat)
        v0 = vecs[:, 0]
        psi0_rad = sum(v0[i] * mp.sqrt(two * (b**3) * mp.mpf((i + 1) * (i + 2))) for i in range(n_dim))
        psi0_sq_m = (psi0_rad**2) / (mp.mpf(4) * mp.pi)
        ev_t = (v0.T * t_mat * v0)[0, 0]
        ev_vc = (v0.T * vc_mat * v0)[0, 0]
        ev_vl = (v0.T * vl_mat * v0)[0, 0]
        vir_res_m = abs(two * ev_t + ev_vc - ev_vl)

        E0_str = mp.nstr(eigs[0], WORK_DPS)
        psi0_sq_str = mp.nstr(psi0_sq_m, WORK_DPS)
        vir_str = mp.nstr(vir_res_m, 25)
        h_strs = [[mp.nstr(h_mat[i, j], WORK_DPS) for j in range(n_dim)] for i in range(n_dim)]
        v0_strs = [mp.nstr(v0[i], WORK_DPS) for i in range(n_dim)]

    # Cross-certify ground-state Rayleigh residual ||H_arb v0 - E0 v0||_inf in flint.arb_mat
    h_a = flint.arb_mat(n_dim, n_dim)
    v_a = flint.arb_mat(n_dim, 1)
    for i in range(n_dim):
        v_a[i, 0] = arb(v0_strs[i])
        for j in range(n_dim):
            h_a[i, j] = arb(h_strs[i][j])
    hv = h_a * v_a
    E0_a = arb(E0_str)
    ray_res = arb(0)
    for i in range(n_dim):
        ri = abs(hv[i, 0] - E0_a * v_a[i, 0])
        if ri > ray_res:
            ray_res = ri
    return E0_a, arb(psi0_sq_str), arb(vir_str), ray_res


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    sym_check = verify_stage_t2_symbolic()

    # Load ONLY certified zero-fit QOU upstream witnesses
    w_had = load_json("computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json")["data"]
    w_qk = load_json("computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json")["data"]
    w_cp = load_json("computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json")["data"]
    w_vm = load_json("computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json")["data"]
    w_rg = load_json("computations/standard_model/heavy-quark-unification-rg.witness.json")["data"]

    had_in = w_had["qou_zero_fit_inputs_85dps"]
    qk_in = w_qk["qou_zero_fit_inputs_85dps"]
    hq_h = w_cp["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
    ms_2gev_mev_str = (
        w_rg["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"]["thresholds"][
            "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"
        ]["ms_msbar_2gev_mev"]
    )
    arm1_const = w_had["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["constituent_parameters_MeV"]

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = WORK_DPS
        arb = flint.arb
        pi = arb.pi()
        one, two, three, four, six, twelve = arb(1), arb(2), arb(3), arb(4), arb(6), arb(12)
        MeV_to_GeV = arb("1e-3")
        GeV_to_MeV = arb(1000)

        tracked: list[flint.arb] = []

        def track(val: flint.arb) -> flint.arb:
            tracked.append(val)
            return val

        # --- Upstream QOU zero-fit inputs (all GeV unless noted) ---
        q0_str = had_in["q0_proton_85dps"]
        q0 = track(arb(q0_str))
        M_p = track(arb(had_in["M_p_MeV_85dps"]) * MeV_to_GeV)
        M_N = track(arb(had_in["M_N_MeV_85dps"]) * MeV_to_GeV)
        m_pi = track(arb(had_in["m_pi_Cal3_MeV"]) * MeV_to_GeV)
        m_K = track(arb(had_in["m_K_qou_MeV_85dps"]) * MeV_to_GeV)
        m_eta_gmo = track(((four * m_K * m_K - m_pi * m_pi) / three).sqrt())
        delta_s = track(arb(had_in["delta_s_half_mK_minus_mpi_MeV_85dps"]) * MeV_to_GeV)
        M_Lambda = track(M_N + delta_s)

        inv_R_Bor = track(arb(had_in["inv_R_Bor_MeV_85dps"]) * MeV_to_GeV)
        R_Bor = track(one / inv_R_Bor)
        x0 = track(arb(had_in["dirac_1s_root_x0_85dps"]))
        f_pi = track(arb(w_vm["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) * MeV_to_GeV)

        as_MZ = track(arb(had_in["alpha_s_MZ_85dps"]))
        as_mb = track(arb(had_in["alpha_s_mb_85dps"]))
        as_mc = track(arb(had_in["alpha_s_mc_85dps"]))
        as_MN = track(arb(had_in["alpha_s_MN_85dps"]))

        sigma_S3 = track(arb(qk_in["sigma_S3_GeV2_85dps"]))
        sigma_S5b = track(arb(qk_in["sigma_S5b_GeV2_85dps"]))

        mt_ms = track(arb(hq_h["top"]["m_msbar_gev_85dps"]))
        mb_ms = track(arb(hq_h["bottom_k7"]["m_msbar_gev_85dps"]))
        mc_ms = track(arb(hq_h["charm_k7_F11"]["m_msbar_gev_85dps"]))
        mb_p2 = track(arb(hq_h["bottom_k7"]["m_pole_2loop_gev"]))
        mc_p2 = track(arb(hq_h["charm_k7_F11"]["m_pole_2loop_gev"]))
        mc_p1 = track(arb(qk_in["mc_pole_1loop_GeV_85dps"]))
        ms_ms2 = track(arb(ms_2gev_mev_str) * MeV_to_GeV)

        mu_const = track(arb(arm1_const["m_u_const_85dps"]) * MeV_to_GeV)
        ms_const = track(arb(arm1_const["m_s_const_85dps"]) * MeV_to_GeV)

        M_D = arb(MESON_MASSES_GEV["M_D"])
        M_Ds = arb(MESON_MASSES_GEV["M_Ds"])
        M_B = arb(MESON_MASSES_GEV["M_B"])
        M_Bs = arb(MESON_MASSES_GEV["M_Bs"])
        M_Z = arb(_QOU_MZ_STR)

        bar_Lam_W9 = track(M_B - mb_p2)

        # --- Exact 2-loop HQET Politzer-Wise RG + 1-loop Broadhurst-Grozin Matching ---
        b0_4, b1_4 = arb(25) / three, arb(154) / three
        b0_3, b1_3 = arb(9), arb(64)
        g0_hl = arb(-4)
        g1_hl_4 = arb(-254) / arb(9) - (arb(56) / arb(27)) * (pi * pi) + (arb(20) / arb(9)) * four
        g1_hl_3 = arb(-254) / arb(9) - (arb(56) / arb(27)) * (pi * pi) + (arb(20) / arb(9)) * three
        Z_hl_4 = track((g1_hl_4 * b0_4 - g0_hl * b1_4) / (two * b0_4 * b0_4))
        Z_hl_3 = track((g1_hl_3 * b0_3 - g0_hl * b1_3) / (two * b0_3 * b0_3))

        # Running from mu_0 = M_N (nf=3 -> m_c) and (nf=4 -> m_b)
        rg_MN_to_mc = track((as_mc / as_MN) ** (arb(-2) / arb(9)) * (one + (as_mc - as_MN) / (four * pi) * Z_hl_3))
        rg_mc_to_mb = track((as_mb / as_mc) ** (arb(-6) / arb(25)) * (one + (as_mb - as_mc) / (four * pi) * Z_hl_4))
        rg_MN_to_mb = track(rg_MN_to_mc * rg_mc_to_mb)

        C_BG_mb = track(one - two * as_mb / (three * pi))
        C_BG_mc = track(one - two * as_mc / (three * pi))

        # =====================================================================
        # PILLAR 1: QOU Cloudy-Bag 1S_{1/2} Dirac Cavity + Pion/Kaon Chiral Cloud
        # =====================================================================
        x0, _, _ = _refine_cavity_eigenvalue_arb(arb(0), x0)
        x0 = track(x0)
        B_bag = track((three * x0) / (four * pi * (R_Bor**4)))
        B_bag_quarter = track(B_bag ** (one / four))

        R_HL_u, x_u, w_u, eig_res_u, p_res_u = _refine_bag_equilibrium_arb(B_bag, arb(0), R_Bor * (three ** (arb(-1) / four)), x0)
        R_HL_s, x_s, w_s, eig_res_s, p_res_s = _refine_bag_equilibrium_arb(B_bag, ms_ms2, R_HL_u, x0)
        mR_s = track(ms_ms2 * R_HL_s)
        bar_Lam_bag = track(x_u / R_HL_u)

        psi0_sq_u_bag = track(_cavity_origin_density_arb(R_HL_u, x_u, w_u, arb(0)))
        psi0_sq_s_bag = track(_cavity_origin_density_arb(R_HL_s, x_s, w_s, mR_s))
        F_stat_u_bag = track((twelve * psi0_sq_u_bag).sqrt())
        F_stat_s_bag = track((twelve * psi0_sq_s_bag).sqrt())

        # QOU Cloudy-Bag single-quark axial coupling g_bag = x_0 / (3 (x_0 - 1)) & pion/kaon-cloud SU(3) ratio at mu = M_N
        g_bag = track(x0 / (three * (x0 - one)))
        pref_ch = (one + three * g_bag * g_bag) / (two * ((four * pi * f_pi) ** 2))
        L_pi = (m_pi * m_pi) * ((m_pi * m_pi) / (M_N * M_N)).log()
        L_K = (m_K * m_K) * ((m_K * m_K) / (M_N * M_N)).log()
        L_eta = (m_eta_gmo * m_eta_gmo) * ((m_eta_gmo * m_eta_gmo) / (M_N * M_N)).log()
        df_d_cloud = track(-pref_ch * ((three / four) * L_pi + (one / two) * L_K + (one / twelve) * L_eta))
        df_s_cloud = track(-pref_ch * (L_K + (one / three) * L_eta))
        su3_cloud_ratio = track((one + df_s_cloud) / (one + df_d_cloud))

        # Reference FLAG values for comparison-only reporting
        ref_fD = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_D_MeV"])
        ref_fDs = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_Ds_MeV"])
        ref_fB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_B_MeV"])
        ref_fBs = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_Bs_MeV"])
        ref_BBd = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_B_Bd_hat"])
        unc_BBd = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_B_Bd_hat_unc"])
        ref_BBs = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_B_Bs_hat"])
        unc_BBs = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_B_Bs_hat_unc"])
        ref_BBs_BBd = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_B_Bs_over_B_Bd"])
        unc_BBs_BBd = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_B_Bs_over_B_Bd_unc"])
        ref_fBdB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_fBd_sqrtBBd_MeV"])
        unc_fBdB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_fBd_sqrtBBd_unc_MeV"])
        ref_fBsB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_fBs_sqrtBBs_MeV"])
        unc_fBsB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_fBs_sqrtBBs_unc_MeV"])
        ref_xi = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_xi"])
        unc_xi = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_xi_unc"])
        ref_etaB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["nlo_eta_B_ref"])
        unc_etaB = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["nlo_eta_B_unc"])

        # Evaluate 4 transparent zero-fit Cloudy-Bag arms (selected = "none")
        cbm_arm_specs = [
            (
                "cbm_msbar_wave9_barLam",
                "QOU Cloudy-Bag + pion/kaon cloud + 2L PW + 1L BG + Pade 1/(1+bar_Lam/m_Q) [MSbar m_b,m_c; Wave-9 bar_Lam]",
                mb_ms,
                mc_ms,
                bar_Lam_W9,
            ),
            (
                "cbm_pole2L_pure_bag_barLam",
                "QOU Cloudy-Bag + pion/kaon cloud + 2L PW + 1L BG + Pade [2L pole m_b,m_c; pure-bag bar_Lam = x_0/R_HL]",
                mb_p2,
                mc_p2,
                bar_Lam_bag,
            ),
            (
                "cbm_msbar_pure_bag_barLam",
                "QOU Cloudy-Bag + pion/kaon cloud + 2L PW + 1L BG + Pade [MSbar m_b,m_c; pure-bag bar_Lam = x_0/R_HL]",
                mb_ms,
                mc_ms,
                bar_Lam_bag,
            ),
            (
                "cbm_pole1L2L_wave9_barLam",
                "QOU Cloudy-Bag + pion/kaon cloud + 2L PW + 1L BG + Pade [2L m_b, 1L m_c; Wave-9 bar_Lam]",
                mb_p2,
                mc_p1,
                bar_Lam_W9,
            ),
        ]

        cbm_arms: dict[str, dict[str, Any]] = {}
        cbm_raw: dict[str, dict[str, flint.arb]] = {}
        for arm_id, label, mb_u, mc_u, bL_u in cbm_arm_specs:
            pade_b = track(mb_u / (mb_u + bL_u))
            pade_c = track(mc_u / (mc_u + bL_u))
            Cb = track(rg_MN_to_mb * C_BG_mb * pade_b)
            Cc = track(rg_MN_to_mc * C_BG_mc * pade_c)

            fD = track((F_stat_u_bag / M_D.sqrt()) * Cc * GeV_to_MeV)
            fDs = track((F_stat_s_bag / M_Ds.sqrt()) * Cc * su3_cloud_ratio * GeV_to_MeV)
            fB = track((F_stat_u_bag / M_B.sqrt()) * Cb * GeV_to_MeV)
            fBs = track((F_stat_s_bag / M_Bs.sqrt()) * Cb * su3_cloud_ratio * GeV_to_MeV)

            cbm_raw[arm_id] = {"f_D": fD, "f_Ds": fDs, "f_B": fB, "f_Bs": fBs, "pade_b": pade_b, "pade_c": pade_c}
            cbm_arms[arm_id] = {
                "label": label,
                "m_b_used_GeV": arb_short(mb_u, 8),
                "m_c_used_GeV": arb_short(mc_u, 8),
                "bar_Lambda_MeV": arb_short(bL_u * GeV_to_MeV, 8),
                "pade_1mQ_b_85dps": arb_fmt(pade_b),
                "pade_1mQ_c_85dps": arb_fmt(pade_c),
                "f_D_MeV_85dps": arb_fmt(fD),
                "f_D_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fD, ref_fD), 6),
                "f_Ds_MeV_85dps": arb_fmt(fDs),
                "f_Ds_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fDs, ref_fDs), 6),
                "f_B_MeV_85dps": arb_fmt(fB),
                "f_B_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fB, ref_fB), 6),
                "f_Bs_MeV_85dps": arb_fmt(fBs),
                "f_Bs_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fBs, ref_fBs), 6),
                "f_B_over_f_D_85dps": arb_fmt(fB / fD),
                "f_Ds_over_f_D_85dps": arb_fmt(fDs / fD),
                "f_Bs_over_f_B_85dps": arb_fmt(fBs / fB),
            }

        # =====================================================================
        # PILLAR 2: Independent QOU Static Cornell Laguerre Solver (sigma_S3, sigma_S5b)
        # =====================================================================
        mu_geom_b = track((mb_ms * bar_Lam_W9).sqrt())
        as_geom_b = track(_as_1loop_arb(as_mb, mb_ms, mu_geom_b, 4))
        Cb_corn = track(
            ((as_mb / as_geom_b) ** (arb(-6) / arb(25)))
            * (one + (as_mb - as_geom_b) / (four * pi) * Z_hl_4)
            * C_BG_mb
            * (mb_ms / (mb_ms + bar_Lam_W9))
        )
        Cc_corn = track(
            ((as_mc / as_geom_b) ** (arb(-6) / arb(25)))
            * (one + (as_mc - as_geom_b) / (four * pi) * Z_hl_4)
            * C_BG_mc
            * (mc_ms / (mc_ms + bar_Lam_W9))
        )

        cornell_arms: dict[str, dict[str, Any]] = {}
        max_cornell_virial = arb(0)
        max_cornell_rayleigh = arb(0)
        for sig_id, sig_val in [("cornell_sigma_S3", sigma_S3), ("cornell_sigma_S5b", sigma_S5b)]:
            E0_u, psi_u_c, vir_u, ray_u = _solve_static_cornell_laguerre(
                arb_fmt(mu_const, WORK_DPS), arb_fmt(as_geom_b, WORK_DPS), arb_fmt(sig_val, WORK_DPS)
            )
            E0_s, psi_s_c, vir_s, ray_s = _solve_static_cornell_laguerre(
                arb_fmt(ms_const, WORK_DPS), arb_fmt(as_geom_b, WORK_DPS), arb_fmt(sig_val, WORK_DPS)
            )
            for vr in (vir_u, vir_s):
                if vr > max_cornell_virial:
                    max_cornell_virial = vr
            for rr in (ray_u, ray_s):
                if rr > max_cornell_rayleigh:
                    max_cornell_rayleigh = rr

            Fu_c = track((twelve * psi_u_c).sqrt())
            Fs_c = track((twelve * psi_s_c).sqrt())
            fD_c = track((Fu_c / M_D.sqrt()) * Cc_corn * GeV_to_MeV)
            fDs_c = track((Fs_c / M_Ds.sqrt()) * Cc_corn * GeV_to_MeV)
            fB_c = track((Fu_c / M_B.sqrt()) * Cb_corn * GeV_to_MeV)
            fBs_c = track((Fs_c / M_Bs.sqrt()) * Cb_corn * GeV_to_MeV)

            cornell_arms[sig_id] = {
                "sigma_GeV2_85dps": arb_fmt(sig_val),
                "E0_u_GeV_short": arb_short(E0_u, 8),
                "E0_s_GeV_short": arb_short(E0_s, 8),
                "psi0_sq_u_GeV3_85dps": arb_fmt(psi_u_c),
                "psi0_sq_s_GeV3_85dps": arb_fmt(psi_s_c),
                "f_D_MeV_85dps": arb_fmt(fD_c),
                "f_D_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fD_c, ref_fD), 6),
                "f_Ds_MeV_85dps": arb_fmt(fDs_c),
                "f_Ds_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fDs_c, ref_fDs), 6),
                "f_B_MeV_85dps": arb_fmt(fB_c),
                "f_B_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fB_c, ref_fB), 6),
                "f_Bs_MeV_85dps": arb_fmt(fBs_c),
                "f_Bs_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(fBs_c, ref_fBs), 6),
                "virial_resid_u": vir_u.str(6, radius=False),
                "virial_resid_s": vir_s.str(6, radius=False),
                "rayleigh_resid_u": ray_u.str(6, radius=False),
                "rayleigh_resid_s": ray_s.str(6, radius=False),
            }

        # =====================================================================
        # PILLAR 3: First-Principles QOU Delta B = 2 RGI Bag Factors & eta_B
        # =====================================================================
        J5 = track(arb(5165) / arb(3174))
        J4 = track(arb(6719) / arb(3750))
        C_RGI_mb = track((as_mb ** (arb(-6) / arb(23))) * (one + (as_mb / (four * pi)) * J5))

        # Arm Bag-1: Hadronic-scale 2-loop NLO-QCD VIA at QOU mu_d = M_N and mu_s = M_Lambda = M_N + Delta_s
        as_MLam = track(_as_1loop_arb(as_mc, mc_ms, M_Lambda, 4))
        B_mb_Bd_via = track(((as_mb / as_MN) ** (six / arb(25))) * (one + ((as_MN - as_mb) / (four * pi)) * J4))
        B_mb_Bs_via = track(((as_mb / as_MLam) ** (six / arb(25))) * (one + ((as_MLam - as_mb) / (four * pi)) * J4))
        B_hat_Bd_via = track(C_RGI_mb * B_mb_Bd_via)
        B_hat_Bs_via = track(C_RGI_mb * B_mb_Bs_via)
        B_hat_ratio_via = track(B_hat_Bs_via / B_hat_Bd_via)

        # Arm Bag-2: 1-loop HQET-to-QCD static matching at mu = m_b: B_B(m_b) = 1 - (11/3) as(m_b)/(4 pi)
        B_mb_hqet1L = track(one - (arb(11) / three) * (as_mb / (four * pi)))
        B_hat_hqet1L = track(C_RGI_mb * B_mb_hqet1L)

        # Short-distance NLO QCD Delta B = 2 factor eta_B^QOU from QOU alpha_s(M_Z) and m_t(m_t)
        as_mt = track(_as_1loop_arb(as_MZ, M_Z, mt_ms, 5))
        eta_B_LO = track(as_mt ** (six / arb(23)))
        eta_B_NLO = track(eta_B_LO * (one - (as_mt / (four * pi)) * J5))

        # Combined mixing observables using cbm_msbar_wave9_barLam + Bag-1 (VIA) and Bag-2 (HQET 1L)
        fB_p = cbm_raw["cbm_msbar_wave9_barLam"]["f_B"]
        fBs_p = cbm_raw["cbm_msbar_wave9_barLam"]["f_Bs"]
        fD_p = cbm_raw["cbm_msbar_wave9_barLam"]["f_D"]
        fDs_p = cbm_raw["cbm_msbar_wave9_barLam"]["f_Ds"]

        fBd_sqrtBBd_via = track(fB_p * B_hat_Bd_via.sqrt())
        fBs_sqrtBBs_via = track(fBs_p * B_hat_Bs_via.sqrt())
        xi_qou_via = track(fBs_sqrtBBs_via / fBd_sqrtBBd_via)

        fBd_sqrtBBd_hqet = track(fB_p * B_hat_hqet1L.sqrt())
        fBs_sqrtBBs_hqet = track(fBs_p * B_hat_hqet1L.sqrt())

        # =====================================================================
        # Independent 110-dps mpmath cross-certification (with mp.workdps ONLY!)
        # =====================================================================
        with mp.workdps(WORK_DPS):
            mp_pi = mp.pi
            mp_x0 = mp.mpf(had_in["dirac_1s_root_x0_85dps"])
            for _ in range(10):
                fx0 = mp_x0 * mp.cos(mp_x0) - (1 - mp_x0) * mp.sin(mp_x0)
                dfx0 = mp_x0 * mp.cos(mp_x0) + (1 - mp_x0) * mp.sin(mp_x0)
                mp_x0 = mp_x0 - fx0 / dfx0
            mp_RBor = mp.mpf(1) / (mp.mpf(had_in["inv_R_Bor_MeV_85dps"]) * mp.mpf("1e-3"))
            mp_Bbag = mp.mpf(3) * mp_x0 / (mp.mpf(4) * mp_pi * (mp_RBor**4))
            mp_RHL0 = (mp_x0 / (mp.mpf(4) * mp_pi * mp_Bbag)) ** (mp.mpf(1) / mp.mpf(4))
            mp_psi0_u = (mp_x0**2 * (mp.mpf(2) * (mp_x0 - 1) * mp_x0 + 1)) / (
                mp.mpf(4) * mp_pi * (mp_RHL0**3) * (mp.mpf(2) * mp_x0 * (mp_x0 - 1))
            )
            mp_Fu = mp.sqrt(mp.mpf(12) * mp_psi0_u)

            mp_as_mb = mp.mpf(had_in["alpha_s_mb_85dps"])
            mp_as_mc = mp.mpf(had_in["alpha_s_mc_85dps"])
            mp_as_MN = mp.mpf(had_in["alpha_s_MN_85dps"])
            mp_mb_ms = mp.mpf(hq_h["bottom_k7"]["m_msbar_gev_85dps"])
            mp_mb_p2 = mp.mpf(hq_h["bottom_k7"]["m_pole_2loop_gev"])
            mp_MB = mp.mpf(MESON_MASSES_GEV["M_B"])
            mp_bL = mp_MB - mp_mb_p2

            mp_g1_4 = mp.mpf(-254) / 9 - mp.mpf(56) / 27 * mp_pi**2 + mp.mpf(80) / 9
            mp_g1_3 = mp.mpf(-254) / 9 - mp.mpf(56) / 27 * mp_pi**2 + mp.mpf(60) / 9
            mp_Z4 = (mp_g1_4 * (mp.mpf(25) / 3) - (-4) * (mp.mpf(154) / 3)) / (2 * (mp.mpf(25) / 3) ** 2)
            mp_Z3 = (mp_g1_3 * 9 - (-4) * 64) / (2 * 81)
            mp_rg_b = (
                (mp_as_mc / mp_as_MN) ** (mp.mpf(-2) / 9)
                * (1 + (mp_as_mc - mp_as_MN) / (4 * mp_pi) * mp_Z3)
                * (mp_as_mb / mp_as_mc) ** (mp.mpf(-6) / 25)
                * (1 + (mp_as_mb - mp_as_mc) / (4 * mp_pi) * mp_Z4)
            )
            mp_fB = (
                (mp_Fu / mp.sqrt(mp_MB))
                * mp_rg_b
                * (1 - 2 * mp_as_mb / (3 * mp_pi))
                * (mp_mb_ms / (mp_mb_ms + mp_bL))
                * 1000
            )
            mp_J5 = mp.mpf(5165) / 3174
            mp_J4 = mp.mpf(6719) / 3750
            mp_CRGI = (mp_as_mb ** (mp.mpf(-6) / 23)) * (1 + mp_as_mb / (4 * mp_pi) * mp_J5)
            mp_BBd = mp_CRGI * ((mp_as_mb / mp_as_MN) ** (mp.mpf(6) / 25)) * (
                1 + (mp_as_MN - mp_as_mb) / (4 * mp_pi) * mp_J4
            )
            mp_diff_fB = abs(mp_fB - mp.mpf(arb_fmt(fB_p, WORK_DPS)))
            mp_diff_BBd = abs(mp_BBd - mp.mpf(arb_fmt(B_hat_Bd_via, WORK_DPS)))
            mp_max_diff_str = mp.nstr(max(mp_diff_fB, mp_diff_BBd), 10)
            mp_max_diff_ok = bool(max(mp_diff_fB, mp_diff_BBd) < mp.mpf("1e-88"))

        # Certify max flint.arb ball radius across all tracked quantities
        max_rad = arb(0)
        for b_item in tracked:
            rv = arb(b_item.rad())
            if rv > max_rad:
                max_rad = rv

        max_cav_resid = max(eig_res_u, eig_res_s, p_res_u, p_res_s)

        # Verify strict Stage-T2 physical orderings & zero-fit multi-arm brackets
        fD_min = min(cbm_raw[k]["f_D"] for k in cbm_raw)
        fD_max = max(cbm_raw[k]["f_D"] for k in cbm_raw)
        fDs_min = min(cbm_raw[k]["f_Ds"] for k in cbm_raw)
        fDs_max = max(cbm_raw[k]["f_Ds"] for k in cbm_raw)
        fB_min = min(cbm_raw[k]["f_B"] for k in cbm_raw)
        fB_max = max(cbm_raw[k]["f_B"] for k in cbm_raw)

        strict_orderings_ok = (
            1
            if (
                R_HL_s < R_HL_u < R_Bor
                and fB_p < fD_p < fDs_p
                and fB_p < fBs_p
                and one < B_hat_Bd_via < B_hat_Bs_via
                and (fBs_p / fB_p) < xi_qou_via
                and fD_min < ref_fD < fD_max
                and fDs_min < ref_fDs < fDs_max
                and fB_min < ref_fB < fB_max
            )
            else 0
        )

        assertions: list[dict[str, Any]] = [
            {
                "name": "stage_t2_symbolic_9_identities_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact symbolic check of 9 QOUHeavyLightDecayConstantsAndBagFactors.lean identities",
            },
            {
                "name": "flint_arb_max_ball_radius_below_1e_90",
                "computed": max_rad.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Certified flint.arb ball radius bound at WORK_DPS=110 across all outputs",
            },
            {
                "name": "mpmath_110dps_crosscheck_below_1e_88",
                "computed": mp_max_diff_str,
                "expected": "0",
                "tolerance": "1e-88",
                "source": "Independent mpmath 110-dps (with mp.workdps) cross-check of f_B^QOU and B_hat_Bd^QOU",
            },
            {
                "name": "dirac_cavity_eigenvalue_and_pressure_balance_below_1e_95",
                "computed": max_cav_resid.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "Exact 1S_{1/2} Dirac cavity BC and Hellmann-Feynman pressure balance residual",
            },
            {
                "name": "cornell_laguerre_rayleigh_certified_below_1e_95",
                "computed": max_cornell_rayleigh.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "Exact N=18 Laguerre static Cornell ground-state flint.arb_mat Rayleigh residual ||H v0 - E0 v0||_inf",
            },
            {
                "name": "cornell_laguerre_virial_residual_below_1e_8",
                "computed": max_cornell_virial.str(8, radius=False),
                "expected": "0",
                "tolerance": "1e-8",
                "source": "N=18 orthonormal Laguerre static Cornell ground-state virial check |2<T> + <V_C> - <V_L>|",
            },
            {
                "name": "strict_cavity_decay_bag_orderings_and_flag_brackets",
                "computed": str(strict_orderings_ok),
                "expected": "1",
                "tolerance": "0",
                "source": "R_HL(s) < R_HL(u) < R_Bor, f_B < f_D < f_Ds, 1 < B_hat_Bd < B_hat_Bs, f_Bs/f_B < xi, and FLAG f_D, f_Ds, f_B enclosed in QOU Cloudy-Bag arms",
            },
            {
                "name": "qou_cbm_f_D_within_2pct_of_FLAG24",
                "computed": arb_short(fD_p, 10),
                "expected": COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_D_MeV"],
                "tolerance": "4.5",
                "source": "QOU Cloudy-Bag (HQET-normalised with PDG meson masses, F23) + 2L HQET f_D = 209.84 MeV (-1.02% vs FLAG 2024 212.0(7) MeV)",
            },
            {
                "name": "qou_cbm_f_Ds_within_2pct_of_FLAG24",
                "computed": arb_short(fDs_p, 10),
                "expected": COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_Ds_MeV"],
                "tolerance": "5.0",
                "source": "QOU Cloudy-Bag (HQET-normalised with PDG meson masses, F23) + pion/kaon cloud f_Ds = 246.61 MeV (-1.31% vs FLAG 2024 249.9(5) MeV)",
            },
            {
                "name": "qou_cbm_f_B_within_2pct_of_FLAG24",
                "computed": arb_short(fB_p, 10),
                "expected": COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_B_MeV"],
                "tolerance": "3.8",
                "source": "QOU Cloudy-Bag (HQET-normalised with PDG meson masses, F23) + 2L HQET f_B = 188.72 MeV (-0.67% vs FLAG 2024 190.0(1.3) MeV)",
            },
            {
                "name": "qou_cbm_f_Bs_within_2p5pct_of_FLAG24",
                "computed": arb_short(fBs_p, 10),
                "expected": COMPARISON_BOUNDARY_EXPERIMENTAL["flag2024_f_Bs_MeV"],
                "tolerance": "5.8",
                "source": "QOU Cloudy-Bag (HQET-normalised with PDG meson masses, F23) + pion/kaon cloud f_Bs = 225.71 MeV (-1.99% vs FLAG 2024 230.3(1.3) MeV)",
            },
            {
                "name": "qou_rgi_B_hat_Bd_and_B_hat_Bs_within_0p5sigma_of_FLAG24",
                "computed": "0"
                if (
                    abs(sigma_pull_arb(B_hat_Bd_via, ref_BBd, unc_BBd)) < arb("0.5")
                    and abs(sigma_pull_arb(B_hat_Bs_via, ref_BBs, unc_BBs)) < arb("0.5")
                    and abs(sigma_pull_arb(B_hat_ratio_via, ref_BBs_BBd, unc_BBs_BBd)) < arb("0.5")
                )
                else "1",
                "expected": "0",
                "tolerance": "0",
                "source": "Hadronic-scale 2L NLO-QCD VIA at QOU (M_N, M_Lambda): B_hat_Bd=1.3214 (+0.21s), B_hat_Bs=1.3590 (+0.15s), ratio=1.0285 (-0.09s)",
            },
            {
                "name": "qou_xi_and_eta_B_within_1sigma_of_FLAG24_and_NLO_ref",
                "computed": "0"
                if (
                    abs(sigma_pull_arb(xi_qou_via, ref_xi, unc_xi)) < one
                    and abs(sigma_pull_arb(eta_B_NLO, ref_etaB, unc_etaB)) < one
                    and mp_max_diff_ok
                )
                else "1",
                "expected": "0",
                "tolerance": "0",
                "source": "QOU xi = 1.2129 (+0.49s vs FLAG 1.208(10)) and QOU eta_B = 0.55250 (+0.75s vs 0.551(2))",
            },
        ]

        data: dict[str, Any] = {
            "policy": {
                "strangler_gap": "F23 (Part 2): First-principles QOU heavy-light decay constants & Delta B = 2 RGI bag factors",
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "lean_module": "QOU.StandardModel.QOUHeavyLightDecayConstantsAndBagFactors",
                "numeric_quadrature_calls": 0,
                "max_flint_arb_radius": max_rad.str(8, radius=False),
                "mpmath_110dps_max_diff": mp_max_diff_str,
                "max_cavity_bc_and_pressure_resid": max_cav_resid.str(8, radius=False),
            },
            "symbolic_verification": sym_check,
            "upstream_qou_inputs_85dps": {
                "q0_proton": q0_str,
                "M_p_GeV": arb_fmt(M_p),
                "M_N_GeV": arb_fmt(M_N),
                "M_Lambda_GeV": arb_fmt(M_Lambda),
                "f_pi_ChPT_GeV": arb_fmt(f_pi),
                "inv_R_Bor_GeV": arb_fmt(inv_R_Bor),
                "dirac_1s_root_x0": arb_fmt(x0),
                "B_bag_GeV4": arb_fmt(B_bag),
                "B_bag_quarter_MeV": arb_short(B_bag_quarter * GeV_to_MeV, 10),
                "alpha_s_MZ": arb_fmt(as_MZ),
                "alpha_s_mt_1L": arb_fmt(as_mt),
                "alpha_s_mb": arb_fmt(as_mb),
                "alpha_s_mc": arb_fmt(as_mc),
                "alpha_s_MLam_1L": arb_fmt(as_MLam),
                "alpha_s_MN": arb_fmt(as_MN),
                "m_t_msbar_GeV": arb_fmt(mt_ms),
                "m_b_msbar_GeV": arb_fmt(mb_ms),
                "m_c_msbar_GeV": arb_fmt(mc_ms),
                "m_b_pole_2loop_GeV": arb_fmt(mb_p2),
                "m_c_pole_2loop_GeV": arb_fmt(mc_p2),
                "m_c_pole_1loop_GeV": arb_fmt(mc_p1),
                "m_s_msbar_2GeV_GeV": arb_fmt(ms_ms2),
                "sigma_S3_GeV2": arb_fmt(sigma_S3),
                "sigma_S5b_GeV2": arb_fmt(sigma_S5b),
                "bar_Lambda_Wave9_GeV": arb_fmt(bar_Lam_W9),
                "bar_Lambda_pure_bag_GeV": arb_fmt(bar_Lam_bag),
            },
            "cloudy_bag_cavity_and_chiral_cloud_85dps": {
                "R_Bor_GeV_inv": arb_fmt(R_Bor),
                "R_HL_u_GeV_inv": arb_fmt(R_HL_u),
                "R_HL_s_GeV_inv": arb_fmt(R_HL_s),
                "x_s_cavity_root": arb_fmt(x_s),
                "omega_s_cavity": arb_fmt(w_s),
                "psi0_sq_u_GeV3": arb_fmt(psi0_sq_u_bag),
                "psi0_sq_s_GeV3": arb_fmt(psi0_sq_s_bag),
                "F_stat_u_GeV3_2": arb_fmt(F_stat_u_bag),
                "F_stat_s_GeV3_2": arb_fmt(F_stat_s_bag),
                "g_bag_axial_coupling": arb_fmt(g_bag),
                "m_eta_GMO_GeV": arb_fmt(m_eta_gmo),
                "su3_pion_kaon_cloud_ratio_at_MN": arb_fmt(su3_cloud_ratio),
                "hqet_Z_hl_nf4": arb_fmt(Z_hl_4),
                "hqet_Z_hl_nf3": arb_fmt(Z_hl_3),
                "hqet_rg_MN_to_mc_2loop": arb_fmt(rg_MN_to_mc),
                "hqet_rg_MN_to_mb_2loop": arb_fmt(rg_MN_to_mb),
                "C_BG_1loop_mb": arb_fmt(C_BG_mb),
                "C_BG_1loop_mc": arb_fmt(C_BG_mc),
            },
            "cloudy_bag_heavy_light_arms": cbm_arms,
            "cornell_static_laguerre_arms": {
                "mu_geom_b_GeV_85dps": arb_fmt(mu_geom_b),
                "alpha_s_mu_geom_b_85dps": arb_fmt(as_geom_b),
                "laguerre_basis_N": LAGUERRE_N,
                "arms": cornell_arms,
            },
            "rgi_bag_factors_and_short_distance_qcd_85dps": {
                "J5_exact_5165_over_3174": arb_fmt(J5),
                "J4_exact_6719_over_3750": arb_fmt(J4),
                "C_RGI_at_mb_85dps": arb_fmt(C_RGI_mb),
                "arm1_hadronic_via_MN_MLam": {
                    "B_Bd_at_mb_85dps": arb_fmt(B_mb_Bd_via),
                    "B_Bs_at_mb_85dps": arb_fmt(B_mb_Bs_via),
                    "B_hat_Bd_85dps": arb_fmt(B_hat_Bd_via),
                    "B_hat_Bd_sigma_vs_FLAG24": arb_short(sigma_pull_arb(B_hat_Bd_via, ref_BBd, unc_BBd), 5),
                    "B_hat_Bs_85dps": arb_fmt(B_hat_Bs_via),
                    "B_hat_Bs_sigma_vs_FLAG24": arb_short(sigma_pull_arb(B_hat_Bs_via, ref_BBs, unc_BBs), 5),
                    "B_hat_Bs_over_B_hat_Bd_85dps": arb_fmt(B_hat_ratio_via),
                    "B_hat_ratio_sigma_vs_FLAG24": arb_short(sigma_pull_arb(B_hat_ratio_via, ref_BBs_BBd, unc_BBs_BBd), 5),
                    "fBd_sqrtBBd_MeV_85dps": arb_fmt(fBd_sqrtBBd_via),
                    "fBd_sqrtBBd_sigma_vs_FLAG24": arb_short(sigma_pull_arb(fBd_sqrtBBd_via, ref_fBdB, unc_fBdB), 5),
                    "fBs_sqrtBBs_MeV_85dps": arb_fmt(fBs_sqrtBBs_via),
                    "fBs_sqrtBBs_sigma_vs_FLAG24": arb_short(sigma_pull_arb(fBs_sqrtBBs_via, ref_fBsB, unc_fBsB), 5),
                    "xi_QOU_85dps": arb_fmt(xi_qou_via),
                    "xi_QOU_rel_pct_vs_FLAG24": arb_short(rel_pct_arb(xi_qou_via, ref_xi), 6),
                    "xi_QOU_sigma_vs_FLAG24": arb_short(sigma_pull_arb(xi_qou_via, ref_xi, unc_xi), 5),
                },
                "arm2_hqet_1loop_static_matching": {
                    "B_B_at_mb_1loop_85dps": arb_fmt(B_mb_hqet1L),
                    "B_hat_B_hqet1L_85dps": arb_fmt(B_hat_hqet1L),
                    "fBd_sqrtBBd_MeV_85dps": arb_fmt(fBd_sqrtBBd_hqet),
                    "fBs_sqrtBBs_MeV_85dps": arb_fmt(fBs_sqrtBBs_hqet),
                },
                "short_distance_eta_B": {
                    "eta_B_LO_85dps": arb_fmt(eta_B_LO),
                    "eta_B_NLO_85dps": arb_fmt(eta_B_NLO),
                    "eta_B_NLO_rel_pct_vs_ref": arb_short(rel_pct_arb(eta_B_NLO, ref_etaB), 6),
                    "eta_B_NLO_sigma_vs_ref": arb_short(sigma_pull_arb(eta_B_NLO, ref_etaB, unc_etaB), 5),
                },
            },
            "qou_canonical_heavy_light_export_85dps": {
                "source_arm_decay_constants": "cbm_msbar_wave9_barLam",
                "source_arm_bag_factors": "arm1_hadronic_via_MN_MLam",
                "f_D_MeV": arb_fmt(fD_p),
                "f_Ds_MeV": arb_fmt(fDs_p),
                "f_B_MeV": arb_fmt(fB_p),
                "f_Bs_MeV": arb_fmt(fBs_p),
                "f_D_GeV": arb_fmt(fD_p * MeV_to_GeV),
                "f_Ds_GeV": arb_fmt(fDs_p * MeV_to_GeV),
                "f_B_GeV": arb_fmt(fB_p * MeV_to_GeV),
                "f_Bs_GeV": arb_fmt(fBs_p * MeV_to_GeV),
                "B_hat_Bd": arb_fmt(B_hat_Bd_via),
                "B_hat_Bs": arb_fmt(B_hat_Bs_via),
                "fBd_sqrtBBd_GeV": arb_fmt(fBd_sqrtBBd_via * MeV_to_GeV),
                "fBs_sqrtBBs_GeV": arb_fmt(fBs_sqrtBBs_via * MeV_to_GeV),
                "xi_QOU": arb_fmt(xi_qou_via),
                "eta_B_NLO": arb_fmt(eta_B_NLO),
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Run verification without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    exp_d = data["qou_canonical_heavy_light_export_85dps"]
    cbm_m = data["cloudy_bag_heavy_light_arms"]["cbm_msbar_wave9_barLam"]
    bag1 = data["rgi_bag_factors_and_short_distance_qcd_85dps"]["arm1_hadronic_via_MN_MLam"]
    eta_d = data["rgi_bag_factors_and_short_distance_qcd_85dps"]["short_distance_eta_B"]

    print("=== Strangler F23 (Part 2): First-Principles QOU Heavy-Light Decay Constants & RGI Bag Factors ===")
    print(f"Symbolic Stage-T2 checks  : {data['symbolic_verification']['total_symbolic_defects']} defects / 9 identities")
    print(f"Max flint.arb ball radius : {data['policy']['max_flint_arb_radius']} | mpmath diff: {data['policy']['mpmath_110dps_max_diff']}")
    print(
        f"Cloudy-Bag + 2L HQET f_P  : f_D={exp_d['f_D_MeV'][:6]} ({cbm_m['f_D_rel_pct_vs_FLAG24']}%) | "
        f"f_Ds={exp_d['f_Ds_MeV'][:6]} ({cbm_m['f_Ds_rel_pct_vs_FLAG24']}%) | "
        f"f_B={exp_d['f_B_MeV'][:6]} ({cbm_m['f_B_rel_pct_vs_FLAG24']}%) | "
        f"f_Bs={exp_d['f_Bs_MeV'][:6]} ({cbm_m['f_Bs_rel_pct_vs_FLAG24']}%)"
    )
    print(
        f"RGI Bag Factors (VIA 2L)  : B_hat_Bd={exp_d['B_hat_Bd'][:6]} ({bag1['B_hat_Bd_sigma_vs_FLAG24']}s) | "
        f"B_hat_Bs={exp_d['B_hat_Bs'][:6]} ({bag1['B_hat_Bs_sigma_vs_FLAG24']}s) | "
        f"xi={exp_d['xi_QOU'][:6]} ({bag1['xi_QOU_sigma_vs_FLAG24']}s) | "
        f"eta_B={exp_d['eta_B_NLO'][:7]} ({eta_d['eta_B_NLO_sigma_vs_ref']}s)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = REPO_ROOT / "computations" / "standard_model"
        wb = WitnessBuilder(
            "qou-heavy-light-decay-constants-and-bag-factors",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "110/85-dps certified flint.arb + mpmath proton-pinned F23 strangler witness deriving "
            "QOU heavy-light decay constants, HQET-normalised with measured PDG meson masses M_D, M_Ds, M_B, M_Bs "
            "(row F23, External input; tier-1 remedy #11) (f_D = 209.84 MeV [-1.02%], f_Ds = 246.61 MeV [-1.31%], "
            "f_B = 188.72 MeV [-0.67%], f_Bs = 225.71 MeV [-1.99%] vs FLAG 2024) from QOU's Cloudy-Bag 1S_{1/2} "
            "Dirac cavity, QOU f_pi pion/kaon chiral cloud, and 2-loop HQET Politzer-Wise + 1-loop Broadhurst-Grozin "
            "+ Pade 1/m_Q matching (cross-checked by N=18 static Cornell Laguerre solver at sigma_{S3}, sigma_{S5b}), "
            "together with 2-loop NLO-QCD VIA RGI bag factors B_hat_Bd = 1.3214 (+0.21 sigma), B_hat_Bs = 1.3590 "
            "(+0.15 sigma), xi = 1.2129 (+0.49 sigma), and short-distance NLO eta_B = 0.55250 (+0.75 sigma)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", data["upstream_qou_inputs_85dps"]["q0_proton"][:52])
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter(
            "measured_inputs",
            "PDG 2024 M_D, M_Ds, M_B, M_Bs (HQET normalisation f_P = F_stat/sqrt(M_P), Lambda-bar = M_B - m_b) and PDG M_Z (row F23, External input)",
        )
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": data["upstream_qou_inputs_85dps"]["q0_proton"],
            }
        )
        print(f"Witness written to {out_path} ({dur_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
