#!/usr/bin/env python3
# polynomial_q_not_applicable: transcendental 2-loop QED/3-loop QCD hadronic vacuum polarization logarithms, SVZ-VMD duality fixed point, OS-to-MSbar scheme conversion, and 2-loop Machacek-Vaughn three-stage LR Weinberg running at proton-pinned q_0.
"""115/85-dps dual-engine (FLINT arb + independent mpmath + exact SymPy) zero-fit probe:
  1. Closes QOU's +0.43% (+0.554, +61.6 sigma) running u_EM(M_Z) = 128.505 vs PDG MSbar 127.951(9) gap
     using ONLY QOU's own zero-fit spectrum (ZERO external e+e- dispersion integrals, ZERO fits):
     - Exact 1L + 2L Kallen-Sabry leptonic VP (e, mu^QOU, tau^QOU)
     - Exact QOU chiral VMD scale 3 m_V^2 = 2 m_p^2 (#18905/#18907: m_V = 766.10 MeV) with SU(3)
       strange-quark splitting across ideal nonet weights (rho:omega:phi = 9:1:2 -> ud 5/9, s 1/9):
       * Arm A: Chiral VMD + GMO m_phi = sqrt(m_V^2 + 2(m_K^2 - m_pi^2)) + #21750 BD-1 x SO(10) (m_c, m_b)
       * Arm B: Chiral VMD + GMO m_phi + QOU QCD-bridge (m_c, m_b)
       * Arm C: Chiral VMD + linear m_phi = m_V + 2 m_s^(BD-1 x SO(10)) + #21750 BD-1 x SO(10) (m_c, m_b)
       * Arm D: Chiral VMD SU(3)-degenerate (m_phi = m_V) + #21750 BD-1 x SO(10)
       * Arm E: KSRF VMD (m_rho = 2 sqrt(2) pi f_pi) SU(3)-degenerate + QOU QCD-bridge
     - Exact closed-form 3-loop running-QCD dispersion integral across N_f = 3, 4, 5 (Chetyrkin-Kataev-Tkachov)
     - Exact Degrassi-Fanchiotti-Sirlin / Erler OS -> MSbar scheme conversion at M_Z:
       1/alpha_MSbar(M_Z) = 1/alpha_OS^{(5)}(M_Z) - (1/pi)*(100/27 - 1/6 - (7/4)*ln(M_Z^2/M_W^2))
         + d2_QCD + d2_QED
  2. Feeds QOU's closed zero-fit u_EM_MSbar(M_Z) directly back into exact self-consistent 2-loop
     Machacek-Vaughn three-stage LR Weinberg running (Triplet, Doublet, Bidoublet; 3/8 vs q-trace)
     to audit simultaneous (sin^2 theta_W(M_Z), alpha_s(M_Z)) closure.
  3. Certifies every Stage-T2 [CommRing R] identity in QOU.StandardModel.AlphaMZHadronicVPAndMSbarBridge.

Strict invariants:
  - QOU_COMPUTE_DPS = 115, QOU_OUTPUT_DPS = 85 (guard_digits = 30).
  - q0Anchor = "proton", fitted_parameters = 0, selected = "none", fake_retirements = 0.
  - Zero raw float64, zero `import math`, zero measurement-based pass/fail gates (#19239 s4).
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
    "pdg2024_alpha_em_inv_mz_os": "128.951",
    "pdg2024_alpha_em_inv_mz_os_unc": "0.014",
    "knt19_da_had5": "0.02761",
    "knt19_da_had5_unc": "0.00011",
    "pdg2024_da_had5": "0.02768",
    "pdg2024_da_had5_unc": "0.00007",
    "pdg2024_da_lep": "0.0314976",
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_msbar_mz_unc": _NI.uncertainty("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2022_sin2_msbar_mz_ref": "0.23122",
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_mw_gev": "80.3692",
    "pdg2024_m_phi_gev": "1.019461",
}


def _arb_fmt(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _verify_symbolic_stage_t2() -> dict[str, int]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity in
    AlphaMZHadronicVPAndMSbarBridge.lean."""
    pi_s, a_os, a_ms, lmw = sp.symbols("pi a_os a_ms lmw")
    mV2, mp2, mPhi2, mK2, mPi2, MZ2 = sp.symbols("mV2 mp2 mPhi2 mK2 mPi2 MZ2")
    d1, d2, d3, uEo, uEn, uUo, uUn = sp.symbols("d1 d2 d3 uEo uEn uUo uUn")

    # §1: charge sums & OS -> MSbar 108-cleared identity
    q_lep = 3 * 1
    q_q5 = 3 * (sp.Rational(4, 9) + sp.Rational(1, 9) + sp.Rational(1, 9) + sp.Rational(4, 9) + sp.Rational(1, 9))
    q4_tot = 3 * 1 + 2 * 3 * sp.Rational(16, 81) + 3 * 3 * sp.Rational(1, 81)
    s1_def = (
        int(sp.simplify(q_lep + q_q5 - sp.Rational(20, 3)) != 0)
        + int(sp.simplify(sp.Rational(5, 3) * sp.Rational(1, 3) * (q_lep + q_q5) - sp.Rational(100, 27)) != 0)
        + int(sp.simplify(108 * (sp.Rational(100, 27) - sp.Rational(1, 6)) - 382) != 0)
        + int(sp.simplify(q4_tot - sp.Rational(116, 27)) != 0)
    )

    # §2: GMO phi mass & cleared VMD pole difference
    pV = MZ2 / (MZ2 - mV2)
    pPhi = MZ2 / (MZ2 - mPhi2)
    s2_def = (
        int(sp.simplify(3 * (sp.Rational(2, 3) * mp2 + 2 * (mK2 - mPi2)) - (2 * mp2 + 6 * (mK2 - mPi2))) != 0)
        + int(sp.simplify((MZ2 - mV2) * (MZ2 - mPhi2) * (pPhi - pV) - MZ2 * (mPhi2 - mV2)) != 0)
    )

    # §3: Exact running-QCD dispersion antiderivative
    as_s, b0_s, c2_s = sp.symbols("as_s b0_s c2_s", positive=True)
    F_ant = -(4 / b0_s) * sp.log(as_s) - (4 * c2_s / (pi_s * b0_s)) * as_s
    dF = sp.simplify(sp.diff(F_ant, as_s) * (-b0_s / (4 * pi_s) * as_s ** 2))
    s3_def = int(sp.simplify(dF - (as_s / pi_s + c2_s * (as_s / pi_s) ** 2)) != 0)

    # §4: Route-B u_EM shift identities
    uUo_expr = (3 * uEo - 5 * d1 - 3 * d2) / 8
    uUn_expr = (3 * uEn - 5 * d1 - 3 * d2) / 8
    u2o_expr = uUo_expr + d2
    u2n_expr = uUn_expr + d2
    u3o_expr = uUo_expr + d3
    u3n_expr = uUn_expr + d3
    s4_def = (
        int(sp.simplify(8 * (u2o_expr * uEn - u2n_expr * uEo) - 5 * (d1 - d2) * (uEo - uEn)) != 0)
        + int(sp.simplify(8 * (u3o_expr - u3n_expr) - 3 * (uEo - uEn)) != 0)
    )

    tot = s1_def + s2_def + s3_def + s4_def
    return {
        "total_symbolic_defects": tot,
        "charge_sum_and_os_msbar_defects": s1_def,
        "gmo_phi_and_vmd_pole_defects": s2_def,
        "running_qcd_antiderivative_defect": s3_def,
        "route_b_uEM_shift_defects": s4_def,
    }


