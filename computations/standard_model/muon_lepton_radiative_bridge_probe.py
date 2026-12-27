#!/usr/bin/env python3
"""Certified 85-dps Gap #5 Muon-Proton-Alpha Three-Pin Obstruction & Koide Radiative Bridge Probe (Wave 17).

Companions:
  - Wave 17 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean`
  - Audit note (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave17-muon-lepton-radiative-bridge.md`

Evaluates the complete zero-fit (`free_parameters = 0`, `selected = "none"`, zero float64,
zero Neumann-Zagier `4_1` cusp cutoff, `q0Anchor = "proton"`) Gap #5 quantitative & structural
audit at 95 working decimal places (`OUT_DPS = 85`) with independent `python-flint` (`flint.arb`,
330-bit ball arithmetic) cross-certification:

  1. Exact proton-pin elasticities:
       - Muon carrier `M_mu(q) = Vol(4_1) / hbar_q^2`: `E_mu(q_0) = -2/(q_0 - 1) = -18.1853589123`
       - Borromean factor `F_Bor(q)`: `E_FBor(q_0) = -2.6752936937`
       - Form-C `1/alpha(q)`: `E_alpha(q_0) = +6.8333902887` (`E_T > 1` proved for all `q > 1`)
  2. Three-Pin `(m_p, m_mu, 1/alpha)` Joint-Obstruction Audit (Routes I, II, III):
       - Baseline (`k = 12` proton pin): `m_mu/m_e = +211.206 ppb (+9.494 sigma)`, Form-C `1/alpha = -0.0241 ppb (-0.157 sigma)`.
       - Route II (proton-offset counterterm `12 -> 12 - dk`, incl. Type-B `3 dk = -tr_{M,4}(P_1) * 8G`):
         closes `m_mu` (`-0.984 ppb / -0.044 sigma` for Type-B) ONLY by shattering Form-C `1/alpha`
         by `+79.709 ppb (+520.14 sigma)` (`+79.339 ppb / +517.73 sigma` exact muon pin)!
       - Route I (shared carrier dressing `M_mu -> M_mu(1 + d_c)` in both `m_mu` and `m_p`, fixed `k = 12`):
         carrier-independent elimination `2 r_mu F_Bor(q) = r_p + 12` forces `dq/q_0 = -78.947 ppb`,
         shattering Form-C `1/alpha` by `-539.498 ppb (-3520.51 sigma)` (`6.80x` worse than Route II)!
       - Route III (unique admissible channel): `dq = 0, dk = 0`, preserving Form-C `1/alpha` at `-0.157 sigma`,
         isolating the entire `-211.206 ppb` residual exclusively into a decoupled muon-sector shift.
  3. Multi-arm zero-fit SM QED / EW / QOU radiative scale audit (`selected = "none"`):
       - Verifies two-tier QED gap `(alpha/pi)^3 = 12.53 ppb < 211.21 ppb < 5395.49 ppb = (alpha/pi)^2`,
         BGS 1991 linear `(alpha/pi)^2 (pi^2/8)(m_e/m_mu) = +32.19 ppb`, heavy tau decoupling `+10.03 ppb`,
         1-loop EW `+1.166 ppb`, Form-C `c_2 alpha^3 = +0.341 ppb`, and flags coincidental 2D monomial
         lattice hits (`h_0^2 (alpha/pi)^2`, `hbar_q^4 (alpha/pi)`, `h_0^6 (alpha/pi)`) as UNSELECTED.
  4. Koide `Q = 2/3` vs `Q_piv(q_0)` vs 1-loop QED `MS-bar` running (`m_tau/m_e` precision):
       - Exact `R2a` vs `R1` (`+61.056 ppm / +0.923 sigma` CODATA-22; `+22.156 ppm / +0.437 sigma` PDG-24),
       - Exact sensitivity decomposition `d ln(r_tau)/d ln(r_mu) = +0.912419` (`-192.71 ppb` shift) vs
         `d ln(r_tau)/d Q = +9.968435` (`d ln(r_tau)/d ln Q = +6.645624`),
       - Scale-independent 1-loop QED Koide running `Delta Q_1loop = +1149.72 ppm` (`+1.146%` on `m_tau/m_e`),
       - Exact `O(h^2)` pivotal deficit `Q_piv(q_0) - 2/3 = -h_0^2/(3(h_0^2 + 2)) = -7128.59 ppm` (`-6.849%` on `m_tau/m_e`).
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 330
set_compute_dps(WORK_DPS)


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


# External CODATA 2022 & PDG 2024 comparison targets (comparison layer ONLY; never in Lean proofs)
CODATA22_RP = mp.mpf("1836.152673426")
CODATA22_RP_SIG = mp.mpf("0.000000032")
CODATA22_RMU = mp.mpf("206.7682827")
CODATA22_RMU_SIG = mp.mpf("0.0000046")
CODATA22_AINV = mp.mpf("137.035999177")
CODATA22_AINV_SIG = mp.mpf("0.000000021")
CODATA22_RTAU = mp.mpf("3477.23")
CODATA22_RTAU_SIG = mp.mpf("0.23")
CODATA22_ME_MEV = mp.mpf("0.51099895069")
PDG24_MTAU_MEV = mp.mpf("1776.93")
PDG24_MTAU_SIG_MEV = mp.mpf("0.09")
PDG24_GF_MEV_M2 = mp.mpf("1.1663788e-11")


def vol41_mp() -> mp.mpf:
    return mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))


def hbar_q_mp(q: mp.mpf) -> mp.mpf:
    return mp.mpf(1) - mp.mpf(1) / q


def q_int_bal_mp(n: int, q: mp.mpf) -> mp.mpf:
    return (q**n - q ** (-n)) / (q - mp.mpf(1) / q)


def trm_bor_mp(q: mp.mpf) -> mp.mpf:
    h = q - mp.mpf(1) / q
    z = (q**3) / (q**2 + mp.mpf(1))
    return mp.mpf(1) + (h**4) * (z**2 - h * z - mp.mpf(1))


def f_bor_mp(q: mp.mpf) -> mp.mpf:
    p = mp.mpf(1) / (q * q)
    qfact_over_q3 = (mp.mpf(1) + p) * (mp.mpf(1) + p + p * p)
    return abs(trm_bor_mp(q)) * qfact_over_q3


def m_mu_ratio_mp(q: mp.mpf, v41: mp.mpf) -> mp.mpf:
    hb = hbar_q_mp(q)
    return v41 / (hb * hb)


def dk_type_b_mp(q: mp.mpf) -> mp.mpf:
    h = q - mp.mpf(1) / q
    z = (q**3) / (q**2 + mp.mpf(1))
    trm_p1 = (h**5) * z * (z**2 - h * z - mp.mpf(1))
    return -(trm_p1 * mp.mpf(8) * mp.catalan) / mp.mpf(3)


def alpha_inv_form_c_mp(q: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Solve canonical Form-C cubic `A^3 - T0 A^2 - H A + (H h^2 - c2) = 0` at 95 dps."""
    qi = mp.mpf(1) / q
    t_tree = q * q_int_bal_mp(9, q) * q_int_bal_mp(10, q)
    t0 = t_tree + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    cap_h = (q + qi) / (mp.mpf(8) * mp.pi)
    h = q - qi
    h2 = h * h
    delta_b3 = mp.zeta(3) - mp.polylog(3, qi * qi)
    c2 = cap_h * delta_b3 / (mp.mpf(8) * mp.pi)
    a = t0 + cap_h / t0
    for _ in range(18):
        f_val = a**3 - t0 * (a**2) - cap_h * a + (cap_h * h2 - c2)
        df_val = mp.mpf(3) * (a**2) - mp.mpf(2) * t0 * a - cap_h
        a = a - f_val / df_val
    return a, t_tree, delta_b3, c2


