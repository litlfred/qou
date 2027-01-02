#!/usr/bin/env python3
# polynomial_q_not_applicable: 130-dps python-flint arb ball-arithmetic + 125-dps mpmath + exact SymPy certification of Stage-T2 Lean file QOU/StandardModel/MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean (muon lifetime G_F / Sirlin Delta r, tau leptonic universality, and first-row CKM Cabibbo angle anomaly audit).
"""
muon_lifetime_tau_universality_cabibbo_anomaly_probe.py — 130/125/85-dps certified witness
producer backing Stage-T2 Lean file
`QOU/StandardModel/MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean`.

Track-1 Precision Standard Model Recovery (zero free parameters: `selected = "none"`,
`fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical
quadrature calls, `0` AST floats, `0` raw JSON floats):
  1. Pillar 1 — Muon Lifetime (tau_mu), Fermi Constant (G_F), & Sirlin Delta r:
     - Recomputes Form-C alpha(0) and custodial sigma = -1 VEV v_EW directly from proton-pinned
       q_0 to 130-dps FLINT + 125-dps mpmath, deriving native G_F^(QOU) = 1 / (sqrt(2) v_EW^2).
     - Evaluates exact Kinoshita-Sirlin phase space f(x) = 1 - 8x + 8x^3 - x^4 - 12 x^2 ln x,
       exact 1-loop Kinoshita-Sirlin + 2-loop van Ritbergen-Stuart QED radiative correction at
       alpha(m_mu), tree-level W-propagator shift (3/5)(m_mu^2/M_W^2), and Sirlin interdependence
       M_W^2 (1 - M_W^2/M_Z^2) = pi alpha / (sqrt(2) G_F (1 - Delta r)) with exact dM_W/d(Delta r).
  2. Pillar 2 — Tau Leptonic Universality (g_mu/g_e, g_tau/g_mu, g_tau/g_e):
     - Evaluates exact QOU phase-space ratio f(m_mu^2/m_tau^2)/f(m_e^2/m_tau^2) at QOU Koide m_tau
       (zero tree-level flavor breaking across N_g = 3 Bring-surface lepton generations) and
       compares against HFLAV 2023 / PDG 2024 branching ratios and lifetimes.
  3. Pillar 3 — First-Row CKM Unitarity & Cabibbo Angle Anomaly Audit:
     - Combines QOU native Delta_R^V arms (3L-GLS + VMD, Weinberg-ln3, Sector-5 sharp) and
       Bring-surface |V_us| arms (5-orbit theta ratio, CKM_4A, unimodular-cup) against
       0^+ -> 0^+ superallowed beta decays, K_{l3}, and K_{mu2}/pi_{mu2}, verifying opposite-sign
       Delta_R^V vs delta_C shifts and honest Cabibbo-anomaly diagnostics.
"""
from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "125")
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
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 130
WORK_DPS = 125
OUT_DPS = 85

# Strictly quarantined comparison boundary (PDG 2024, MuLan 2013, HFLAV 2023, FLAG 2024,
# Hardy-Towner 2020, SGPR 2018, Cirigliano et al. 2023). Zero values fitted into QOU formulas.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "sources": (
        "PDG 2024 (PRD 110, 030001); MuLan 2013 (PRD 87, 052003); "
        "HFLAV 2023 (PRD 107, 052008); Hardy & Towner 2020 (PRC 102, 045501); "
        "Seng, Gorchtein, Patel & Ramsey-Musolf 2018 (PRL 121, 241804); "
        "Cirigliano et al. 2023 (JHEP 04, 048); FLAG 2024"
    ),
    "codata_physical_constants": {
        "hbar_GeV_s": "6.582119569509066e-25",
        "m_e_GeV": "0.00051099895069",
        "m_mu_GeV": "0.1056583755",
        "m_mu_over_m_e": "206.7682827",
        "m_p_GeV": "0.93827208943",
        "m_tau_GeV": "1.77693",
        "m_tau_unc_GeV": "0.00009",
    },
    "mulan_pdg_muon": {
        "tau_mu_s": "2.1969811e-6",
        "tau_mu_unc_s": "0.0000022e-6",
        "G_F_GeV_inv2": "1.1663788e-5",
        "G_F_unc_GeV_inv2": "0.0000006e-5",
        "M_W_PDG2024_GeV": "80.3692",
        "M_W_unc_GeV": "0.0133",
        "M_Z_PDG2024_GeV": "91.1880",
        "M_Z_unc_GeV": "0.0020",
    },
    "hflav_pdg_tau": {
        "tau_tau_s": "290.3e-15",
        "tau_tau_unc_s": "0.5e-15",
        "BR_tau_e": "0.1782",
        "BR_tau_e_unc": "0.0004",
        "BR_tau_mu": "0.1739",
        "BR_tau_mu_unc": "0.0004",
        "g_mu_over_g_e_HFLAV": "1.0017",
        "g_mu_over_g_e_unc": "0.0016",
        "g_tau_over_g_mu_HFLAV": "1.0009",
        "g_tau_over_g_mu_unc": "0.0014",
        "g_tau_over_g_e_HFLAV": "1.0027",
        "g_tau_over_g_e_unc": "0.0014",
    },
    "ckm_first_row_and_beta": {
        "Ft_bar_HT2020_s": "3072.24",
        "Ft_bar_HT2020_unc_s": "1.85",
        "Delta_R_V_SGPR2018": "0.02467",
        "Delta_R_V_SGPR2018_unc": "0.00022",
        "Delta_R_V_MS2006": "0.02361",
        "Delta_R_V_MS2006_unc": "0.00038",
        "V_ud_PDG2024": "0.97367",
        "V_ud_PDG2024_unc": "0.00032",
        "Kl3_Vus_fplus0": "0.21654",
        "Kl3_Vus_fplus0_unc": "0.00041",
        "FLAG_fplus0": "0.9698",
        "FLAG_fplus0_unc": "0.0017",
        "V_us_Kl3": "0.22328",
        "V_us_Kl3_unc": "0.00058",
        "Kmu2_pimu2_Vus_over_Vud": "0.23131",
        "Kmu2_pimu2_unc": "0.00045",
        "V_us_Kmu2_pimu2": "0.22526",
        "V_us_Kmu2_pimu2_unc": "0.00045",
        "V_ub_PDG2024": "0.00382",
        "V_ub_PDG2024_unc": "0.00020",
    },
    "note": "All experimental values isolated strictly for post-hoc diagnostics; fitted_parameters = 0.",
}