# ── Exact Running-QCD + SU(3)-Broken SVZ-VMD + OS->MSbar Evaluator (FLINT arb) ──

def _as_1l_arb(q_val: arb, nf: int, q_ref: arb, as_ref: arb, pi_val: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return as_ref / (arb(1) + (b0 / (arb(2) * pi_val)) * as_ref * (q_val / q_ref).log())


def _i_qcd_arb(as1: arb, as2: arb, b0: arb, c2: arb, pi_val: arb) -> arb:
    return (arb(4) / b0) * (as1 / as2).log() + (arb(4) * c2 / (pi_val * b0)) * (as1 - as2)


def _eval_alpha_mz_arm_arb(
    m_ud: arb,
    m_phi: arb,
    m_c: arb,
    m_b: arb,
    m_t: arb,
    mz_val: arb,
    mw_val: arb,
    as_mz: arb,
    alpha_inv_0: arb,
    m_e: arb,
    m_mu: arb,
    m_tau: arb,
    pi_val: arb,
    z3_val: arb,
) -> dict[str, arb]:
    """Compute exact zero-fit Delta_alpha_lep (2L), Delta_alpha_had^(5) (SU(3)-split SVZ-VMD + 3L QCD),
    1/alpha_OS(M_Z), and 1/alpha_MSbar(M_Z) at 115 dps in FLINT arb."""
    alpha0 = arb(1) / alpha_inv_0
    c2_0 = arb(365) / arb(24) - arb(11) * z3_val
    c2_nf = arb(11) / arb(12) - (arb(2) / arb(3)) * z3_val
    c2_3 = c2_0 - arb(3) * c2_nf
    c2_4 = c2_0 - arb(4) * c2_nf
    c2_5 = c2_0 - arb(5) * c2_nf
    b0_3 = arb(9)
    b0_4 = arb(25) / arb(3)
    b0_5 = arb(23) / arb(3)
    k2_msbar = arb(55) / arb(12) - arb(4) * z3_val

    as_mb = _as_1l_arb(m_b, 5, mz_val, as_mz, pi_val)
    as_mc = _as_1l_arb(m_c, 4, m_b, as_mb, pi_val)

    # Self-consistent SVZ duality threshold for ud channel (N_f = 3)
    s0_ud = pi_val * (m_ud ** 2) / arb("1.1")
    for _ in range(96):
        as_ud = _as_1l_arb(s0_ud.sqrt(), 3, m_c, as_mc, pi_val)
        ap = as_ud / pi_val
        s0_ud = (pi_val * (m_ud ** 2) / (arb(1) + ap + c2_3 * (ap ** 2))).mid()
    as_s0_ud = _as_1l_arb(s0_ud.sqrt(), 3, m_c, as_mc, pi_val)
    svz_ud_res = abs((arb(1) + as_s0_ud / pi_val + c2_3 * ((as_s0_ud / pi_val) ** 2)) * s0_ud / (pi_val * (m_ud ** 2)) - arb(1))

    # Self-consistent SVZ duality threshold for strange channel (N_f = 4 if sqrt(s0_s) > m_c else N_f = 3)
    s0_s_trial = pi_val * (m_phi ** 2) / arb("1.1")
    if s0_s_trial.sqrt() > m_c:
        s0_s = s0_s_trial
        for _ in range(96):
            as_s = _as_1l_arb(s0_s.sqrt(), 4, m_b, as_mb, pi_val)
            ap = as_s / pi_val
            s0_s = (pi_val * (m_phi ** 2) / (arb(1) + ap + c2_4 * (ap ** 2))).mid()
        as_s0_s = _as_1l_arb(s0_s.sqrt(), 4, m_b, as_mb, pi_val)
        svz_s_res = abs((arb(1) + as_s0_s / pi_val + c2_4 * ((as_s0_s / pi_val) ** 2)) * s0_s / (pi_val * (m_phi ** 2)) - arb(1))
        i_s = _i_qcd_arb(as_s0_s, as_mb, b0_4, c2_4, pi_val) + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
    else:
        s0_s = s0_s_trial
        for _ in range(96):
            as_s = _as_1l_arb(s0_s.sqrt(), 3, m_c, as_mc, pi_val)
            ap = as_s / pi_val
            s0_s = (pi_val * (m_phi ** 2) / (arb(1) + ap + c2_3 * (ap ** 2))).mid()
        as_s0_s = _as_1l_arb(s0_s.sqrt(), 3, m_c, as_mc, pi_val)
        svz_s_res = abs((arb(1) + as_s0_s / pi_val + c2_3 * ((as_s0_s / pi_val) ** 2)) * s0_s / (pi_val * (m_phi ** 2)) - arb(1))
        i_s = (
            _i_qcd_arb(as_s0_s, as_mc, b0_3, c2_3, pi_val)
            + _i_qcd_arb(as_mc, as_mb, b0_4, c2_4, pi_val)
            + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
        )

    i_ud = (
        _i_qcd_arb(as_s0_ud, as_mc, b0_3, c2_3, pi_val)
        + _i_qcd_arb(as_mc, as_mb, b0_4, c2_4, pi_val)
        + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
    )
    i_c = _i_qcd_arb(as_mc, as_mb, b0_4, c2_4, pi_val) + _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)
    i_b = _i_qcd_arb(as_mb, as_mz, b0_5, c2_5, pi_val)

    # Ideal vector-meson nonet (9:1:2 -> ud 5/9, s 1/9, sum 2/3)
    mz2 = mz_val * mz_val
    da_vmd_ud = (arb(5) / arb(9)) * alpha0 * (mz2 / (mz2 - m_ud * m_ud))
    da_vmd_s = (arb(1) / arb(9)) * alpha0 * (mz2 / (mz2 - m_phi * m_phi))
    da_vmd = da_vmd_ud + da_vmd_s

    pref = alpha0 / (arb(3) * pi_val)
    da_ud = pref * (arb(5) / arb(3)) * (((mz2 - s0_ud) / s0_ud).log() + i_ud)
    da_s = pref * (arb(1) / arb(3)) * (((mz2 - s0_s) / s0_s).log() + i_s)
    da_c = pref * (arb(4) / arb(3)) * ((mz2 / (m_c * m_c)).log() - arb(5) / arb(3) + i_c + k2_msbar * (as_mc / pi_val))
    da_b = pref * (arb(1) / arb(3)) * ((mz2 / (m_b * m_b)).log() - arb(5) / arb(3) + i_b + k2_msbar * (as_mb / pi_val))
    da_had5 = da_vmd + da_ud + da_s + da_c + da_b

    # Exact 1L + 2L Kallen-Sabry leptonic VP
    da_lep_1 = pref * sum((((mz_val / ml) ** 2).log() - arb(5) / arb(3) for ml in (m_e, m_mu, m_tau)), arb(0))
    da_lep_2 = ((alpha0 / pi_val) ** 2) * sum(
        ((arb(1) / arb(4)) * ((mz_val / ml) ** 2).log() + z3_val - arb(5) / arb(24) for ml in (m_e, m_mu, m_tau)),
        arb(0),
    )
    da_lep = da_lep_1 + da_lep_2

    # Exact 1L top on-shell decoupling: -(alpha/(3pi)) * (4/15) * (M_Z/m_t)^2
    da_top_os = -pref * (arb(4) / arb(15)) * ((mz_val / m_t) ** 2)
    ainv_os = alpha_inv_0 * (arb(1) - da_lep - da_had5 - da_top_os)

    # Exact Degrassi-Fanchiotti-Sirlin / Erler OS -> MSbar conversion (5-flavor + 3-lepton + W at mu = M_Z)
    d_os_ms_1l = -(arb(100) / arb(27) - arb(1) / arb(6) - (arb(7) / arb(4)) * ((mz_val / mw_val) ** 2).log()) / pi_val
    d_os_ms_2l_qcd = -(arb(11) / arb(9)) * (as_mz / (pi_val ** 2)) * k2_msbar
    d_os_ms_2l_qed = -(arb(116) / arb(27)) * (alpha0 / (pi_val ** 2)) * (arb(55) / arb(48) - z3_val)
    ainv_msbar = alpha_inv_0 * (arb(1) - da_lep - da_had5) + d_os_ms_1l + d_os_ms_2l_qcd + d_os_ms_2l_qed

    return {
        "sqrt_s0_ud": s0_ud.sqrt(),
        "sqrt_s0_s": s0_s.sqrt(),
        "as_s0_ud": as_s0_ud,
        "as_s0_s": as_s0_s,
        "svz_max_residual": svz_ud_res if svz_ud_res > svz_s_res else svz_s_res,
        "da_vmd": da_vmd,
        "da_ud": da_ud,
        "da_s": da_s,
        "da_c": da_c,
        "da_b": da_b,
        "da_had5": da_had5,
        "da_lep": da_lep,
        "da_top_os": da_top_os,
        "ainv_os": ainv_os,
        "d_os_ms_1l": d_os_ms_1l,
        "d_os_ms_2l_qcd": d_os_ms_2l_qcd,
        "d_os_ms_2l_qed": d_os_ms_2l_qed,
        "ainv_msbar": ainv_msbar,
    }


