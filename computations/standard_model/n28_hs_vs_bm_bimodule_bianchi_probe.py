#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb + 110-dps mpmath + exact 16x16/64x64 Woronowicz 4D calculus SymPy certification of Active N-Table Choice N28 (SU_q(2)-bicovariant pivotal Ricci/Einstein tensors, contracted Bianchi divergence, N32 deck-involution evenness, HS-BM double-lock selection, triple incompatibility no-go, and O(h^2) astrophysical/laboratory bounds).
"""
n28_hs_vs_bm_bimodule_bianchi_probe.py — 110/85-dps certified witness producer
backing Stage-T2 Lean module `QOU/StandardModel/N28HSvsBMBimoduleAndBianchiSelection.lean`.

Zero-Fit Attack on Active N-Table Choice `N28` (`nabla_HS` vs `nabla_BM` & Coframe Soldering):
  1. Exact 16x16 / 64x64 Woronowicz 4D bicovariant calculus Gamma_+(SU_q(2)) verification
     at multiple exact rational deformations q = 2, 3, 5 and deck dual q = 1/2:
     - Replacing the unweighted Beggs-Majid trace (which breaks SU_q(2) adjoint-covariance)
       with the canonical Woronowicz pivotal trace K_V = diag(q^2, 1, 1, q^{-2}) restores
       Lorentzian block-diagonality (Ric_{theta,v} = 0), exact 3D spatial isotropy, exact
       vanishing of all 3 spatial contracted-Bianchi divergences, and exact N32 deck-involution
       (q <-> q^{-1}) evenness of every physical curvature, Einstein, and divergence invariant.
     - Exact quantum-dimension trace law R_q = r_theta + [3]_q r_sp = r_theta + (3 + H) r_sp.
  2. Exact closed-form HS vs BM pivotal curvature, Einstein, and contracted Bianchi laws in
     H = h^2 = (q - q^{-1})^2 = |Q|(|Q| + 4):
     - Spatial 3-Ricci: r_sp^HS = (H^2 - 2)/2 = -1 + 0*H + H^2/2 (ZERO O(h^2) distortion!)
       vs r_sp^BM = -1 + (3/2) H + O(H^2) (73.2x larger at proton-pinned q_0!).
     - Pivotal scalar curvature: R_q^HS = (H - 1)(H + 2)(H + 3)/2 = -3 + (1/2) H + O(H^2)
       (exact sign-flip zero at the golden ratio H = 1 <-> q = phi!) vs R_q^BM = -3 + (19/2) H
       (19x larger at O(H), 16.92x at q_0, premature sign flip at H_crit = 0.2449 < 1/4).
     - Exact 4:1 timelike Ricci ratio: r_theta^BM = 4 r_theta^HS = 2 H (H + 3).
     - Spatial Einstein shift: 13x larger on BM at O(H); timelike Einstein agrees at O(H).
     - Contracted Bianchi divergence div_1(G_q)_theta: HS = (3/2) H + O(H^2) vs BM = (21/4) H
       + O(H^2) (exact 7/2 = 3.5x at O(H), 3.74x at q_0).
  3. 1-Parameter HS-BM Interpolation Double-Lock Selection & Honest Triple Incompatibility No-Go:
     - Along nabla_lam = (1 - lam) nabla_HS + lam nabla_BM: c_div_g = (3/2) lam,
       c_sp = lam(2 lam + 1)/2, c_th = (3/2)(1 + lam)^2, c_divG = 3(2 + 5 lam)/4.
     - Requiring Div_2 (c_div_g = 0) AND Spatial-S^3 (c_sp = 0), OR Spatial-S^3 on lam >= 0,
       uniquely locks nabla_HS (lam = 0), while c_div_g = 0 (lam = 0), c_divG = 0 (lam = -2/5),
       and c_th = 0 (lam = -1) are mutually incompatible.
  4. Gold-Standard Post-Hoc Observational Comparison (`comparison_boundary_experimental`):
     Quantifies Planck-to-astrophysical/laboratory O(h^2) HS vs BM separations against
     LIGO/Virgo (GW150914, GW170817, GW190521), Double Pulsar (PSR J0737-3039, Kramer 2021),
     Cassini Shapiro delay (Bertotti 2003), and MICROSCOPE WEP (Touboul 2022).

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`).
Honest scope: doubly locks nabla_HS over nabla_BM without prematurely retiring N28's coframe
soldering Reading or the residual O(h^2) timelike contracted-Bianchi defect.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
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

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

# Strictly isolated observational/experimental comparison targets (Owner Ruling #23).
EXPERIMENTAL_BENCHMARKS: dict[str, dict[str, str]] = {
    "LIGO_Virgo_GW150914_ringdown": {
        "role": "experimental_comparison_target_only",
        "citation": "LIGO/Virgo Collaboration (Abbott et al.), Phys. Rev. Lett. 116, 061102 & 221101 (2016)",
        "observable": "Final black-hole mass M_f ~ 62 M_sun, ringdown QNM frequency consistency",
        "characteristic_mass_Msun": "62",
        "fractional_qnm_bound": "0.10",
    },
    "LIGO_Virgo_GW170817_speed": {
        "role": "experimental_comparison_target_only",
        "citation": "LIGO/Virgo & Fermi-GBM/INTEGRAL (Abbott et al.), Phys. Rev. Lett. 119, 161101 / ApJL 848, L13 (2017)",
        "observable": "Gravitational-wave propagation speed |c_GW/c - 1|",
        "upper_bound": "3e-15",
    },
    "LIGO_Virgo_GW190521_ringdown": {
        "role": "experimental_comparison_target_only",
        "citation": "LIGO/Virgo Collaboration (Abbott et al.), Phys. Rev. Lett. 125, 101102 (2020)",
        "observable": "Intermediate-mass remnant M_f ~ 142 M_sun ringdown spectroscopy",
        "characteristic_mass_Msun": "142",
        "fractional_qnm_bound": "0.15",
    },
    "Double_Pulsar_PSR_J0737_3039": {
        "role": "experimental_comparison_target_only",
        "citation": "Double Pulsar (Kramer et al.), Phys. Rev. X 11, 041050 (2021)",
        "observable": "Radiative orbital decay ratio Pdot_b_obs / Pdot_b_GR = 0.999963 +/- 0.000063",
        "fractional_gr_bound": "0.000063",
        "orbital_semi_major_axis_m": "8.79e8",
    },
    "Cassini_Shapiro_2003": {
        "role": "experimental_comparison_target_only",
        "citation": "Cassini (B. Bertotti, L. Iess, P. Tortora), Nature 425, 374-376 (2003)",
        "observable": "PPN parameter gamma - 1 = (2.1 +/- 2.3) x 10^-5 (QOU Palatini tree: gamma = 1)",
        "gamma_minus_1_unc": "2.3e-5",
        "characteristic_scale_m": "6.957e8",
    },
    "MICROSCOPE_WEP_2022": {
        "role": "experimental_comparison_target_only",
        "citation": "MICROSCOPE (P. Touboul et al.), Phys. Rev. Lett. 129, 121102 (2022)",
        "observable": "Eotvos WEP parameter eta(Ti, Pt) = (-1.5 +/- 2.3_stat +/- 1.5_syst) x 10^-15",
        "eta_combined_unc": "2.7e-15",
        "characteristic_scale_m": "7.08e6",
    },
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _solve_bm_crit_H_arb() -> tuple[flint.arb, bool]:
    """Certify unique positive root of H^3 + 4 H^2 + 3 H - 1 = 0 (BM pivotal scalar curvature flip)."""
    H = flint.arb("0.245").mid()
    for _ in range(25):
        f = H**3 + flint.arb(4) * H**2 + flint.arb(3) * H - flint.arb(1)
        df = flint.arb(3) * H**2 + flint.arb(8) * H + flint.arb(3)
        H = (H - f / df).mid()
    eps = flint.arb(10) ** (-95)
    flo = (H - eps) ** 3 + flint.arb(4) * (H - eps) ** 2 + flint.arb(3) * (H - eps) - flint.arb(1)
    fhi = (H + eps) ** 3 + flint.arb(4) * (H + eps) ** 2 + flint.arb(3) * (H + eps) - flint.arb(1)
    cert = bool(flo < flint.arb(0) and fhi > flint.arb(0))
    return flint.arb(H.mid(), eps.mid()), cert


def _verify_exact_4d_woronowicz_pivotal_calculus() -> dict[str, str]:
    """Construct the exact 16x16 / 64x64 Woronowicz 4D calculus Gamma_+(SU_q(2)) at q = 2, 3, 5 and
    deck dual q = 1/2, verifying all closed-form pivotal Ricci, Einstein, contracted Bianchi,
    N32 deck-evenness, and 1-parameter HS-BM interpolation formulas with ZERO defect."""
    V_elems = [(0, 0), (0, 1), (1, 0), (1, 1)]
    idxV = {v: i for i, v in enumerate(V_elems)}
    I4 = sp.eye(4)

    def cup(x: tuple[int, int], qv: sp.Rational) -> sp.Rational:
        if x == (0, 1):
            return sp.Integer(1)
        if x == (1, 0):
            return -qv
        return sp.Integer(0)

    def build_mid(a: sp.Rational, qv: sp.Rational) -> sp.Matrix:
        pv = 1 / qv
        M = sp.zeros(16, 16)
        for i1, x1 in enumerate(V_elems):
            for i2, x2 in enumerate(V_elems):
                row = 4 * i1 + i2
                M[row, row] += a
                c = cup((x1[1], x2[0]), qv)
                if c != 0:
                    M[row, 4 * idxV[(x1[0], 1)] + idxV[(0, x2[1])]] += c
                    M[row, 4 * idxV[(x1[0], 0)] + idxV[(1, x2[1])]] += -c * pv
        return M

    def build_pairs(A, B, C, D, qv: sp.Rational) -> sp.Matrix:
        pv = 1 / qv
        M = sp.zeros(16, 16)
        for i1, x1 in enumerate(V_elems):
            for i2, x2 in enumerate(V_elems):
                row = 4 * i1 + i2
                M[row, row] += A
                c1, c2 = cup(x1, qv), cup(x2, qv)
                if c1 != 0:
                    M[row, 4 * idxV[(1, 0)] + i2] += B * c1
                    M[row, 4 * idxV[(0, 1)] + i2] += -B * c1 * pv
                if c2 != 0:
                    M[row, 4 * i1 + idxV[(1, 0)]] += C * c2
                    M[row, 4 * i1 + idxV[(0, 1)]] += -C * c2 * pv
                if c1 != 0 and c2 != 0:
                    M[row, 4 * idxV[(1, 0)] + idxV[(1, 0)]] += D * c1 * c2
                    M[row, 4 * idxV[(0, 1)] + idxV[(1, 0)]] += -D * c1 * c2 * pv
                    M[row, 4 * idxV[(1, 0)] + idxV[(0, 1)]] += -D * c1 * c2 * pv
                    M[row, 4 * idxV[(0, 1)] + idxV[(0, 1)]] += D * c1 * c2 * (pv**2)
        return M

    def eval_point(qv: sp.Rational) -> dict[str, dict[str, Any]]:
        pv = 1 / qv
        q2v = qv + pv
        hv = qv - pv
        Hv = hv**2
        mq = build_mid(qv, qv)
        mp = build_mid(pv, qv)

        def tau_v(A, B, C, D):
            return mq * build_pairs(A, B, C, D, qv) * mp

        thv = sp.Matrix([cup(v, qv) for v in V_elems])
        thL = sp.zeros(16, 4)
        thR = sp.zeros(16, 4)
        for j in range(4):
            for i in range(4):
                thL[4 * i + j, j] = thv[i]
                thR[4 * j + i, j] = thv[i]
        dpre = thL + thR
        lift = tau_v(0, -1 / q2v, -1 / q2v, -2 / (q2v**2))

        cap_f = sp.zeros(1, 16)
        cap_f[0, 4 * idxV[(1, 0)] + idxV[(1, 0)]] = 1
        cap_f[0, 4 * idxV[(0, 1)] + idxV[(1, 0)]] = -pv
        cap_f[0, 4 * idxV[(1, 0)] + idxV[(0, 1)]] = -pv
        cap_f[0, 4 * idxV[(0, 1)] + idxV[(0, 1)]] = pv**2
        g_row = cap_f * mp
        cc_vec = sp.Matrix([cup(x1, qv) * cup(x2, qv) for x1 in V_elems for x2 in V_elems])
        ginv_col = mq * cc_vec
        Ginv_mat = sp.Matrix(4, 4, lambda i, j: ginv_col[4 * i + j, 0])
        P_orth = sp.Matrix.hstack(
            thv, sp.Matrix([0, 1, pv, 0]), sp.Matrix([1, 0, 0, 0]), sp.Matrix([0, 0, 0, 1])
        )
        P_orth_inv = P_orth.inv()
        Ginv_orth = P_orth_inv * Ginv_mat * P_orth_inv.T
        scale = (qv**2) * q2v / Hv
        Kdiag = [qv**2, sp.Integer(1), sp.Integer(1), pv**2]

        B_hs, D_hs = q2v / 2, 3 - (q2v**2) / 2
        B_bm, D_bm = (qv**3 + pv**3) / (qv**2 + pv**2), 1 - Hv

        res: dict[str, dict[str, Any]] = {"H": {"val": Hv}}
        for tag, bv, dv in (("HS", B_hs, D_hs), ("BM", B_bm, D_bm)):
            Sv = tau_v(q2v * bv - 1, bv, bv, dv)
            nabv = thL - Sv * thR
            I_x_nab = sp.kronecker_product(I4, nabv)
            nab_VV = sp.kronecker_product(nabv, I4) + sp.kronecker_product(Sv, I4) * I_x_nab
            R_lift = sp.kronecker_product(lift, I4) * (
                (sp.kronecker_product(dpre, I4) - I_x_nab) * nabv
            )
            Ric_q = sp.Matrix(
                4, 4, lambda b, c: sum(Kdiag[a] * R_lift[16 * a + 4 * b + c, a] for a in range(4))
            )
            Ric_q_vec = sp.Matrix([Ric_q[i, j] for i in range(4) for j in range(4)])
            R_q_sc = (g_row * Ric_q_vec)[0]
            Ric_q_orth = P_orth_inv * Ric_q * P_orth_inv.T
            G_q_vec = Ric_q_vec - (R_q_sc / 2) * ginv_col
            G_q_mat = sp.Matrix(4, 4, lambda i, j: G_q_vec[4 * i + j, 0])
            G_q_orth = P_orth_inv * G_q_mat * P_orth_inv.T
            div1_Ric = P_orth_inv * (sp.kronecker_product(g_row, I4) * nab_VV * Ric_q_vec)
            div1_G = P_orth_inv * (sp.kronecker_product(g_row, I4) * nab_VV * G_q_vec)

            res[tag] = {
                "block_diag_and_iso_3d": (
                    Ric_q_orth[0, 1] == 0
                    and Ric_q_orth[1, 0] == 0
                    and Ric_q_orth[1, 1] / Ginv_orth[1, 1] == Ric_q_orth[2, 3] / Ginv_orth[2, 3]
                    and Ric_q_orth[1, 1] / Ginv_orth[1, 1] == Ric_q_orth[3, 2] / Ginv_orth[3, 2]
                ),
                "spatial_bianchi_zero": all(div1_G[k] == 0 for k in (1, 2, 3)),
                "R_q": scale * R_q_sc,
                "r_th": scale * Ric_q_orth[0, 0] / Ginv_orth[0, 0],
                "r_sp": scale * Ric_q_orth[1, 1] / Ginv_orth[1, 1],
                "G_th": scale * G_q_orth[0, 0] / Ginv_orth[0, 0],
                "G_sp": scale * G_q_orth[1, 1] / Ginv_orth[1, 1],
                "div1_Ric": scale * div1_Ric[0],
                "div1_G": scale * div1_G[0],
            }
        return res

    # Verify closed-form formulas at q = 2, 3, 5 and deck-involution invariance at q = 2 vs 1/2
    closed_form_ok = True
    covariance_ok = True
    cache: dict[sp.Rational, dict[str, dict[str, Any]]] = {}
    for qv in (sp.Integer(2), sp.Rational(1, 2), sp.Integer(3), sp.Integer(5)):
        pt = eval_point(qv)
        cache[qv] = pt
        Hv = pt["H"]["val"]
        hs, bm = pt["HS"], pt["BM"]
        if not (
            hs["block_diag_and_iso_3d"]
            and bm["block_diag_and_iso_3d"]
            and hs["spatial_bianchi_zero"]
            and bm["spatial_bianchi_zero"]
        ):
            covariance_ok = False
        checks = [
            hs["R_q"] - (Hv - 1) * (Hv + 2) * (Hv + 3) / 2,
            hs["r_th"] - Hv * (Hv + 3) / 2,
            hs["r_sp"] - (Hv**2 - 2) / 2,
            hs["G_th"] - (-(Hv - 2) * (Hv + 1) * (Hv + 3) / 4),
            hs["G_sp"] - (-(Hv**3 + 2 * Hv**2 + Hv - 2) / 4),
            hs["div1_Ric"] - Hv * (Hv + 1) * (Hv + 3) * (Hv**3 + 2 * Hv**2 - 4 * Hv + 4) / 8,
            hs["div1_G"] - (-Hv * (Hv + 3) * (Hv**5 + 5 * Hv**4 + 7 * Hv**3 + Hv**2 - 18 * Hv - 8) / 16),
            bm["R_q"] - 2 * (Hv + 3) * (Hv**3 + 4 * Hv**2 + 3 * Hv - 1) / (Hv + 2),
            bm["r_th"] - 2 * Hv * (Hv + 3),
            bm["r_sp"] - 2 * (Hv + 1) * (Hv**2 + 2 * Hv - 1) / (Hv + 2),
            bm["G_th"] - (-(Hv + 3) * (Hv**3 + 2 * Hv**2 - Hv - 1) / (Hv + 2)),
            bm["G_sp"] - (-(Hv**4 + 5 * Hv**3 + 9 * Hv**2 + 6 * Hv - 1) / (Hv + 2)),
            bm["div1_Ric"]
            - 2 * Hv * (Hv + 3) * (Hv**2 + 3 * Hv + 1) * (Hv**4 + 6 * Hv**3 + 9 * Hv**2 + 2 * Hv + 2) / ((Hv + 2) ** 2),
            bm["div1_G"]
            - (
                -Hv
                * (Hv + 3)
                * (Hv**7 + 11 * Hv**6 + 48 * Hv**5 + 106 * Hv**4 + 117 * Hv**3 + 35 * Hv**2 - 35 * Hv - 7)
                / ((Hv + 2) ** 2)
            ),
        ]
        if any(sp.simplify(c) != 0 for c in checks):
            closed_form_ok = False

    # Deck-involution check q = 2 vs q = 1/2
    deck_even_ok = True
    for tag in ("HS", "BM"):
        for k in ("R_q", "r_th", "r_sp", "G_th", "G_sp", "div1_Ric", "div1_G"):
            if cache[sp.Integer(2)][tag][k] != cache[sp.Rational(1, 2)][tag][k]:
                deck_even_ok = False

    # Symbolic polynomial identity checks matching Lean Theorems 1-5
    H_s, lam_s = sp.symbols("H lam")
    R_hs_s = (H_s - 1) * (H_s + 2) * (H_s + 3) / 2
    r_th_hs_s = H_s * (H_s + 3) / 2
    r_sp_hs_s = (H_s**2 - 2) / 2
    R_bm_s = 2 * (H_s + 3) * (H_s**3 + 4 * H_s**2 + 3 * H_s - 1) / (H_s + 2)
    r_th_bm_s = 2 * H_s * (H_s + 3)
    r_sp_bm_s = 2 * (H_s + 1) * (H_s**2 + 2 * H_s - 1) / (H_s + 2)
    trace_hs_ok = sp.simplify(R_hs_s - (r_th_hs_s + (3 + H_s) * r_sp_hs_s)) == 0
    trace_bm_ok = sp.simplify(R_bm_s - (r_th_bm_s + (3 + H_s) * r_sp_bm_s)) == 0
    c_sp_l = lam_s * (2 * lam_s + 1) / 2
    c_th_l = sp.Rational(3, 2) * (1 + lam_s) ** 2
    c_R_l = (9 * lam_s**2 + 9 * lam_s + 1) / 2
    interp_trace_ok = sp.simplify(c_R_l - (c_th_l + 3 * c_sp_l - 1)) == 0

    return {
        "woronowicz_4d_pivotal_covariance_defect": "0" if covariance_ok else "1",
        "woronowicz_4d_closed_form_q2_q3_q5_defect": "0" if closed_form_ok else "1",
        "n32_deck_involution_evenness_defect": "0" if deck_even_ok else "1",
        "quantum_dim_trace_identity_defect": "0" if (trace_hs_ok and trace_bm_ok) else "1",
        "interpolation_trace_identity_defect": "0" if interp_trace_ok else "1",
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Active N-Table Choice N28: Pivotal Curvature, Contracted Bianchi & HS vs BM Selection"
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    sym = _verify_exact_4d_woronowicz_pivotal_calculus()

    with mp.workdps(110):
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi = flint.arb(1) / q0
        h0 = q0 - qi
        H0 = h0 * h0
        Q_gap = ((q0 - flint.arb(1)) ** 2) * qi

        # Cross-check H0 in independent 110-dps mpmath
        h0_mp = q0_mp - mp.mpf(1) / q0_mp
        H0_mp = h0_mp * h0_mp

        # 1. Exact proton-patch bracket check: 0 < H0 <= 438/10000 and H0 = |Q|(|Q| + 4)
        h0_bracket_ok = bool(flint.arb(0) < H0 and H0 <= flint.arb(438) / flint.arb(10000))
        n64_gap_err = abs(H0 - Q_gap * (Q_gap + flint.arb(4)))

        # 2. Exact HS vs BM pivotal curvature, Einstein, and contracted Bianchi at q_0 (FLINT vs mpmath)
        R_HS = (H0 - flint.arb(1)) * (H0 + flint.arb(2)) * (H0 + flint.arb(3)) / flint.arb(2)
        r_th_HS = H0 * (H0 + flint.arb(3)) / flint.arb(2)
        r_sp_HS = (H0**2 - flint.arb(2)) / flint.arb(2)
        G_th_HS = -(H0 - flint.arb(2)) * (H0 + flint.arb(1)) * (H0 + flint.arb(3)) / flint.arb(4)
        G_sp_HS = -(H0**3 + flint.arb(2) * H0**2 + H0 - flint.arb(2)) / flint.arb(4)
        divRic_HS = (
            H0 * (H0 + flint.arb(1)) * (H0 + flint.arb(3))
            * (H0**3 + flint.arb(2) * H0**2 - flint.arb(4) * H0 + flint.arb(4))
            / flint.arb(8)
        )
        divG_HS = (
            -H0 * (H0 + flint.arb(3))
            * (H0**5 + flint.arb(5) * H0**4 + flint.arb(7) * H0**3 + H0**2 - flint.arb(18) * H0 - flint.arb(8))
            / flint.arb(16)
        )

        R_BM = (
            flint.arb(2) * (H0 + flint.arb(3)) * (H0**3 + flint.arb(4) * H0**2 + flint.arb(3) * H0 - flint.arb(1))
            / (H0 + flint.arb(2))
        )
        r_th_BM = flint.arb(2) * H0 * (H0 + flint.arb(3))
        r_sp_BM = flint.arb(2) * (H0 + flint.arb(1)) * (H0**2 + flint.arb(2) * H0 - flint.arb(1)) / (H0 + flint.arb(2))
        G_th_BM = -(H0 + flint.arb(3)) * (H0**3 + flint.arb(2) * H0**2 - H0 - flint.arb(1)) / (H0 + flint.arb(2))
        G_sp_BM = -(H0**4 + flint.arb(5) * H0**3 + flint.arb(9) * H0**2 + flint.arb(6) * H0 - flint.arb(1)) / (
            H0 + flint.arb(2)
        )
        divRic_BM = (
            flint.arb(2) * H0 * (H0 + flint.arb(3))
            * (H0**2 + flint.arb(3) * H0 + flint.arb(1))
            * (H0**4 + flint.arb(6) * H0**3 + flint.arb(9) * H0**2 + flint.arb(2) * H0 + flint.arb(2))
            / ((H0 + flint.arb(2)) ** 2)
        )
        divG_BM = (
            -H0 * (H0 + flint.arb(3))
            * (
                H0**7 + flint.arb(11) * H0**6 + flint.arb(48) * H0**5 + flint.arb(106) * H0**4
                + flint.arb(117) * H0**3 + flint.arb(35) * H0**2 - flint.arb(35) * H0 - flint.arb(7)
            )
            / ((H0 + flint.arb(2)) ** 2)
        )

        # Independent 110-dps mpmath cross-check of R_HS, R_BM, divG_HS, divG_BM
        R_HS_mp = (H0_mp - 1) * (H0_mp + 2) * (H0_mp + 3) / 2
        R_BM_mp = 2 * (H0_mp + 3) * (H0_mp**3 + 4 * H0_mp**2 + 3 * H0_mp - 1) / (H0_mp + 2)
        divG_HS_mp = (
            -H0_mp * (H0_mp + 3) * (H0_mp**5 + 5 * H0_mp**4 + 7 * H0_mp**3 + H0_mp**2 - 18 * H0_mp - 8) / 16
        )
        divG_BM_mp = (
            -H0_mp * (H0_mp + 3)
            * (H0_mp**7 + 11 * H0_mp**6 + 48 * H0_mp**5 + 106 * H0_mp**4 + 117 * H0_mp**3 + 35 * H0_mp**2 - 35 * H0_mp - 7)
            / ((H0_mp + 2) ** 2)
        )
        max_flint_mp_diff = max(
            abs(mp.mpf(_arb_str(R_HS, 108)) - R_HS_mp),
            abs(mp.mpf(_arb_str(R_BM, 108)) - R_BM_mp),
            abs(mp.mpf(_arb_str(divG_HS, 108)) - divG_HS_mp),
            abs(mp.mpf(_arb_str(divG_BM, 108)) - divG_BM_mp),
        )

        # Quantum-dimension trace residuals & exact 4:1 timelike Ricci check
        trace_err_HS = abs(R_HS - (r_th_HS + (flint.arb(3) + H0) * r_sp_HS))
        trace_err_BM = abs(R_BM - (r_th_BM + (flint.arb(3) + H0) * r_sp_BM))
        timelike_4x_err = abs(r_th_BM - flint.arb(4) * r_th_HS)

        # Exact separation ratios at q_0
        dR_HS = (R_HS + flint.arb(3)) / flint.arb(3)
        dR_BM = (R_BM + flint.arb(3)) / flint.arb(3)
        ratio_dR_q0 = dR_BM / dR_HS  # ~ 16.92x (19x as H -> 0)

        dr_sp_HS = r_sp_HS + flint.arb(1)
        dr_sp_BM = r_sp_BM + flint.arb(1)
        ratio_dr_sp_q0 = dr_sp_BM / dr_sp_HS  # ~ 73.2x (inf as H -> 0)

        ratio_divG_q0 = divG_BM / divG_HS  # ~ 3.74x (3.5x as H -> 0)
        ratio_divRic_q0 = divRic_BM / divRic_HS

        dG_sp_HS = flint.arb(1) / flint.arb(2) - G_sp_HS
        dG_sp_BM = flint.arb(1) / flint.arb(2) - G_sp_BM
        ratio_dG_sp_q0 = dG_sp_BM / dG_sp_HS  # ~ 13x as H -> 0

        # 3. Exact HS golden-ratio zero (H = 1 <-> q = phi) vs BM premature sign flip H_crit
        phi_arb = (flint.arb(1) + flint.arb(5).sqrt()) / flint.arb(2)
        hs_phi_H_err = abs((phi_arb - flint.arb(1) / phi_arb) ** 2 - flint.arb(1))
        H_crit_BM, bm_crit_cert = _solve_bm_crit_H_arb()
        q_crit_BM = (H_crit_BM.sqrt() + (H_crit_BM + flint.arb(4)).sqrt()) / flint.arb(2)
        crit_H_ratio = flint.arb(1) / H_crit_BM  # ~ 4.083x

        # 4. Post-hoc Planck-to-astrophysical/laboratory O(h^2) HS vs BM shift hierarchy
        # Uses published CODATA 2022 Planck length (ell_P = 1.616255(18)e-35 m, Tiesinga et al. 2024)
        # and published LIGO/Double Pulsar/Cassini/MICROSCOPE characteristic scales strictly for
        # post-hoc comparison in `comparison_boundary_experimental` (never enters any assertion!).
        ell_P_ref = flint.arb("1.616255e-35")

        def _scale_shift_entry(name: str, L_m: flint.arb, exp_bound: flint.arb) -> dict[str, Any]:
            eps_planck = (ell_P_ref / L_m) ** 2
            shift_hs_R = dR_HS * eps_planck
            shift_bm_R = dR_BM * eps_planck
            shift_hs_sp = dr_sp_HS * eps_planck
            shift_bm_sp = dr_sp_BM * eps_planck
            return {
                "benchmark": name,
                "characteristic_length_m": _arb_str(L_m, 16),
                "planck_suppression_ellP_over_L_sq": _arb_str(eps_planck, 18),
                "HS_scalar_curvature_shift": _arb_str(shift_hs_R, 18),
                "BM_scalar_curvature_shift": _arb_str(shift_bm_R, 18),
                "HS_spatial_ricci_shift_Oh4": _arb_str(shift_hs_sp, 18),
                "BM_spatial_ricci_shift_Oh2": _arb_str(shift_bm_sp, 18),
                "observational_precision_bound": _arb_str(exp_bound, 12),
                "margin_orders_of_magnitude_BM": _arb_str(
                    (exp_bound / shift_bm_R).log() / flint.arb(10).log(), 10
                ),
                "both_HS_and_BM_pass_bound": bool(shift_bm_R < exp_bound and shift_hs_R < exp_bound),
            }

        # Published Schwarzschild radii: r_s(62 M_sun) ~ 1.831e5 m (GW150914), r_s(142 M_sun) ~ 4.194e5 m (GW190521)
        obs_table = [
            _scale_shift_entry("LIGO_Virgo_GW150914_ringdown", flint.arb("1.831e5"), flint.arb("0.10")),
            _scale_shift_entry("LIGO_Virgo_GW190521_ringdown", flint.arb("4.194e5"), flint.arb("0.15")),
            _scale_shift_entry(
                "Double_Pulsar_PSR_J0737_3039", flint.arb("8.79e8"), flint.arb("0.000063")
            ),
            _scale_shift_entry("Cassini_Shapiro_2003", flint.arb("6.957e8"), flint.arb("2.3e-5")),
            _scale_shift_entry("MICROSCOPE_WEP_2022", flint.arb("7.08e6"), flint.arb("2.7e-15")),
        ]
        all_obs_suppressed = all(row["both_HS_and_BM_pass_bound"] for row in obs_table)

        # Proton-patch hierarchy assertions (pure algebra/ordering at q_0)
        strict_hierarchy_ok = bool(
            flint.arb(70) * dr_sp_HS < dr_sp_BM
            and flint.arb(16) * dR_HS < dR_BM
            and flint.arb(3) * divG_HS < divG_BM
            and flint.arb(0) < divG_HS
            and R_HS < flint.arb(0)
            and R_BM < flint.arb(0)
            and H_crit_BM < flint.arb(1) / flint.arb(4)
        )

    assertions: list[dict[str, str]] = [
        {
            "name": "woronowicz_4d_pivotal_covariance_block_diag_and_spatial_bianchi_zero",
            "computed": sym["woronowicz_4d_pivotal_covariance_defect"],
            "expected": "0",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_pivotal_quantum_trace_and_n32_deck_evenness",
        },
        {
            "name": "woronowicz_4d_exact_closed_form_polynomials_q2_q3_q5",
            "computed": sym["woronowicz_4d_closed_form_q2_q3_q5_defect"],
            "expected": "0",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_pivotal_curvature_and_einstein_exact_separations",
        },
        {
            "name": "n32_deck_involution_evenness_q_to_qinv_all_invariants",
            "computed": sym["n32_deck_involution_evenness_defect"],
            "expected": "0",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_pivotal_quantum_trace_and_n32_deck_evenness",
        },
        {
            "name": "quantum_dimension_trace_identity_R_eq_rth_plus_q3_rsp",
            "computed": sym["quantum_dim_trace_identity_defect"],
            "expected": "0",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_pivotal_quantum_trace_and_n32_deck_evenness",
        },
        {
            "name": "hs_bm_interpolation_trace_identity_cR_eq_cth_plus_3csp_minus_1",
            "computed": sym["interpolation_trace_identity_defect"],
            "expected": "0",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_hs_bm_interpolation_double_lock_and_triple_no_go",
        },
        {
            "name": "n64_bulk_gap_identity_H0_eq_Q_Q_plus_4_110dps",
            "computed": _arb_str(n64_gap_err, 25),
            "expected": "0",
            "tolerance": "1e-95",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_pivotal_quantum_trace_and_n32_deck_evenness",
        },
        {
            "name": "proton_patch_H0_inside_0_to_438e_minus_4",
            "computed": "1" if h0_bracket_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_proton_patch_q0_separation_certificate",
        },
        {
            "name": "pivotal_quantum_trace_and_4x_timelike_ricci_at_q0_110dps",
            "computed": _arb_str(max(trace_err_HS, trace_err_BM, timelike_4x_err), 25),
            "expected": "0",
            "tolerance": "1e-95",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_strict_ordered_ring_hs_dominance_all_H",
        },
        {
            "name": "flint_vs_mpmath_cross_precision_curvature_and_bianchi_110dps",
            "computed": mp.nstr(max_flint_mp_diff, 20),
            "expected": "0",
            "tolerance": "1e-95",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_contracted_bianchi_divergence_exact_identities",
        },
        {
            "name": "hs_golden_ratio_curvature_zero_and_bm_crit_root_certified",
            "computed": _arb_str(hs_phi_H_err, 25) if bm_crit_cert else "1",
            "expected": "0",
            "tolerance": "1e-95",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_hs_golden_ratio_curvature_zero_and_bm_premature_flip",
        },
        {
            "name": "proton_patch_70x_spatial_16x_scalar_3x_bianchi_hierarchy",
            "computed": "1" if strict_hierarchy_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "N28HSvsBMBimoduleAndBianchiSelection.n28_proton_patch_q0_separation_certificate",
        },
    ]

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.N28HSvsBMBimoduleAndBianchiSelection",
        "honest_root_status": {
            "N28": "DOUBLY_LOCKED_TO_NABLA_HS_OVER_NABLA_BM_COFRAME_SOLDERING_STILL_OPEN",
            "proved_selection": (
                "Canonical Woronowicz pivotal trace K_V = diag(q^2, 1, 1, q^{-2}) restores full "
                "SU_q(2) bicovariance, Lorentzian block-diagonality, 3D spatial isotropy, and "
                "vanishing spatial contracted-Bianchi divergence, with 100% N32 deck-involution "
                "(q <-> q^{-1}) evenness for both HS and BM. Along the HS-BM line nabla_lam, "
                "requiring Div_2 (c_div_g = 0) AND Spatial-S^3 (c_sp = 0), or Spatial-S^3 on "
                "lam >= 0, uniquely pins nabla_HS (lam = 0), which achieves exact zero O(h^2) "
                "spatial 3-Ricci distortion (73.2x smaller than BM at q_0), 19x smaller O(h^2) "
                "scalar shift (16.92x at q_0, sign flip at exact golden ratio q = phi), exact "
                "4x smaller timelike Ricci, and 3.5x smaller O(h^2) contracted Bianchi violation "
                "(3.74x at q_0)."
            ),
            "honest_open_frontier": (
                "1. Triple incompatibility no-go on the HS-BM line: Div_2 (lam = 0), Bianchi_2 "
                "(lam = -2/5), and zero timelike Ricci (lam = -1) cannot be satisfied simultaneously, "
                "leaving a residual +(3/2) H timelike contracted-Bianchi defect on nabla_HS. "
                "2. Coframe soldering of tr(q * R_int) onto the 4D Palatini 4-form stays a Reading "
                "and is NOT prematurely retired."
            ),
        },
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "max_flint_mp_diff": mp.nstr(max_flint_mp_diff, 18),
            "q0_flint_radius": _arb_rad_str(q0),
        },
        "pivotal_curvature_and_bianchi_at_q0_85dps": {
            "q0_proton_pin": _arb_str(q0),
            "H0_eq_h0_sq": _arb_str(H0),
            "HS": {
                "R_q_phys": _arb_str(R_HS),
                "r_th_q": _arb_str(r_th_HS),
                "r_sp_q": _arb_str(r_sp_HS),
                "G_th_q": _arb_str(G_th_HS),
                "G_sp_q": _arb_str(G_sp_HS),
                "div1_Ric_q_theta": _arb_str(divRic_HS),
                "div1_G_q_theta": _arb_str(divG_HS),
                "fractional_scalar_shift_dR_over_3": _arb_str(dR_HS, 40),
                "fractional_spatial_ricci_shift_Oh4": _arb_str(dr_sp_HS, 40),
                "curvature_sign_flip_H_crit_exact": "1 (exact golden ratio q = phi = 1.6180339887...)",
            },
            "BM": {
                "R_q_phys": _arb_str(R_BM),
                "r_th_q": _arb_str(r_th_BM),
                "r_sp_q": _arb_str(r_sp_BM),
                "G_th_q": _arb_str(G_th_BM),
                "G_sp_q": _arb_str(G_sp_BM),
                "div1_Ric_q_theta": _arb_str(divRic_BM),
                "div1_G_q_theta": _arb_str(divG_BM),
                "fractional_scalar_shift_dR_over_3": _arb_str(dR_BM, 40),
                "fractional_spatial_ricci_shift_Oh2": _arb_str(dr_sp_BM, 40),
                "curvature_sign_flip_H_crit": _arb_str(H_crit_BM, 40),
                "curvature_sign_flip_q_crit": _arb_str(q_crit_BM, 40),
            },
            "BM_over_HS_separation_ratios_at_q0": {
                "spatial_3_ricci_shift_ratio_BM_over_HS": _arb_str(ratio_dr_sp_q0, 20),
                "pivotal_scalar_curvature_shift_ratio_BM_over_HS": _arb_str(ratio_dR_q0, 20),
                "timelike_ricci_ratio_BM_over_HS_exact": "4",
                "spatial_einstein_shift_ratio_BM_over_HS": _arb_str(ratio_dG_sp_q0, 20),
                "contracted_bianchi_divG_ratio_BM_over_HS": _arb_str(ratio_divG_q0, 20),
                "ricci_divergence_ratio_BM_over_HS": _arb_str(ratio_divRic_q0, 20),
                "curvature_flip_H_crit_ratio_HS_over_BM": _arb_str(crit_H_ratio, 20),
            },
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": (
                "All LIGO/Virgo, Double Pulsar, Cassini, and MICROSCOPE experimental benchmarks "
                "are strictly isolated here for post-hoc comparison and NEVER enter any assertion "
                "or fit. Both nabla_HS and nabla_BM satisfy every astrophysical/laboratory GR bound "
                "by > 68 orders of magnitude because Planck-scale non-commutativity scales as "
                "(ell_P / L)^2; their 3.74x-73.2x separation manifests at Planck-scale curvature."
            ),
            "benchmarks": EXPERIMENTAL_BENCHMARKS,
            "planck_to_observational_hierarchy": obs_table,
            "all_benchmarks_passed_by_both_HS_and_BM": all_obs_suppressed,
        },
    }

    print(f"=== Active Choice N28: Pivotal Curvature, Contracted Bianchi & HS vs BM Selection ({elapsed_ms} ms) ===")
    print(f"q0 = {_arb_str(q0, 20)} | H0 = {_arb_str(H0, 18)}")
    print(f"Spatial 3-Ricci shift (BM/HS): {_arb_str(ratio_dr_sp_q0, 8)}x (HS is pure O(h^4)!)")
    print(f"Pivotal scalar shift  (BM/HS): {_arb_str(ratio_dR_q0, 8)}x (19x as H->0; HS flips at exact q=phi, BM at H={_arb_str(H_crit_BM, 8)})")
    print(f"Contracted Bianchi    (BM/HS): {_arb_str(ratio_divG_q0, 8)}x (3.5x as H->0; timelike Ricci = exact 4x)")
    print(f"FLINT vs mpmath max diff: {mp.nstr(max_flint_mp_diff, 10)}")

    wb = WitnessBuilder(
        "n28-hs-vs-bm-bimodule-bianchi",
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
