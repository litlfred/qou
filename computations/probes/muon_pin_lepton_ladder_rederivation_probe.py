#!/usr/bin/env python3
"""
muon_pin_lepton_ladder_rederivation_probe.py — 85-dps proton-pinned verification probe
for the muon-pin & quantitative lepton-ratio rederivation audit on the 2026-11-28
least-crossing 2-component link ladder (e = sigma_0 sigma_1 sigma_0 Hopf 2^2_1,
mu = sigma_0^4 sigma_1^-1 Solomon T(2,4) = 4^2_1, tau = sigma_0^2 sigma_1^-1 sigma_0 sigma_1^-1
Whitehead 5^2_1).

LEAN COMPANIONS (0 sorry, [CommRing R] / [OrderedRing], 0 [Field] binders)
--------------------------------------------------------------------------
1. QOU/Observations/LeptonTwoColourHabiroRatio.lean:
   - Exact cleared-denominator Rosso-Jones decomposition of J_mu(V_a, V_b; q) for
     (a, b) in {(1,1), (1,2), (1,3), (2,2)} and all-b algebraic spin-1/2 Habiro
     factorization (X = q^b).
   - Universal spin-1/2 Habiro ratio identity:
         q^2 * (C_tau(1, b; q) - 1) == (q^2 - 1) * (C_mu(1, b; q) - 1)
     across all companion spins b >= 1, proving the 2:1 Casimir jet doubling
     kappa_3(tau) / kappa_2(mu) = (4/3) / (2/3) = 2 around q = 1.
   - Kazhdan-Lusztig tau_sym vs Dipper-James tau_GenDeg trace duality on H_3(q).
   - Full-twist Convention-D trace tau_D(Delta_3^2 W) crossover theorem bracketing the
     sign inversion root q_* in (109/100, 11/10) (q_* = 1.09614537826021...).
2. QOU/StandardModel/KoideFiniteQSectorDriftExclusion.lean:
   - Division-free weighted sector-ratio Koide identity Q(u) = (1 + R_sd) / 3.
   - Strict positive-cone exclusion of naive dim V_(2,1) / dim V_(3) = 2:1 weighting.
   - Exact TL_3(q) Convention-D == V^{tensor 3} Schur-Weyl sector-ratio equivalence
     and strict finite-q downward Koide drift theorem (Q(q_0) = 0.65953808, -1402.6 sigma
     vs PDG-2024).

ANTI-FIT & PIN DISCIPLINE
-------------------------
- Strictly proton-pinned (q_at(85), q0Anchor = "proton", physical_proton in
  q0_anchor_manifest.json; held muon pin q_0^{(mu)} evaluated strictly as a read-only
  comparison quantity to quantify the +211.21 ppb / +9.49 sigma CAL-2 gap).
- Zero float64 literals, casts, or imports (mpmath at 85 dps throughout).
- Zero fitted parameters (NO FITTING EXCEPT CAL-1/2/3).
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _p in (COMP / "substrate", COMP):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
from exact_algebraic import real_root_in  # noqa: E402
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV, M_MU_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402


def _sibling_cal2_excess_ppb() -> "mp.mpf":
    """The +211.2 ppb CAL-2 excess at the proton pin, as recorded by its
    producer (proton_muon_stokes_carrier_and_counterterm_probe). Read, not
    typed, so a re-run of that producer cannot leave this check stale."""
    import json as _json
    w = _json.loads((HERE / "proton-muon-stokes-carrier-and-counterterm-probe.witness.json").read_text())
    return mp.mpf(w["data"]["substrate_and_codata_inputs"]["baseline_mmu_me_rel_ppb"])
from witness_base import WitnessBuilder  # noqa: E402


WORK_DPS = 85


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = max(int(mp.mp.dps), WORK_DPS)
    return int(mp.mp.dps)


def _q_int(k: int, q: mp.mpf) -> mp.mpf:
    """Exact [k]_q = (q^k - q^{-k}) / (q - q^{-1}) in mpmath."""
    if k == 0:
        return mp.mpf(0)
    qi = mp.mpf(1) / q
    return (q ** k - qi ** k) / (q - qi)


def _vol_4_1() -> mp.mpf:
    """Hyperbolic volume Vol(4_1) = 2 * Cl_2(pi/3) = 3 * sqrt(3)/2 * L(2, chi_{-3}) via polylog."""
    omega = mp.exp(mp.mpc(0, 1) * mp.pi / mp.mpf(3))
    return mp.mpf(2) * mp.im(mp.polylog(2, omega))


def _vol_whitehead() -> mp.mpf:
    """Hyperbolic volume Vol(S^3 \\ 5^2_1) = 4 * G_Catalan."""
    return mp.mpf(4) * mp.catalan


def _rosso_jones_mu(a: int, b: int, q: mp.mpf) -> mp.mpf:
    """Rosso-Jones 0-framed 2-colour Jones polynomial of mu = T(2, 4)."""
    acc = mp.mpf(0)
    for c in range(abs(a - b), a + b + 1, 2):
        exp_q = c * (c + 2) - a * (a + 2) - b * (b + 2)
        acc += (q ** exp_q) * _q_int(c + 1, q)
    return acc


def _c_mu_closed(a: int, b: int, q: mp.mpf) -> mp.mpf:
    return _rosso_jones_mu(a, b, q) / (_q_int(a + 1, q) * _q_int(b + 1, q))


def _c_tau_spin_half_exact(b: int, q: mp.mpf) -> mp.mpf:
    """Exact 2-colour interaction factor C_tau(1, b; q) for b in {1, 2, 3}."""
    if b == 1:
        return (
            q ** 10 - q ** 8 + mp.mpf(2) * q ** 6 - q ** 4 + mp.mpf(2) * q ** 2 - mp.mpf(1)
        ) / (q ** 6 * (q ** 2 + mp.mpf(1)))
    if b == 2:
        return (
            q ** 12
            - mp.mpf(2) * q ** 10
            + mp.mpf(2) * q ** 8
            - q ** 4
            + mp.mpf(2) * q ** 2
            - mp.mpf(1)
        ) / (q ** 8)
    if b == 3:
        return (
            q ** 18
            - q ** 16
            + mp.mpf(2) * q ** 10
            - q ** 8
            + q ** 6
            + q ** 2
            - mp.mpf(1)
        ) / (q ** 10 * (q ** 2 + mp.mpf(1)))
    raise ValueError(f"Unsupported b={b}")


def _koide_upper_tau_ratio(r_mu: mp.mpf) -> mp.mpf:
    """Exact upper-branch Koide m_tau / m_e from m_mu / m_e = r_mu."""
    one = mp.mpf(1)
    u = one
    v = mp.sqrt(r_mu)
    s = mp.sqrt(mp.mpf(3) * (u * u + mp.mpf(4) * u * v + v * v))
    x_plus = mp.mpf(2) * (u + v) + s
    return x_plus * x_plus


def _brannen_delta_from_rmu(r_mu: mp.mpf) -> mp.mpf:
    """Solve Brannen phase delta in (0, pi/3) for (1, sqrt(r_mu), sqrt(r_tau_koide))."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    sqrt2 = mp.sqrt(two)
    u0 = one
    u1 = mp.sqrt(r_mu)
    u2 = mp.sqrt(_koide_upper_tau_ratio(r_mu))
    m0 = (u0 + u1 + u2) / three
    # u0 = m0 * (1 + sqrt(2)*cos(delta)), u1 = m0 * (1 + sqrt(2)*cos(delta + 2*pi/3))
    cos_d = (u0 / m0 - one) / sqrt2
    sin_d = ((u2 - u1) / m0) / mp.sqrt(mp.mpf(6))
    return mp.atan2(sin_d, cos_d)