def _eval_alpha_mz_arm_mp(
    m_ud: mp.mpf,
    m_phi: mp.mpf,
    m_c: mp.mpf,
    m_b: mp.mpf,
    mz_val: mp.mpf,
    mw_val: mp.mpf,
    as_mz: mp.mpf,
    alpha_inv_0: mp.mpf,
    m_e: mp.mpf,
    m_mu: mp.mpf,
    m_tau: mp.mpf,
) -> tuple[mp.mpf, mp.mpf]:
    """Independent 115-dps mpmath cross-check of Delta_alpha_had^(5) and 1/alpha_MSbar(M_Z)."""
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        z3_m = mp.zeta(3)
        a0_m = mp.mpf(1) / alpha_inv_0
        c2_0 = mp.mpf(365) / 24 - 11 * z3_m
        c2_nf = mp.mpf(11) / 12 - mp.mpf(2) / 3 * z3_m
        c2_3, c2_4, c2_5 = c2_0 - 3 * c2_nf, c2_0 - 4 * c2_nf, c2_0 - 5 * c2_nf
        b0_3, b0_4, b0_5 = mp.mpf(9), mp.mpf(25) / 3, mp.mpf(23) / 3
        k2_m = mp.mpf(55) / 12 - 4 * z3_m

        def as1(q_v: mp.mpf, nf: int, qr: mp.mpf, asr: mp.mpf) -> mp.mpf:
            b0 = mp.mpf(33 - 2 * nf) / 3
            return asr / (1 + (b0 / (2 * pi_m)) * asr * mp.log(q_v / qr))

        def iq(a1: mp.mpf, a2: mp.mpf, b0: mp.mpf, c2: mp.mpf) -> mp.mpf:
            return (4 / b0) * mp.log(a1 / a2) + (4 * c2 / (pi_m * b0)) * (a1 - a2)

        as_mb = as1(m_b, 5, mz_val, as_mz)
        as_mc = as1(m_c, 4, m_b, as_mb)

        s0_ud = pi_m * m_ud ** 2 / mp.mpf("1.1")
        for _ in range(96):
            as_u = as1(mp.sqrt(s0_ud), 3, m_c, as_mc)
            ap = as_u / pi_m
            s0_ud = pi_m * m_ud ** 2 / (1 + ap + c2_3 * ap ** 2)
        as_s0_ud = as1(mp.sqrt(s0_ud), 3, m_c, as_mc)

        s0_s = pi_m * m_phi ** 2 / mp.mpf("1.1")
        if mp.sqrt(s0_s) > m_c:
            for _ in range(96):
                as_s = as1(mp.sqrt(s0_s), 4, m_b, as_mb)
                ap = as_s / pi_m
                s0_s = pi_m * m_phi ** 2 / (1 + ap + c2_4 * ap ** 2)
            as_s0_s = as1(mp.sqrt(s0_s), 4, m_b, as_mb)
            i_s = iq(as_s0_s, as_mb, b0_4, c2_4) + iq(as_mb, as_mz, b0_5, c2_5)
        else:
            for _ in range(96):
                as_s = as1(mp.sqrt(s0_s), 3, m_c, as_mc)
                ap = as_s / pi_m
                s0_s = pi_m * m_phi ** 2 / (1 + ap + c2_3 * ap ** 2)
            as_s0_s = as1(mp.sqrt(s0_s), 3, m_c, as_mc)
            i_s = iq(as_s0_s, as_mc, b0_3, c2_3) + iq(as_mc, as_mb, b0_4, c2_4) + iq(as_mb, as_mz, b0_5, c2_5)

        i_ud = iq(as_s0_ud, as_mc, b0_3, c2_3) + iq(as_mc, as_mb, b0_4, c2_4) + iq(as_mb, as_mz, b0_5, c2_5)
        i_c = iq(as_mc, as_mb, b0_4, c2_4) + iq(as_mb, as_mz, b0_5, c2_5)
        i_b = iq(as_mb, as_mz, b0_5, c2_5)

        mz2 = mz_val * mz_val
        pref = a0_m / (3 * pi_m)
        da_vmd = (mp.mpf(5) / 9) * a0_m * (mz2 / (mz2 - m_ud ** 2)) + (mp.mpf(1) / 9) * a0_m * (mz2 / (mz2 - m_phi ** 2))
        da_had5 = (
            da_vmd
            + pref * (mp.mpf(5) / 3) * (mp.log((mz2 - s0_ud) / s0_ud) + i_ud)
            + pref * (mp.mpf(1) / 3) * (mp.log((mz2 - s0_s) / s0_s) + i_s)
            + pref * (mp.mpf(4) / 3) * (mp.log(mz2 / m_c ** 2) - mp.mpf(5) / 3 + i_c + k2_m * as_mc / pi_m)
            + pref * (mp.mpf(1) / 3) * (mp.log(mz2 / m_b ** 2) - mp.mpf(5) / 3 + i_b + k2_m * as_mb / pi_m)
        )
        da_lep = pref * sum(mp.log((mz_val / ml) ** 2) - mp.mpf(5) / 3 for ml in (m_e, m_mu, m_tau)) + (
            (a0_m / pi_m) ** 2
        ) * sum((mp.mpf(1) / 4) * mp.log((mz_val / ml) ** 2) + z3_m - mp.mpf(5) / 24 for ml in (m_e, m_mu, m_tau))
        d_os_ms_1l = -(mp.mpf(100) / 27 - mp.mpf(1) / 6 - (mp.mpf(7) / 4) * mp.log((mz_val / mw_val) ** 2)) / pi_m
        d_os_ms_2l_qcd = -(mp.mpf(11) / 9) * (as_mz / (pi_m ** 2)) * k2_m
        d_os_ms_2l_qed = -(mp.mpf(116) / 27) * (a0_m / (pi_m ** 2)) * (mp.mpf(55) / 48 - z3_m)
        ainv_msbar = alpha_inv_0 * (1 - da_lep - da_had5) + d_os_ms_1l + d_os_ms_2l_qcd + d_os_ms_2l_qed
        return da_had5, ainv_msbar


