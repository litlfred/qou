#!/usr/bin/env python3
# polynomial_q_not_applicable: transcendental two-loop Machacek-Vaughn logarithmic RG running, Weinberg-Hall MSbar heavy-threshold matching, SVZ-VMD alpha_MSbar(M_Z) evaluation, and quartic proton-decay lifetime evaluation at proton-pinned q_0.
"""115/85-dps dual-engine (FLINT arb + independent mpmath + exact SymPy) zero-fit probe:
  Simultaneous (sin^2 theta_W(M_Z), alpha_s(M_Z)) Closure & Super-Kamiokande Proton-Decay Audit
  at QOU's Zero-Fit Closed alpha_MSbar^{-1}(M_Z) = 127.953317 (+0.26 sigma) via Exact SO(10) ->
  G_LR -> G_SM Weinberg-Hall Heavy-Threshold Matching.

Key results certified (ZERO fitted parameters, selected = "none", fake_retirements = 0):
  1. Exact SymPy certification of every Stage-T2 [CommRing R] identity in
     QOU.StandardModel.SO10HeavyThresholdAndWeinbergAlphaSClosure:
     - Route-B Weinberg-Hall sensitivity matrix: 4(u2 - u20) = du2 - duBL, 4(u3 - u30) = 4du3 - duBL - 3du2
     - Completeness zero-shift cancellation for complete 10, 45, 54 SO(10) multiplets
     - Single-multiplet selection rule: whA2 * whB2 <= 0 for every piece of 10, 45, 54, V_SO10
     - 126_H simultaneous closure channels: Delta_L+Delta_R (28,60), (8,2,2,0)_C (-32,-96), (6,3,1)+conj (-24,-72)
     - Universal zero-parameter finite MSbar gauge threshold (SO(10)/G_LR + W_R^+-):
       delta u_2 = +1/(12 pi) (sin^2 theta_W UP by +0.000207 / +5.17 sigma),
       delta u_3 = +1/(8 pi)  (alpha_s DOWN by -0.00058).
  2. Super-Kamiokande proton-decay audit (tau_p(p -> e+ pi0) > 2.4e34 yr, 90% CL):
     - Bare LR_Triplet_101 (k14 -> k21) gives tau_p^{SO(10)} = 1.44e33 yr (EXCLUDED 16.7x by Super-K).
     - LR_Bidoublet_100, LR_Doublet_110, and LR_HiggsPair_010 (#21339) sit robustly ABOVE Super-K
       (6.4e34 to 2.0e38 yr).
  3. Simultaneous (< 0.65 sigma) zero-fit closure on ALL THREE gauge couplings + Super-K stability:
     - LR_Bidoublet_100 at partner_45 v_R (10^11.388 GeV) -> Sweedler k_U = 22 (8.249e15 GeV), k_H = 1,
       with ONLY the universal zero-parameter finite MSbar gauge threshold (ZERO mass splittings!):
       * alpha_MSbar^{-1}(M_Z) = 127.95332 (+0.26 sigma vs PDG 127.951(9))
       * sin^2 theta_W(M_Z)    = 0.231316  (+0.64 sigma vs PDG 0.23129(4))
       * alpha_s(M_Z)          = 0.11847   (+0.52 sigma vs PDG 0.1180(9))
       * tau_p^{SO(10)}        = 5.43e35 yr (22.6x above Super-K 2.4e34 yr — ROBUSTLY ALLOWED!)
     - Also audits pure-Sweedler LR_Bidoublet_100 (k_R=15 -> k_U=22, k_H=1) with canonical q_0^k
       SO(10) threshold splittings (zero free parameters), LR_Doublet_110 (partner_45 -> Seesaw_k12),
       LR_HiggsPair_010 (partner_54 M_{W_R} -> k_U=23), and LR_Triplet_101 (k_R=14 -> k_U=21).

Tier-2 continuum bridge provenance note (explicitly flagged as conditional inputs needing pure-QOU
derivation workitems):
  - Zero-fit alpha_MSbar^{-1}(M_Z) = 127.95332 uses the chiral VMD / SVZ duality hadronic VP bridge.
  - Weinberg-Hall MSbar heavy-threshold matching uses standard continuum 1-loop EFT decoupling.
  - partner_54 / partner_45 v_R scales are read from #21339 (higgs-pair-bottom-tau.witness.json).
"""

from __future__ import annotations

import os

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

import json
import sys
from pathlib import Path
from typing import Any


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from flint import arb, ctx as flint_ctx  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from named_inputs import NI as _NI  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85

# CAL-3 charged-pion rest mass input (GeV)
M_PI_CHARGED_GEV_STR = "0.13957039"

# Strictly isolated empirical comparison boundary (NEVER used in any upstream formula or gate)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_alpha_em_inv_mz_msbar": "127.951",
    "pdg2024_alpha_em_inv_mz_msbar_unc": "0.009",
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_msbar_mz_unc": _NI.uncertainty("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2022_sin2_msbar_mz_ref": "0.23122",
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
    "superk2020_tau_p_e_pi0_90cl_yr": "2.4e34",
}