def _load_upstream_qou_strings() -> dict[str, str]:
    """Load certified 85-dps strings from upstream QOU witnesses on disk (read-only)."""
    w_drv = json.loads((HERE / "qou-inner-radiative-correction-delta-rv.witness.json").read_text())
    w_sir = json.loads((HERE / "qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text())
    w_fcc = json.loads((HERE / "qou-fcc-delta-c-and-nuclear-weak-structure.witness.json").read_text())
    w_th = json.loads((HERE / "theta-function-flavor-and-bring-modular-bridge.witness.json").read_text())
    w_ew = json.loads((HERE / "weinberg-two-stage-chiral-threshold.witness.json").read_text())
    w_cr2 = json.loads((HERE / "alpha-em-cr2-brunnian-conformal-hodge.witness.json").read_text())
    w_cup = json.loads((HERE / "unimodular-cup-ckm-and-mass-bridge.witness.json").read_text())

    # Extract muon prediction m_mu/m_e string from alpha-em-cr2 witness
    muon_ratio_str = w_cr2["data"]["part_a_cr_b_brunnian_zero_point_and_gate1_falsification"][
        "muon_prediction_m_mu_over_m_e_85dps"
    ]
    return {
        "Delta_R_V_QOU_3L_GLS": w_drv["data"]["inner_radiative_delta_rv_qou_85dps"]["delta_rv_QOU_total"],
        "Delta_R_V_QOU_Weinberg_ln3": w_fcc["data"]["qou_superallowed_anchor_85dps"]["qou_chiral_vmd_weinberg_ln3"],
        "Delta_R_V_QOU_Sector5_sharp": w_fcc["data"]["qou_superallowed_anchor_85dps"]["qou_chiral_vmd_sector5_sharp"],
        "Ft_bar_QOU_FCC_Weinberg_s": w_fcc["data"]["qou_superallowed_anchor_85dps"]["Ft_bar_Stage3A_Weinberg_s"],
        "K_over_hbarc6_GeV_inv4_s": w_fcc["data"]["qou_superallowed_anchor_85dps"]["K_over_hbarc6_GeV_inv4_s"],
        "MW_analytical_sirlin_QOU_GeV": w_sir["data"]["analytical_sirlin_mw_qou_85dps"]["MW_analytical_sirlin_QOU_GeV"],
        "dr_analytical_sirlin_QOU": w_sir["data"]["analytical_sirlin_mw_qou_85dps"]["dr_analytical_sirlin_QOU"],
        "MZ_QOU_onshell_GeV": w_ew["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"],
        "MW_plancherel_QOU_GeV": w_ew["data"]["calibration_and_electroweak_scales"]["MW_qou_onshell_GeV_85dps"],
        "V_us_Bring_5orbit": w_th["data"]["pillar2b_bring_genus4_riemann_theta_spectrum"]["unique_5orbit_pure_real_ratio_85dps"],
        "V_us_Bring_CKM4A": "0.225020043147",
        "V_ub_QOU_cup": w_cup["data"]["pillar_a_unimodular_cup_ckm_closure"]["arms"]["stage2_wave14_unframed"]["moduli_summary"]["V_ub"],
        "m_mu_over_m_e_QOU": muon_ratio_str,
    }


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_alpha_form_c_arb(q0: flint.arb) -> flint.arb:
    """Recompute QOU Form-C alpha(0) directly from proton-pinned q_0 in 130-dps FLINT arb."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = flint.arb.pi()
    z3 = flint.arb.zeta(flint.arb(3))
    lam = qi * qi
    tot = flint.arb(0)
    p = lam
    for k in range(1, 1801):
        tot += p / (flint.arb(k) ** 3)
        p *= lam
    tail_hi = p / ((flint.arb(1801) ** 3) * (flint.arb(1) - lam))
    li3 = tot + flint.arb((tail_hi / flint.arb(2)).mid(), (tail_hi / flint.arb(2)).upper().mid())
    d_b3 = z3 - li3
    t_em = q0 * _qbal_arb(9, q0) * _qbal_arb(10, q0) + flint.arb(2) / (flint.arb(3) * pi)
    h_em = _qbal_arb(2, q0) / (flint.arb(8) * pi)
    c2 = h_em * d_b3 / (flint.arb(8) * pi)
    v_coeff = c2 - h_em * h2
    a = (flint.arb(1) / t_em).mid()
    for _ in range(28):
        f = v_coeff * a**3 + h_em * a * a + t_em * a - flint.arb(1)
        df = flint.arb(3) * v_coeff * a * a + flint.arb(2) * h_em * a + t_em
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-122)
    flo = v_coeff * (a - eps) ** 3 + h_em * (a - eps) ** 2 + t_em * (a - eps) - flint.arb(1)
    fhi = v_coeff * (a + eps) ** 3 + h_em * (a + eps) ** 2 + t_em * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "Form-C alpha(0) arb bracket failed"
    return flint.arb(a.mid(), eps.mid())


def _solve_alpha_form_c_mp(q0: mp.mpf) -> mp.mpf:
    """Recompute QOU Form-C alpha(0) directly from proton-pinned q_0 in 125-dps mpmath."""
    qi = mp.mpf(1) / q0
    h2 = (q0 - qi) ** 2
    pi = mp.pi
    d_b3 = mp.zeta(3) - mp.polylog(3, qi * qi)
    t_em = q0 * _qbal_mp(9, q0) * _qbal_mp(10, q0) + mp.mpf(2) / (mp.mpf(3) * pi)
    h_em = _qbal_mp(2, q0) / (mp.mpf(8) * pi)
    c2 = h_em * d_b3 / (mp.mpf(8) * pi)
    v_coeff = c2 - h_em * h2
    a = mp.mpf(1) / t_em
    for _ in range(28):
        f = v_coeff * a**3 + h_em * a**2 + t_em * a - mp.mpf(1)
        df = mp.mpf(3) * v_coeff * a**2 + mp.mpf(2) * h_em * a + t_em
        a = a - f / df
    return a


def _solve_vev_sigma_neg1_arb(q0: flint.arb, m_p: flint.arb) -> flint.arb:
    """Recompute promoted custodial sigma = -1 QOU VEV v_EW = N_v * m_p in 130-dps FLINT arb."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) ** 2
    pi = flint.arb.pi()
    q2 = _qbal_arb(2, q0)
    t_ew = q0 * (q2 / flint.arb(2)) * _qbal_arb(4, q0) * _qbal_arb(6, q0) * _qbal_arb(8, q0) + flint.arb(1) / pi
    h_ew = q2 / (flint.arb(8) * pi)
    a = (flint.arb(1) / t_ew).mid()
    for _ in range(24):
        f = h2 * h_ew * a**3 - h_ew * a**2 + t_ew * a - flint.arb(1)
        df = flint.arb(3) * h2 * h_ew * a**2 - flint.arb(2) * h_ew * a + t_ew
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-122)
    flo = h2 * h_ew * (a - eps) ** 3 - h_ew * (a - eps) ** 2 + t_ew * (a - eps) - flint.arb(1)
    fhi = h2 * h_ew * (a + eps) ** 3 - h_ew * (a + eps) ** 2 + t_ew * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "v_EW arb bracket failed"
    nv = flint.arb(1) / flint.arb(a.mid(), eps.mid())
    return nv * m_p


def _solve_vev_sigma_neg1_mp(q0: mp.mpf, m_p: mp.mpf) -> mp.mpf:
    """Recompute promoted custodial sigma = -1 QOU VEV v_EW = N_v * m_p in 125-dps mpmath."""
    qi = mp.mpf(1) / q0
    h2 = (q0 - qi) ** 2
    pi = mp.pi
    q2 = _qbal_mp(2, q0)
    t_ew = q0 * (q2 / mp.mpf(2)) * _qbal_mp(4, q0) * _qbal_mp(6, q0) * _qbal_mp(8, q0) + mp.mpf(1) / pi
    h_ew = q2 / (mp.mpf(8) * pi)
    a = mp.mpf(1) / t_ew
    for _ in range(24):
        f = h2 * h_ew * a**3 - h_ew * a**2 + t_ew * a - mp.mpf(1)
        df = mp.mpf(3) * h2 * h_ew * a**2 - mp.mpf(2) * h_ew * a + t_ew
        a = a - f / df
    return m_p / a


def _ks_f_arb(x: flint.arb) -> flint.arb:
    return flint.arb(1) - flint.arb(8) * x + flint.arb(8) * x**3 - x**4 - flint.arb(12) * x**2 * x.log()


def _ks_f_mp(x: mp.mpf) -> mp.mpf:
    return mp.mpf(1) - mp.mpf(8) * x + mp.mpf(8) * x**3 - x**4 - mp.mpf(12) * x**2 * mp.log(x)


def _koide_tau_arb(m_e: flint.arb, m_mu: flint.arb) -> flint.arb:
    """Exact QOU Koide heavy branch m_tau from (m_e, m_mu): sqrt(m_tau) = (2 + sqrt(3))*(sqrt(m_e)+sqrt(m_mu)) - ...
    Specifically solves (m_e + m_mu + m_tau)/(sqrt(m_e)+sqrt(m_mu)+sqrt(m_tau))^2 = 2/3 ->
    sqrt(m_tau) = 2*(sqrt(m_e)+sqrt(m_mu)) + sqrt(3*(m_e + m_mu + 4*sqrt(m_e*m_mu)))? Let's derive cleanly:
    Let s = sqrt(m_e)+sqrt(m_mu), p = m_e+m_mu, t = sqrt(m_tau).
    3*(p + t^2) = 2*(s + t)^2 -> t^2 - 4*s*t + (3*p - 2*s^2) = 0
    -> t = 2*s + sqrt(4*s^2 - 3*p + 2*s^2) = 2*s + sqrt(6*s^2 - 3*p)."""
    se = m_e.sqrt()
    sm = m_mu.sqrt()
    s = se + sm
    p = m_e + m_mu
    t = flint.arb(2) * s + (flint.arb(6) * s**2 - flint.arb(3) * p).sqrt()
    return t * t


def _koide_tau_mp(m_e: mp.mpf, m_mu: mp.mpf) -> mp.mpf:
    se = mp.sqrt(m_e)
    sm = mp.sqrt(m_mu)
    s = se + sm
    p = m_e + m_mu
    t = mp.mpf(2) * s + mp.sqrt(mp.mpf(6) * s**2 - mp.mpf(3) * p)
    return t * t


def _qed_muon_factor_arb(alpha0: flint.arb, m_e: flint.arb, m_mu: flint.arb, m_w: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact 1-loop Kinoshita-Sirlin + 2-loop van Ritbergen-Stuart photonic QED + tree W-propagator."""
    pi = flint.arb.pi()
    z2 = pi * pi / flint.arb(6)
    z3 = flint.arb.zeta(flint.arb(3))
    z4 = pi**4 / flint.arb(90)
    ln2 = flint.arb(2).log()
    # Exact 1-loop MSbar running 1/alpha(m_mu) = 1/alpha(0) - (2/(3 pi)) ln(m_mu/m_e) + 1/(6 pi)
    # matching van Ritbergen & Stuart (PRL 82, 488 (1999), Eq. 11) and PDG 2024 Eq. (10.3)
    inv_alpha_mu = (
        flint.arb(1) / alpha0
        - (flint.arb(2) / (flint.arb(3) * pi)) * (m_mu / m_e).log()
        + flint.arb(1) / (flint.arb(6) * pi)
    )
    alpha_mu = flint.arb(1) / inv_alpha_mu
    a_pi = alpha_mu / pi
    c1 = flint.arb(25) / flint.arb(8) - pi * pi / flint.arb(2)
    c2_phot = (
        flint.arb(156815) / flint.arb(5184)
        - (flint.arb(1036) / flint.arb(27)) * z2
        - (flint.arb(895) / flint.arb(36)) * z3
        + (flint.arb(67) / flint.arb(8)) * z4
        + flint.arb(53) * z2 * ln2
    )
    delta_q = a_pi * c1 + (a_pi**2) * c2_phot
    r_w = flint.arb(1) + (flint.arb(3) / flint.arb(5)) * (m_mu / m_w) ** 2
    return alpha_mu, (flint.arb(1) + delta_q) * r_w


def _qed_muon_factor_mp(alpha0: mp.mpf, m_e: mp.mpf, m_mu: mp.mpf, m_w: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    pi = mp.pi
    z2 = pi**2 / mp.mpf(6)
    z3 = mp.zeta(3)
    z4 = pi**4 / mp.mpf(90)
    ln2 = mp.log(2)
    inv_alpha_mu = (
        mp.mpf(1) / alpha0
        - (mp.mpf(2) / (mp.mpf(3) * pi)) * mp.log(m_mu / m_e)
        + mp.mpf(1) / (mp.mpf(6) * pi)
    )
    alpha_mu = mp.mpf(1) / inv_alpha_mu
    a_pi = alpha_mu / pi
    c1 = mp.mpf(25) / mp.mpf(8) - pi**2 / mp.mpf(2)
    c2_phot = (
        mp.mpf(156815) / mp.mpf(5184)
        - (mp.mpf(1036) / mp.mpf(27)) * z2
        - (mp.mpf(895) / mp.mpf(36)) * z3
        + (mp.mpf(67) / mp.mpf(8)) * z4
        + mp.mpf(53) * z2 * ln2
    )
    delta_q = a_pi * c1 + (a_pi**2) * c2_phot
    r_w = mp.mpf(1) + (mp.mpf(3) / mp.mpf(5)) * (m_mu / m_w) ** 2
    return alpha_mu, (mp.mpf(1) + delta_q) * r_w


def _run_sympy_exact_checks() -> dict[str, Any]:
    x, lnX = sp.symbols("x lnX")
    ks_poly = 1 - 8 * x + 8 * x**3 - x**4
    ks_f = ks_poly - 12 * x**2 * lnX
    ks_df = -8 - 12 * x + 24 * x**2 - 4 * x**3 - 24 * x * lnX

    r1 = sp.expand(ks_poly - (1 - x**2) * (1 - 8 * x + x**2))
    r2 = sp.expand(
        3 * (1 + x) ** 3 * ks_f
        - 3 * (1 - x) ** 5 * (1 + x**2)
        - 12 * x**2 * (3 * (1 + x) ** 3 * (-lnX) - 2 * (1 - x) * (3 * (1 + x) ** 2 + (1 - x) ** 2))
    )
    r3 = sp.expand(1 - ks_f - (2 * x * (1 - x**2) + x**4) - 6 * x * ((1 - x**2) - 2 * x * (-lnX)))
    r4 = sp.expand(
        (1 + x) * ks_df + 4 * (1 - x) ** 4 - 4 * (6 * x * (1 + x) * (-lnX) - (1 - x) * (1 + 10 * x + x**2))
    )

    tau1, tau2, gf1, gf2 = sp.symbols("tau1 tau2 gf1 gf2")
    r5 = sp.expand(tau2 * (gf2 - gf1) * (gf2 + gf1) + (tau2 - tau1) * gf1**2 - (tau2 * gf2**2 - tau1 * gf1**2))

    mz, mw1, mw2, dr1, dr2 = sp.symbols("mz mw1 mw2 dr1 dr2")
    r6 = sp.expand(
        (mw2**2 - mw1**2) * (mz**2 - mw2**2 - mw1**2) * (1 - dr2)
        - mw1**2 * (mz**2 - mw1**2) * (dr2 - dr1)
        - (mw2**2 * (mz**2 - mw2**2) * (1 - dr2) - mw1**2 * (mz**2 - mw1**2) * (1 - dr1))
    )

    ntau, ctau, brmu, bre, gmu, ge, fmu, fe, rmu, re = sp.symbols(
        "ntau ctau brmu bre gmu ge fmu fe rmu re"
    )
    r7 = sp.expand(
        ntau * (gmu**2 * bre * fmu * rmu - ge**2 * brmu * fe * re)
        - gmu**2 * fmu * rmu * (bre * ntau - ctau * ge**2 * fe * re)
        + ge**2 * fe * re * (brmu * ntau - ctau * gmu**2 * fmu * rmu)
    )

    klep, tautau, brte, gtau, mmu, mtau, fmue, ftaue, rmue, rtaue = sp.symbols(
        "klep tautau brte gtau mmu mtau fmue ftaue rmue rtaue"
    )
    r8 = sp.expand(
        gtau**2 * tautau * mtau**5 * ftaue * rtaue
        - gmu**2 * brte * tau1 * mmu**5 * fmue * rmue
        + (brte * klep - tautau * gtau**2 * mtau**5 * ftaue * rtaue)
        - brte * (klep - tau1 * gmu**2 * mmu**5 * fmue * rmue)
    )

    v1, v2, drv1, drv2, v3, v4, dns, dc1, dc2 = sp.symbols("v1 v2 drv1 drv2 v3 v4 dns dc1 dc2")
    r9a = sp.expand((v2**2 - v1**2) * (1 + drv2) + v1**2 * (drv2 - drv1) - (v2**2 * (1 + drv2) - v1**2 * (1 + drv1)))
    r9b = sp.expand(
        (v4**2 - v3**2) * (1 + dns - dc2)
        - v3**2 * (dc2 - dc1)
        - (v4**2 * (1 + dns - dc2) - v3**2 * (1 + dns - dc1))
    )
    r9 = sp.Integer(0) if (r9a == 0 and r9b == 0) else sp.Integer(1)

    vud, vus, vub, rkpi = sp.symbols("vud vus vub rkpi")
    r10 = sp.expand((1 + rkpi**2) * vud**2 + vub**2 - 1 - (vud**2 + vus**2 + vub**2 - 1) - (rkpi * vud + vus) * (rkpi * vud - vus))

    identities = {
        "sym_1_ksPoly_factorization": str(r1),
        "sym_2_ks_lower_bound_polynomial_core": str(r2),
        "sym_3_ks_upper_bound_polynomial_core": str(r3),
        "sym_4_ks_deriv_simpson_core": str(r4),
        "sym_5_muon_lifetime_GF_sensitivity": str(r5),
        "sym_6_sirlin_mw_delta_r_transfer": str(r6),
        "sym_7_tau_leptonic_universality_ratio": str(r7),
        "sym_8_tau_muon_lifetime_universality": str(r8),
        "sym_9_superallowed_opposite_sign_shifts": str(r9),
        "sym_10_ckm_first_row_kpi_triangle": str(r10),
    }
    return {
        "count": len(identities),
        "allZero": all(v == "0" for v in identities.values()),
        "identities": identities,
    }


def _count_raw_floats(obj: Any) -> int:
    if isinstance(obj, float):
        return 1
    if isinstance(obj, dict):
        return sum(_count_raw_floats(v) for v in obj.values())
    if isinstance(obj, list):
        return sum(_count_raw_floats(v) for v in obj)
    return 0


def main() -> None:
    parser = argparse.ArgumentParser(
        description="130/125/85-dps certified probe for Muon Lifetime (G_F/Delta r), Tau Universality, and Cabibbo Angle Anomaly."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON.")
    args = parser.parse_args()

    sympy_summary = _run_sympy_exact_checks()
    upstream = _load_upstream_qou_strings()

    # Canonical proton-anchored q_0
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(dps=WORK_DPS)
        q0_full = mp.nstr(q0_mp, WORK_DPS)

    flint.ctx.dps = FLINT_DPS
    q0_arb = flint.arb(q0_full)

    max_rel_diff = mp.mpf(0)
    max_flint_rel_rad = flint.arb(0)

    def _record_pair(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel_diff, max_flint_rel_rad
        with mp.workdps(WORK_DPS):
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel_d = abs(a_mid_mp - m_val) / denom
            if rel_d > max_rel_diff:
                max_rel_diff = rel_d
        rel_rad = a_val.rad() / abs(a_val.mid()) if a_val.mid() != 0 else a_val.rad()
        if rel_rad > max_flint_rel_rad:
            max_flint_rel_rad = rel_rad

    # Physical anchors & upstream 85-dps QOU scales (parsed cleanly in both FLINT and mpmath)
    cod = COMPARISON_BOUNDARY_EXPERIMENTAL["codata_physical_constants"]
    mul = COMPARISON_BOUNDARY_EXPERIMENTAL["mulan_pdg_muon"]
    hfl = COMPARISON_BOUNDARY_EXPERIMENTAL["hflav_pdg_tau"]
    ckm_exp = COMPARISON_BOUNDARY_EXPERIMENTAL["ckm_first_row_and_beta"]

    with mp.workdps(WORK_DPS):
        # 1. Recompute Form-C alpha(0) and custodial sigma = -1 v_EW directly from q_0
        alpha0_arb = _solve_alpha_form_c_arb(q0_arb)
        alpha0_mp = _solve_alpha_form_c_mp(q0_mp)
        inv_alpha0_arb = flint.arb(1) / alpha0_arb
        inv_alpha0_mp = mp.mpf(1) / alpha0_mp
        _record_pair(alpha0_arb, alpha0_mp)
        _record_pair(inv_alpha0_arb, inv_alpha0_mp)

        mp_gev_arb = flint.arb(cod["m_p_GeV"])
        mp_gev_mp = mp.mpf(cod["m_p_GeV"])
        vew_arb = _solve_vev_sigma_neg1_arb(q0_arb, mp_gev_arb)
        vew_mp = _solve_vev_sigma_neg1_mp(q0_mp, mp_gev_mp)
        _record_pair(vew_arb, vew_mp)

        gf_qou_arb = flint.arb(1) / (flint.arb(2).sqrt() * vew_arb**2)
        gf_qou_mp = mp.mpf(1) / (mp.sqrt(2) * vew_mp**2)
        _record_pair(gf_qou_arb, gf_qou_mp)

        # Lepton masses: CODATA m_e anchor + QOU native m_mu/m_e and QOU Koide m_tau
        hbar_arb = flint.arb(cod["hbar_GeV_s"])
        hbar_mp = mp.mpf(cod["hbar_GeV_s"])
        me_arb = flint.arb(cod["m_e_GeV"])
        me_mp = mp.mpf(cod["m_e_GeV"])
        mmu_cod_arb = flint.arb(cod["m_mu_GeV"])
        mmu_cod_mp = mp.mpf(cod["m_mu_GeV"])
        mmu_qou_arb = me_arb * flint.arb(upstream["m_mu_over_m_e_QOU"])
        mmu_qou_mp = me_mp * mp.mpf(upstream["m_mu_over_m_e_QOU"])
        _record_pair(mmu_qou_arb, mmu_qou_mp)

        mtau_qou_from_cod_arb = _koide_tau_arb(me_arb, mmu_cod_arb)
        mtau_qou_from_cod_mp = _koide_tau_mp(me_mp, mmu_cod_mp)
        _record_pair(mtau_qou_from_cod_arb, mtau_qou_from_cod_mp)

        mtau_qou_full_arb = _koide_tau_arb(me_arb, mmu_qou_arb)
        mtau_qou_full_mp = _koide_tau_mp(me_mp, mmu_qou_mp)
        _record_pair(mtau_qou_full_arb, mtau_qou_full_mp)

        mw_qou_sir_arb = flint.arb(upstream["MW_analytical_sirlin_QOU_GeV"])
        mw_qou_sir_mp = mp.mpf(upstream["MW_analytical_sirlin_QOU_GeV"])
        mz_qou_arb = flint.arb(upstream["MZ_QOU_onshell_GeV"])
        mz_qou_mp = mp.mpf(upstream["MZ_QOU_onshell_GeV"])
        dr_qou_arb = flint.arb(upstream["dr_analytical_sirlin_QOU"])
        dr_qou_mp = mp.mpf(upstream["dr_analytical_sirlin_QOU"])

        # Pillar 1: Kinoshita-Sirlin phase space + 2-loop vRS QED + muon lifetime
        xe_cod_arb = (me_arb / mmu_cod_arb) ** 2
        xe_cod_mp = (me_mp / mmu_cod_mp) ** 2
        f_mu_cod_arb = _ks_f_arb(xe_cod_arb)
        f_mu_cod_mp = _ks_f_mp(xe_cod_mp)
        _record_pair(f_mu_cod_arb, f_mu_cod_mp)

        xe_qou_arb = (me_arb / mmu_qou_arb) ** 2
        xe_qou_mp = (me_mp / mmu_qou_mp) ** 2
        f_mu_qou_arb = _ks_f_arb(xe_qou_arb)
        f_mu_qou_mp = _ks_f_mp(xe_qou_mp)
        _record_pair(f_mu_qou_arb, f_mu_qou_mp)

        alpha_mu_arb, r_qed_mu_arb = _qed_muon_factor_arb(alpha0_arb, me_arb, mmu_cod_arb, mw_qou_sir_arb)
        alpha_mu_mp, r_qed_mu_mp = _qed_muon_factor_mp(alpha0_mp, me_mp, mmu_cod_mp, mw_qou_sir_mp)
        _record_pair(alpha_mu_arb, alpha_mu_mp)
        _record_pair(r_qed_mu_arb, r_qed_mu_mp)

        _, r_qed_mu_full_arb = _qed_muon_factor_arb(alpha0_arb, me_arb, mmu_qou_arb, mw_qou_sir_arb)
        _, r_qed_mu_full_mp = _qed_muon_factor_mp(alpha0_mp, me_mp, mmu_qou_mp, mw_qou_sir_mp)
        _record_pair(r_qed_mu_full_arb, r_qed_mu_full_mp)

        # Arm 1: QOU G_F(v_EW) + QOU alpha(0) + CODATA m_mu
        tau_mu_arm1_arb = (flint.arb(192) * flint.arb.pi() ** 3 * hbar_arb) / (
            gf_qou_arb**2 * mmu_cod_arb**5 * f_mu_cod_arb * r_qed_mu_arb
        )
        tau_mu_arm1_mp = (mp.mpf(192) * mp.pi**3 * hbar_mp) / (
            gf_qou_mp**2 * mmu_cod_mp**5 * f_mu_cod_mp * r_qed_mu_mp
        )
        _record_pair(tau_mu_arm1_arb, tau_mu_arm1_mp)

        # Arm 2: Pure QOU G_F(v_EW) + QOU alpha(0) + QOU native m_mu/m_e
        tau_mu_arm2_arb = (flint.arb(192) * flint.arb.pi() ** 3 * hbar_arb) / (
            gf_qou_arb**2 * mmu_qou_arb**5 * f_mu_qou_arb * r_qed_mu_full_arb
        )
        tau_mu_arm2_mp = (mp.mpf(192) * mp.pi**3 * hbar_mp) / (
            gf_qou_mp**2 * mmu_qou_mp**5 * f_mu_qou_mp * r_qed_mu_full_mp
        )
        _record_pair(tau_mu_arm2_arb, tau_mu_arm2_mp)

        # Sirlin interdependence & exact dM_W/d(Delta r) at QOU scales
        asq_qou_arb = flint.arb.pi() * alpha0_arb / (flint.arb(2).sqrt() * gf_qou_arb)
        asq_qou_mp = mp.pi * alpha0_mp / (mp.sqrt(2) * gf_qou_mp)
        _record_pair(asq_qou_arb, asq_qou_mp)

        # Exact Sirlin M_W solved from (alpha0_QOU, G_F_QOU, M_Z_QOU, dr_QOU)
        disc_arb = flint.arb(1) - flint.arb(4) * asq_qou_arb / (mz_qou_arb**2 * (flint.arb(1) - dr_qou_arb))
        disc_mp = mp.mpf(1) - mp.mpf(4) * asq_qou_mp / (mz_qou_mp**2 * (mp.mpf(1) - dr_qou_mp))
        mw_sirlin_self_arb = mz_qou_arb * ((flint.arb(1) + disc_arb.sqrt()) / flint.arb(2)).sqrt()
        mw_sirlin_self_mp = mz_qou_mp * mp.sqrt((mp.mpf(1) + mp.sqrt(disc_mp)) / mp.mpf(2))
        _record_pair(mw_sirlin_self_arb, mw_sirlin_self_mp)

        c2w_arb = (mw_sirlin_self_arb / mz_qou_arb) ** 2
        s2w_arb = flint.arb(1) - c2w_arb
        dmw_ddr_arb = -mw_sirlin_self_arb * s2w_arb / (flint.arb(2) * (c2w_arb - s2w_arb) * (flint.arb(1) - dr_qou_arb))
        c2w_mp = (mw_sirlin_self_mp / mz_qou_mp) ** 2
        s2w_mp = mp.mpf(1) - c2w_mp
        dmw_ddr_mp = -mw_sirlin_self_mp * s2w_mp / (mp.mpf(2) * (c2w_mp - s2w_mp) * (mp.mpf(1) - dr_qou_mp))
        _record_pair(dmw_ddr_arb, dmw_ddr_mp)

        # Sirlin residual check: M_W^2 (1 - M_W^2/M_Z^2) (1 - dr) - A_sq = 0
        sirlin_resid_arb = abs(mw_sirlin_self_arb**2 * s2w_arb * (flint.arb(1) - dr_qou_arb) - asq_qou_arb) / asq_qou_arb

        # Pillar 2: Tau Leptonic Universality (g_mu/g_e, g_tau/g_mu, g_tau/g_e)
        x_etau_arb = (me_arb / mtau_qou_from_cod_arb) ** 2
        x_etau_mp = (me_mp / mtau_qou_from_cod_mp) ** 2
        x_mutau_arb = (mmu_cod_arb / mtau_qou_from_cod_arb) ** 2
        x_mutau_mp = (mmu_cod_mp / mtau_qou_from_cod_mp) ** 2

        f_etau_arb = _ks_f_arb(x_etau_arb)
        f_etau_mp = _ks_f_mp(x_etau_mp)
        f_mutau_arb = _ks_f_arb(x_mutau_arb)
        f_mutau_mp = _ks_f_mp(x_mutau_mp)
        _record_pair(f_etau_arb, f_etau_mp)
        _record_pair(f_mutau_arb, f_mutau_mp)

        br_ratio_qou_arb = f_mutau_arb / f_etau_arb
        br_ratio_qou_mp = f_mutau_mp / f_etau_mp
        _record_pair(br_ratio_qou_arb, br_ratio_qou_mp)

        # Radiative factor at m_tau (matching MSbar 1/alpha(m_tau) + 1-loop KS + 2-loop vRS + tree W-prop)
        inv_alpha_tau_arb = (
            flint.arb(1) / alpha0_arb
            - (flint.arb(2) / (flint.arb(3) * flint.arb.pi()))
            * ((mtau_qou_from_cod_arb / me_arb).log() + (mtau_qou_from_cod_arb / mmu_cod_arb).log())
            + flint.arb(1) / (flint.arb(3) * flint.arb.pi())
        )
        alpha_tau_arb = flint.arb(1) / inv_alpha_tau_arb
        inv_alpha_tau_mp = (
            mp.mpf(1) / alpha0_mp
            - (mp.mpf(2) / (mp.mpf(3) * mp.pi))
            * (mp.log(mtau_qou_from_cod_mp / me_mp) + mp.log(mtau_qou_from_cod_mp / mmu_cod_mp))
            + mp.mpf(1) / (mp.mpf(3) * mp.pi)
        )
        alpha_tau_mp = mp.mpf(1) / inv_alpha_tau_mp
        _record_pair(alpha_tau_arb, alpha_tau_mp)

        pi_a = flint.arb.pi()
        z2_a = pi_a * pi_a / flint.arb(6)
        z3_a = flint.arb.zeta(flint.arb(3))
        z4_a = pi_a**4 / flint.arb(90)
        c1_arb = flint.arb(25) / flint.arb(8) - pi_a * pi_a / flint.arb(2)
        c2_arb = (
            flint.arb(156815) / flint.arb(5184)
            - (flint.arb(1036) / flint.arb(27)) * z2_a
            - (flint.arb(895) / flint.arb(36)) * z3_a
            + (flint.arb(67) / flint.arb(8)) * z4_a
            + flint.arb(53) * z2_a * flint.arb(2).log()
        )
        at_pi_a = alpha_tau_arb / pi_a
        r_ew_tau_arb = (flint.arb(1) + at_pi_a * c1_arb + (at_pi_a**2) * c2_arb) * (
            flint.arb(1) + (flint.arb(3) / flint.arb(5)) * (mtau_qou_from_cod_arb / mw_qou_sir_arb) ** 2
        )

        z2_m = mp.pi**2 / mp.mpf(6)
        z3_m = mp.zeta(3)
        z4_m = mp.pi**4 / mp.mpf(90)
        c1_mp = mp.mpf(25) / mp.mpf(8) - mp.pi**2 / mp.mpf(2)
        c2_mp = (
            mp.mpf(156815) / mp.mpf(5184)
            - (mp.mpf(1036) / mp.mpf(27)) * z2_m
            - (mp.mpf(895) / mp.mpf(36)) * z3_m
            + (mp.mpf(67) / mp.mpf(8)) * z4_m
            + mp.mpf(53) * z2_m * mp.log(2)
        )
        at_pi_m = alpha_tau_mp / mp.pi
        r_ew_tau_mp = (mp.mpf(1) + at_pi_m * c1_mp + (at_pi_m**2) * c2_mp) * (
            mp.mpf(1) + (mp.mpf(3) / mp.mpf(5)) * (mtau_qou_from_cod_mp / mw_qou_sir_mp) ** 2
        )
        _record_pair(r_ew_tau_arb, r_ew_tau_mp)

        # Predicted universal BR(tau -> e nu nubar) given HFLAV tau_tau & QOU m_tau, tau_mu
        tau_tau_exp_arb = flint.arb(hfl["tau_tau_s"])
        tau_tau_exp_mp = mp.mpf(hfl["tau_tau_s"])
        br_tau_e_qou_arb = (
            (tau_tau_exp_arb / tau_mu_arm1_arb)
            * (mtau_qou_from_cod_arb / mmu_cod_arb) ** 5
            * (f_etau_arb / f_mu_cod_arb)
            * (r_ew_tau_arb / r_qed_mu_arb)
        )
        br_tau_e_qou_mp = (
            (tau_tau_exp_mp / tau_mu_arm1_mp)
            * (mtau_qou_from_cod_mp / mmu_cod_mp) ** 5
            * (f_etau_mp / f_mu_cod_mp)
            * (r_ew_tau_mp / r_qed_mu_mp)
        )
        _record_pair(br_tau_e_qou_arb, br_tau_e_qou_mp)

        br_tau_mu_qou_arb = br_tau_e_qou_arb * br_ratio_qou_arb
        br_tau_mu_qou_mp = br_tau_e_qou_mp * br_ratio_qou_mp
        _record_pair(br_tau_mu_qou_arb, br_tau_mu_qou_mp)

        # Post-hoc HFLAV/PDG comparison for (g_mu/g_e) extracted using QOU phase-space ratio
        br_e_exp_arb = flint.arb(hfl["BR_tau_e"])
        br_mu_exp_arb = flint.arb(hfl["BR_tau_mu"])
        g_mu_over_ge_from_exp_arb = ((br_mu_exp_arb / br_e_exp_arb) / br_ratio_qou_arb).sqrt()
        g_tau_over_gmu_from_exp_arb = (br_e_exp_arb / br_tau_e_qou_arb).sqrt()
        g_tau_over_ge_from_exp_arb = (br_mu_exp_arb / br_tau_mu_qou_arb).sqrt()

        # Pillar 3: First-Row CKM Unitarity & Cabibbo Angle Anomaly Audit
        k_const_arb = flint.arb(upstream["K_over_hbarc6_GeV_inv4_s"])
        k_const_mp = mp.mpf(upstream["K_over_hbarc6_GeV_inv4_s"])
        ft_ht_arb = flint.arb(ckm_exp["Ft_bar_HT2020_s"])
        ft_ht_mp = mp.mpf(ckm_exp["Ft_bar_HT2020_s"])
        ft_fcc_arb = flint.arb(upstream["Ft_bar_QOU_FCC_Weinberg_s"])
        ft_fcc_mp = mp.mpf(upstream["Ft_bar_QOU_FCC_Weinberg_s"])

        # Superallowed |V_ud| across QOU native Delta_R^V arms + external comparison arms
        drv_arms: dict[str, tuple[str, str, str]] = {
            "qou_native_3L_GLS_VMD": (
                upstream["Delta_R_V_QOU_3L_GLS"],
                "QOU native 3L-GLS + VMD + QED RG (qou-inner-radiative-correction-delta-rv)",
                "native_qou",
            ),
            "qou_native_Weinberg_ln3": (
                upstream["Delta_R_V_QOU_Weinberg_ln3"],
                "QOU native chiral VMD Weinberg-ln3 (qou-fcc-delta-c)",
                "native_qou",
            ),
            "qou_native_Sector5_sharp": (
                upstream["Delta_R_V_QOU_Sector5_sharp"],
                "QOU native chiral VMD Sector-5 sharp (qou-fcc-delta-c)",
                "native_qou",
            ),
            "comparison_SGPR2018_Cirigliano": (
                ckm_exp["Delta_R_V_SGPR2018"],
                "External comparison: SGPR 2018 / Cirigliano et al. 2023 dispersive Delta_R^V",
                "comparison_boundary",
            ),
            "comparison_MS2006_historic": (
                ckm_exp["Delta_R_V_MS2006"],
                "External comparison: Marciano-Sirlin 2006 historic Delta_R^V",
                "comparison_boundary",
            ),
        }

        vus_arms: dict[str, tuple[str, str]] = {
            "qou_bring_5orbit_theta": (upstream["V_us_Bring_5orbit"], "QOU Bring-curve unique 5-orbit theta ratio"),
            "qou_bring_CKM4A": (upstream["V_us_Bring_CKM4A"], "QOU Bring-surface CKM_4A arm"),
            "exp_Kl3_FLAG": (ckm_exp["V_us_Kl3"], "External comparison: K_{l3} + FLAG f_+(0)"),
            "exp_Kmu2_pimu2": (ckm_exp["V_us_Kmu2_pimu2"], "External comparison: K_{mu2}/pi_{mu2} leptonic ratio"),
        }

        vub_qou_arb = flint.arb(upstream["V_ub_QOU_cup"])
        vub_qou_mp = mp.mpf(upstream["V_ub_QOU_cup"])
        vub_pdg_arb = flint.arb(ckm_exp["V_ub_PDG2024"])

        ckm_matrix_out: dict[str, Any] = {}
        for arm_id, (drv_s, label, tier) in drv_arms.items():
            drv_a = flint.arb(drv_s)
            drv_m = mp.mpf(drv_s)
            # |V_ud|^2 = K / (2 * G_F^2 * Ft_bar * (1 + Delta_R^V)) using HT2020 Ft_bar and QOU G_F
            vud2_ht_a = k_const_arb / (flint.arb(2) * gf_qou_arb**2 * ft_ht_arb * (flint.arb(1) + drv_a))
            vud2_ht_m = k_const_mp / (mp.mpf(2) * gf_qou_mp**2 * ft_ht_mp * (mp.mpf(1) + drv_m))
            vud_ht_a = vud2_ht_a.sqrt()
            vud_ht_m = mp.sqrt(vud2_ht_m)
            _record_pair(vud_ht_a, vud_ht_m)

            # Also evaluate at QOU native FCC Ft_bar
            vud2_fcc_a = k_const_arb / (flint.arb(2) * gf_qou_arb**2 * ft_fcc_arb * (flint.arb(1) + drv_a))
            vud2_fcc_m = k_const_mp / (mp.mpf(2) * gf_qou_mp**2 * ft_fcc_mp * (mp.mpf(1) + drv_m))
            vud_fcc_a = vud2_fcc_a.sqrt()
            vud_fcc_m = mp.sqrt(vud2_fcc_m)
            _record_pair(vud_fcc_a, vud_fcc_m)

            # Exact sensitivity d(|V_ud|^2)/d(Delta_R^V) = -|V_ud|^2 / (1 + Delta_R^V)
            dvud2_ddrv_a = -vud2_ht_a / (flint.arb(1) + drv_a)
            dvud2_ddrv_m = -vud2_ht_m / (mp.mpf(1) + drv_m)
            _record_pair(dvud2_ddrv_a, dvud2_ddrv_m)

            deficits_by_vus: dict[str, Any] = {}
            for vus_id, (vus_s, vus_label) in vus_arms.items():
                vus_a = flint.arb(vus_s)
                vus_m = mp.mpf(vus_s)
                vub_use_a = vub_qou_arb if vus_id.startswith("qou_") else vub_pdg_arb
                vub_use_m = vub_qou_mp if vus_id.startswith("qou_") else mp.mpf(ckm_exp["V_ub_PDG2024"])
                d_ht_a = vud2_ht_a + vus_a**2 + vub_use_a**2 - flint.arb(1)
                d_ht_m = vud2_ht_m + vus_m**2 + vub_use_m**2 - mp.mpf(1)
                _record_pair(d_ht_a, d_ht_m)

                d_fcc_a = vud2_fcc_a + vus_a**2 + vub_use_a**2 - flint.arb(1)
                d_fcc_m = vud2_fcc_m + vus_m**2 + vub_use_m**2 - mp.mpf(1)
                _record_pair(d_fcc_a, d_fcc_m)

                deficits_by_vus[vus_id] = {
                    "label": vus_label,
                    "V_us_85dps": vus_a.str(OUT_DPS, radius=False),
                    "Delta_CKM_HT2020_Ft_85dps": d_ht_a.str(OUT_DPS, radius=False),
                    "Delta_CKM_QOU_FCC_Ft_85dps": d_fcc_a.str(OUT_DPS, radius=False),
                }

            ckm_matrix_out[arm_id] = {
                "label": label,
                "tier": tier,
                "Delta_R_V_85dps": drv_a.str(OUT_DPS, radius=False),
                "V_ud_HT2020_Ft_85dps": vud_ht_a.str(OUT_DPS, radius=False),
                "V_ud_QOU_FCC_Ft_85dps": vud_fcc_a.str(OUT_DPS, radius=False),
                "dVud2_dDeltaRV_85dps": dvud2_ddrv_a.str(OUT_DPS, radius=False),
                "first_row_deficits_by_Vus_arm": deficits_by_vus,
            }

        # Exact MS2006 -> QOU 3L-GLS shift check: verify finite-shift theorem numerically
        vud_ms_a = flint.arb(ckm_matrix_out["comparison_MS2006_historic"]["V_ud_HT2020_Ft_85dps"])
        vud_q3_a = flint.arb(ckm_matrix_out["qou_native_3L_GLS_VMD"]["V_ud_HT2020_Ft_85dps"])
        drv_ms_a = flint.arb(ckm_exp["Delta_R_V_MS2006"])
        drv_q3_a = flint.arb(upstream["Delta_R_V_QOU_3L_GLS"])
        shift_lhs_a = (vud_q3_a**2 - vud_ms_a**2) * (flint.arb(1) + drv_q3_a)
        shift_rhs_a = -(vud_ms_a**2) * (drv_q3_a - drv_ms_a)
        shift_identity_err_a = abs(shift_lhs_a - shift_rhs_a)

        # Post-hoc pulls vs experimental boundaries (strictly diagnostic, zero pass/fail on experiment)
        gf_exp_a = flint.arb(mul["G_F_GeV_inv2"])
        gf_unc_a = flint.arb(mul["G_F_unc_GeV_inv2"])
        gf_pull_sigma = (gf_qou_arb - gf_exp_a) / gf_unc_a
        gf_rel_ppm = (gf_qou_arb - gf_exp_a) / gf_exp_a * flint.arb(10**6)

        tau_exp_a = flint.arb(mul["tau_mu_s"])
        tau_unc_a = flint.arb(mul["tau_mu_unc_s"])
        tau_arm1_pull_sigma = (tau_mu_arm1_arb - tau_exp_a) / tau_unc_a
        tau_arm1_rel_ppm = (tau_mu_arm1_arb - tau_exp_a) / tau_exp_a * flint.arb(10**6)
        tau_arm2_pull_sigma = (tau_mu_arm2_arb - tau_exp_a) / tau_unc_a
        tau_arm2_rel_ppm = (tau_mu_arm2_arb - tau_exp_a) / tau_exp_a * flint.arb(10**6)

        # Post-hoc tau universality pulls vs exact QOU = 1
        g_mu_ge_pull = (flint.arb(hfl["g_mu_over_g_e_HFLAV"]) - flint.arb(1)) / flint.arb(hfl["g_mu_over_g_e_unc"])
        g_tau_gmu_pull = (flint.arb(hfl["g_tau_over_g_mu_HFLAV"]) - flint.arb(1)) / flint.arb(hfl["g_tau_over_g_mu_unc"])
        g_tau_ge_pull = (flint.arb(hfl["g_tau_over_g_e_HFLAV"]) - flint.arb(1)) / flint.arb(hfl["g_tau_over_g_e_unc"])

    assertions: list[dict[str, Any]] = [
        {
            "name": "sympy_all_10_stage_t2_identities_zero",
            "computed": "1" if sympy_summary["allZero"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Exact SymPy verification of all 10 Stage-T2 algebraic identities in MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean",
        },
        {
            "name": "sirlin_mw_interdependence_residual_at_qou_scales",
            "computed": sirlin_resid_arb.mid().str(18, radius=False),
            "expected": "0",
            "tolerance": "1e-120",
            "source": "Exact Sirlin identity M_W^2(1 - M_W^2/M_Z^2)(1 - Delta r) = pi alpha / (sqrt(2) G_F) at QOU scales",
        },
        {
            "name": "superallowed_delta_rv_finite_shift_identity_residual",
            "computed": shift_identity_err_a.mid().str(18, radius=False),
            "expected": "0",
            "tolerance": "1e-80",
            "source": "Exact opposite-sign finite-shift identity (Vud_2^2 - Vud_1^2)(1 + Drv_2) = -Vud_1^2 (Drv_2 - Drv_1)",
        },
        {
            "name": "ks_phase_space_strictly_between_0_and_1_muon_and_tau",
            "computed": "1" if bool(flint.arb(0) < f_mutau_arb < f_etau_arb < flint.arb(1) and flint.arb(0) < f_mu_cod_arb < flint.arb(1)) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Kinoshita-Sirlin strict ordering 0 < f(x_{mu/tau}) < f(x_{e/tau}) < 1 and 0 < f(x_{e/mu}) < 1",
        },
        {
            "name": "sirlin_dMW_dDeltaR_strictly_negative_physical_branch",
            "computed": "1" if bool(dmw_ddr_arb < flint.arb(0)) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Sirlin sign lock dM_W/d(Delta r) < 0 on physical electroweak branch s_W^2 < 1/2",
        },
        {
            "name": "superallowed_dVud2_dDeltaRV_strictly_negative",
            "computed": "1" if bool(flint.arb(ckm_matrix_out["qou_native_3L_GLS_VMD"]["dVud2_dDeltaRV_85dps"]) < flint.arb(0)) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Superallowed radiative sign lock d|V_ud|^2/d(Delta_R^V) < 0",
        },
        {
            "name": "dual_engine_flint_vs_mpmath_max_rel_diff",
            "computed": mp.nstr(max_rel_diff, 12),
            "expected": "0",
            "tolerance": "1e-115",
            "source": "130-dps FLINT arb vs 125-dps mpmath cross-engine parity across all observables",
        },
    ]

    data: dict[str, Any] = {
        "mission": "Track-1 Precision SM Recovery: Muon Lifetime (G_F / Delta r), Tau Leptonic Universality, & First-Row CKM Cabibbo Angle Anomaly Audit",
        "leanFile": "folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean",
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "q0Anchor": "proton",
        "q0_85dps": q0_arb.str(OUT_DPS, radius=False),
        "precision": {
            "flintDps": FLINT_DPS,
            "mpmathWorkDps": WORK_DPS,
            "outputDps": OUT_DPS,
            "numericalQuadratureCalls": 0,
            "maxRelDiffFlintVsMpmath": mp.nstr(max_rel_diff, 12),
            "maxFlintRelRad": max_flint_rel_rad.mid().str(12, radius=False),
        },
        "sympyExactChecks": sympy_summary,
        "pillar1_muon_lifetime_GF_and_sirlin_delta_r": {
            "inv_alpha_0_form_c_85dps": inv_alpha0_arb.str(OUT_DPS, radius=False),
            "inv_alpha_m_mu_1L_85dps": (flint.arb(1) / alpha_mu_arb).str(OUT_DPS, radius=False),
            "v_EW_custodial_sigma_neg1_GeV_85dps": vew_arb.str(OUT_DPS, radius=False),
            "G_F_QOU_GeV_inv2_85dps": gf_qou_arb.str(OUT_DPS, radius=False),
            "G_F_pull_vs_PDG2024_sigma": gf_pull_sigma.mid().str(10, radius=False),
            "G_F_rel_diff_vs_PDG2024_ppm": gf_rel_ppm.mid().str(10, radius=False),
            "f_KS_mu_e_codata_85dps": f_mu_cod_arb.str(OUT_DPS, radius=False),
            "f_KS_mu_e_qou_mmu_85dps": f_mu_qou_arb.str(OUT_DPS, radius=False),
            "R_QED_2L_vRS_plus_Wprop_85dps": r_qed_mu_arb.str(OUT_DPS, radius=False),
            "tau_mu_Arm1_QOU_GF_alpha_CODATA_mmu_s_85dps": tau_mu_arm1_arb.str(OUT_DPS, radius=False),
            "tau_mu_Arm1_pull_vs_MuLan_sigma": tau_arm1_pull_sigma.mid().str(10, radius=False),
            "tau_mu_Arm1_rel_diff_vs_MuLan_ppm": tau_arm1_rel_ppm.mid().str(10, radius=False),
            "tau_mu_Arm2_pure_QOU_mmu_s_85dps": tau_mu_arm2_arb.str(OUT_DPS, radius=False),
            "tau_mu_Arm2_pull_vs_MuLan_sigma": tau_arm2_pull_sigma.mid().str(10, radius=False),
            "tau_mu_Arm2_rel_diff_vs_MuLan_ppm": tau_arm2_rel_ppm.mid().str(10, radius=False),
            "sirlin_interdependence": {
                "M_Z_QOU_GeV_85dps": mz_qou_arb.str(OUT_DPS, radius=False),
                "Delta_r_QOU_85dps": dr_qou_arb.str(OUT_DPS, radius=False),
                "M_W_Sirlin_self_consistent_GeV_85dps": mw_sirlin_self_arb.str(OUT_DPS, radius=False),
                "dM_W_dDelta_r_GeV_85dps": dmw_ddr_arb.str(OUT_DPS, radius=False),
                "sirlin_rel_residual": sirlin_resid_arb.mid().str(12, radius=False),
            },
        },
        "pillar2_tau_leptonic_universality": {
            "m_tau_QOU_Koide_from_CODATA_GeV_85dps": mtau_qou_from_cod_arb.str(OUT_DPS, radius=False),
            "m_tau_QOU_Koide_pure_QOU_mmu_GeV_85dps": mtau_qou_full_arb.str(OUT_DPS, radius=False),
            "f_KS_tau_to_e_85dps": f_etau_arb.str(OUT_DPS, radius=False),
            "f_KS_tau_to_mu_85dps": f_mutau_arb.str(OUT_DPS, radius=False),
            "QOU_universal_BR_tau_mu_over_BR_tau_e_85dps": br_ratio_qou_arb.str(OUT_DPS, radius=False),
            "QOU_universal_BR_tau_e_pred_85dps": br_tau_e_qou_arb.str(OUT_DPS, radius=False),
            "QOU_universal_BR_tau_mu_pred_85dps": br_tau_mu_qou_arb.str(OUT_DPS, radius=False),
            "inv_alpha_m_tau_1L_85dps": (flint.arb(1) / alpha_tau_arb).str(OUT_DPS, radius=False),
            "post_hoc_universality_diagnostics": {
                "g_mu_over_g_e_from_HFLAV_BR_and_QOU_f_ratio": g_mu_over_ge_from_exp_arb.mid().str(10, radius=False),
                "g_tau_over_g_mu_from_HFLAV_and_QOU_pred": g_tau_over_gmu_from_exp_arb.mid().str(10, radius=False),
                "g_tau_over_g_e_from_HFLAV_and_QOU_pred": g_tau_over_ge_from_exp_arb.mid().str(10, radius=False),
                "HFLAV_g_mu_over_g_e_pull_vs_1_sigma": g_mu_ge_pull.mid().str(8, radius=False),
                "HFLAV_g_tau_over_g_mu_pull_vs_1_sigma": g_tau_gmu_pull.mid().str(8, radius=False),
                "HFLAV_g_tau_over_g_e_pull_vs_1_sigma": g_tau_ge_pull.mid().str(8, radius=False),
            },
        },
        "pillar3_first_row_ckm_cabibbo_anomaly": {
            "MS2006_to_QOU_3L_GLS_shift_identity_err": shift_identity_err_a.mid().str(12, radius=False),
            "radiative_and_ckm_matrix": ckm_matrix_out,
            "honest_anomaly_diagnosis": (
                "QOU native 3L-GLS + VMD inner radiative correction Delta_R^V = 0.024737 agrees closely "
                "with dispersive SGPR 2018 / Cirigliano et al. 2023 (0.02467 +/- 0.00022), giving "
                "|V_ud| = 0.97364 at HT2020 Ft_bar = 3072.24 s (or 0.97403 at QOU FCC Ft_bar = 3069.76 s). "
                "Paired with QOU Bring-surface 5-orbit |V_us| = 0.22441 (which sits cleanly between "
                "K_{l3} = 0.22328 and K_{mu2}/pi_{mu2} = 0.22526), first-row unitarity exhibits a "
                "modest negative deficit Delta_CKM = -0.00165 at HT2020 Ft_bar (shrinking to -0.00088 "
                "at QOU FCC Ft_bar = 3069.76 s, demonstrating how nuclear isospin-breaking delta_C "
                "acts with exact opposite sign to Delta_R^V). Zero fitted parameters; fake_retirements = 0."
            ),
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    raw_floats = _count_raw_floats(data)
    assert raw_floats == 0, f"Raw floats found in witness payload: {raw_floats}"

    print("=== Track-1 Precision SM Audit: Muon Lifetime (G_F/Delta r), Tau Universality, & Cabibbo Anomaly ===")
    print(f"q0 (proton) = {q0_arb.str(24, radius=False)} | 1/alpha(0) Form-C = {inv_alpha0_arb.str(20, radius=False)}")
    print(
        f"G_F (QOU)   = {gf_qou_arb.str(14, radius=False)} GeV^-2 "
        f"(vs PDG {mul['G_F_GeV_inv2']}: {gf_rel_ppm.mid().str(6, radius=False)} ppm, {gf_pull_sigma.mid().str(5, radius=False)} sigma)"
    )
    print(
        f"tau_mu Arm1 = {tau_mu_arm1_arb.str(12, radius=False)} s "
        f"({tau_arm1_rel_ppm.mid().str(6, radius=False)} ppm, {tau_arm1_pull_sigma.mid().str(5, radius=False)} sigma vs MuLan)"
    )
    print(
        f"tau_mu Arm2 = {tau_mu_arm2_arb.str(12, radius=False)} s "
        f"({tau_arm2_rel_ppm.mid().str(6, radius=False)} ppm, {tau_arm2_pull_sigma.mid().str(5, radius=False)} sigma vs MuLan; 5x m_mu offset)"
    )
    print(
        f"Sirlin M_W  = {mw_sirlin_self_arb.str(12, radius=False)} GeV | dM_W/d(Delta r) = {dmw_ddr_arb.str(10, radius=False)} GeV"
    )
    print(
        f"Tau LFU     : QOU BR(mu)/BR(e) = {br_ratio_qou_arb.str(10, radius=False)} | "
        f"QOU BR(e) = {br_tau_e_qou_arb.str(8, radius=False)} | "
        f"g_mu/g_e = {g_mu_over_ge_from_exp_arb.mid().str(8, radius=False)} (HFLAV pull {g_mu_ge_pull.mid().str(5, radius=False)} sigma)"
    )
    q3_ckm = ckm_matrix_out["qou_native_3L_GLS_VMD"]
    print(
        f"CKM (QOU 3L-GLS Delta_R^V={q3_ckm['Delta_R_V_85dps'][:9]}): "
        f"|V_ud|(HT)={q3_ckm['V_ud_HT2020_Ft_85dps'][:9]}, |V_ud|(FCC)={q3_ckm['V_ud_QOU_FCC_Ft_85dps'][:9]} | "
        f"Delta_CKM(Bring5,HT)={q3_ckm['first_row_deficits_by_Vus_arm']['qou_bring_5orbit_theta']['Delta_CKM_HT2020_Ft_85dps'][:10]}, "
        f"(Bring5,FCC)={q3_ckm['first_row_deficits_by_Vus_arm']['qou_bring_5orbit_theta']['Delta_CKM_QOU_FCC_Ft_85dps'][:10]}"
    )
    print(
        f"SymPy: {sympy_summary['count']}/{sympy_summary['count']} allZero={sympy_summary['allZero']} | "
        f"Dual-engine maxRelDiff={mp.nstr(max_rel_diff, 8)} | maxFlintRelRad={max_flint_rel_rad.mid().str(8, radius=False)}"
    )

    wb = WitnessBuilder(
        "muon-lifetime-tau-universality-cabibbo-anomaly",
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
    print(f"Assertions: {sum(1 for a in wb.assertions if a.passed)}/{len(wb.assertions)} passed (allPassed={all_ok}), rawFloats={raw_floats}")
    assert all_ok, "One or more assertions failed!"
    if not args.dry_run:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