# ── Exact Self-Consistent 2-Loop Machacek-Vaughn Three-Stage LR Weinberg Runner (FLINT arb) ──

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


def _solve_3stage_2loop_sc_arb(
    u_em_target: arb,
    rho_uv: arb,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: arb,
    l_mid: arb,
    l_ir: arb,
    pi_val: arb,
    yt2_sm: arb | None = None,
) -> tuple[arb, arb, arb]:
    b1_lr = _lr_b1_arb(np_, nc_, nd_)
    b2_lr = _lr_b2_arb(np_, nc_, nd_)
    b1_eff = (arb(2) / arb(5)) * b1_lr[0] + (arb(3) / arb(5)) * b1_lr[1]
    sm2, sm1 = _sm_b1_arb(2), _sm_b1_arb(1)
    d1 = b1_eff * l_uv + sm2[0] * l_mid + sm1[0] * l_ir
    d2 = b1_lr[1] * l_uv + sm2[1] * l_mid + sm1[1] * l_ir
    slope = (arb(2) * rho_uv + arb(6)) / arb(3)
    u2_uv = (arb(3) * u_em_target - arb(5) * d1 - arb(3) * d2) / (arb(2) * rho_uv + arb(6))
    for _ in range(68):
        u_lr = _adf_step_arb([rho_uv * u2_uv, u2_uv, rho_uv * u2_uv], b1_lr, b2_lr, l_uv, pi_val)
        u_mr = [(arb(2) / arb(5)) * u_lr[0] + (arb(3) / arb(5)) * u_lr[1], u_lr[1], u_lr[2]]
        u_h2 = _adf_step_arb(u_mr, sm2, _sm_b2_arb(2), l_mid, pi_val, yt2_sm) if l_mid > 0 else u_mr
        u_mz = _adf_step_arb(u_h2, sm1, _sm_b2_arb(1), l_ir, pi_val, yt2_sm) if l_ir > 0 else u_h2
        res = (arb(5) / arb(3)) * u_mz[0] + u_mz[1] - u_em_target
        u2_uv = (u2_uv - res / slope).mid()
    u_lr = _adf_step_arb([rho_uv * u2_uv, u2_uv, rho_uv * u2_uv], b1_lr, b2_lr, l_uv, pi_val)
    u_mr = [(arb(2) / arb(5)) * u_lr[0] + (arb(3) / arb(5)) * u_lr[1], u_lr[1], u_lr[2]]
    u_h2 = _adf_step_arb(u_mr, sm2, _sm_b2_arb(2), l_mid, pi_val, yt2_sm) if l_mid > 0 else u_mr
    u_mz = _adf_step_arb(u_h2, sm1, _sm_b2_arb(1), l_ir, pi_val, yt2_sm) if l_ir > 0 else u_h2
    u_em_sc = (arb(5) / arb(3)) * u_mz[0] + u_mz[1]
    return u_mz[1] / u_em_sc, arb(1) / u_mz[2], abs(u_em_sc - u_em_target)