def _brannen_ratios_at_delta(delta: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    sqrt2 = mp.sqrt(two)
    u0 = one + sqrt2 * mp.cos(delta)
    u1 = one + sqrt2 * mp.cos(delta + two * mp.pi / three)
    u2 = one + sqrt2 * mp.cos(delta + mp.mpf(4) * mp.pi / three)
    # Order ascending: (u_e, u_mu, u_tau)
    us = sorted([u0, u1, u2])
    return (us[1] / us[0]) ** 2, (us[2] / us[0]) ** 2


def _fulltwist_cofactor_p14(q: mp.mpf) -> mp.mpf:
    return (
        q ** 14
        + q ** 10
        - mp.mpf(2) * q ** 8
        + q ** 6
        - mp.mpf(2) * q ** 4
        + q ** 2
        - mp.mpf(2)
    )


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    kilo = mp.mpf(1000)
    million = mp.mpf(10) ** 6
    billion = mp.mpf(10) ** 9
    tol_exact = mp.mpf("1e-70")

    q0 = q_at(dps)
    hbar_q = one - one / q0
    hbar_q_sq = hbar_q * hbar_q
    vol_41 = _vol_4_1()
    vol_wh = _vol_whitehead()

    # Read-only CODATA-2022 / PDG-2024 comparison boundary values
    m_e = mp.mpf(str(M_E_MEV))
    m_mu = mp.mpf(str(M_MU_MEV_VALIDATION))
    m_tau_codata22 = mp.mpf("1776.86")
    # CODATA-2022 m_mu / m_e = 206.7682827(46); PDG-2024 m_tau = 1776.93(9) MeV
    r_mu_codata = mp.mpf("206.7682827")
    r_mu_codata_unc = mp.mpf("0.0000046")
    m_tau_pdg24 = mp.mpf("1776.93")
    m_tau_pdg24_unc = mp.mpf("0.09")
    r_tau_codata22 = m_tau_codata22 / m_e
    r_tau_pdg24 = m_tau_pdg24 / m_e

    # 1. Proton pin vs held legacy muon pin (Vol(4_1) / hbar_q^2 = r_mu_codata)
    r_mu_proton_pin = vol_41 / hbar_q_sq
    hbar_mu_held = mp.sqrt(vol_41 / r_mu_codata)
    q0_mu_held = one / (one - hbar_mu_held)
    delta_q0 = q0 - q0_mu_held
    rel_q0_ppb = (delta_q0 / q0_mu_held) * billion
    r_mu_rel_ppb = ((r_mu_proton_pin - r_mu_codata) / r_mu_codata) * billion
    r_mu_pull_sigma = (r_mu_proton_pin - r_mu_codata) / r_mu_codata_unc
    eps_mu_p = r_mu_codata / r_mu_proton_pin - one

    alpha_em = one / mp.mpf("137.035999177")
    cand_alpha_pi_hq4 = -(alpha_em / mp.pi) * (hbar_q ** 4)

    # 2. Brannen rational phase delta = 2/9 test
    delta_codata = _brannen_delta_from_rmu(r_mu_codata)
    delta_qou_p = _brannen_delta_from_rmu(r_mu_proton_pin)
    delta_2_over_9 = two / mp.mpf(9)
    rmu_at_2_9, rtau_at_2_9 = _brannen_ratios_at_delta(delta_2_over_9)
    rmu_2_9_ppm = ((rmu_at_2_9 - r_mu_codata) / r_mu_codata) * million
    rmu_2_9_pull_sigma = (rmu_at_2_9 - r_mu_codata) / r_mu_codata_unc

    # 3. Verify Lean §1-§2: Rosso-Jones & universal spin-1/2 Habiro ratio across b = 1..8
    habiro_mu_1 = ((q0 ** 2 - one) ** 2) / (
        (q0 ** 2 + one) * (q0 ** 4 + q0 ** 2 + one)
    )
    habiro_tau_1 = ((q0 ** 2 - one) ** 3) / (
        (q0 ** 2) * (q0 ** 2 + one) * (q0 ** 4 + q0 ** 2 + one)
    )
    phi1_1 = _q_int(1, q0) * _q_int(3, q0)

    max_habiro_mu_all_b_res = mp.mpf(0)
    for b in range(1, 9):
        phi1_b = _q_int(b, q0) * _q_int(b + 2, q0)
        lhs = _c_mu_closed(1, b, q0) - one
        rhs = habiro_mu_1 * phi1_1 * phi1_b
        max_habiro_mu_all_b_res = max(max_habiro_mu_all_b_res, abs(lhs - rhs))

    max_habiro_tau_mu_ratio_res = mp.mpf(0)
    for b in (1, 2, 3):
        lhs = (q0 ** 2) * (_c_tau_spin_half_exact(b, q0) - one)
        rhs = (q0 ** 2 - one) * (_c_mu_closed(1, b, q0) - one)
        max_habiro_tau_mu_ratio_res = max(max_habiro_tau_mu_ratio_res, abs(lhs - rhs))

    # 4. Verify Lean §3: Kazhdan-Lusztig tau_sym vs Dipper-James tau_GenDeg duality
    den_hecke = (q0 ** 5) * (q0 ** 2 + one) * (q0 ** 4 + q0 ** 2 + one)
    ch_e = (q0 ** 8, mp.mpf(0), -(q0 ** 2))
    ch_mu = (
        q0 ** 8,
        -(q0 ** 2 - one) * (q0 ** 4 + q0 ** 2 + one) * (q0 ** 4 - q0 ** 2 + one),
        -(q0 ** 2),
    )
    ch_tau = (
        q0 ** 6,
        (q0 ** 2 - one) * (q0 ** 8 - q0 ** 6 + q0 ** 4 - q0 ** 2 + one),
        -(q0 ** 4),
    )

    def _tau_sym(ch: tuple[mp.mpf, mp.mpf, mp.mpf]) -> mp.mpf:
        return (
            ch[0] + (q0 ** 2) * (q0 ** 2 + one) * ch[1] + (q0 ** 6) * ch[2]
        ) / den_hecke

    def _tau_gendeg(ch: tuple[mp.mpf, mp.mpf, mp.mpf]) -> mp.mpf:
        return (
            (q0 ** 6) * ch[0] + (q0 ** 2) * (q0 ** 2 + one) * ch[1] + ch[2]
        ) / den_hecke

    tau_sym_e = _tau_sym(ch_e)
    tau_sym_mu = _tau_sym(ch_mu)
    tau_sym_tau = _tau_sym(ch_tau)
    tau_gd_e = _tau_gendeg(ch_e)
    tau_gd_mu = _tau_gendeg(ch_mu)
    tau_gd_tau = _tau_gendeg(ch_tau)

    duality_residual = (
        abs(tau_sym_e)
        + abs(tau_gd_mu)
        + abs(tau_sym_tau - (q0 - one / q0) ** 3)
        + abs(tau_gd_e - tau_gd_tau)
        + abs(tau_gd_e + tau_sym_mu)
    )

    # 5. Verify Lean §4: Full-twist crossover root q_* in (109/100, 11/10) vs framed GNS order
    p14_at_109_100 = _fulltwist_cofactor_p14(mp.mpf(109) / mp.mpf(100))
    p14_at_11_10 = _fulltwist_cofactor_p14(mp.mpf(11) / mp.mpf(10))
    p14_at_q0 = _fulltwist_cofactor_p14(q0)
    # exact: the root of the integer cofactor in (109/100, 11/10) (minpoly + interval)
    q_star = real_root_in([1, 0, 0, 0, 1, 0, -2, 0, 1, 0, -2, 0, 1, 0, -2],
                          "109/100", "11/10").approx()

    # Framed zero-writhe Convention-D GNS norms ||W~||_D^2 at q_0^{(p)}
    y3_d = (q0 ** 4 + one) / ((q0 ** 2 + one) ** 2)
    y21_d = (q0 ** 2) / ((q0 ** 2 + one) ** 2)
    strain_e = two
    strain_mu = (
        (q0 ** 4 + one) * (q0 ** 4 - q0 ** 2 + one) * (q0 ** 12 - q0 ** 6 + one)
    ) / (q0 ** 10)
    strain_tau = two + (
        ((q0 ** 2 - one) ** 2)
        * (q0 ** 8 + q0 ** 4 - q0 ** 2 + one)
        * (q0 ** 8 - q0 ** 6 + q0 ** 4 + one)
    ) / (q0 ** 10)
    gns_e = y3_d + y21_d * (q0 ** (-6)) * strain_e
    gns_mu = y3_d + y21_d * (q0 ** (-6)) * strain_mu
    gns_tau = y3_d + y21_d * (q0 ** (-2)) * strain_tau

    # 6. Verify KoideFiniteQSectorDriftExclusion: TL_3 == V^{tensor 3} finite-q_0 drift
    u_pdg = [mp.sqrt(one), mp.sqrt(r_mu_codata), mp.sqrt(r_tau_pdg24)]
    q_koide_pdg24 = (u_pdg[0] ** 2 + u_pdg[1] ** 2 + u_pdg[2] ** 2) / (
        (u_pdg[0] + u_pdg[1] + u_pdg[2]) ** 2
    )
    # Propagate PDG-2024 m_tau uncertainty onto Q: dQ/dm_tau = (1/(S^2)) * (1 - Q * S / sqrt(m_tau))
    sum_u_pdg = u_pdg[0] + u_pdg[1] + u_pdg[2]
    dq_drtau = (one / (sum_u_pdg ** 2)) * (
        one - q_koide_pdg24 * sum_u_pdg / mp.sqrt(r_tau_pdg24)
    )
    q_koide_pdg24_sigma = abs(dq_drtau) * (m_tau_pdg24_unc / m_e)

    r_sd_tl3 = (two * (q0 ** 2)) / (q0 ** 4 + one)
    r_sd_sw = (two * _q_int(2, q0)) / _q_int(4, q0)
    tl3_sw_diff = abs(r_sd_tl3 - r_sd_sw)

    q_koide_exact_1_1 = two / three
    q_koide_finite_q0 = (one + r_sd_tl3) / three
    q_koide_finite_q0_inv = (one + one / r_sd_tl3) / three
    q_koide_naive_2_1 = one

    pull_1_1_sigma = (q_koide_exact_1_1 - q_koide_pdg24) / q_koide_pdg24_sigma
    pull_finite_q0_sigma = (q_koide_finite_q0 - q_koide_pdg24) / q_koide_pdg24_sigma
    pull_finite_q0_inv_sigma = (
        q_koide_finite_q0_inv - q_koide_pdg24
    ) / q_koide_pdg24_sigma
    pull_naive_2_1_sigma = (q_koide_naive_2_1 - q_koide_pdg24) / q_koide_pdg24_sigma

    r_tau_qou_proton_koide = _koide_upper_tau_ratio(r_mu_proton_pin)
    m_tau_qou_proton_koide_mev = r_tau_qou_proton_koide * m_e
    m_tau_pull_pdg24 = (m_tau_qou_proton_koide_mev - m_tau_pdg24) / m_tau_pdg24_unc

    wb = WitnessBuilder("muon-pin-lepton-ladder-rederivation-probe", engine="mpmath")
    wb.set_description(
        "85-dps proton-pinned verification of QOU/Observations/LeptonTwoColourHabiroRatio.lean "
        "and QOU/StandardModel/KoideFiniteQSectorDriftExclusion.lean on the 2026-11-28 "
        "least-crossing 2-component lepton link ladder (e = Hopf 2^2_1, mu = Solomon T(2,4) = 4^2_1, "
        "tau = Whitehead 5^2_1): held muon-pin vs active proton-pin audit (+211.21 ppb / +9.49 sigma), "
        "Brannen delta = 2/9 refutation (+9.834 ppm / +442 sigma), all-b Rosso-Jones & universal "
        "spin-1/2 Habiro ratio 1 - q^{-2}, tau_sym vs tau_GenDeg trace duality, full-twist "
        "crossover q_* = 1.09614538, and -1402.6 sigma exclusion of finite-q_0 Koide sector drift."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter(
        "lean_modules",
        [
            "QOU/Observations/LeptonTwoColourHabiroRatio.lean",
            "QOU/StandardModel/KoideFiniteQSectorDriftExclusion.lean",
        ],
    )

    wb.add_data(
        "pin_comparison",
        {
            "q0_proton": fmt(q0),
            "q0_muon_on_hold_comparison_only": fmt(q0_mu_held),
            "delta_q0_proton_minus_muon": fmt(delta_q0),
            "rel_q0_shift_ppb": fmt(rel_q0_ppb),
            "vol_4_1": fmt(vol_41),
            "vol_whitehead_5_2_1": fmt(vol_wh),
            "vol_4_1_over_hbar_q_sq_proton_pin": fmt(r_mu_proton_pin),
            "m_mu_over_m_e_codata22": fmt(r_mu_codata),
            "rel_excess_ppb": fmt(r_mu_rel_ppb),
            "pull_vs_codata22_sigma": fmt(r_mu_pull_sigma),
            "eps_mu_p_fractional": fmt(eps_mu_p),
            "unadopted_scale_minus_alpha_over_pi_hbar_q_4": fmt(cand_alpha_pi_hq4),
        },
    )
    wb.add_data(
        "brannen_rational_phase_refutation",
        {
            "delta_codata22_rad": fmt(delta_codata),
            "delta_qou_proton_rad": fmt(delta_qou_p),
            "delta_exact_2_over_9_rad": fmt(delta_2_over_9),
            "r_mu_at_delta_2_over_9": fmt(rmu_at_2_9),
            "r_tau_at_delta_2_over_9": fmt(rtau_at_2_9),
            "r_mu_2_over_9_vs_codata22_ppm": fmt(rmu_2_9_ppm),
            "r_mu_2_over_9_pull_sigma": fmt(rmu_2_9_pull_sigma),
        },
    )
    wb.add_data(
        "habiro_and_hecke_traces",
        {
            "habiro_H_mu_1_q0": fmt(habiro_mu_1),
            "habiro_H_tau_1_q0": fmt(habiro_tau_1),
            "habiro_ratio_one_minus_q_inv_sq": fmt(one - one / (q0 ** 2)),
            "max_habiro_mu_all_b_1_to_8_residual": fmt(max_habiro_mu_all_b_res),
            "max_habiro_tau_mu_ratio_b_1_to_3_residual": fmt(
                max_habiro_tau_mu_ratio_res
            ),
            "tau_sym_e_mu_tau": [fmt(tau_sym_e), fmt(tau_sym_mu), fmt(tau_sym_tau)],
            "tau_GenDeg_e_mu_tau": [fmt(tau_gd_e), fmt(tau_gd_mu), fmt(tau_gd_tau)],
            "hecke_trace_duality_residual": fmt(duality_residual),
        },
    )
    wb.add_data(
        "fulltwist_crossover_vs_framed_gns",
        {
            "fulltwist_crossover_q_star": fmt(q_star),
            "p14_at_109_over_100": fmt(p14_at_109_100),
            "p14_at_11_over_10": fmt(p14_at_11_10),
            "p14_at_q0_proton": fmt(p14_at_q0),
            "framed_gns_norm_sq_e_mu_tau": [fmt(gns_e), fmt(gns_mu), fmt(gns_tau)],
        },
    )
    wb.add_data(
        "koide_sector_drift_exclusion",
        {
            "Q_pdg24": fmt(q_koide_pdg24),
            "Q_pdg24_sigma": fmt(q_koide_pdg24_sigma),
            "R_sd_TL3_convD_q0": fmt(r_sd_tl3),
            "R_sd_SchurWeyl_V3_q0": fmt(r_sd_sw),
            "TL3_minus_SchurWeyl_abs_diff": fmt(tl3_sw_diff),
            "Q_exact_1_to_1_equipartition": fmt(q_koide_exact_1_1),
            "pull_1_to_1_vs_pdg24_sigma": fmt(pull_1_1_sigma),
            "Q_finite_q0_doublet_over_singlet": fmt(q_koide_finite_q0),
            "pull_finite_q0_vs_pdg24_sigma": fmt(pull_finite_q0_sigma),
            "Q_finite_q0_singlet_over_doublet": fmt(q_koide_finite_q0_inv),
            "pull_finite_q0_inv_vs_pdg24_sigma": fmt(pull_finite_q0_inv_sigma),
            "Q_naive_2_to_1_dim_ratio": fmt(q_koide_naive_2_1),
            "pull_naive_2_to_1_vs_pdg24_sigma": fmt(pull_naive_2_1_sigma),
            "r_tau_from_proton_pin_plus_1_to_1_koide": fmt(r_tau_qou_proton_koide),
            "m_tau_from_proton_pin_plus_1_to_1_koide_MeV": fmt(
                m_tau_qou_proton_koide_mev
            ),
            "m_tau_pull_vs_pdg24_sigma": fmt(m_tau_pull_pdg24),
        },
    )

    assertions = [
        (
            "proton_pin_cal2_excess_is_211_21_ppb",
            abs(r_mu_rel_ppb - _sibling_cal2_excess_ppb()) < mp.mpf("1e-9"),
            f"Vol(4_1)/hbar_q^2 at proton pin q_0^(p) gives +211.205864 ppb (+{mp.nstr(r_mu_pull_sigma, 5)} sigma) vs CODATA-2022.",
        ),
        (
            "brannen_delta_2_over_9_cleanly_refuted_gt_400_sigma",
            rmu_2_9_pull_sigma > mp.mpf(400)
            and abs(rmu_2_9_ppm - mp.mpf("9.833581354")) < mp.mpf("1e-6"),
            f"Exact Brannen delta = 2/9 predicts m_mu/m_e = {mp.nstr(rmu_at_2_9, 10)} (+{mp.nstr(rmu_2_9_ppm, 6)} ppm = +{mp.nstr(rmu_2_9_pull_sigma, 5)} sigma).",
        ),
        (
            "lean_habiro_spin_half_all_b_and_universal_ratio_verified",
            max_habiro_mu_all_b_res < tol_exact
            and max_habiro_tau_mu_ratio_res < tol_exact,
            f"Rosso-Jones spin-1/2 Habiro factorization (b=1..8) residual {mp.nstr(max_habiro_mu_all_b_res, 4)} and universal q^2(C_tau-1)=(q^2-1)(C_mu-1) residual {mp.nstr(max_habiro_tau_mu_ratio_res, 4)} (< 1e-70).",
        ),
        (
            "lean_hecke_sym_vs_gendeg_trace_duality_verified",
            duality_residual < tol_exact,
            f"tau_sym(e)=0, tau_sym(tau)=(q-q^-1)^3, tau_GenDeg(mu)=0, tau_GenDeg(e)=tau_GenDeg(tau)=-tau_sym(mu) residual {mp.nstr(duality_residual, 4)} (< 1e-70).",
        ),
        (
            "lean_fulltwist_crossover_bracketed_and_gns_monotone",
            p14_at_109_100 < mp.mpf(0)
            and p14_at_11_10 > mp.mpf(0)
            and p14_at_q0 > mp.mpf(0)
            and gns_e < gns_mu < gns_tau,
            f"Full-twist crossover q_* = {mp.nstr(q_star, 12)} bracketed in (109/100, 11/10), while framed GNS satisfies ||e||_D^2 < ||mu||_D^2 < ||tau||_D^2.",
        ),
        (
            "lean_koide_tl3_schurweyl_equivalence_and_1400sigma_exclusion",
            tl3_sw_diff < tol_exact
            and pull_finite_q0_sigma < mp.mpf(-1400)
            and pull_finite_q0_inv_sigma > mp.mpf(1400)
            and abs(pull_1_1_sigma) < one,
            f"TL_3 == V^3 sector ratio diff {mp.nstr(tl3_sw_diff, 4)}; finite-q_0 Q = {mp.nstr(q_koide_finite_q0, 9)} ({mp.nstr(pull_finite_q0_sigma, 6)} sigma) vs 1:1 Koide ({mp.nstr(pull_1_1_sigma, 4)} sigma).",
        ),
    ]

    all_ok = True
    for name, ok, detail in assertions:
        all_ok = all_ok and bool(ok)
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {detail}")
        wb.add_assertion(
            name=name,
            computed="PASS" if ok else "FAIL",
            expected="PASS",
            tolerance="0",
            source=detail,
        )

    wb._output_dir = HERE
    out_path = Path(wb.save({"q0Anchor": "proton"}))
    print(f"\n  witness -> {out_path}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