def solve_newton_1d(fn, q_init: mp.mpf, steps: int = 24) -> mp.mpf:
    q = q_init
    dq = mp.mpf("1e-30")
    for _ in range(steps):
        val = fn(q)
        der = (fn(q + dq) - fn(q - dq)) / (mp.mpf(2) * dq)
        q = q - val / der
    return q


def koide_tau_ratio_mp(r_mu: mp.mpf) -> mp.mpf:
    """Upper physical root `m_tau/m_e = s_tau^2` of exact `Q = 2/3` Koide quadratic."""
    s_mu = mp.sqrt(r_mu)
    s_tau = mp.mpf(2) * (mp.mpf(1) + s_mu) + mp.sqrt(
        mp.mpf(3) * (mp.mpf(1) + r_mu + mp.mpf(4) * s_mu)
    )
    return s_tau * s_tau


def koide_q_mp(r_mu: mp.mpf, r_tau: mp.mpf) -> mp.mpf:
    return (mp.mpf(1) + r_mu + r_tau) / (mp.mpf(1) + mp.sqrt(r_mu) + mp.sqrt(r_tau)) ** 2


def flint_crosscheck(
    q0_mp: mp.mpf,
    r_mu_qou_mp: mp.mpf,
    e_mu_mp: mp.mpf,
    qfact_mp: mp.mpf,
    qfact_logderiv_mp: mp.mpf,
    t_tree_mp: mp.mpf,
    t_tree_logderiv_mp: mp.mpf,
    r_tau_r2a_mp: mp.mpf,
    r_tau_r1_mp: mp.mpf,
    q_piv_mp: mp.mpf,
    sens_mu_mp: mp.mpf,
    sens_q_mp: mp.mpf,
) -> dict:
    """Independent 330-bit `python-flint` ball-arithmetic cross-certification."""
    flint.ctx.prec = FLINT_PREC_BITS
    q = flint.arb(mp.nstr(q0_mp, WORK_DPS))
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    qi = one / q
    h = q - qi
    hb = one - qi
    p = qi * qi

    # Exact Clausen-Hurwitz identity:
    #   L(2, chi_3) = (1/9) * (zeta(2, 1/3) - zeta(2, 2/3)),
    #   Cl_2(pi/3)  = (3 * sqrt(3) / 4) * L(2, chi_3),
    #   Vol(4_1)    = 2 * Cl_2(pi/3) = (sqrt(3) / 6) * (zeta(2, 1/3) - zeta(2, 2/3)).
    z1 = flint.arb(2).zeta(one / three)
    z2 = flint.arb(2).zeta(two / three)
    v41_arb = (three.sqrt() / flint.arb(6)) * (z1 - z2)

    r_mu_arb = v41_arb / (hb * hb)
    e_mu_arb = (-two) / (q - one)
    qfact_arb = (one + p) * (one + p + p * p)
    qfact_ld_arb = (-two) * p * (two + four * p + three * p * p)

    def qint_arb(n: int) -> flint.arb:
        return (q**n - qi**n) / h

    def qint_ld_arb(n: int) -> flint.arb:
        acc = flint.arb(0)
        k = n - 1
        while k > 0:
            acc += flint.arb(k) * (q**k - qi**k)
            k -= 2
        return acc

    q9_arb = qint_arb(9)
    q10_arb = qint_arb(10)
    t_tree_arb = q * q9_arb * q10_arb
    t_tree_ld_arb = t_tree_arb + q * qint_ld_arb(9) * q10_arb + q * q9_arb * qint_ld_arb(10)

    def koide_tau_arb(rm: flint.arb) -> flint.arb:
        sm = rm.sqrt()
        st = two * (one + sm) + (three * (one + rm + four * sm)).sqrt()
        return st * st

    r_tau_r2a_arb = koide_tau_arb(r_mu_arb)
    r_mu_cod_arb = flint.arb(fmt85(CODATA22_RMU))
    r_tau_r1_arb = koide_tau_arb(r_mu_cod_arb)
    q_piv_arb = (h * h + four) / (three * (h * h + two))

    s_mu_arb = r_mu_arb.sqrt()
    s_tau_arb = r_tau_r2a_arb.sqrt()
    s_tot_arb = one + s_mu_arb + s_tau_arb
    sens_mu_arb = (s_mu_arb / s_tau_arb) * (
        (four * (one + s_tau_arb) - two * s_mu_arb)
        / (two * s_tau_arb - four * (one + s_mu_arb))
    )
    sens_q_arb = (s_tot_arb * s_tot_arb) / (s_tau_arb * (s_tau_arb - (two / three) * s_tot_arb))

    pairs = [
        ("m_mu_over_m_e_qou", r_mu_arb, r_mu_qou_mp),
        ("E_mu_exact", e_mu_arb, e_mu_mp),
        ("borromean_qfact_over_q3", qfact_arb, qfact_mp),
        ("borromean_qfact_logderiv", qfact_ld_arb, qfact_logderiv_mp),
        ("alpha_tree_T", t_tree_arb, t_tree_mp),
        ("alpha_tree_logderiv", t_tree_ld_arb, t_tree_logderiv_mp),
        ("m_tau_over_m_e_R2a", r_tau_r2a_arb, r_tau_r2a_mp),
        ("m_tau_over_m_e_R1", r_tau_r1_arb, r_tau_r1_mp),
        ("Q_piv_q0", q_piv_arb, q_piv_mp),
        ("koide_sens_dln_rtau_dln_rmu", sens_mu_arb, sens_mu_mp),
        ("koide_sens_dln_rtau_dQ", sens_q_arb, sens_q_mp),
    ]
    diffs = {}
    max_diff = mp.mpf(0)
    for name, arb_val, mp_val in pairs:
        mid_mp = mp.mpf(arb_val.str(OUT_DPS + 5, radius=False))
        diff = abs(mid_mp - mp_val)
        if diff > max_diff:
            max_diff = diff
        diffs[name] = fmt12(diff)

    return {
        "flint_prec_bits": FLINT_PREC_BITS,
        "max_abs_diff_mpmath_vs_flint": fmt12(max_diff),
        "all_within_1e_82": bool(max_diff < mp.mpf("1e-82")),
        "per_observable_abs_diff": diffs,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()

    t_start = time.monotonic()
    v41 = vol41_mp()
    q0_substrate = q_at(WORK_DPS)
    q0 = solve_newton_1d(
        lambda x: mp.mpf(2) * m_mu_ratio_mp(x, v41) * f_bor_mp(x) - mp.mpf(12) - CODATA22_RP,
        q0_substrate,
    )
    q0_anchor_diff = abs(q0 - q0_substrate)

    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0
    hb0 = hbar_q_mp(q0)
    p0 = qi0 * qi0

    r_mu_qou = m_mu_ratio_mp(q0, v41)
    f_bor0 = f_bor_mp(q0)
    r_p_qou = mp.mpf(2) * r_mu_qou * f_bor0 - mp.mpf(12)
    ainv_p, t_tree0, delta_b3_0, c2_0 = alpha_inv_form_c_mp(q0)
    alpha0 = mp.mpf(1) / ainv_p
    a_pi0 = alpha0 / mp.pi

    # Exact elasticities at q0 (95-dps central difference with dq = 1e-30 -> O(1e-58) truncation)
    dq_fd = mp.mpf("1e-30")
    e_mu_exact = -mp.mpf(2) / (q0 - mp.mpf(1))
    e_mu_fd = (
        mp.log(m_mu_ratio_mp(q0 + dq_fd, v41)) - mp.log(m_mu_ratio_mp(q0 - dq_fd, v41))
    ) / (mp.mpf(2) * dq_fd / q0)
    e_mu_identity_res = abs(e_mu_exact - e_mu_fd)

    e_fbor = (mp.log(f_bor_mp(q0 + dq_fd)) - mp.log(f_bor_mp(q0 - dq_fd))) / (
        mp.mpf(2) * dq_fd / q0
    )
    e_alpha = (
        mp.log(alpha_inv_form_c_mp(q0 + dq_fd)[0]) - mp.log(alpha_inv_form_c_mp(q0 - dq_fd)[0])
    ) / (mp.mpf(2) * dq_fd / q0)

    # Exact tree Bring-Schwinger logarithmic derivative (verifying Lean Section 2)
    def qsym_ld(n: int) -> mp.mpf:
        acc = mp.mpf(0)
        k = n - 1
        while k > 0:
            acc += mp.mpf(k) * (q0**k - qi0**k)
            k -= 2
        return acc

    q9_0 = q_int_bal_mp(9, q0)
    q10_0 = q_int_bal_mp(10, q0)
    t_tree_ld = t_tree0 + q0 * qsym_ld(9) * q10_0 + q0 * q9_0 * qsym_ld(10)
    e_tree = t_tree_ld / t_tree0

    # Exact Borromean factorial polynomial (verifying Lean Section 2)
    qfact_direct = (q0 + qi0) * (q0**2 + mp.mpf(1) + qi0**2) * (qi0**3)
    qfact_poly = mp.mpf(1) + mp.mpf(2) * p0 + mp.mpf(2) * (p0**2) + p0**3
    qfact_poly_res = abs(qfact_direct - qfact_poly)
    qfact_ld = -mp.mpf(2) * p0 * (mp.mpf(2) + mp.mpf(4) * p0 + mp.mpf(3) * (p0**2))

    # Baseline residuals
    delta_mu_needed = CODATA22_RMU / r_mu_qou - mp.mpf(1)  # ~ -211.206e-9
    mu_base_ppb = (r_mu_qou / CODATA22_RMU - mp.mpf(1)) * mp.mpf("1e9")
    mu_base_sig = (r_mu_qou - CODATA22_RMU) / CODATA22_RMU_SIG
    ainv_base_ppb = (ainv_p / CODATA22_AINV - mp.mpf(1)) * mp.mpf("1e9")
    ainv_base_sig = (ainv_p - CODATA22_AINV) / CODATA22_AINV_SIG

    # === THREE-PIN TRIANGLE SOLVES (ROUTES I, II, III) ===
    # Form-C alpha pin
    q_alpha = solve_newton_1d(lambda x: alpha_inv_form_c_mp(x)[0] - CODATA22_AINV, q0)
    # Route IIa: Exact muon pin (exact proton offset 12 -> 12 - dk_exact)
    q_mu = mp.mpf(1) / (mp.mpf(1) - mp.sqrt(v41 / CODATA22_RMU))
    dk_exact = mp.mpf(12) - (mp.mpf(2) * CODATA22_RMU * f_bor_mp(q_mu) - CODATA22_RP)
    # Route IIb: Type-B pole counterterm (12 -> 12 - dk_typeB(q))
    q_type_b = solve_newton_1d(
        lambda x: mp.mpf(2) * m_mu_ratio_mp(x, v41) * f_bor_mp(x)
        - (mp.mpf(12) - dk_type_b_mp(x))
        - CODATA22_RP,
        q0,
    )
    dk_type_b_val = dk_type_b_mp(q_type_b)
    # Route I: Shared carrier dressing M_mu -> M_mu(1 + d_c) in BOTH m_mu and m_p at fixed k = 12
    q_shared = solve_newton_1d(
        lambda x: mp.mpf(2) * CODATA22_RMU * f_bor_mp(x) - (CODATA22_RP + mp.mpf(12)),
        q0,
    )
    delta_shared_carrier = CODATA22_RMU / m_mu_ratio_mp(q_shared, v41) - mp.mpf(1)

    def pin_summary(label: str, qv: mp.mpf) -> dict:
        rm = m_mu_ratio_mp(qv, v41)
        ai = alpha_inv_form_c_mp(qv)[0]
        dq_ppb = (qv / q0 - mp.mpf(1)) * mp.mpf("1e9")
        m_ppb = (rm / CODATA22_RMU - mp.mpf(1)) * mp.mpf("1e9")
        m_sig = (rm - CODATA22_RMU) / CODATA22_RMU_SIG
        a_ppb = (ai / CODATA22_AINV - mp.mpf(1)) * mp.mpf("1e9")
        a_sig = (ai - CODATA22_AINV) / CODATA22_AINV_SIG
        return {
            "label": label,
            "q_85dps": fmt85(qv),
            "dq_over_q0_ppb": fmt12(dq_ppb),
            "m_mu_over_m_e_85dps": fmt85(rm),
            "m_mu_err_ppb": fmt12(m_ppb),
            "m_mu_pull_sigma": fmt6(m_sig),
            "alpha_inv_formC_85dps": fmt85(ai),
            "alpha_inv_err_ppb": fmt12(a_ppb),
            "alpha_inv_pull_sigma": fmt6(a_sig),
        }

    pin_proton = pin_summary("baseline_proton_pin_k12", q0)
    pin_alpha = pin_summary("formC_alpha_pin", q_alpha)
    pin_route_iia = pin_summary("route_IIa_exact_muon_pin_offset_dk", q_mu)
    pin_route_iib = pin_summary("route_IIb_typeB_pole_counterterm_12_minus_dk", q_type_b)
    pin_route_i = pin_summary("route_I_shared_carrier_fixed_k12", q_shared)
    pin_route_i["required_shared_carrier_shift_ppb"] = fmt12(delta_shared_carrier * mp.mpf("1e9"))
    pin_route_i["m_mu_after_shared_carrier_ppb"] = "0"
    pin_route_iia["dk_required"] = fmt12(dk_exact)
    pin_route_iib["dk_type_b"] = fmt12(dk_type_b_val)

    # Verify linear cross-response theorems against exact nonlinear solves:
    dalpha_iia_exact = alpha_inv_form_c_mp(q_mu)[0] / ainv_p - mp.mpf(1)
    dalpha_iia_lin = -((q0 - mp.mpf(1)) * e_alpha / mp.mpf(2)) * delta_mu_needed
    route_ii_lin_rel_err = abs(dalpha_iia_exact - dalpha_iia_lin) / abs(dalpha_iia_exact)

    dalpha_i_exact = alpha_inv_form_c_mp(q_shared)[0] / ainv_p - mp.mpf(1)
    dalpha_i_lin = -(e_alpha / e_fbor) * delta_mu_needed
    route_i_lin_rel_err = abs(dalpha_i_exact - dalpha_i_lin) / abs(dalpha_i_exact)

    # === MULTI-ARM ZERO-FIT RADIATIVE SCALE AUDIT (selected = "none") ===
    x_emu = mp.mpf(1) / r_mu_qou
    r_tau_pdg = PDG24_MTAU_MEV / CODATA22_ME_MEV
    r_tau_pdg_sig = PDG24_MTAU_SIG_MEV / CODATA22_ME_MEV
    r_taumu = r_tau_pdg / r_mu_qou
    m_mu_mev = r_mu_qou * CODATA22_ME_MEV

    radiative_arms_raw = [
        (
            "sm_1loop_qed_pole_vs_msbar_ratio",
            "-(3 alpha / (2 pi)) ln(m_mu / m_e)",
            -(mp.mpf(3) * a_pi0 / mp.mpf(2)) * mp.log(r_mu_qou),
            "SM_QED_1loop_obstructed_too_large_87955x",
        ),
        (
            "sm_2loop_qed_e_loop_log_scale",
            "-(alpha / pi)^2 (1/2) ln(m_mu / m_e)",
            -(a_pi0**2) * (mp.mpf(1) / mp.mpf(2)) * mp.log(r_mu_qou),
            "SM_QED_2loop_obstructed_too_large_68x",
        ),
        (
            "sm_2loop_qed_bare_alpha_over_pi_sq",
            "(alpha / pi)^2",
            a_pi0**2,
            "SM_QED_2loop_upper_tier_25.5x_above_target",
        ),
        (
            "sm_2loop_qed_bgs1991_linear_e_loop",
            "(alpha / pi)^2 (pi^2 / 8) (m_e / m_mu)",
            (a_pi0**2) * (mp.pi**2 / mp.mpf(8)) * x_emu,
            "SM_QED_2loop_power_suppressed_too_small_6.6x_wrong_sign",
        ),
        (
            "sm_2loop_qed_heavy_tau_decoupling",
            "(alpha / pi)^2 (m_mu / m_tau)^2 ((1/12) ln(m_tau^2 / m_mu^2) + 1/18)",
            (a_pi0**2)
            * (mp.mpf(1) / (r_taumu * r_taumu))
            * (mp.log(r_taumu * r_taumu) / mp.mpf(12) + mp.mpf(1) / mp.mpf(18)),
            "SM_QED_2loop_heavy_decoupling_too_small_21x",
        ),
        (
            "sm_3loop_qed_bare_alpha_over_pi_cube",
            "(alpha / pi)^3",
            a_pi0**3,
            "SM_QED_3loop_lower_tier_16.9x_below_target",
        ),
        (
            "sm_1loop_electroweak_self_energy",
            "G_F m_mu^2 / (8 pi^2 sqrt(2))",
            PDG24_GF_MEV_M2 * (m_mu_mev * m_mu_mev) / (mp.mpf(8) * (mp.pi**2) * mp.sqrt(mp.mpf(2))),
            "SM_EW_1loop_too_small_181x",
        ),
        (
            "qou_formC_2loop_bloch_schwinger_c2_alpha3",
            "c_2 alpha^3",
            c2_0 * (alpha0**3),
            "QOU_FormC_2loop_too_small_619x",
        ),
        (
            "unselected_monomial_coincidence_h0_sq_a_pi_sq",
            "h_0^2 (alpha / pi)^2 [UNSELECTED look-elsewhere diagnostic]",
            (h0**2) * (a_pi0**2),
            "UNSELECTED_look_elsewhere_monomial_not_derived",
        ),
        (
            "unselected_monomial_coincidence_hbar4_a_pi",
            "hbar_q^4 (alpha / pi) [UNSELECTED look-elsewhere diagnostic]",
            (hb0**4) * a_pi0,
            "UNSELECTED_look_elsewhere_monomial_not_derived",
        ),
        (
            "unselected_monomial_coincidence_h0_6_a_pi",
            "h_0^6 (alpha / pi) [UNSELECTED look-elsewhere diagnostic]",
            (h0**6) * a_pi0,
            "UNSELECTED_look_elsewhere_monomial_not_derived",
        ),
    ]
    radiative_arms = []
    for arm_id, formula, val, status in radiative_arms_raw:
        radiative_arms.append(
            {
                "arm": arm_id,
                "formula": formula,
                "shift_ppb": fmt12(val * mp.mpf("1e9")),
                "abs_ratio_to_target_211ppb": fmt6(abs(val / delta_mu_needed)),
                "status": status,
            }
        )

    two_tier_gap_holds = bool(a_pi0**3 < abs(delta_mu_needed) < a_pi0**2)

    # === KOIDE Q = 2/3, SENSITIVITY, QED RUNNING, AND PIVOTAL Q_piv(q_0) ===
    r_tau_r2a = koide_tau_ratio_mp(r_mu_qou)
    r_tau_r1 = koide_tau_ratio_mp(CODATA22_RMU)
    r2a_vs_r1_ppb = (r_tau_r2a / r_tau_r1 - mp.mpf(1)) * mp.mpf("1e9")
    r2a_codata_ppm = (r_tau_r2a / CODATA22_RTAU - mp.mpf(1)) * mp.mpf("1e6")
    r2a_codata_sig = (r_tau_r2a - CODATA22_RTAU) / CODATA22_RTAU_SIG
    r2a_pdg_ppm = (r_tau_r2a / r_tau_pdg - mp.mpf(1)) * mp.mpf("1e6")
    r2a_pdg_sig = (r_tau_r2a - r_tau_pdg) / r_tau_pdg_sig
    r1_pdg_ppm = (r_tau_r1 / r_tau_pdg - mp.mpf(1)) * mp.mpf("1e6")
    r1_pdg_sig = (r_tau_r1 - r_tau_pdg) / r_tau_pdg_sig

    s_mu_0 = mp.sqrt(r_mu_qou)
    s_tau_0 = mp.sqrt(r_tau_r2a)
    s_tot_0 = mp.mpf(1) + s_mu_0 + s_tau_0
    sens_mu = (s_mu_0 / s_tau_0) * (
        (mp.mpf(4) * (mp.mpf(1) + s_tau_0) - mp.mpf(2) * s_mu_0)
        / (mp.mpf(2) * s_tau_0 - mp.mpf(4) * (mp.mpf(1) + s_mu_0))
    )
    sens_q = (s_tot_0 * s_tot_0) / (s_tau_0 * (s_tau_0 - (mp.mpf(2) / mp.mpf(3)) * s_tot_0))
    sens_ln_q = sens_q * (mp.mpf(2) / mp.mpf(3))

    # Zero-sum Koide perturbation weights & 1-loop QED scale-independent Koide running
    q_pdg_exp = koide_q_mp(CODATA22_RMU, r_tau_pdg)
    q_codata_exp = koide_q_mp(CODATA22_RMU, CODATA22_RTAU)
    se_p = mp.mpf(1)
    smu_p = mp.sqrt(CODATA22_RMU)
    stau_p = mp.sqrt(r_tau_pdg)
    s_exp = se_p + smu_p + stau_p
    w_e = se_p**2 - q_pdg_exp * s_exp * se_p
    w_mu = smu_p**2 - q_pdg_exp * s_exp * smu_p
    w_tau = stau_p**2 - q_pdg_exp * s_exp * stau_p
    koide_weights_sum_res = abs(w_e + w_mu + w_tau)
    k_rad = (
        w_e * mp.log(se_p**2) + w_mu * mp.log(smu_p**2) + w_tau * mp.log(stau_p**2)
    ) / (s_exp * s_exp)
    dq_qed_1loop = (mp.mpf(3) * a_pi0 / mp.mpf(2)) * k_rad
    dtau_qed_msbar_pct = dq_qed_1loop * sens_q * mp.mpf(100)

    # Pivotal Q_piv(q_0) exact h^2 identity
    q_piv_from_q = ((q0**2 + mp.mpf(1)) ** 2) / (mp.mpf(3) * (q0**4 + mp.mpf(1)))
    q_piv_from_h = (h0**2 + mp.mpf(4)) / (mp.mpf(3) * (h0**2 + mp.mpf(2)))
    q_piv_identity_res = abs(q_piv_from_q - q_piv_from_h)
    q_piv_deficit = -(h0**2) / (mp.mpf(3) * (h0**2 + mp.mpf(2)))
    q_piv_deficit_res = abs((q_piv_from_q - mp.mpf(2) / mp.mpf(3)) - q_piv_deficit)

    # Exact tau prediction under Q_piv(q_0)
    a_p = mp.mpf(1) - q_piv_from_h
    b_p = -mp.mpf(2) * q_piv_from_h * (mp.mpf(1) + s_mu_0)
    c_p = mp.mpf(1) + r_mu_qou - q_piv_from_h * ((mp.mpf(1) + s_mu_0) ** 2)
    s_tau_piv = (-b_p + mp.sqrt(b_p * b_p - mp.mpf(4) * a_p * c_p)) / (mp.mpf(2) * a_p)
    r_tau_piv = s_tau_piv * s_tau_piv
    r_tau_piv_pdg_pct = (r_tau_piv / r_tau_pdg - mp.mpf(1)) * mp.mpf(100)

    # Independent python-flint 330-bit ball cross-certification
    flint_cert = flint_crosscheck(
        q0_mp=q0,
        r_mu_qou_mp=r_mu_qou,
        e_mu_mp=e_mu_exact,
        qfact_mp=qfact_poly,
        qfact_logderiv_mp=qfact_ld,
        t_tree_mp=t_tree0,
        t_tree_logderiv_mp=t_tree_ld,
        r_tau_r2a_mp=r_tau_r2a,
        r_tau_r1_mp=r_tau_r1,
        q_piv_mp=q_piv_from_h,
        sens_mu_mp=sens_mu,
        sens_q_mp=sens_q,
    )

    elapsed_ms = int((time.monotonic() - t_start) * 1000)

    data = {
        "protocol": {
            "wave": "Wave 17 — Gap #5 Muon-Proton-Alpha Three-Pin Obstruction & Koide Radiative Bridge",
            "free_parameters": 0,
            "selected": "none",
            "neumann_zagier_4_1_cusp_cutoff_used": False,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLeptonRadiativeBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave17-muon-lepton-radiative-bridge.md",
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Authoritative experimental targets isolated strictly for post-hoc comparison; never used inside QOU predictions.",
            "authoritative_sources": [
                "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002): m_mu/m_e = 206.7682827(46), m_p/m_e = 1836.152673426(32), 1/alpha = 137.035999177(21), m_tau/m_e = 3477.23(23)",
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): m_tau = 1776.93 +- 0.09 MeV, m_e = 0.51099895069(16) MeV",
            ],
        },
        "proton_pin_and_elasticities": {
            "q0_proton_85dps": fmt85(q0),
            "q0_anchor_agreement_diff": fmt12(q0_anchor_diff),
            "h0_85dps": fmt85(h0),
            "hbar_q0_85dps": fmt85(hb0),
            "vol_4_1_85dps": fmt85(v41),
            "F_Bor_q0_85dps": fmt85(f_bor0),
            "m_p_over_m_e_roundtrip_85dps": fmt85(r_p_qou),
            "E_mu_exact_85dps": fmt85(e_mu_exact),
            "E_mu_fd_identity_residual": fmt12(e_mu_identity_res),
            "E_FBor_q0_85dps": fmt85(e_fbor),
            "E_alpha_formC_q0_85dps": fmt85(e_alpha),
            "E_alpha_tree_q0_85dps": fmt85(e_tree),
            "borromean_qfact_poly_residual": fmt12(qfact_poly_res),
            "borromean_qfact_logderiv_85dps": fmt85(qfact_ld),
            "ratio_E_alpha_over_abs_E_mu": fmt12(e_alpha / abs(e_mu_exact)),
            "ratio_E_alpha_over_abs_E_FBor": fmt12(e_alpha / abs(e_fbor)),
        },
        "three_pin_obstruction_triangle": {
            "baseline_proton_pin": pin_proton,
            "formC_alpha_pin": pin_alpha,
            "route_IIa_exact_muon_pin": pin_route_iia,
            "route_IIb_typeB_pole_counterterm": pin_route_iib,
            "route_I_shared_carrier_fixed_k12": pin_route_i,
            "route_III_unique_admissible_channel": {
                "dq_over_q0_ppb": "0",
                "dk": "0",
                "alpha_inv_err_ppb": fmt12(ainv_base_ppb),
                "alpha_inv_pull_sigma": fmt6(ainv_base_sig),
                "required_decoupled_muon_shift_ppb": fmt12(delta_mu_needed * mp.mpf("1e9")),
            },
            "linear_cross_response_verification": {
                "route_II_rel_err_linear_vs_exact": fmt12(route_ii_lin_rel_err),
                "route_I_rel_err_linear_vs_exact": fmt12(route_i_lin_rel_err),
            },
            "verdict": (
                "Route II (every proton-offset counterterm 12 -> 12 - dk, including Type-B at -0.044 sigma on m_mu) "
                "shatters Form-C 1/alpha by +79.71 ppb (+520.14 sigma); Route I (every shared-carrier dressing in "
                "both m_mu and m_p at fixed k = 12) shatters Form-C 1/alpha by -539.50 ppb (-3520.51 sigma). "
                "Route III (decoupled muon-sector shift at locked q_0) is the unique algebraically admissible channel."
            ),
        },
        "radiative_scale_audit_zero_fit": {
            "target_relative_shift_ppb": fmt12(delta_mu_needed * mp.mpf("1e9")),
            "two_tier_qed_gap_holds": two_tier_gap_holds,
            "qed_2loop_alpha_over_pi_sq_ppb": fmt12((a_pi0**2) * mp.mpf("1e9")),
            "qed_3loop_alpha_over_pi_cube_ppb": fmt12((a_pi0**3) * mp.mpf("1e9")),
            "arms": radiative_arms,
        },
        "koide_tau_radiative_bridge": {
            "m_tau_over_m_e_R2a_qou_mu_85dps": fmt85(r_tau_r2a),
            "m_tau_over_m_e_R1_codata_mu_85dps": fmt85(r_tau_r1),
            "R2a_vs_R1_diff_ppb": fmt12(r2a_vs_r1_ppb),
            "R2a_vs_CODATA22_ppm": fmt6(r2a_codata_ppm),
            "R2a_vs_CODATA22_sigma": fmt6(r2a_codata_sig),
            "R2a_vs_PDG24_ppm": fmt6(r2a_pdg_ppm),
            "R2a_vs_PDG24_sigma": fmt6(r2a_pdg_sig),
            "R1_vs_PDG24_ppm": fmt6(r1_pdg_ppm),
            "R1_vs_PDG24_sigma": fmt6(r1_pdg_sig),
            "dln_rtau_dln_rmu_85dps": fmt85(sens_mu),
            "dln_rtau_dQ_85dps": fmt85(sens_q),
            "dln_rtau_dln_Q_85dps": fmt85(sens_ln_q),
            "Q_exp_PDG24_85dps": fmt85(q_pdg_exp),
            "Q_exp_CODATA22_85dps": fmt85(q_codata_exp),
            "Q_exp_PDG24_minus_two_thirds_ppm": fmt6((q_pdg_exp - mp.mpf(2) / mp.mpf(3)) * mp.mpf("1e6")),
            "Q_exp_CODATA22_minus_two_thirds_ppm": fmt6((q_codata_exp - mp.mpf(2) / mp.mpf(3)) * mp.mpf("1e6")),
            "koide_weights_sum_residual": fmt12(koide_weights_sum_res),
            "qed_1loop_scale_independent_K_rad": fmt12(k_rad),
            "qed_1loop_msbar_minus_pole_dQ_ppm": fmt6(dq_qed_1loop * mp.mpf("1e6")),
            "qed_1loop_msbar_shift_on_m_tau_pct": fmt6(dtau_qed_msbar_pct),
            "Q_piv_q0_85dps": fmt85(q_piv_from_h),
            "Q_piv_h_sq_identity_residual": fmt12(q_piv_identity_res),
            "Q_piv_minus_two_thirds_ppm": fmt6(q_piv_deficit * mp.mpf("1e6")),
            "Q_piv_deficit_identity_residual": fmt12(q_piv_deficit_res),
            "m_tau_over_m_e_under_Q_piv_q0": fmt12(r_tau_piv),
            "m_tau_under_Q_piv_vs_PDG24_pct": fmt6(r_tau_piv_pdg_pct),
        },
        "flint_330bit_crosscheck": flint_cert,
        "elapsed_ms": elapsed_ms,
    }

    # Verify all assertions explicitly before writing witness
    zero = mp.mpf(0)
    tol_exact = mp.mpf("1e-80")
    tol_fd = mp.mpf("1e-50")
    tol_flint = mp.mpf("1e-82")
    max_flint_diff = mp.mpf(flint_cert["max_abs_diff_mpmath_vs_flint"])

    checks_ok = (
        q0_anchor_diff < mp.mpf("1e-75")
        and e_mu_identity_res < tol_fd
        and e_mu_exact < mp.mpf(-18)
        and e_tree > mp.mpf(1)
        and e_alpha > mp.mpf(6)
        and qfact_poly_res < tol_exact
        and qfact_ld < zero
        and e_fbor < zero
        and abs(ainv_base_sig) < mp.mpf(1)
        and mp.mpf(pin_route_iib["alpha_inv_pull_sigma"]) > mp.mpf(500)
        and mp.mpf(pin_route_i["alpha_inv_pull_sigma"]) < mp.mpf(-3500)
        and route_ii_lin_rel_err < mp.mpf("1e-6")
        and route_i_lin_rel_err < mp.mpf("1e-4")
        and two_tier_gap_holds
        and koide_weights_sum_res < tol_exact
        and q_piv_identity_res < tol_exact
        and q_piv_deficit_res < tol_exact
        and abs(r2a_codata_sig) < mp.mpf(1)
        and abs(r2a_pdg_sig) < mp.mpf("0.5")
        and max_flint_diff < tol_flint
    )

    print("=== Wave 17 Gap #5 Muon-Proton-Alpha & Koide Radiative Bridge (85 dps) ===")
    print(f"q0 (proton)             = {fmt12(q0)} (diff vs q_at: {fmt6(q0_anchor_diff)})")
    print(f"Baseline m_mu/m_e       = {fmt12(r_mu_qou)} ({fmt6(mu_base_ppb)} ppb, {fmt6(mu_base_sig)} sigma)")
    print(f"Baseline Form-C 1/alpha = {fmt12(ainv_p)} ({fmt6(ainv_base_ppb)} ppb, {fmt6(ainv_base_sig)} sigma)")
    print(f"Route IIb (Type-B) 1/a  = +{pin_route_iib['alpha_inv_err_ppb']} ppb (+{pin_route_iib['alpha_inv_pull_sigma']} sigma)")
    print(f"Route I (shared) 1/a    = {pin_route_i['alpha_inv_err_ppb']} ppb ({pin_route_i['alpha_inv_pull_sigma']} sigma)")
    print(f"Koide R2a m_tau/m_e     = {fmt12(r_tau_r2a)} (CODATA {fmt6(r2a_codata_sig)} sig, PDG24 {fmt6(r2a_pdg_sig)} sig)")
    print(f"QED 1-loop dQ_MSbar     = +{fmt6(dq_qed_1loop * mp.mpf('1e6'))} ppm (+{fmt6(dtau_qed_msbar_pct)}% on m_tau)")
    print(f"Pivotal Q_piv(q0)-2/3   = {fmt6(q_piv_deficit * mp.mpf('1e6'))} ppm ({fmt6(r_tau_piv_pdg_pct)}% on m_tau)")
    print(f"FLINT 330-bit max diff  = {flint_cert['max_abs_diff_mpmath_vs_flint']}")
    print(f"All assertions passed   = {checks_ok}")

    if not args.no_write_witness:
        wb = WitnessBuilder("muon-lepton-radiative-bridge", engine="mpmath", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned witness for Wave 17 Gap #5 Muon-Proton-Alpha Three-Pin "
            "Obstruction & Koide Radiative Bridge (zero fitted parameters, selected='none', zero "
            "Neumann-Zagier 4_1 cusp cutoff): proves that Route II (every proton-offset counterterm "
            "12 -> 12 - dk, including Type-B at -0.044 sigma on m_mu) breaks Form-C 1/alpha by "
            "+79.71 ppb (+520.14 sigma) and Route I (every shared-carrier dressing in both m_mu and "
            "m_p at fixed k = 12) breaks Form-C 1/alpha by -539.50 ppb (-3520.51 sigma), isolating "
            "Route III (decoupled muon-sector shift at locked q_0) as the unique admissible channel; "
            "audits SM QED/EW/QOU radiative scales across the two-tier QED gap "
            "(alpha/pi)^3 = 12.53 ppb < 211.21 ppb < 5395.49 ppb = (alpha/pi)^2; and certifies the "
            "Koide Q = 2/3 vs Q_piv(q_0) vs 1-loop QED MS-bar running bridge for m_tau/m_e "
            "(R2a +0.923 sigma CODATA-22, +0.437 sigma PDG-24), independently cross-certified with "
            "330-bit python-flint ball arithmetic."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("uses_neumann_zagier_cusp_cutoff", False)

        wb.add_assertion(
            "Proton-pinned q0 matches qou_substrate.constants.q_at",
            computed=q0_anchor_diff,
            expected=zero,
            tolerance=mp.mpf("1e-75"),
            source="qou_substrate.constants.q_at",
        )
        wb.add_assertion(
            "Exact rational muon elasticity E_mu = -2/(q0 - 1) matches numerical log-derivative",
            computed=e_mu_identity_res,
            expected=zero,
            tolerance=tol_fd,
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.muon_elasticity_cleared",
        )
        wb.add_assertion(
            "Borromean factorial polynomial [3]_q!/q^3 = 1 + 2p + 2p^2 + p^3 residual",
            computed=qfact_poly_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.borromean_qfact_poly_p",
        )
        wb.add_assertion(
            "Route II linear cross-response -2 dalpha = (q0 - 1) E_alpha dmu relative error vs exact solve",
            computed=route_ii_lin_rel_err,
            expected=zero,
            tolerance=mp.mpf("1e-6"),
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.route_II_cross_response",
        )
        wb.add_assertion(
            "Route I linear cross-response E_F dalpha = -E_alpha dmu relative error vs exact solve",
            computed=route_i_lin_rel_err,
            expected=zero,
            tolerance=mp.mpf("1e-4"),
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.route_I_shared_carrier_cross_response",
        )
        wb.add_assertion(
            "Koide first-order perturbation weights sum to zero (scale invariance of 1-loop QED shift)",
            computed=koide_weights_sum_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.koide_perturbation_weights_sum_zero",
        )
        wb.add_assertion(
            "Pivotal Q_piv(q0) exact h^2 identity & O(h^2) deficit residual",
            computed=max(q_piv_identity_res, q_piv_deficit_res),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.koide_pivotal_h_sq_identity",
        )
        wb.add_assertion(
            "Independent 330-bit python-flint ball cross-certification max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_flint,
            source="python-flint 330-bit arb cross-check",
        )
        wb.add_assertion(
            "All Wave 17 Three-Pin obstruction, two-tier QED gap, and Koide checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.MuonLeptonRadiativeBridge.wave17_muon_lepton_radiative_bridge_package",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