def _arb_fmt(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _verify_symbolic_stage_t2() -> dict[str, int]:
    """Exact SymPy certification of every Stage-T2 [CommRing R] identity in
    SO10HeavyThresholdAndWeinbergAlphaSClosure.lean."""
    pi_s, uEM, d1, d2, d3, duBL, du2, du3 = sp.symbols("pi uEM d1 d2 d3 duBL du2 du3")
    du1 = (2 * duBL + 3 * du2) / sp.Integer(5)
    uU0 = (3 * uEM - 5 * d1 - 3 * d2) / sp.Integer(8)
    uU1 = (3 * uEM - 5 * (d1 + du1) - 3 * (d2 + du2)) / sp.Integer(8)
    u20, u21 = uU0 + d2, uU1 + d2 + du2
    u30, u31 = uU0 + d3, uU1 + d3 + du3

    s1_def = (
        int(sp.simplify(4 * (u21 - u20) - (du2 - duBL)) != 0)
        + int(sp.simplify(4 * (u31 - u30) - (4 * du3 - duBL - 3 * du2)) != 0)
    )

    def whA2(w: int, sbl2: int, s22: int) -> int:
        return w * (sbl2 - s22)

    def whB2(w: int, sbl2: int, s22: int, s32: int) -> int:
        return w * (sbl2 + 3 * s22 - 4 * s32)

    # §2 completeness for 10, 45, 54
    s2_comp = (
        int((whA2(2, 2, 0) + whA2(2, 0, 2)) != 0)
        + int((whB2(2, 2, 0, 2) + whB2(2, 0, 2, 0)) != 0)
        + int((whA2(1, 0, 0) + whA2(1, 0, 4) + whA2(2, 4, 0) + whA2(2, 4, 6)) != 0)
        + int((whB2(1, 0, 0, 6) + whB2(1, 0, 4, 0) + whB2(2, 4, 0, 1) + whB2(2, 4, 6, 4)) != 0)
        + int((whA2(2, 8, 0) + whA2(1, 0, 0) + whA2(1, 0, 12) + whA2(2, 4, 6)) != 0)
        + int((whB2(2, 8, 0, 5) + whB2(1, 0, 0, 6) + whB2(1, 0, 12, 0) + whB2(2, 4, 6, 4)) != 0)
    )

    # §2 selection rule (whA2 * whB2 <= 0 on all 10, 45, 54, V_SO10; > 0 on three 126_H channels)
    non_sim = [
        (2, 2, 0, 2), (2, 0, 2, 0),
        (1, 0, 0, 6), (1, 0, 4, 0), (2, 4, 0, 1), (2, 4, 6, 4),
        (2, 8, 0, 5), (1, 0, 12, 0),
        (-21, 4, 6, 4), (-21, 4, 0, 1),
    ]
    sim_126 = [(2, 18, 4, 0), (2, 0, 16, 24), (2, 12, 24, 30)]
    s2_sel = sum(int(whA2(w, a, b) * whB2(w, a, b, c) > 0) for w, a, b, c in non_sim) + sum(
        int(whA2(w, a, b) * whB2(w, a, b, c) <= 0) for w, a, b, c in sim_126
    )

    # §3 universal finite MSbar gauge threshold (SO(10)/G_LR + W_R^+-)
    sub_fin = {duBL: -sp.Integer(14) / (24 * pi_s), du2: -sp.Integer(6) / (24 * pi_s), du3: -sp.Integer(5) / (24 * pi_s)}
    s3_def = (
        int(sp.simplify(12 * pi_s * (u21 - u20).subs(sub_fin) - 1) != 0)
        + int(sp.simplify(8 * pi_s * (u31 - u30).subs(sub_fin) - 1) != 0)
    )

    tot = s1_def + s2_comp + s2_sel + s3_def
    return {
        "total_symbolic_defects": tot,
        "weinberg_hall_matrix_defects": s1_def,
        "so10_completeness_defects": s2_comp,
        "so10_selection_rule_defects": s2_sel,
        "universal_finite_msbar_gauge_defects": s3_def,
    }


# ── Self-Contained Zero-Fit QOU alpha_MSbar^{-1}(M_Z) (Arm B: Chiral VMD + GMO m_phi + 3L QCD) ──

def _as_1l_arb(q_val: arb, nf: int, q_ref: arb, as_ref: arb, pi_val: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return as_ref / (arb(1) + (b0 / (arb(2) * pi_val)) * as_ref * (q_val / q_ref).log())


def _i_qcd_arb(as1: arb, as2: arb, b0: arb, c2: arb, pi_val: arb) -> arb:
    return (arb(4) / b0) * (as1 / as2).log() + (arb(4) * c2 / (pi_val * b0)) * (as1 - as2)


def _compute_qou_alpha_msbar_arm_b_arb(
    m_V: arb, m_phi: arb, m_c: arb, m_b: arb, mz_val: arb, mw_val: arb,
    as_mz: arb, alpha_inv_0: arb, m_e: arb, m_mu: arb, m_tau: arb, pi_val: arb, z3_val: arb,
) -> arb:
    alpha0 = arb(1) / alpha_inv_0
    c2_0 = arb(365) / arb(24) - arb(11) * z3_val
    c2_nf = arb(11) / arb(12) - (arb(2) / arb(3)) * z3_val
    c2_3, c2_4, c2_5 = c2_0 - arb(3) * c2_nf, c2_0 - arb(4) * c2_nf, c2_0 - arb(5) * c2_nf
    b0_3, b0_4, b0_5 = arb(9), arb(25) / arb(3), arb(23) / arb(3)
    k2_msbar = arb(55) / arb(12) - arb(4) * z3_val

    as_mb = _as_1l_arb(m_b, 5, mz_val, as_mz, pi_val)
    as_mc = _as_1l_arb(m_c, 4, m_b, as_mb, pi_val)

    s0_ud = pi_val * (m_V ** 2) / arb("1.1")
    for _ in range(96):
        ap = _as_1l_arb(s0_ud.sqrt(), 3, m_c, as_mc, pi_val) / pi_val
        s0_ud = (pi_val * (m_V ** 2) / (arb(1) + ap + c2_3 * (ap ** 2))).mid()
    as_s0_ud = _as_1l_arb(s0_ud.sqrt(), 3, m_c, as_mc, pi_val)

    s0_s = pi_val * (m_phi ** 2) / arb("1.1")
    for _ in range(96):
        ap = _as_1l_arb(s0_s.sqrt(), 4, m_b, as_mb, pi_val) / pi_val
        s0_s = (pi_val * (m_phi ** 2) / (arb(1) + ap + c2_4 * (ap ** 2))).mid()
    as_s0_s = _as_1l_arb(s0_s.sqrt(), 4, m_b, as_mb, pi_val)

    i_ud = _i_qcd_arb(as_s0_ud, as_mc, b0_3, c2_3, pi_val) + _i_qcd_arb(as_mc, as_mb, b0_4, c2_4, pi_val) + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
    i_s = _i_qcd_arb(as_s0_s, as_mb, b0_4, c2_4, pi_val) + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
    i_c = _i_qcd_arb(as_mc, as_mb, b0_4, c2_4, pi_val) + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
    i_b = _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)

    mz2 = mz_val * mz_val
    pref = alpha0 / (arb(3) * pi_val)
    da_vmd = (arb(5) / arb(9)) * alpha0 * (mz2 / (mz2 - m_V * m_V)) + (arb(1) / arb(9)) * alpha0 * (mz2 / (mz2 - m_phi * m_phi))
    da_had5 = (
        da_vmd
        + pref * (arb(5) / arb(3)) * (((mz2 - s0_ud) / s0_ud).log() + i_ud)
        + pref * (arb(1) / arb(3)) * (((mz2 - s0_s) / s0_s).log() + i_s)
        + pref * (arb(4) / arb(3)) * ((mz2 / (m_c * m_c)).log() - arb(5) / arb(3) + i_c + k2_msbar * (as_mc / pi_val))
        + pref * (arb(1) / arb(3)) * ((mz2 / (m_b * m_b)).log() - arb(5) / arb(3) + i_b + k2_msbar * (as_mb / pi_val))
    )
    da_lep = pref * sum((((mz_val / ml) ** 2).log() - arb(5) / arb(3) for ml in (m_e, m_mu, m_tau)), arb(0)) + (
        (alpha0 / pi_val) ** 2
    ) * sum(((arb(1) / arb(4)) * ((mz_val / ml) ** 2).log() + z3_val - arb(5) / arb(24) for ml in (m_e, m_mu, m_tau)), arb(0))
    d_os_ms_1l = -(arb(100) / arb(27) - arb(1) / arb(6) - (arb(7) / arb(4)) * ((mz_val / mw_val) ** 2).log()) / pi_val
    d_os_ms_2l_qcd = -(arb(11) / arb(9)) * (as_mz / (pi_val ** 2)) * k2_msbar
    d_os_ms_2l_qed = -(arb(116) / arb(27)) * (alpha0 / (pi_val ** 2)) * (arb(55) / arb(48) - z3_val)
    return alpha_inv_0 * (arb(1) - da_lep - da_had5) + d_os_ms_1l + d_os_ms_2l_qcd + d_os_ms_2l_qed


# ── Exact Self-Consistent 2-Loop Machacek-Vaughn Three-Stage LR + Weinberg-Hall Threshold Runner ──

def _sm_b1_arb(nh: int) -> list[arb]:
    return [arb(120 + 3 * nh) / arb(30), arb(-100 + 5 * nh) / arb(30), arb(-7)]


def _sm_b2_arb(nh: int) -> list[list[arb]]:
    return [
        [arb(19) / arb(5) + arb(9 * nh) / arb(50), arb(9) / arb(5) + arb(9 * nh) / arb(10), arb(44) / arb(5)],
        [arb(3) / arb(5) + arb(3 * nh) / arb(10), arb(11) / arb(3) + arb(13 * nh) / arb(6), arb(12)],
        [arb(11) / arb(10), arb(9) / arb(2), arb(-26)],
    ]


def _lr_b1_arb(np_: int, nc_: int, nd_: int) -> list[arb]:
    return [
        arb(120 + 15 * nc_ + 90 * nd_) / arb(30),
        arb(-100 + 10 * np_ + 5 * nc_ + 20 * nd_) / arb(30),
        arb(-7),
    ]


def _lr_b2_arb(np_: int, nc_: int, nd_: int) -> list[list[arb]]:
    return [
        [arb(7) / arb(2) + arb(9 * nc_) / arb(4) + arb(54 * nd_), arb(9) + arb(9 * nc_) / arb(2) + arb(72 * nd_), arb(4)],
        [arb(3) / arb(2) + arb(3 * nc_) / arb(4) + arb(12 * nd_), arb(11) / arb(3) + arb(22 * np_) / arb(3) + arb(13 * nc_) / arb(6) + arb(56 * nd_) / arb(3), arb(12)],
        [arb(1) / arb(2), arb(9), arb(-26)],
    ]


def _adf_step_arb(
    u_hi: list[arb], b1: list[arb], b2: list[list[arb]], l_step: arb, pi_val: arb, yt2: arb | None = None
) -> list[arb]:
    fp = arb(4) * pi_val
    u1 = [u_hi[i] + b1[i] * l_step for i in range(3)]
    d2 = [arb(0), arb(0), arb(0)]
    for j in range(3):
        fj = l_step / (fp * u_hi[j]) if b1[j] == 0 else (u1[j] / u_hi[j]).log() / (fp * b1[j])
        for i in range(3):
            d2[i] = d2[i] + b2[i][j] * fj
    if yt2 is not None:
        c_yt = [arb(17) / arb(10), arb(3) / arb(2), arb(2)]
        den = arb(16) * (pi_val ** 2)
        for i in range(3):
            d2[i] = d2[i] - c_yt[i] * yt2 * l_step / den
    return [u1[i] + d2[i] for i in range(3)]


def _solve_3stage_with_wh_arb(
    u_em_target: arb,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: arb,
    l_mid: arb,
    l_ir: arb,
    du_uv: tuple[arb, arb, arb],
    du_mr: tuple[arb, arb, arb],
    pi_val: arb,
    yt2_sm: arb | None = None,
) -> tuple[arb, arb, arb, arb]:
    """Self-consistent 2-loop Route-B solver with exact Weinberg-Hall matching shifts
    du_uv = (du_BL, du_2, du_3) at M_U and du_mr = (du_1, du_2, du_3) at M_{W_R}."""
    b1_lr = _lr_b1_arb(np_, nc_, nd_)
    b2_lr = _lr_b2_arb(np_, nc_, nd_)
    b1_eff = (arb(2) / arb(5)) * b1_lr[0] + (arb(3) / arb(5)) * b1_lr[1]
    sm2, sm1 = _sm_b1_arb(2), _sm_b1_arb(1)
    d1 = b1_eff * l_uv + sm2[0] * l_mid + sm1[0] * l_ir + (arb(2) / arb(5)) * du_uv[0] + (arb(3) / arb(5)) * du_uv[1] + du_mr[0]
    d2 = b1_lr[1] * l_uv + sm2[1] * l_mid + sm1[1] * l_ir + du_uv[1] + du_mr[1]
    slope = arb(8) / arb(3)
    u_uv = (arb(3) * u_em_target - arb(5) * d1 - arb(3) * d2) / arb(8)

    for _ in range(68):
        u_lr = _adf_step_arb([u_uv + du_uv[0], u_uv + du_uv[1], u_uv + du_uv[2]], b1_lr, b2_lr, l_uv, pi_val)
        u_mr = [
            (arb(2) / arb(5)) * u_lr[0] + (arb(3) / arb(5)) * u_lr[1] + du_mr[0],
            u_lr[1] + du_mr[1],
            u_lr[2] + du_mr[2],
        ]
        u_h2 = _adf_step_arb(u_mr, sm2, _sm_b2_arb(2), l_mid, pi_val, yt2_sm) if l_mid > 0 else u_mr
        u_mz = _adf_step_arb(u_h2, sm1, _sm_b2_arb(1), l_ir, pi_val, yt2_sm) if l_ir > 0 else u_h2
        res = (arb(5) / arb(3)) * u_mz[0] + u_mz[1] - u_em_target
        u_uv = (u_uv - res / slope).mid()

    u_lr = _adf_step_arb([u_uv + du_uv[0], u_uv + du_uv[1], u_uv + du_uv[2]], b1_lr, b2_lr, l_uv, pi_val)
    u_mr = [
        (arb(2) / arb(5)) * u_lr[0] + (arb(3) / arb(5)) * u_lr[1] + du_mr[0],
        u_lr[1] + du_mr[1],
        u_lr[2] + du_mr[2],
    ]
    u_h2 = _adf_step_arb(u_mr, sm2, _sm_b2_arb(2), l_mid, pi_val, yt2_sm) if l_mid > 0 else u_mr
    u_mz = _adf_step_arb(u_h2, sm1, _sm_b2_arb(1), l_ir, pi_val, yt2_sm) if l_ir > 0 else u_h2
    u_em_sc = (arb(5) / arb(3)) * u_mz[0] + u_mz[1]
    return u_uv, u_mz[1] / u_em_sc, arb(1) / u_mz[2], abs(u_em_sc - u_em_target)


def _solve_3stage_with_wh_mp(
    u_em_target: mp.mpf,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: mp.mpf,
    l_mid: mp.mpf,
    l_ir: mp.mpf,
    du_uv: tuple[mp.mpf, mp.mpf, mp.mpf],
    du_mr: tuple[mp.mpf, mp.mpf, mp.mpf],
    yt2_sm: mp.mpf | None = None,
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Independent 115-dps mpmath cross-check of the self-consistent 2-loop Weinberg-Hall solver."""
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        fp = mp.mpf(4) * pi_m

        def sm_b1_m(nh: int) -> list[mp.mpf]:
            return [mp.mpf(120 + 3 * nh) / 30, mp.mpf(-100 + 5 * nh) / 30, mp.mpf(-7)]

        def sm_b2_m(nh: int) -> list[list[mp.mpf]]:
            return [
                [mp.mpf(19) / 5 + mp.mpf(9 * nh) / 50, mp.mpf(9) / 5 + mp.mpf(9 * nh) / 10, mp.mpf(44) / 5],
                [mp.mpf(3) / 5 + mp.mpf(3 * nh) / 10, mp.mpf(11) / 3 + mp.mpf(13 * nh) / 6, mp.mpf(12)],
                [mp.mpf(11) / 10, mp.mpf(9) / 2, mp.mpf(-26)],
            ]

        b1_lr = [mp.mpf(120 + 15 * nc_ + 90 * nd_) / 30, mp.mpf(-100 + 10 * np_ + 5 * nc_ + 20 * nd_) / 30, mp.mpf(-7)]
        b2_lr = [
            [mp.mpf(7) / 2 + mp.mpf(9 * nc_) / 4 + mp.mpf(54 * nd_), mp.mpf(9) + mp.mpf(9 * nc_) / 2 + mp.mpf(72 * nd_), mp.mpf(4)],
            [mp.mpf(3) / 2 + mp.mpf(3 * nc_) / 4 + mp.mpf(12 * nd_), mp.mpf(11) / 3 + mp.mpf(22 * np_) / 3 + mp.mpf(13 * nc_) / 6 + mp.mpf(56 * nd_) / 3, mp.mpf(12)],
            [mp.mpf(1) / 2, mp.mpf(9), mp.mpf(-26)],
        ]

        def adf_m(u_hi: list[mp.mpf], b1: list[mp.mpf], b2: list[list[mp.mpf]], ls: mp.mpf, yt2: mp.mpf | None = None) -> list[mp.mpf]:
            u1 = [u_hi[i] + b1[i] * ls for i in range(3)]
            d2 = [mp.mpf(0), mp.mpf(0), mp.mpf(0)]
            for j in range(3):
                fj = ls / (fp * u_hi[j]) if b1[j] == 0 else mp.log(u1[j] / u_hi[j]) / (fp * b1[j])
                for i in range(3):
                    d2[i] += b2[i][j] * fj
            if yt2 is not None:
                for i, c in enumerate((mp.mpf(17) / 10, mp.mpf(3) / 2, mp.mpf(2))):
                    d2[i] -= c * yt2 * ls / (mp.mpf(16) * (pi_m ** 2))
            return [u1[i] + d2[i] for i in range(3)]

        b1_eff = mp.mpf(2) / 5 * b1_lr[0] + mp.mpf(3) / 5 * b1_lr[1]
        sm2, sm1 = sm_b1_m(2), sm_b1_m(1)
        d1 = b1_eff * l_uv + sm2[0] * l_mid + sm1[0] * l_ir + mp.mpf(2) / 5 * du_uv[0] + mp.mpf(3) / 5 * du_uv[1] + du_mr[0]
        d2 = b1_lr[1] * l_uv + sm2[1] * l_mid + sm1[1] * l_ir + du_uv[1] + du_mr[1]
        slope = mp.mpf(8) / 3
        u_uv = (3 * u_em_target - 5 * d1 - 3 * d2) / 8
        for _ in range(68):
            u_lr = adf_m([u_uv + du_uv[0], u_uv + du_uv[1], u_uv + du_uv[2]], b1_lr, b2_lr, l_uv)
            u_mr = [mp.mpf(2) / 5 * u_lr[0] + mp.mpf(3) / 5 * u_lr[1] + du_mr[0], u_lr[1] + du_mr[1], u_lr[2] + du_mr[2]]
            u_h2 = adf_m(u_mr, sm2, sm_b2_m(2), l_mid, yt2_sm) if l_mid > 0 else u_mr
            u_mz = adf_m(u_h2, sm1, sm_b2_m(1), l_ir, yt2_sm) if l_ir > 0 else u_h2
            u_uv -= (mp.mpf(5) / 3 * u_mz[0] + u_mz[1] - u_em_target) / slope
        u_lr = adf_m([u_uv + du_uv[0], u_uv + du_uv[1], u_uv + du_uv[2]], b1_lr, b2_lr, l_uv)
        u_mr = [mp.mpf(2) / 5 * u_lr[0] + mp.mpf(3) / 5 * u_lr[1] + du_mr[0], u_lr[1] + du_mr[1], u_lr[2] + du_mr[2]]
        u_h2 = adf_m(u_mr, sm2, sm_b2_m(2), l_mid, yt2_sm) if l_mid > 0 else u_mr
        u_mz = adf_m(u_h2, sm1, sm_b2_m(1), l_ir, yt2_sm) if l_ir > 0 else u_h2
        u_em_sc = mp.mpf(5) / 3 * u_mz[0] + u_mz[1]
        return u_uv, u_mz[1] / u_em_sc, mp.mpf(1) / u_mz[2]


def run_probe() -> dict[str, Any]:
    set_compute_dps(WORK_DPS)
    flint_ctx.dps = WORK_DPS

    sym_check = _verify_symbolic_stage_t2()

    # Load certified QOU upstream witnesses
    w_met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_qcd = json.loads((_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_dis = json.loads((_ROOT / "computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_had = json.loads((_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_vev = json.loads((_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text(encoding="utf-8"))["data"]
    w_pub = json.loads((_ROOT / "computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_hbt = json.loads((_ROOT / "computations/standard_model/higgs-pair-bottom-tau.witness.json").read_text(encoding="utf-8"))["data"]

    with mp.workdps(WORK_DPS):
        q0_m = q_at(WORK_DPS)
        vol41_m = vol_4_1_at(WORK_DPS)
        q0_str = fmt(q0_m, WORK_DPS)
        q0_50 = fmt(q0_m, 50)
        vol41_str = fmt(vol41_m, WORK_DPS)

    pi_a = arb.pi()
    two_pi_a = arb(2) * pi_a
    z3_a = arb.zeta(arb(3))
    ln10_a = arb(10).log()
    q0_a = arb(q0_str)
    vol41_a = arb(vol41_str)
    qi0_a = arb(1) / q0_a
    h0_a = q0_a - qi0_a
    hbar_a = arb(1) - qi0_a
    u0_sw_a = q0_a ** 2 - arb(1)
    q2_a = q0_a + qi0_a

    # Zero-fit QOU inputs & closed alpha_MSbar^{-1}(M_Z) = 127.953317 (Arm B)
    alpha_inv_0_a = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    mz_qou_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])
    m_c_qcd_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"])
    m_b_qcd_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"])
    m_tau_qou_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_tau_QOU_Koide_GeV_85dps"])
    as_mz_qou_a = arb(w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"])
    v_ew_qou_a = arb(w_vev["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["v_GeV"])
    m_K_qou_a = arb(w_had["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"]) / arb(1000)

    m_e_a = arb(codata("electron mass energy equivalent in MeV").value_str) / arb(1000)
    m_p_a = m_e_a * arb(codata("proton-electron mass ratio").value_str)
    m_pi_a = arb(M_PI_CHARGED_GEV_STR)
    m_mu_qou_a = m_e_a * vol41_a / (hbar_a ** 2)

    def tmul_a(m: int) -> arb:
        return sum((arb(_binom(m + j, 2 * j)) * (h0_a ** (2 * j)) for j in range(m + 1)), arb(0))

    r_zw_a = tmul_a(3) * (q2_a ** 2) / (tmul_a(2) * arb(4))
    mw_qou_a = mz_qou_a / r_zw_a
    m_V_chiral_a = (arb(2) / arb(3)).sqrt() * m_p_a
    m_phi_gmo_a = (m_V_chiral_a ** 2 + arb(2) * (m_K_qou_a ** 2 - m_pi_a ** 2)).sqrt()

    u_em_closed_a = _compute_qou_alpha_msbar_arm_b_arb(
        m_V_chiral_a, m_phi_gmo_a, m_c_qcd_a, m_b_qcd_a, mz_qou_a, mw_qou_a,
        as_mz_qou_a, alpha_inv_0_a, m_e_a, m_mu_qou_a, m_tau_qou_a, pi_a, z3_a,
    )

    # Exact proton-lifetime calibration from proton-decay-and-seesaw-scale-bridge.witness.json
    ref = w_pub["proton_decay_four_cells_85dps"]["custodial_minimal_doublet_1110"]
    ref_u_a = arb(ref["alpha_U_inv"])
    ref_logMU_a = arb(ref["log10_MU_GeV"])
    ref_tau_so10_a = arb(ref["tau_SO10_yr"])
    sk_bound_a = arb(COMPARISON_BOUNDARY["superk2020_tau_p_e_pi0_90cl_yr"])

    def tau_so10_yr(u_uv: arb, mu_gev: arb) -> arb:
        return ref_tau_so10_a * ((u_uv / ref_u_a) ** 2) * (arb(10) ** (arb(4) * (mu_gev.log() / ln10_a - ref_logMU_a)))

    # QOU-native intermediate & UV scales (Sweedler rungs + #21339 partner_54 / partner_45 midpoints)
    rows54 = [r for r in w_hbt["rows"] if r["partner"] == "54" and r["k"] == "1"]
    rows45 = [r for r in w_hbt["rows"] if r["partner"] == "45" and r["k"] == "1"]
    p54_log10_vr = (min(arb(r["log10_vR_GeV"]) for r in rows54) + max(arb(r["log10_vR_GeV"]) for r in rows54)) / arb(2)
    p45_log10_vr = (min(arb(r["log10_vR_GeV"]) for r in rows45) + max(arb(r["log10_vR_GeV"]) for r in rows45)) / arb(2)
    g2_over_sqrt2_a = (arb(4) * pi_a / arb("41.5")).sqrt() / arb(2).sqrt()

    mr_map: dict[str, arb] = {
        "MR_Sweedler_k14": mz_qou_a * (u0_sw_a ** (-14)),
        "MR_Sweedler_k15": mz_qou_a * (u0_sw_a ** (-15)),
        "MR_partner45_vR": arb(10) ** p45_log10_vr,
        "MR_partner54_MWR": (arb(10) ** p54_log10_vr) * g2_over_sqrt2_a,
    }
    mu_map: dict[str, arb] = {
        "MU_Sweedler_k21": mz_qou_a * (u0_sw_a ** (-21)),
        "MU_Seesaw_k12": (v_ew_qou_a ** 2) / ((u0_sw_a ** 12) * m_e_a),
        "MU_Sweedler_k22": mz_qou_a * (u0_sw_a ** (-22)),
        "MU_Sweedler_k23": mz_qou_a * (u0_sw_a ** (-23)),
    }

    # Universal zero-parameter finite MSbar gauge threshold (SO(10)/G_LR at M_U + W_R^+- at M_{W_R})
    # SO(10)/G_LR: du_BL = -4/(12pi), du_2 = -3/(12pi), du_3 = -5/(24pi)
    # W_R^+- at M_R: du_1 = -(3/5)*2/(12pi) = -1/(10pi), du_2 = 0, du_3 = 0
    du_uv_fin = (-arb(4) / (arb(12) * pi_a), -arb(3) / (arb(12) * pi_a), -arb(5) / (arb(24) * pi_a))
    du_mr_fin = (-arb(1) / (arb(10) * pi_a), arb(0), arb(0))
    du_zero = (arb(0), arb(0), arb(0))

    # Canonical zero-fit q_0^k SO(10) threshold splittings (du_i = -(w * S_i / (12 pi)) * ln(M/mu)):
    # 1. Pati-Salam gauge boson X_PS = (3,1,1,+4/3)_V at M = M_U / q_0^3 (w = -21, S = (2, 0, 1/2)):
    ln_q0 = q0_a.log()
    eta_m3 = -arb(3) * ln_q0
    du_uv_xps_qm3 = (
        du_uv_fin[0] - (-arb(21) * arb(2) * eta_m3) / (arb(12) * pi_a),
        du_uv_fin[1],
        du_uv_fin[2] - (-arb(21) * (arb(1) / arb(2)) * eta_m3) / (arb(12) * pi_a),
    )
    # 2. Above + 45_H color octet (8,1,1,0)_R at M = M_U / q_0^2 (w = 1, S = (0, 0, 3)):
    eta_m2 = -arb(2) * ln_q0
    du_uv_xps_qm3_oct_qm2 = (
        du_uv_xps_qm3[0],
        du_uv_xps_qm3[1],
        du_uv_xps_qm3[2] - (arb(1) * arb(3) * eta_m2) / (arb(12) * pi_a),
    )

    sin2_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"])
    sin2_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz_unc"])
    sin2_22_a = arb(COMPARISON_BOUNDARY["pdg2022_sin2_msbar_mz_ref"])
    as_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"])
    as_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz_unc"])

    # Pre-registered benchmark grid across all 4 LR models & canonical thresholds (selected = "none")
    specs: list[tuple[str, tuple[int, int, int], str, str, int | None, str, tuple[arb, arb, arb], tuple[arb, arb, arb]]] = [
        ("Bidoublet_100__p45vR__k22__kH1__bare", (1, 0, 0), "MR_partner45_vR", "MU_Sweedler_k22", 1, "bare", du_zero, du_zero),
        ("Bidoublet_100__p45vR__k22__kH1__WHfin", (1, 0, 0), "MR_partner45_vR", "MU_Sweedler_k22", 1, "universal_WH_finite_MSbar_zero_splitting", du_uv_fin, du_mr_fin),
        ("Bidoublet_100__k15__k22__kH1__bare", (1, 0, 0), "MR_Sweedler_k15", "MU_Sweedler_k22", 1, "bare", du_zero, du_zero),
        ("Bidoublet_100__k15__k22__kH1__WHfin", (1, 0, 0), "MR_Sweedler_k15", "MU_Sweedler_k22", 1, "universal_WH_finite_MSbar_zero_splitting", du_uv_fin, du_mr_fin),
        ("Bidoublet_100__k15__k22__kH1__WHfin_XPS_qm3", (1, 0, 0), "MR_Sweedler_k15", "MU_Sweedler_k22", 1, "WH_fin + M(X_PS)/M_U = q_0^{-3}", du_uv_xps_qm3, du_mr_fin),
        ("Bidoublet_100__k15__k22__kH1__WHfin_XPS_qm3_Oct8_qm2", (1, 0, 0), "MR_Sweedler_k15", "MU_Sweedler_k22", 1, "WH_fin + M(X_PS)/M_U = q_0^{-3} + M(8_45)/M_U = q_0^{-2}", du_uv_xps_qm3_oct_qm2, du_mr_fin),
        ("Doublet_110__p45vR__Seesaw_k12__kH1__bare", (1, 1, 0), "MR_partner45_vR", "MU_Seesaw_k12", 1, "bare", du_zero, du_zero),
        ("Doublet_110__p45vR__Seesaw_k12__kH1__WHfin", (1, 1, 0), "MR_partner45_vR", "MU_Seesaw_k12", 1, "universal_WH_finite_MSbar_zero_splitting", du_uv_fin, du_mr_fin),
        ("Doublet_110__p45vR__Seesaw_k12__kH2__WHfin", (1, 1, 0), "MR_partner45_vR", "MU_Seesaw_k12", 2, "universal_WH_finite_MSbar_zero_splitting", du_uv_fin, du_mr_fin),
        ("Doublet_110__p45vR__Seesaw_k12__kH3__WHfin", (1, 1, 0), "MR_partner45_vR", "MU_Seesaw_k12", 3, "universal_WH_finite_MSbar_zero_splitting", du_uv_fin, du_mr_fin),
        ("HiggsPair_010__p54MWR__k23__NH1__bare", (0, 1, 0), "MR_partner54_MWR", "MU_Sweedler_k23", None, "bare", du_zero, du_zero),
        ("HiggsPair_010__p54MWR__k23__NH1__WHfin", (0, 1, 0), "MR_partner54_MWR", "MU_Sweedler_k23", None, "universal_WH_finite_MSbar_zero_splitting", du_uv_fin, du_mr_fin),
        ("Triplet_101__k14__k21__kH1__bare", (1, 0, 1), "MR_Sweedler_k14", "MU_Sweedler_k21", 1, "bare_SUPERK_EXCLUDED", du_zero, du_zero),
        ("Triplet_101__k14__k21__kH1__WHfin", (1, 0, 1), "MR_Sweedler_k14", "MU_Sweedler_k21", 1, "universal_WH_finite_MSbar_SUPERK_EXCLUDED", du_uv_fin, du_mr_fin),
    ]

    results_out: dict[str, Any] = {}
    max_rematch_res = arb(0)
    max_dual_engine_diff = mp.mpf(0)
    wh_fin_sign_pairs_verified = 0
    bare_cache: dict[tuple[str, str, str, int | None], tuple[arb, arb]] = {}

    for key, (np_, nc_, nd_), mr_k, mu_k, kh, th_desc, du_uv, du_mr in specs:
        mr_v = mr_map[mr_k]
        mu_v = mu_map[mu_k]
        mh2_v = mr_v if kh is None else mz_qou_a * (u0_sw_a ** (-kh))
        l_uv = (mu_v / mr_v).log() / two_pi_a
        l_mid = (mr_v / mh2_v).log() / two_pi_a
        l_ir = (mh2_v / mz_qou_a).log() / two_pi_a

        u_uv, s2, as_v, res_v = _solve_3stage_with_wh_arb(
            u_em_closed_a, np_, nc_, nd_, l_uv, l_mid, l_ir, du_uv, du_mr, pi_a, arb(1)
        )
        if res_v > max_rematch_res:
            max_rematch_res = res_v
        tp_yr = tau_so10_yr(u_uv, mu_v)
        sk_status = "ALLOWED" if tp_yr > sk_bound_a else "EXCLUDED"

        base_id = (f"{np_}{nc_}{nd_}", mr_k, mu_k, kh)
        if th_desc.startswith("bare"):
            bare_cache[base_id] = (s2, as_v)
        elif th_desc.startswith("universal_WH_finite") and base_id in bare_cache:
            s2_b, as_b = bare_cache[base_id]
            if s2 > s2_b and as_v < as_b:
                wh_fin_sign_pairs_verified += 1

        # Dual-engine 115-dps mpmath cross-check on 4 headline rows
        if key in (
            "Bidoublet_100__p45vR__k22__kH1__WHfin",
            "Bidoublet_100__k15__k22__kH1__WHfin_XPS_qm3_Oct8_qm2",
            "Doublet_110__p45vR__Seesaw_k12__kH1__bare",
            "Triplet_101__k14__k21__kH1__WHfin",
        ):
            with mp.workdps(WORK_DPS):
                u_uv_m, s2_m, as_m = _solve_3stage_with_wh_mp(
                    mp.mpf(_arb_fmt(u_em_closed_a, WORK_DPS)),
                    np_, nc_, nd_,
                    mp.mpf(_arb_fmt(l_uv, WORK_DPS)),
                    mp.mpf(_arb_fmt(l_mid, WORK_DPS)),
                    mp.mpf(_arb_fmt(l_ir, WORK_DPS)),
                    tuple(mp.mpf(_arb_fmt(x, WORK_DPS)) for x in du_uv),
                    tuple(mp.mpf(_arb_fmt(x, WORK_DPS)) for x in du_mr),
                    mp.mpf(1),
                )
                for d_val in (
                    abs(mp.mpf(_arb_fmt(u_uv, WORK_DPS)) - u_uv_m),
                    abs(mp.mpf(_arb_fmt(s2, WORK_DPS)) - s2_m),
                    abs(mp.mpf(_arb_fmt(as_v, WORK_DPS)) - as_m),
                ):
                    if d_val > max_dual_engine_diff:
                        max_dual_engine_diff = d_val

        results_out[key] = {
            "lr_scalars": {"N_Phi": np_, "N_chi": nc_, "N_Delta": nd_},
            "mr_key": mr_k,
            "mu_key": mu_k,
            "k_H": "NH1_below_MR" if kh is None else kh,
            "threshold_spec": th_desc,
            "log10_M_R_GeV": _arb_fmt(mr_v.log() / ln10_a, 20),
            "log10_M_U_GeV": _arb_fmt(mu_v.log() / ln10_a, 20),
            "inv_alpha_U": _arb_fmt(u_uv, OUT_DPS),
            "sin2_thetaW_MZ_2loop_sc_yt1": _arb_fmt(s2, OUT_DPS),
            "alpha_s_MZ_2loop_sc_yt1": _arb_fmt(as_v, OUT_DPS),
            "sigma_sin2_vs_PDG2024_023129": _arb_fmt((s2 - sin2_pdg_a) / sin2_unc_a, 12),
            "sigma_sin2_vs_PDG2022_023122": _arb_fmt((s2 - sin2_22_a) / sin2_unc_a, 12),
            "sigma_alpha_s_vs_PDG2024_01180": _arb_fmt((as_v - as_pdg_a) / as_unc_a, 12),
            "tau_p_SO10_yr": _arb_fmt(tp_yr, 20),
            "tau_p_over_SuperK_2p4e34": _arb_fmt(tp_yr / sk_bound_a, 15),
            "superk_comparison_status_descriptive": sk_status,
        }

    wb = WitnessBuilder(
        "so10-heavy-threshold-and-weinberg-alphas-closure",
        engine="python-flint+mpmath+sympy",
        output_dir=_ROOT / "computations" / "standard_model",
    )
    wb.add_assertion(
        "symbolic_stage_t2_lean_identities_zero_defects",
        computed=str(sym_check["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of SO10HeavyThresholdAndWeinbergAlphaSClosure.lean (§1-§3)",
    )
    wb.add_assertion(
        "self_consistent_route_b_rematching_residual",
        computed=_arb_fmt(max_rematch_res, 15),
        expected="0",
        tolerance="1e-100",
        source="Exact Banach contraction residual |(5/3)u_1 + u_2 - u_EM| across all 14 SO(10) threshold rows",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_agreement",
        computed=fmt(max_dual_engine_diff, 15),
        expected="0",
        tolerance="1e-95",
        source="Independent FLINT arb (115 dps) vs mpmath (115 dps) agreement across 4 headline rows",
    )
    wb.add_assertion(
        "universal_finite_msbar_gauge_threshold_sign_verified",
        computed=str(wh_fin_sign_pairs_verified),
        expected="5",
        tolerance="0",
        source="Lean theorem universal_finite_msbar_gauge_threshold_pos verified on all 5 bare-vs-WHfin pairs (sin^2 UP and alpha_s DOWN)",
    )

    payload: dict[str, Any] = {
        "q0Anchor": "proton",
        "q0Value": q0_50,
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "tier2_continuum_bridge_caveat": (
            "Zero-fit alpha_MSbar^{-1}(M_Z) = 127.95332 uses the Tier-2 chiral VMD / SVZ duality hadronic VP bridge "
            "and Weinberg-Hall 1-loop MSbar EFT decoupling; partner_54/partner_45 v_R scales are read from #21339. "
            "All three are flagged as conditional continuum inputs requiring pure-QOU derivation workitems."
        ),
        "leanModule": "QOU.StandardModel.SO10HeavyThresholdAndWeinbergAlphaSClosure",
        "symbolic_stage_t2_verification": sym_check,
        "qou_inputs_and_closed_u_em": {
            "q0": _arb_fmt(q0_a, OUT_DPS),
            "alpha_MSbar_inv_MZ_QOU_ArmB": _arb_fmt(u_em_closed_a, OUT_DPS),
            "M_Z_qou_GeV": _arb_fmt(mz_qou_a, OUT_DPS),
            "log10_partner45_vR_mid_GeV": _arb_fmt(p45_log10_vr, 20),
            "log10_partner54_vR_mid_GeV": _arb_fmt(p54_log10_vr, 20),
            "log10_MU_k21_GeV": _arb_fmt(mu_map["MU_Sweedler_k21"].log() / ln10_a, 20),
            "log10_MU_Seesaw_k12_GeV": _arb_fmt(mu_map["MU_Seesaw_k12"].log() / ln10_a, 20),
            "log10_MU_k22_GeV": _arb_fmt(mu_map["MU_Sweedler_k22"].log() / ln10_a, 20),
            "log10_MU_k23_GeV": _arb_fmt(mu_map["MU_Sweedler_k23"].log() / ln10_a, 20),
        },
        "so10_threshold_and_proton_decay_benchmarks": results_out,
        "comparison_boundary_experimental": COMPARISON_BOUNDARY,
    }
    witness_path = wb.save(payload)
    return {"witness_path": str(witness_path), "all_passed": all(a.passed for a in wb.assertions)}


if __name__ == "__main__":
    res = run_probe()
    print(f"Wrote {res['witness_path']} (all_passed={res['all_passed']})")