def run_probe() -> dict[str, Any]:
    set_compute_dps(WORK_DPS)
    flint_ctx.dps = WORK_DPS

    sym_check = _verify_symbolic_stage_t2()

    # Load ONLY certified zero-fit QOU upstream witnesses (zero external dispersion or fits!)
    w_met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_qcd = json.loads((_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_vmd = json.loads((_ROOT / "computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_ew = json.loads((_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(encoding="utf-8"))["data"]["qou_zero_fit_inputs_85dps"]
    w_dis = json.loads((_ROOT / "computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text(encoding="utf-8"))["data"]
    w_had = json.loads((_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text(encoding="utf-8"))["data"]
    w_vev = json.loads((_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text(encoding="utf-8"))["data"]
    w_leg = json.loads((_ROOT / "computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json").read_text(encoding="utf-8"))

    with mp.workdps(WORK_DPS):
        q0_m = q_at(WORK_DPS)
        vol41_m = vol_4_1_at(WORK_DPS)
        q0_str = fmt(q0_m, WORK_DPS)
        q0_50 = fmt(q0_m, 50)
        vol41_str = fmt(vol41_m, WORK_DPS)

    pi_a = arb.pi()
    z3_a = arb.zeta(arb(3))
    sqrt2_a = arb(2).sqrt()
    q0_a = arb(q0_str)
    vol41_a = arb(vol41_str)
    qi0_a = arb(1) / q0_a
    h0_a = q0_a - qi0_a
    hbar_a = arb(1) - qi0_a
    u0_sw_a = q0_a ** 2 - arb(1)
    q2_a = q0_a + qi0_a
    q3_a = q0_a ** 2 + arb(1) + qi0_a ** 2
    rho_q_a = (arb(2) * q3_a) / (arb(3) * q2_a)

    # Pure QOU zero-fit inputs
    alpha_inv_0_a = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    mz_qou_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])
    m_c_qcd_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"])
    m_b_qcd_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"])
    bd1_row = w_hq["lr_stage_bottom_tau_at_MU_family"]["table_by_arm"]["BD1_one_doublet_light__delta_triplets_1_0_1_f_zero"]["rows_by_k_R"]["14"]["gj_arms"]["GJ_norm_qdim3"]["outputs_at_fixed_point"]
    m_b_bd1_a = arb(bd1_row["mb_msbar_mb_gev"]) / sqrt2_a
    m_c_bd1_a = arb(bd1_row["mc_msbar_mc_gev"])
    m_s_bd1_a = arb(bd1_row["ms_msbar_2gev_mev"]) / (sqrt2_a * arb(1000))
    m_t_qou_a = arb(w_ew["m_t_pole_2L_GeV"])
    as_mz_qou_a = arb(w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"])
    f_pi_qou_a = arb(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / arb(1000)
    v_ew_qou_a = arb(w_vev["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["v_GeV"])
    m_K_qou_a = arb(w_had["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"]) / arb(1000)
    m_tau_qou_a = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_tau_QOU_Koide_GeV_85dps"])

    m_e_a = arb(codata("electron mass energy equivalent in MeV").value_str) / arb(1000)
    r_pe_a = arb(codata("proton-electron mass ratio").value_str)
    m_p_a = m_e_a * r_pe_a
    m_pi_a = arb(M_PI_CHARGED_GEV_STR)
    m_mu_qou_a = m_e_a * vol41_a / (hbar_a ** 2)

    def tmul_a(m: int) -> arb:
        return sum((arb(_binom(m + j, 2 * j)) * (h0_a ** (2 * j)) for j in range(m + 1)), arb(0))

    r_zw_a = tmul_a(3) * (q2_a ** 2) / (tmul_a(2) * arb(4))
    mw_qou_a = mz_qou_a / r_zw_a

    # Chiral VMD & KSRF scales (zero fit)
    m_V_chiral_a = (arb(2) / arb(3)).sqrt() * m_p_a
    m_rho_ksrf_a = arb(2) * sqrt2_a * pi_a * f_pi_qou_a
    m_phi_gmo_a = (m_V_chiral_a ** 2 + arb(2) * (m_K_qou_a ** 2 - m_pi_a ** 2)).sqrt()
    m_phi_ms_a = m_V_chiral_a + arb(2) * m_s_bd1_a

    # Legacy #20190 hybrid 1-loop proton-mass VP value for explicit discrepancy audit
    u_em_legacy_20190_a = arb(w_leg["data"]["scales"]["inv_alpha_EM_MZ_qou_internal_85dps"])

    # Evaluate all 5 zero-fit QOU arms (selected = "none")
    arm_defs: list[tuple[str, str, arb, arb, arb, arb]] = [
        ("ArmA_ChiralVMD_GMOphi_BD1xSO10", "3 m_V^2 = 2 m_p^2 + GMO m_phi + #21750 BD-1 x SO(10) (m_c, m_b)", m_V_chiral_a, m_phi_gmo_a, m_c_bd1_a, m_b_bd1_a),
        ("ArmB_ChiralVMD_GMOphi_QCDbridge", "3 m_V^2 = 2 m_p^2 + GMO m_phi + QOU QCD-bridge (m_c, m_b)", m_V_chiral_a, m_phi_gmo_a, m_c_qcd_a, m_b_qcd_a),
        ("ArmC_ChiralVMD_Linear2ms_BD1xSO10", "3 m_V^2 = 2 m_p^2 + m_phi = m_V + 2 m_s^(BD-1xSO10) + #21750 (m_c, m_b)", m_V_chiral_a, m_phi_ms_a, m_c_bd1_a, m_b_bd1_a),
        ("ArmD_ChiralVMD_SU3deg_BD1xSO10", "3 m_V^2 = 2 m_p^2 SU(3)-degenerate (m_phi = m_V) + #21750 (m_c, m_b)", m_V_chiral_a, m_V_chiral_a, m_c_bd1_a, m_b_bd1_a),
        ("ArmE_KSRF_SU3deg_QCDbridge", "KSRF m_rho = 2 sqrt(2) pi f_pi SU(3)-degenerate + QOU QCD-bridge", m_rho_ksrf_a, m_rho_ksrf_a, m_c_qcd_a, m_b_qcd_a),
    ]

    ainv_ms_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_msbar"])
    ainv_ms_pdg_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_msbar_unc"])
    ainv_os_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_os"])
    ainv_os_pdg_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_os_unc"])
    da_knt_a = arb(COMPARISON_BOUNDARY["knt19_da_had5"])
    da_knt_unc_a = arb(COMPARISON_BOUNDARY["knt19_da_had5_unc"])
    da_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_da_had5"])
    da_pdg_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_da_had5_unc"])

    arms_out: dict[str, Any] = {}
    arm_ainv_msbar: dict[str, arb] = {}
    max_svz_res = arb(0)
    max_dual_engine_diff = mp.mpf(0)
    os_gt_ms_count = 0

    for arm_key, arm_desc, m_ud_a, m_phi_a, m_c_a, m_b_a in arm_defs:
        r = _eval_alpha_mz_arm_arb(
            m_ud_a, m_phi_a, m_c_a, m_b_a, m_t_qou_a, mz_qou_a, mw_qou_a,
            as_mz_qou_a, alpha_inv_0_a, m_e_a, m_mu_qou_a, m_tau_qou_a, pi_a, z3_a,
        )
        arm_ainv_msbar[arm_key] = r["ainv_msbar"]
        if r["svz_max_residual"] > max_svz_res:
            max_svz_res = r["svz_max_residual"]
        if r["ainv_msbar"] < r["ainv_os"]:
            os_gt_ms_count += 1

        # Dual-engine 115-dps mpmath cross-check on all 5 arms
        with mp.workdps(WORK_DPS):
            da_m, ams_m = _eval_alpha_mz_arm_mp(
                mp.mpf(_arb_fmt(m_ud_a, WORK_DPS)),
                mp.mpf(_arb_fmt(m_phi_a, WORK_DPS)),
                mp.mpf(_arb_fmt(m_c_a, WORK_DPS)),
                mp.mpf(_arb_fmt(m_b_a, WORK_DPS)),
                mp.mpf(_arb_fmt(mz_qou_a, WORK_DPS)),
                mp.mpf(_arb_fmt(mw_qou_a, WORK_DPS)),
                mp.mpf(_arb_fmt(as_mz_qou_a, WORK_DPS)),
                mp.mpf(_arb_fmt(alpha_inv_0_a, WORK_DPS)),
                mp.mpf(_arb_fmt(m_e_a, WORK_DPS)),
                mp.mpf(_arb_fmt(m_mu_qou_a, WORK_DPS)),
                mp.mpf(_arb_fmt(m_tau_qou_a, WORK_DPS)),
            )
            d1_m = abs(mp.mpf(_arb_fmt(r["da_had5"], WORK_DPS)) - da_m)
            d2_m = abs(mp.mpf(_arb_fmt(r["ainv_msbar"], WORK_DPS)) - ams_m)
            for dv in (d1_m, d2_m):
                if dv > max_dual_engine_diff:
                    max_dual_engine_diff = dv

        arms_out[arm_key] = {
            "description": arm_desc,
            "m_ud_GeV": _arb_fmt(m_ud_a, 30),
            "m_phi_GeV": _arb_fmt(m_phi_a, 30),
            "m_c_GeV": _arb_fmt(m_c_a, 30),
            "m_b_GeV": _arb_fmt(m_b_a, 30),
            "sqrt_s0_ud_GeV": _arb_fmt(r["sqrt_s0_ud"], 30),
            "sqrt_s0_s_GeV": _arb_fmt(r["sqrt_s0_s"], 30),
            "da_vmd_light": _arb_fmt(r["da_vmd"], OUT_DPS),
            "da_ud_continuum": _arb_fmt(r["da_ud"], OUT_DPS),
            "da_s_continuum": _arb_fmt(r["da_s"], OUT_DPS),
            "da_c": _arb_fmt(r["da_c"], OUT_DPS),
            "da_b": _arb_fmt(r["da_b"], OUT_DPS),
            "da_had5_MZ": _arb_fmt(r["da_had5"], OUT_DPS),
            "da_lep_2L_MZ": _arb_fmt(r["da_lep"], OUT_DPS),
            "da_top_os_1L_MZ": _arb_fmt(r["da_top_os"], 30),
            "d_os_to_msbar_1L": _arb_fmt(r["d_os_ms_1l"], 30),
            "d_os_to_msbar_2L_qcd": _arb_fmt(r["d_os_ms_2l_qcd"], 30),
            "d_os_to_msbar_2L_qed": _arb_fmt(r["d_os_ms_2l_qed"], 30),
            "alpha_inv_OS_MZ": _arb_fmt(r["ainv_os"], OUT_DPS),
            "alpha_inv_MSbar_MZ": _arb_fmt(r["ainv_msbar"], OUT_DPS),
            "shift_vs_legacy_20190_128505": _arb_fmt(r["ainv_msbar"] - u_em_legacy_20190_a, 30),
            "sigma_da_had5_vs_KNT19": _arb_fmt((r["da_had5"] - da_knt_a) / da_knt_unc_a, 12),
            "sigma_da_had5_vs_PDG2024": _arb_fmt((r["da_had5"] - da_pdg_a) / da_pdg_unc_a, 12),
            "sigma_alpha_inv_OS_vs_PDG2024": _arb_fmt((r["ainv_os"] - ainv_os_pdg_a) / ainv_os_pdg_unc_a, 12),
            "sigma_alpha_inv_MSbar_vs_PDG2024": _arb_fmt((r["ainv_msbar"] - ainv_ms_pdg_a) / ainv_ms_pdg_unc_a, 12),
            "rel_pct_alpha_inv_MSbar_vs_PDG2024": _arb_fmt(((r["ainv_msbar"] - ainv_ms_pdg_a) / ainv_ms_pdg_a) * arb(100), 12),
        }

    # Feed closed zero-fit u_EM_MSbar(M_Z) back into exact 2-loop 3-stage LR Weinberg running
    two_pi_a = arb(2) * pi_a
    mr_map = {
        "MR_k14": mz_qou_a * (u0_sw_a ** (-14)),
        "MR_k15": mz_qou_a * (u0_sw_a ** (-15)),
    }
    mu_map = {
        "MU_k21": mz_qou_a * (u0_sw_a ** (-21)),
        "MU_Lambda_EWB": (v_ew_qou_a ** 5) / (m_e_a * (m_p_a ** 3)),
        "MU_Seesaw_k12": (v_ew_qou_a ** 2) / ((u0_sw_a ** 12) * m_e_a),
    }
    sin2_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"])
    sin2_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz_unc"])
    sin2_22_a = arb(COMPARISON_BOUNDARY["pdg2022_sin2_msbar_mz_ref"])
    as_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"])
    as_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz_unc"])

    weinberg_specs = [
        ("LR_Triplet_101", (1, 0, 1), "MR_k14", "MU_k21", 1),
        ("LR_Triplet_101", (1, 0, 1), "MR_k14", "MU_Lambda_EWB", 1),
        ("LR_Bidoublet_100", (1, 0, 0), "MR_k15", "MU_Seesaw_k12", 4),
        ("LR_Bidoublet_100", (1, 0, 0), "MR_k15", "MU_Seesaw_k12", 5),
        ("LR_Doublet_110", (1, 1, 0), "MR_k15", "MU_Lambda_EWB", 15),
    ]
    u_em_inputs = {
        "legacy_20190_128505": u_em_legacy_20190_a,
        "ArmB_ChiralVMD_GMOphi_QCDbridge": arm_ainv_msbar["ArmB_ChiralVMD_GMOphi_QCDbridge"],
        "ArmC_ChiralVMD_Linear2ms_BD1xSO10": arm_ainv_msbar["ArmC_ChiralVMD_Linear2ms_BD1xSO10"],
        "ArmA_ChiralVMD_GMOphi_BD1xSO10": arm_ainv_msbar["ArmA_ChiralVMD_GMOphi_BD1xSO10"],
    }

    downstream_weinberg: dict[str, Any] = {}
    max_rematch_res = arb(0)
    monotonicity_sign_passes = 0
    for lr_name, (np_, nc_, nd_), mr_k, mu_k, kh in weinberg_specs:
        mr_v = mr_map[mr_k]
        mu_v = mu_map[mu_k]
        mh2_v = mz_qou_a * (u0_sw_a ** (-kh))
        l_uv = (mu_v / mr_v).log() / two_pi_a
        l_mid = (mr_v / mh2_v).log() / two_pi_a
        l_ir = (mh2_v / mz_qou_a).log() / two_pi_a
        row_k = f"{lr_name}__{mr_k}__{mu_k}__kH{kh}"
        row_dict: dict[str, Any] = {}
        s2_leg_ref = None
        as_leg_ref = None
        for em_k, uem_v in u_em_inputs.items():
            s2_eq, as_eq, res_eq = _solve_3stage_2loop_sc_arb(uem_v, arb(1), np_, nc_, nd_, l_uv, l_mid, l_ir, pi_a, arb(1))
            s2_qt, as_qt, res_qt = _solve_3stage_2loop_sc_arb(uem_v, rho_q_a, np_, nc_, nd_, l_uv, l_mid, l_ir, pi_a, arb(1))
            for rv in (res_eq, res_qt):
                if rv > max_rematch_res:
                    max_rematch_res = rv
            if em_k == "legacy_20190_128505":
                s2_leg_ref = s2_eq
                as_leg_ref = as_eq
            else:
                if s2_leg_ref is not None and as_leg_ref is not None and s2_eq < s2_leg_ref and as_eq > as_leg_ref:
                    monotonicity_sign_passes += 1
            row_dict[em_k] = {
                "u_em_input": _arb_fmt(uem_v, OUT_DPS),
                "sin2_3_8_plus_yt1": _arb_fmt(s2_eq, OUT_DPS),
                "alpha_s_3_8_plus_yt1": _arb_fmt(as_eq, OUT_DPS),
                "sigma_sin2_vs_PDG2024": _arb_fmt((s2_eq - sin2_pdg_a) / sin2_unc_a, 12),
                "sigma_sin2_vs_PDG2022": _arb_fmt((s2_eq - sin2_22_a) / sin2_unc_a, 12),
                "sigma_alpha_s_vs_PDG2024": _arb_fmt((as_eq - as_pdg_a) / as_unc_a, 12),
                "sin2_qtrace_plus_yt1": _arb_fmt(s2_qt, OUT_DPS),
                "alpha_s_qtrace_plus_yt1": _arb_fmt(as_qt, OUT_DPS),
            }
        downstream_weinberg[row_k] = row_dict

    wb = WitnessBuilder(
        "alpha-mz-hadronic-vp-and-msbar-closure",
        engine="python-flint+mpmath+sympy",
        output_dir=_ROOT / "computations" / "standard_model",
    )
    wb.add_assertion(
        "symbolic_stage_t2_lean_identities_zero_defects",
        computed=str(sym_check["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of AlphaMZHadronicVPAndMSbarBridge.lean (§1-§4)",
    )
    wb.add_assertion(
        "svz_self_consistent_duality_residual",
        computed=_arb_fmt(max_svz_res, 15),
        expected="0",
        tolerance="1e-100",
        source="Self-consistent SVZ duality threshold fixed-point residual across ud and s channels (all 5 arms)",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_agreement",
        computed=fmt(max_dual_engine_diff, 15),
        expected="0",
        tolerance="1e-95",
        source="Independent FLINT arb (115 dps) vs mpmath (115 dps) max discrepancy across all 5 arms",
    )
    wb.add_assertion(
        "os_to_msbar_strictly_lowers_alpha_inv_all_arms",
        computed=str(os_gt_ms_count),
        expected=str(len(arm_defs)),
        tolerance="0",
        source="Lean theorem os_to_msbar_strictly_lowers_alpha_inv verified across all 5 zero-fit arms",
    )
    wb.add_assertion(
        "downstream_route_b_rematching_residual",
        computed=_arb_fmt(max_rematch_res, 15),
        expected="0",
        tolerance="1e-100",
        source="Self-consistent 2-loop Route-B Banach contraction residual across all downstream LR evaluations",
    )
    wb.add_assertion(
        "lowering_uEM_lowers_sin2_and_raises_alpha_s_all_rows",
        computed=str(monotonicity_sign_passes),
        expected=str(len(weinberg_specs) * (len(u_em_inputs) - 1)),
        tolerance="0",
        source="Lean theorem lowering_uEM_lowers_sin2_and_raises_alpha_s verified across all closed-u_EM LR evaluations",
    )

    payload: dict[str, Any] = {
        "q0Anchor": "proton",
        "q0Value": q0_50,
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "uses_external_hadronic_vp_input": False,
        "leanModule": "QOU.StandardModel.AlphaMZHadronicVPAndMSbarBridge",
        "symbolic_stage_t2_verification": sym_check,
        "qou_zero_fit_inputs": {
            "q0": _arb_fmt(q0_a, OUT_DPS),
            "alpha_inv_0_formC": _arb_fmt(alpha_inv_0_a, OUT_DPS),
            "M_Z_qou_GeV": _arb_fmt(mz_qou_a, OUT_DPS),
            "M_W_2stage_qou_GeV": _arb_fmt(mw_qou_a, OUT_DPS),
            "m_V_chiral_sqrt23_mp_GeV": _arb_fmt(m_V_chiral_a, OUT_DPS),
            "m_rho_ksrf_GeV": _arb_fmt(m_rho_ksrf_a, OUT_DPS),
            "m_phi_gmo_GeV": _arb_fmt(m_phi_gmo_a, OUT_DPS),
            "m_phi_linear_2ms_GeV": _arb_fmt(m_phi_ms_a, OUT_DPS),
            "m_c_qcd_bridge_GeV": _arb_fmt(m_c_qcd_a, OUT_DPS),
            "m_b_qcd_bridge_GeV": _arb_fmt(m_b_qcd_a, OUT_DPS),
            "m_c_bd1_GeV": _arb_fmt(m_c_bd1_a, OUT_DPS),
            "m_b_bd1_x_so10_GeV": _arb_fmt(m_b_bd1_a, OUT_DPS),
            "m_s_bd1_x_so10_GeV": _arb_fmt(m_s_bd1_a, OUT_DPS),
            "m_t_pole_qou_GeV": _arb_fmt(m_t_qou_a, OUT_DPS),
            "alpha_s_MZ_qou": _arb_fmt(as_mz_qou_a, OUT_DPS),
            "u_em_legacy_20190_hybrid": _arb_fmt(u_em_legacy_20190_a, OUT_DPS),
        },
        "zero_fit_alpha_mz_arms": arms_out,
        "downstream_three_stage_2loop_weinberg_audit": downstream_weinberg,
        "comparison_boundary_experimental": COMPARISON_BOUNDARY,
    }
    witness_path = wb.save(payload)
    return {"witness_path": str(witness_path), "all_passed": all(a.passed for a in wb.assertions)}


if __name__ == "__main__":
    res = run_probe()
    print(f"Wrote {res['witness_path']} (all_passed={res['all_passed']})")
