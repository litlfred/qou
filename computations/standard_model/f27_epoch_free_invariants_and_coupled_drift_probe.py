#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 115/85-dps FLINT+mpmath+SymPy witness at proton pin q_0; Stage-T2 polynomial identities live in QOU.Cosmology.F27EpochFreeInvariantsAndCoupledDriftBridge.
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Probe: F27 Epoch-Free Cosmology Invariants,
QOU Parameter-Free Coupled-Drift Lock R_{mu/alpha}, Differential-q Spectral Algebra, and
Varying-q(z) Diagnostic Audit (H_0 Tension, DESI (w_0, w_a), & JWST Lever Arm).

Companion pure Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/Cosmology/F27EpochFreeInvariantsAndCoupledDriftBridge.lean

Strict precision, anti-fit, zero-measurement-gate, & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` only, zero global
    precision mutation), serialized at OUT_DPS = 85 (`0` raw JSON floats).
  - Independent `python-flint` (`flint.arb`, 400-bit ball arithmetic, ~120 dps) cross-certification
    of every QOU elasticity, coupled-drift ratio, spectral channel slope, and epoch-free
    cosmological diagnostic (`max |flint - mpmath| < 1e-105`), plus independent central-difference
    verification of every analytical elasticity (`< 1e-65`).
  - Exact SymPy symbolic verification of every Stage-T2 polynomial & cleared identity (`0` defects).
  - Zero measurement-based pass/fail gates (#19239 §4): every assertion tests pure algebraic,
    SymPy, FLINT-vs-mpmath, analytical-vs-finite-difference, or constructive bracket identities.
    All CODATA 2022, Planck 2018, SH0ES 2022, DESI DR1/DR2, quasar, atomic-clock, Oklo, Th-229,
    and JWST EIGER/FRESCO/UNCOVER values live strictly as diagnostic comparisons with Gold-Standard
    `comparison_boundary_experimental` provenance (`role = "experimental_comparison_target_only"`).
  - Brutal Honesty Verdict (`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`):
    QOU's static-vacuum derivation fixes a constant modulus `q = q_0` (`delta_q = 0`, pure flat
    LambdaCDM `(r, s) = (1, 0)`) and does NOT derive cosmic-epoch inputs `(T_CMB0, H_0, Om, Ob)`
    or DESI's `w_a < 0` from first principles. However, ANY putative cosmic or throat excursion
    `delta_q / q_0` MUST obey QOU's rigid epoch-free coupled-drift lock
    `R_{mu/alpha}^{QOU} = +3.0727039605...` (same-sign, `> 9.76x` below conventional GUT
    predictions `R^{GUT} ~ 30..40`) and JWST Hecke-minus-Rydberg lever arm `+23.28552157...`.
"""

from __future__ import annotations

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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 400

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "note": (
        "Published CODATA 2022, Planck 2018, SH0ES 2022, DESI DR1/DR2, quasar absorption, "
        "optical atomic clock, Oklo, Th-229 nuclear clock, and JWST Little Red Dot measurements "
        "isolated strictly for post-derivation diagnostic comparison (zero fitting, zero "
        "measurement-based pass/fail gates, selected = none)."
    ),
    "datasets": {
        "codata_2022_fundamental_constants": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002"
            ),
            "alpha_em_inv": "137.035999177",
            "alpha_em_inv_unc": "0.000000021",
            "m_p_over_m_e": "1836.152673426",
            "m_p_over_m_e_unc": "0.000000032",
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "c_m_s": "299792458",
        },
        "planck_2018_base_lcdm": {
            "citation": (
                "N. Aghanim et al. (Planck Collaboration), Planck 2018 results. VI. "
                "Cosmological parameters, Astron. Astrophys. 641 (2020) A6 "
                "(TT,TE,EE+lowE+lensing)"
            ),
            "H0_km_s_Mpc": "67.36",
            "H0_unc_km_s_Mpc": "0.54",
            "matter_fraction_Om": "0.3153",
            "matter_fraction_Om_unc": "0.0073",
            "z_star": "1089.92",
            "cmb_monopole_K": "2.72548",
        },
        "sh0es_2022_local_distance_ladder": {
            "citation": (
                "A. G. Riess et al. (SH0ES Collaboration), A Comprehensive Measurement of the "
                "Local Value of the Hubble Constant, Astrophys. J. Lett. 934 (2022) L7"
            ),
            "H0_km_s_Mpc": "73.04",
            "H0_unc_km_s_Mpc": "1.04",
        },
        "desi_dr1_2024_and_dr2_2025_cpl_bao": {
            "citation": (
                "A. G. Adame et al. (DESI Collaboration), DESI 2024 VI: Cosmological Constraints "
                "from the Measurements of Baryon Acoustic Oscillations, JCAP 02 (2025) 021, "
                "arXiv:2404.03002; M. Abdul-Karim et al. (DESI Collaboration), DESI DR2 Results II, "
                "arXiv:2503.14738"
            ),
            "dr1_cmb_pantheonplus_w0": "-0.827",
            "dr1_cmb_pantheonplus_wa": "-0.75",
            "dr2_cmb_pantheonplus_w0": "-0.838",
            "dr2_cmb_pantheonplus_wa": "-0.62",
            "dr2_cmb_union3_w0": "-0.66",
            "dr2_cmb_union3_wa": "-1.13",
            "dr2_cmb_desy5_w0": "-0.752",
            "dr2_cmb_desy5_wa": "-0.86",
        },
        "quasar_absorption_and_oklo_and_clocks": {
            "citation": (
                "M. T. Murphy et al., Mon. Not. R. Astron. Soc. 464 (2017) 3385; "
                "R. Lange et al. (PTB), Phys. Rev. Lett. 126 (2021) 011102; "
                "M. Filzinger et al. (PTB), Phys. Rev. Lett. 130 (2023) 253001; "
                "Yu. V. Petrov et al., Phys. Rev. C 74 (2006) 064610; "
                "C. R. Gould, E. I. Sharapov, and S. K. Lamoreaux, Phys. Rev. C 74 (2006) 024607; "
                "C. Zhang et al. (JILA/TU Wien Th-229), Nature 633 (2024) 63; "
                "K. Beeks et al., Phys. Rev. Lett. 133 (2024) 013201"
            ),
            "quasar_delta_alpha_abs_bound": "1.0e-6",
            "quasar_delta_mu_abs_bound_H2": "5.0e-6",
            "optical_clock_alpha_dot_yr_inv_bound": "1.0e-18",
            "oklo_delta_alpha_abs_bound": "1.1e-8",
            "oklo_epoch_redshift": "0.14",
            "th229_alpha_enhancement_K": "5900",
            "th229_projected_clock_stability_yr_inv": "1.0e-19",
        },
        "jwst_lrd_spectroscopy": {
            "citation": (
                "J. Matthee et al. (EIGER/FRESCO), Astrophys. J. 963 (2024) 129; "
                "J. E. Greene et al. (UNCOVER), Astrophys. J. 964 (2024) 39"
            ),
            "observed_halpha_fwhm_km_s_lo": "1200",
            "observed_halpha_fwhm_km_s_hi": "3700",
        },
    },
}


def fmt(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = SHORT_DPS) -> str:
    return mp.nstr(x, dps)


def to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_arb_mp(a: flint.arb, m: mp.mpf) -> mp.mpf:
    a_mid = mp_from_arb(a)
    denom = abs(m) if abs(m) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(a_mid - m) / denom


def qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    return (q**n - qi**n) / (q - qi)


def q_dq_qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    qn = qbal_mp(n, q)
    return (mp.mpf(n) * (q**n + qi**n) - (q + qi) * qn) / (q - qi)


def qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def q_dq_qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    qn = qbal_arb(n, q)
    return (flint.arb(n) * (q**n + qi**n) - (q + qi) * qn) / (q - qi)


def polylog_arb(order: int, z: flint.arb, n_terms: int = 1600) -> flint.arb:
    """Certified real polylogarithm Li_s(z) on 0 < z < 1 via flint.arb with exact geometric tail."""
    total = flint.arb(0)
    zp = z
    for k in range(1, n_terms + 1):
        total += zp / (flint.arb(k) ** order)
        zp *= z
    tail = (z ** (n_terms + 1)) / ((flint.arb(n_terms + 1) ** order) * (flint.arb(1) - z))
    return total + flint.arb(flint.arb(0), tail.upper().mid())


def eval_hadron_lepton_observables_mp(q: mp.mpf, vol: mp.mpf) -> dict[str, mp.mpf]:
    """Exact QOU closed-form R_mu, R_p, R_tau and analytical elasticities E_mu, E_p, E_tau."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    twelve = mp.mpf(12)

    qi = one / q
    h = q - qi
    q_dh = q + qi
    q2 = q + qi
    q3 = q * q + one + qi * qi
    q_dq2 = h
    q_dq3 = two * (q * q - qi * qi)

    R_mu = vol * (q * q) / ((q - one) ** 2)
    E_mu = -two / (q - one)

    N_bor = four + h**2 - three * (h**4) - h**6
    dN_dh = two * h - twelve * (h**3) - six * (h**5)
    q_dN = dN_dh * q_dh
    F_bor = N_bor * q3 / ((q**3) * q2)
    E_F = q_dN / N_bor + q_dq3 / q3 - three - q_dq2 / q2

    R_p = two * R_mu * F_bor - twelve
    E_p = ((R_p + twelve) / R_p) * (E_mu + E_F)

    # Exact Koide Q = 2/3 upper branch for tau/e mass ratio
    sm = mp.sqrt(R_mu)
    rad = mp.sqrt(three * (one + R_mu + four * sm))
    st = two * (one + sm) + rad
    R_tau = st * st
    dst_dsm = two + three * (sm + two) / rad
    E_tau = (sm / st) * dst_dsm * E_mu

    k_hecke = q2 / h
    k_reeb = one / (q - one)
    return {
        "R_mu": R_mu,
        "E_mu": E_mu,
        "R_p": R_p,
        "E_p": E_p,
        "R_tau": R_tau,
        "E_tau": E_tau,
        "k_hecke": k_hecke,
        "k_reeb": k_reeb,
    }


def eval_hadron_lepton_observables_arb(q: flint.arb, vol: flint.arb) -> dict[str, flint.arb]:
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    twelve = flint.arb(12)

    qi = one / q
    h = q - qi
    q_dh = q + qi
    q2 = q + qi
    q3 = q * q + one + qi * qi
    q_dq2 = h
    q_dq3 = two * (q * q - qi * qi)

    R_mu = vol * (q * q) / ((q - one) ** 2)
    E_mu = -two / (q - one)

    N_bor = four + h**2 - three * (h**4) - h**6
    dN_dh = two * h - twelve * (h**3) - six * (h**5)
    q_dN = dN_dh * q_dh
    F_bor = N_bor * q3 / ((q**3) * q2)
    E_F = q_dN / N_bor + q_dq3 / q3 - three - q_dq2 / q2

    R_p = two * R_mu * F_bor - twelve
    E_p = ((R_p + twelve) / R_p) * (E_mu + E_F)

    sm = R_mu.sqrt()
    rad = (three * (one + R_mu + four * sm)).sqrt()
    st = two * (one + sm) + rad
    R_tau = st * st
    dst_dsm = two + three * (sm + two) / rad
    E_tau = (sm / st) * dst_dsm * E_mu

    k_hecke = q2 / h
    k_reeb = one / (q - one)
    return {
        "R_mu": R_mu,
        "E_mu": E_mu,
        "R_p": R_p,
        "E_p": E_p,
        "R_tau": R_tau,
        "E_tau": E_tau,
        "k_hecke": k_hecke,
        "k_reeb": k_reeb,
    }


def eval_alpha_arm_mp(q: mp.mpf, arm: str) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact Bring-Schwinger alpha, 1/alpha, and analytical elasticity E_alpha = d ln(1/alpha)/d ln q.
    arm in {'form_c', 'form_b', 'form_a'}."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    eight = mp.mpf(8)
    pi = mp.pi
    qi = one / q
    h = q - qi
    q_dh = q + qi
    q2 = qbal_mp(2, q)
    q9 = qbal_mp(9, q)
    q10 = qbal_mp(10, q)
    q_dq2 = q_dq_qbal_mp(2, q)
    q_dq9 = q_dq_qbal_mp(9, q)
    q_dq10 = q_dq_qbal_mp(10, q)

    T_em = q * q9 * q10 + two / (three * pi)
    q_dT = q * q9 * q10 + q * q_dq9 * q10 + q * q9 * q_dq10
    H_hab = q2 / (eight * pi)
    q_dH = q_dq2 / (eight * pi)

    if arm == "form_a":
        # Quadratic arm: H a^2 + T a - 1 = 0
        c_eff = mp.mpf(0)
        q_dceff = mp.mpf(0)
    elif arm == "form_b":
        c_eff = H_hab * (h**2)
        q_dceff = q_dH * (h**2) + two * H_hab * h * q_dh
    elif arm == "form_c":
        z_arg = qi * qi
        Delta = mp.zeta(3) - mp.polylog(3, z_arg)
        q_dDelta = two * mp.polylog(2, z_arg)
        c2 = (H_hab * Delta) / (eight * pi)
        q_dc2 = (q_dH * Delta + H_hab * q_dDelta) / (eight * pi)
        c_eff = H_hab * (h**2) - c2
        q_dceff = q_dH * (h**2) + two * H_hab * h * q_dh - q_dc2
    else:
        raise ValueError(f"Unknown arm: {arm}")

    a = one / T_em
    for _ in range(20):
        f = -c_eff * (a**3) + H_hab * (a**2) + T_em * a - one
        fp = -three * c_eff * (a**2) + two * H_hab * a + T_em
        a -= f / fp
    q_dF_dq = -q_dceff * (a**3) + q_dH * (a**2) + q_dT * a
    dF_da = -three * c_eff * (a**2) + two * H_hab * a + T_em
    E_alpha = q_dF_dq / (a * dF_da)
    return a, one / a, E_alpha


def eval_alpha_arm_arb(q: flint.arb, arm: str) -> tuple[flint.arb, flint.arb, flint.arb]:
    """400-bit flint.arb Bring-Schwinger alpha, 1/alpha, and analytical E_alpha with .mid() recentering."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    eight = flint.arb(8)
    pi = flint.arb.pi()
    qi = one / q
    h = q - qi
    q_dh = q + qi
    q2 = qbal_arb(2, q)
    q9 = qbal_arb(9, q)
    q10 = qbal_arb(10, q)
    q_dq2 = q_dq_qbal_arb(2, q)
    q_dq9 = q_dq_qbal_arb(9, q)
    q_dq10 = q_dq_qbal_arb(10, q)

    T_em = q * q9 * q10 + two / (three * pi)
    q_dT = q * q9 * q10 + q * q_dq9 * q10 + q * q9 * q_dq10
    H_hab = q2 / (eight * pi)
    q_dH = q_dq2 / (eight * pi)

    if arm == "form_a":
        c_eff = flint.arb(0)
        q_dceff = flint.arb(0)
    elif arm == "form_b":
        c_eff = H_hab * (h**2)
        q_dceff = q_dH * (h**2) + two * H_hab * h * q_dh
    elif arm == "form_c":
        z_arg = qi * qi
        Delta = flint.arb(3).zeta() - polylog_arb(3, z_arg)
        q_dDelta = two * polylog_arb(2, z_arg)
        c2 = (H_hab * Delta) / (eight * pi)
        q_dc2 = (q_dH * Delta + H_hab * q_dDelta) / (eight * pi)
        c_eff = H_hab * (h**2) - c2
        q_dceff = q_dH * (h**2) + two * H_hab * h * q_dh - q_dc2
    else:
        raise ValueError(f"Unknown arm: {arm}")

    # Recenter Newton iterate at .mid() so ball radius stays near 0, then do 1 certified Krawczyk step
    a = (one / T_em).mid()
    for _ in range(18):
        f = -c_eff * (a**3) + H_hab * (a**2) + T_em * a - one
        fp = -three * c_eff * (a**2) + two * H_hab * a + T_em
        a = (a - f / fp).mid()
    # Final certified interval step without .mid() truncation
    f_fin = -c_eff * (a**3) + H_hab * (a**2) + T_em * a - one
    fp_fin = -three * c_eff * (a**2) + two * H_hab * a + T_em
    a_cert = a - f_fin / fp_fin

    q_dF_dq = -q_dceff * (a_cert**3) + q_dH * (a_cert**2) + q_dT * a_cert
    dF_da = -three * c_eff * (a_cert**2) + two * H_hab * a_cert + T_em
    E_alpha = q_dF_dq / (a_cert * dF_da)
    return a_cert, one / a_cert, E_alpha


def run_sympy_stage_t2_checks() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 polynomial & cleared identity."""
    Om, Or, OL, Ok = sp.symbols("Om Or OL Ok")
    Ode, w, w0, wa, a, z = sp.symbols("Ode w w0 wa a z")
    Ea, Ep, Rma, dq, dz, kH, q = sp.symbols("Ea Ep Rma dq dz kH q")

    defects: dict[str, str] = {}

    # 1. Friedmann closure & deceleration
    OL_sub = 1 - Om - Or - Ok
    q_dec = (Om + 2 * Or - 2 * OL_sub) / 2
    defects["friedmann_closure_deceleration"] = str(sp.simplify(2 * (1 + q_dec) - (3 * Om + 4 * Or + 2 * Ok)))
    defects["flat_dust_lambda_deceleration"] = str(sp.simplify(2 * q_dec.subs({Or: 0, Ok: 0}) - (3 * Om - 2)))

    # 2. Flat dust + CPL statefinder syzygy & LCDM fixed point
    q_cpl = (1 + 3 * Ode * w) / 2
    r_cpl = (2 + 9 * Ode * w * (1 + w) + 3 * Ode * a * wa) / 2
    s_cpl = 2 * (r_cpl - 1) / (3 * (2 * q_cpl - 1))
    defects["cpl_statefinder_syzygy"] = str(sp.simplify(9 * Ode * w * s_cpl - 3 * Ode * (3 * w * (1 + w) + a * wa)))
    defects["lcdm_statefinder_r_is_1"] = str(sp.simplify(r_cpl.subs({w: -1, wa: 0}) - 1))
    defects["lcdm_statefinder_s_is_0"] = str(sp.simplify(s_cpl.subs({w: -1, wa: 0})))

    # 3. CPL redshift identity
    a_z = 1 / (1 + z)
    w_z = w0 + wa * (1 - a_z)
    defects["cpl_redshift_cleared"] = str(sp.simplify((1 + z) * w_z - (w0 + (w0 + wa) * z)))

    # 4. Coupled-drift identity
    R_sub = -Ep / Ea
    defects["coupled_drift_lock"] = str(sp.simplify(Ep * dq - R_sub * ((-Ea) * dq)))

    # 5. Multi-channel redshift cancellation & syzygies
    ka = -Ea
    nu_Ryd = -dz + 2 * ka * dq
    nu_FS = -dz + 4 * ka * dq
    nu_rot = -dz + (2 * ka - Ep) * dq
    nu_vib = -dz + (2 * ka - Ep / 2) * dq
    nu_21 = -dz + (4 * ka - Ep) * dq
    nu_H = -dz + kH * dq
    defects["spectral_21_syzygy"] = str(sp.simplify((nu_21 - nu_Ryd) - ((nu_FS - nu_Ryd) + (nu_rot - nu_Ryd))))
    defects["spectral_21_minus_rot_equals_fs"] = str(sp.simplify((nu_21 - nu_rot) - (nu_FS - nu_Ryd)))
    defects["spectral_vib_half_rot"] = str(sp.simplify(2 * (nu_vib - nu_Ryd) - (nu_rot - nu_Ryd)))
    defects["spectral_hecke_minus_ryd"] = str(sp.simplify((nu_H - nu_Ryd) - (kH + 2 * Ea) * dq))

    # 6. Hecke cleared identity, flat-LCDM transition cubic, & two-clock scaling separation
    kH_expr = (q + 1 / q) / (q - 1 / q)
    defects["hecke_cleared_q_sq"] = str(sp.simplify((q**2 - 1) * kH_expr - (q**2 + 1)))
    defects["transition_cubic_factorization"] = str(sp.simplify((1 + z) ** 3 - 1 - z * (z**2 + 3 * z + 3)))
    lam_T, lam_H, T0, H0, Esq = sp.symbols("lam_T lam_H T0 H0 Esq")
    defects["two_clock_T_homogeneity"] = str(sp.simplify((1 + z) * (lam_T * T0) - lam_T * ((1 + z) * T0)))
    defects["two_clock_Hsq_homogeneity"] = str(sp.simplify((lam_H * H0) ** 2 * Esq - lam_H**2 * (H0**2 * Esq)))

    return {
        "defects": defects,
        "all_zero_defects": all(v == "0" for v in defects.values()),
    }


def run_probe() -> dict[str, Any]:
    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS

    sym_res = run_sympy_stage_t2_checks()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        vol = vol_4_1_at(WORK_DPS)
        q0_arb = to_arb(q0)
        vol_arb = to_arb(vol)

        # 1. Exact analytical observables & elasticities (dual mpmath + 400-bit FLINT)
        hl_mp = eval_hadron_lepton_observables_mp(q0, vol)
        hl_arb = eval_hadron_lepton_observables_arb(q0_arb, vol_arb)

        alpha_arms_mp: dict[str, tuple[mp.mpf, mp.mpf, mp.mpf]] = {}
        alpha_arms_arb: dict[str, tuple[flint.arb, flint.arb, flint.arb]] = {}
        for arm in ("form_c", "form_b", "form_a"):
            alpha_arms_mp[arm] = eval_alpha_arm_mp(q0, arm)
            alpha_arms_arb[arm] = eval_alpha_arm_arb(q0_arb, arm)

        a_c_mp, ainv_c_mp, Ea_c_mp = alpha_arms_mp["form_c"]
        a_c_arb, ainv_c_arb, Ea_c_arb = alpha_arms_arb["form_c"]
        Ea_b_mp = alpha_arms_mp["form_b"][2]
        Ea_a_mp = alpha_arms_mp["form_a"][2]
        arm_spread_Ea = max(abs(Ea_c_mp - Ea_b_mp), abs(Ea_c_mp - Ea_a_mp), abs(Ea_b_mp - Ea_a_mp))

        Ep_mp, Ep_arb = hl_mp["E_p"], hl_arb["E_p"]
        Emu_mp, Emu_arb = hl_mp["E_mu"], hl_arb["E_mu"]
        Etau_mp, Etau_arb = hl_mp["E_tau"], hl_arb["E_tau"]
        kH_mp, kH_arb = hl_mp["k_hecke"], hl_arb["k_hecke"]
        kR_mp, kR_arb = hl_mp["k_reeb"], hl_arb["k_reeb"]

        ka_mp, ka_arb = -Ea_c_mp, -Ea_c_arb
        k_ryd_mp, k_ryd_arb = mp.mpf(2) * ka_mp, flint.arb(2) * ka_arb

        # Independent central-difference verification at h = 1e-35
        eps_fd = mp.mpf("1e-35")
        qp = q0 * (mp.mpf(1) + eps_fd)
        qm = q0 * (mp.mpf(1) - eps_fd)
        den_fd = mp.log(qp / qm)
        hl_p = eval_hadron_lepton_observables_mp(qp, vol)
        hl_m = eval_hadron_lepton_observables_mp(qm, vol)
        _, ainv_p, _ = eval_alpha_arm_mp(qp, "form_c")
        _, ainv_m, _ = eval_alpha_arm_mp(qm, "form_c")

        fd_diffs = {
            "E_alpha_form_c": abs(mp.log(ainv_p / ainv_m) / den_fd - Ea_c_mp),
            "E_p": abs(mp.log(hl_p["R_p"] / hl_m["R_p"]) / den_fd - Ep_mp),
            "E_mu": abs(mp.log(hl_p["R_mu"] / hl_m["R_mu"]) / den_fd - Emu_mp),
            "E_tau": abs(mp.log(hl_p["R_tau"] / hl_m["R_tau"]) / den_fd - Etau_mp),
            "k_hecke": abs(mp.log((qp - mp.mpf(1) / qp) / (qm - mp.mpf(1) / qm)) / den_fd - kH_mp),
        }
        max_fd_diff = max(fd_diffs.values())

        # 2. Exact epoch-free pairwise coupled-drift ratios
        R_p_alpha_mp = Ep_mp / ka_mp
        R_p_alpha_arb = Ep_arb / ka_arb
        R_mu_alpha_mp = Emu_mp / ka_mp
        R_mu_alpha_arb = Emu_arb / ka_arb
        R_tau_alpha_mp = Etau_mp / ka_mp
        R_tau_alpha_arb = Etau_arb / ka_arb

        # Spectral-line redshift-canceling differential channel slopes
        k_fs_ryd_mp, k_fs_ryd_arb = mp.mpf(2) * ka_mp, flint.arb(2) * ka_arb
        k_vib_ryd_mp, k_vib_ryd_arb = -Ep_mp / mp.mpf(2), -Ep_arb / flint.arb(2)
        k_rot_ryd_mp, k_rot_ryd_arb = -Ep_mp, -Ep_arb
        k_21_ryd_mp, k_21_ryd_arb = mp.mpf(2) * ka_mp - Ep_mp, flint.arb(2) * ka_arb - Ep_arb
        k_hecke_ryd_mp, k_hecke_ryd_arb = kH_mp - k_ryd_mp, kH_arb - k_ryd_arb
        R_hecke_ryd_mp, R_hecke_ryd_arb = kH_mp / k_ryd_mp, kH_arb / k_ryd_arb
        R_21_over_fs_mp, R_21_over_fs_arb = k_21_ryd_mp / k_fs_ryd_mp, k_21_ryd_arb / k_fs_ryd_arb

        # Track maximum FLINT-vs-mpmath relative discrepancy across all certified quantities
        flint_pairs = {
            "ainv_form_c": (ainv_c_arb, ainv_c_mp),
            "E_alpha_form_c": (Ea_c_arb, Ea_c_mp),
            "E_p": (Ep_arb, Ep_mp),
            "E_mu": (Emu_arb, Emu_mp),
            "E_tau": (Etau_arb, Etau_mp),
            "k_hecke": (kH_arb, kH_mp),
            "k_reeb": (kR_arb, kR_mp),
            "R_mu_over_alpha": (R_p_alpha_arb, R_p_alpha_mp),
            "R_mu_lep_over_alpha": (R_mu_alpha_arb, R_mu_alpha_mp),
            "R_tau_over_alpha": (R_tau_alpha_arb, R_tau_alpha_mp),
            "k_21_minus_ryd": (k_21_ryd_arb, k_21_ryd_mp),
            "k_hecke_minus_ryd": (k_hecke_ryd_arb, k_hecke_ryd_mp),
            "R_hecke_over_ryd": (R_hecke_ryd_arb, R_hecke_ryd_mp),
        }
        flint_diffs = {k: rel_diff_arb_mp(a_v, m_v) for k, (a_v, m_v) in flint_pairs.items()}
        max_flint_diff = max(flint_diffs.values())

        # 3. Diagnostic bounds on |delta q / q| from published experiments (strictly diagnostic)
        ds_cl = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["quasar_absorption_and_oklo_and_clocks"]
        ds_cod = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022_fundamental_constants"]
        c_km_s = mp.mpf(ds_cod["c_m_s"]) / mp.mpf(1000)

        eps_quasar = mp.mpf(ds_cl["quasar_delta_alpha_abs_bound"])
        eps_clock = mp.mpf(ds_cl["optical_clock_alpha_dot_yr_inv_bound"])
        eps_oklo = mp.mpf(ds_cl["oklo_delta_alpha_abs_bound"])
        K_th229 = mp.mpf(ds_cl["th229_alpha_enhancement_K"])
        eps_th229 = mp.mpf(ds_cl["th229_projected_clock_stability_yr_inv"])

        diagnostic_bounds = {
            "quasar_absorption_alpha_1e_6": {
                "input_bound_delta_alpha_over_alpha": fmt_short(eps_quasar, 6),
                "implied_max_abs_delta_q_over_q": fmt_short(eps_quasar / Ea_c_mp, 8),
                "implied_max_abs_delta_mu_over_mu": fmt_short(R_p_alpha_mp * eps_quasar, 8),
            },
            "optical_atomic_clock_1e_18_yr_inv": {
                "input_bound_alpha_dot_over_alpha_yr_inv": fmt_short(eps_clock, 6),
                "implied_max_abs_q_dot_over_q_yr_inv": fmt_short(eps_clock / Ea_c_mp, 8),
                "implied_max_abs_mu_dot_over_mu_yr_inv": fmt_short(R_p_alpha_mp * eps_clock, 8),
            },
            "oklo_reactor_z0p14_1p1e_8": {
                "input_bound_delta_alpha_over_alpha": fmt_short(eps_oklo, 6),
                "implied_max_abs_delta_q_over_q": fmt_short(eps_oklo / Ea_c_mp, 8),
                "implied_max_abs_delta_mu_over_mu": fmt_short(R_p_alpha_mp * eps_oklo, 8),
            },
            "th229_nuclear_clock_projected": {
                "K_alpha_enhancement": fmt_short(K_th229, 6),
                "effective_q_amplification_abs_K_E_alpha": fmt_short(K_th229 * Ea_c_mp, 8),
                "projected_q_dot_over_q_sensitivity_yr_inv": fmt_short(eps_th229 / (K_th229 * Ea_c_mp), 8),
            },
        }

        # 4. Exact nonlinear JWST LRD differential-q throat excursion grid (zero-fit diagnostic)
        jwst_grid: list[dict[str, str]] = []
        for u_str in ("1e-4", "5e-4", "7.3e-4", "1e-3"):
            u = mp.mpf(u_str)
            qt = q0 * (mp.mpf(1) + u)
            at, _, _ = eval_alpha_arm_mp(qt, "form_c")
            dz_balmer = (a_c_mp / at) ** 2 - mp.mpf(1)
            dz_hecke = (q0 - mp.mpf(1) / q0) / (qt - mp.mpf(1) / qt) - mp.mpf(1)
            jwst_grid.append(
                {
                    "delta_q_over_q0": u_str,
                    "delta_z_balmer": fmt_short(dz_balmer, 10),
                    "apparent_balmer_velocity_km_s": fmt_short(c_km_s * dz_balmer, 8),
                    "delta_z_hecke": fmt_short(dz_hecke, 10),
                    "ratio_hecke_over_balmer": fmt_short(dz_hecke / dz_balmer, 10),
                }
            )

        # 5. Epoch-free cosmology diagnostics: Planck 2018 flat-LCDM, SH0ES H_0 tension, & DESI DR1/DR2 CPL
        ds_pl = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["planck_2018_base_lcdm"]
        ds_sh = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["sh0es_2022_local_distance_ladder"]
        ds_de = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["desi_dr1_2024_and_dr2_2025_cpl_bao"]

        Om_pl = mp.mpf(ds_pl["matter_fraction_Om"])
        OL_pl = mp.mpf(1) - Om_pl
        q_dec_pl = (mp.mpf(3) * Om_pl - mp.mpf(2)) / mp.mpf(2)
        z_tr_pl = (mp.mpf(2) * OL_pl / Om_pl) ** (mp.mpf(1) / mp.mpf(3)) - mp.mpf(1)

        H0_pl = mp.mpf(ds_pl["H0_km_s_Mpc"])
        H0_pl_u = mp.mpf(ds_pl["H0_unc_km_s_Mpc"])
        H0_sh = mp.mpf(ds_sh["H0_km_s_Mpc"])
        H0_sh_u = mp.mpf(ds_sh["H0_unc_km_s_Mpc"])
        H0_frac_gap = (H0_sh - H0_pl) / H0_pl
        H0_tension_sigma = (H0_sh - H0_pl) / mp.sqrt(H0_pl_u**2 + H0_sh_u**2)

        # Approximate early-recombination alpha-shift needed if H0 tension were explained purely via r_s ~ alpha^{-1.6}
        # (standard CMB scaling: d ln H_0 / d ln alpha ~ +1.6 -> delta_alpha/alpha ~ 0.05 -> delta_q/q ~ -7.7e-3!)
        est_delta_alpha_for_h0 = H0_frac_gap / mp.mpf("1.6")
        est_delta_q_for_h0 = -est_delta_alpha_for_h0 / Ea_c_mp

        desi_cases: dict[str, dict[str, str]] = {}
        for label, w0_k, wa_k in (
            ("desi_dr1_cmb_pantheonplus", "dr1_cmb_pantheonplus_w0", "dr1_cmb_pantheonplus_wa"),
            ("desi_dr2_cmb_pantheonplus", "dr2_cmb_pantheonplus_w0", "dr2_cmb_pantheonplus_wa"),
            ("desi_dr2_cmb_union3", "dr2_cmb_union3_w0", "dr2_cmb_union3_wa"),
            ("desi_dr2_cmb_desy5", "dr2_cmb_desy5_w0", "dr2_cmb_desy5_wa"),
        ):
            w0_v = mp.mpf(ds_de[w0_k])
            wa_v = mp.mpf(ds_de[wa_k])
            a_cross = mp.mpf(1) + (mp.mpf(1) + w0_v) / wa_v
            z_cross = mp.mpf(1) / a_cross - mp.mpf(1)
            r0_cpl = mp.mpf(1) + (mp.mpf(9) / mp.mpf(2)) * OL_pl * w0_v * (mp.mpf(1) + w0_v) + (mp.mpf(3) / mp.mpf(2)) * OL_pl * wa_v
            s0_cpl = (mp.mpf(1) + w0_v) + wa_v / (mp.mpf(3) * w0_v)
            desi_cases[label] = {
                "w0": fmt_short(w0_v, 6),
                "wa": fmt_short(wa_v, 6),
                "w0_plus_wa": fmt_short(w0_v + wa_v, 6),
                "phantom_crossing_a_cross": fmt_short(a_cross, 8),
                "phantom_crossing_z_cross": fmt_short(z_cross, 8),
                "present_statefinder_r0": fmt_short(r0_cpl, 8),
                "present_statefinder_s0": fmt_short(s0_cpl, 8),
            }

        # =====================================================================
        # PURE ALGEBRAIC / NUMERICAL-CONSISTENCY ASSERTIONS (ZERO MEASUREMENT GATES!)
        # =====================================================================
        wb = WitnessBuilder(
            "f27-epoch-free-invariants-and-coupled-drift",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("workDps", str(WORK_DPS))
        wb.add_parameter("outDps", str(OUT_DPS))
        wb.add_parameter("flintPrecBits", str(FLINT_PREC_BITS))
        wb.add_parameter("q0_proton_85dps", fmt(q0, OUT_DPS))
        wb.add_parameter("fitted_parameters", "0")
        wb.add_parameter("selected", "none")
        wb.add_parameter("fake_retirements", "0")
        wb.add_parameter("measurement_pass_fail_gates", "0")

        wb.add_assertion(
            name="sympy_all_stage_t2_identities_zero_defects",
            computed="0" if sym_res["all_zero_defects"] else "1",
            expected="0",
            tolerance="0",
            source="F27EpochFreeInvariantsAndCoupledDriftBridge",
        )
        wb.add_assertion(
            name="flint_vs_mpmath_agreement_sub_1e_105",
            computed=fmt_short(max_flint_diff, 8),
            expected="0",
            tolerance="1e-105",
            source="python-flint 400-bit arb vs 115-dps mpmath",
        )
        wb.add_assertion(
            name="analytical_vs_central_difference_elasticities_sub_1e_65",
            computed=fmt_short(max_fd_diff, 8),
            expected="0",
            tolerance="1e-65",
            source="Analytical implicit derivatives vs central log-differences (h=1e-35)",
        )
        ok_brackets = (
            mp.mpf(68333) <= mp.mpf(10000) * Ea_c_mp <= mp.mpf(68334)
            and mp.mpf(209969) <= -mp.mpf(10000) * Ep_mp <= mp.mpf(209970)
            and mp.mpf(181853) <= -mp.mpf(10000) * Emu_mp <= mp.mpf(181854)
            and mp.mpf(165926) <= -mp.mpf(10000) * Etau_mp <= mp.mpf(165927)
            and mp.mpf(96187) <= mp.mpf(10000) * kH_mp <= mp.mpf(96188)
        )
        wb.add_assertion(
            name="elasticity_values_at_q0_in_recorded_brackets",
            computed="1" if ok_brackets else "0",
            expected="1",
            tolerance="0",
            source="Evaluation at the input q0 (no Lean)",
        )
        ok_R_gut = (
            mp.mpf(30726) < mp.mpf(10000) * R_p_alpha_mp < mp.mpf(30728)
            and mp.mpf(97) * R_p_alpha_mp < mp.mpf(10) * mp.mpf(30)
        )
        wb.add_assertion(
            name="qou_coupled_drift_ratio_R_mu_alpha_bracket_and_gut_separation",
            computed="1" if ok_R_gut else "0",
            expected="1",
            tolerance="0",
            source="F27EpochFreeInvariantsAndCoupledDriftBridge.qou_coupled_drift_ratio_threshold, evaluated at the input q0",
        )
        ok_hier = (
            mp.mpf(242) < mp.mpf(100) * R_tau_alpha_mp < mp.mpf(243)
            and mp.mpf(266) < mp.mpf(100) * R_mu_alpha_mp < mp.mpf(267)
            and mp.mpf(307) < mp.mpf(100) * R_p_alpha_mp < mp.mpf(308)
            and mp.mpf(0) < R_tau_alpha_mp < R_mu_alpha_mp < R_p_alpha_mp
        )
        wb.add_assertion(
            name="qou_lepton_proton_coupled_drift_hierarchy_certified",
            computed="1" if ok_hier else "0",
            expected="1",
            tolerance="0",
            source="F27EpochFreeInvariantsAndCoupledDriftBridge.qou_lepton_proton_coupled_drift_hierarchy",
        )
        ok_spec = (
            mp.mpf(733) < mp.mpf(100) * k_21_ryd_mp < mp.mpf(734)
            and mp.mpf(2328) < mp.mpf(100) * k_hecke_ryd_mp < mp.mpf(2329)
            and abs(R_21_over_fs_mp - (mp.mpf(1) - R_p_alpha_mp / mp.mpf(2))) < mp.mpf("1e-105")
        )
        wb.add_assertion(
            name="spectral_21cm_sign_lock_and_jwst_hecke_rydberg_lever_arm",
            computed="1" if ok_spec else "0",
            expected="1",
            tolerance="0",
            source="F27EpochFreeInvariantsAndCoupledDriftBridge.differential_q_spectral_channels_and_jwst_lever_arm",
        )
        wb.add_assertion(
            name="bring_schwinger_three_arm_elasticity_universality",
            computed=fmt_short(arm_spread_Ea, 8),
            expected="0",
            tolerance="1e-8",
            source="Three-arm Bring-Schwinger implicit differentiation",
        )
        ok_hecke_q0 = (
            mp.mpf(11099785) <= mp.mpf(10000000) * q0 <= mp.mpf(11099786)
            and abs((q0**2 - mp.mpf(1)) * kH_mp - (q0**2 + mp.mpf(1))) < mp.mpf("1e-105")
        )
        wb.add_assertion(
            name="hecke_elasticity_identity_at_q0",
            computed="1" if ok_hecke_q0 else "0",
            expected="1",
            tolerance="0",
            source="F27EpochFreeInvariantsAndCoupledDriftBridge.hecke_elasticity_bounds, evaluated at the input q0",
        )
        ok_cosmo = (
            abs(Om_pl * ((mp.mpf(1) + z_tr_pl) ** 3) - mp.mpf(2) * OL_pl) < mp.mpf("1e-105")
            and all(
                mp.mpf(0) < mp.mpf(c["phantom_crossing_a_cross"]) < mp.mpf(1)
                for c in desi_cases.values()
            )
        )
        wb.add_assertion(
            name="epoch_free_flat_lcdm_transition_cubic_and_cpl_crossing_identities",
            computed="1" if ok_cosmo else "0",
            expected="1",
            tolerance="0",
            source="F27EpochFreeInvariantsAndCoupledDriftBridge.cpl_eos_redshift_monotonicity_and_phantom_crossing",
        )

        wb.add_data("sympy_stage_t2_verification", sym_res)
        wb.add_data(
            "qou_exact_elasticities_and_coupled_drift_85dps",
            {
                "q0_proton": fmt(q0, OUT_DPS),
                "alpha_inv_form_c": fmt(ainv_c_mp, OUT_DPS),
                "E_alpha_form_c": fmt(Ea_c_mp, OUT_DPS),
                "E_alpha_form_b": fmt(Ea_b_mp, OUT_DPS),
                "E_alpha_form_a": fmt(Ea_a_mp, OUT_DPS),
                "E_alpha_three_arm_max_spread": fmt_short(arm_spread_Ea, 10),
                "kappa_alpha_form_c": fmt(ka_mp, OUT_DPS),
                "E_p_proton_over_electron": fmt(Ep_mp, OUT_DPS),
                "E_mu_muon_over_electron": fmt(Emu_mp, OUT_DPS),
                "E_tau_tau_over_electron": fmt(Etau_mp, OUT_DPS),
                "kappa_hecke_2strand": fmt(kH_mp, OUT_DPS),
                "kappa_reeb_hbar_q": fmt(kR_mp, OUT_DPS),
                "R_mu_over_alpha_QOU": fmt(R_p_alpha_mp, OUT_DPS),
                "R_mu_lep_over_alpha_QOU": fmt(R_mu_alpha_mp, OUT_DPS),
                "R_tau_over_alpha_QOU": fmt(R_tau_alpha_mp, OUT_DPS),
                "R_hecke_over_rydberg_QOU": fmt(R_hecke_ryd_mp, OUT_DPS),
                "R_21cm_over_fine_structure_QOU": fmt(R_21_over_fs_mp, OUT_DPS),
            },
        )
        wb.add_data(
            "spectral_channel_differential_slopes_85dps",
            {
                "kappa_rydberg_balmer": fmt(k_ryd_mp, OUT_DPS),
                "delta_kappa_fs_minus_rydberg": fmt(k_fs_ryd_mp, OUT_DPS),
                "delta_kappa_vib_minus_rydberg": fmt(k_vib_ryd_mp, OUT_DPS),
                "delta_kappa_rot_minus_rydberg": fmt(k_rot_ryd_mp, OUT_DPS),
                "delta_kappa_21cm_minus_rydberg": fmt(k_21_ryd_mp, OUT_DPS),
                "delta_kappa_21cm_minus_rot": fmt(k_fs_ryd_mp, OUT_DPS),
                "delta_kappa_hecke_minus_rydberg_jwst_lever": fmt(k_hecke_ryd_mp, OUT_DPS),
            },
        )
        wb.add_data(
            "dual_precision_and_finite_difference_audit",
            {
                "max_flint_vs_mpmath_rel_diff": fmt_short(max_flint_diff, 10),
                "flint_vs_mpmath_rel_diffs": {k: fmt_short(v, 8) for k, v in flint_diffs.items()},
                "max_analytical_vs_fd_diff": fmt_short(max_fd_diff, 10),
                "analytical_vs_fd_diffs": {k: fmt_short(v, 8) for k, v in fd_diffs.items()},
            },
        )
        wb.add_data("diagnostic_delta_q_bounds_from_experiments", diagnostic_bounds)
        wb.add_data("diagnostic_jwst_lrd_excursion_grid", jwst_grid)
        wb.add_data(
            "diagnostic_cosmology_h0_and_desi_cpl",
            {
                "qou_static_vacuum_prediction": {
                    "q_of_z": "constant q_0 (delta_q = 0)",
                    "w0": "-1",
                    "wa": "0",
                    "statefinder_r": "1",
                    "statefinder_s": "0",
                    "honest_status": (
                        "QOU static vacuum does NOT derive H_0, T_CMB0, Om, Ob, or DESI wa < 0; "
                        "F27 remains an irreducible external cosmic-epoch boundary (fake_retirements = 0)."
                    ),
                },
                "planck_2018_epoch_free_diagnostics": {
                    "Om_planck": fmt_short(Om_pl, 6),
                    "OL_flat": fmt_short(OL_pl, 6),
                    "q_dec_0": fmt_short(q_dec_pl, 8),
                    "z_transition_acc": fmt_short(z_tr_pl, 8),
                },
                "h0_tension_varying_q_diagnostic": {
                    "H0_planck_km_s_Mpc": fmt_short(H0_pl, 6),
                    "H0_sh0es_km_s_Mpc": fmt_short(H0_sh, 6),
                    "fractional_gap_sh0es_vs_planck": fmt_short(H0_frac_gap, 6),
                    "tension_sigma": fmt_short(H0_tension_sigma, 6),
                    "order_of_magnitude_recombination_delta_alpha_needed": fmt_short(est_delta_alpha_for_h0, 6),
                    "order_of_magnitude_recombination_delta_q_needed": fmt_short(est_delta_q_for_h0, 6),
                    "verdict": (
                        "Resolving the ~8.4% SH0ES-Planck H_0 tension via a cosmic-background q(z) "
                        "shift at recombination would require |delta_q/q| ~ 7.7e-3 (|delta_alpha/alpha| ~ 5.3%), "
                        "which is 4-6 orders of magnitude above quasar/Oklo late-time bounds and excluded by "
                        "CMB damping-tail alpha bounds unless confined strictly to localized throats (JWST LRDs)."
                    ),
                },
                "desi_dr1_dr2_cpl_diagnostics": desi_cases,
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "brutal_honesty_contract",
            {
                "fake_retirements": "0",
                "fitted_parameters": "0",
                "selected": "none",
                "measurement_pass_fail_gates": "0",
                "lean_module": "QOU.Cosmology.F27EpochFreeInvariantsAndCoupledDriftBridge",
                "summary": (
                    "Epoch-free coupled-drift lock R_{mu/alpha}^{QOU} = +3.07270396... (same-sign, "
                    ">9.76x below conventional GUT ~30-40), lepton hierarchy R_tau < R_mu_lep < R_p, "
                    "21cm/Rydberg positive sign lock (+7.3302), and JWST Hecke-minus-Rydberg lever arm "
                    "(+23.2855) are exact parameter-free consequences of QOU's analytical q-elasticities. "
                    "Cosmic-epoch inputs (T_CMB0, H_0, Om, Ob) and DESI wa < 0 remain honestly external "
                    "(F27CosmicEpochBoundary / F27EpochFreeAndVaryingQBoundaryPremise)."
                ),
            },
        )
        wb.add_data("elapsed_seconds", fmt_short(mp.mpf(str(round(time.monotonic() - t0, 3))), 6))

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": fmt(q0, OUT_DPS),
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
        )
        return {
            "witness_path": str(out_path),
            "all_passed": all(a.passed for a in wb.assertions),
            "assertion_count": len(wb.assertions),
            "max_flint_diff": fmt_short(max_flint_diff, 8),
            "max_fd_diff": fmt_short(max_fd_diff, 8),
            "R_mu_alpha": fmt_short(R_p_alpha_mp, 12),
        }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="F27 Epoch-Free Cosmology Invariants & QOU Coupled-Drift Lock 115/85-dps Probe"
    )
    parser.parse_args()
    res = run_probe()
    print(json.dumps(res, indent=2, default=_mpf_strict_json_default))
    if not res["all_passed"]:
        sys.exit(1)


if __name__ == "__main__":
    main()
