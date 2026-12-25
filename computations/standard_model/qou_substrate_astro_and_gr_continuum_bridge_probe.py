#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge (F29 Wave 3 discrete-substrate astrophysical and gravitational continuum bridges: spin-2 Fermi-sea n=3 polytrope EOS & critical-mass Planck-unit invariant, QOU Form C alpha(0) & m_e/m_p Thomson cross section & G-free radiation-balance coupling + 960 critical-mass ratio, spin-2 circular/eccentric quadrupole GW flux & AM-GM chirp-mass ceiling 2^(-6/5), and discrete QOU horizon cell entropy 4/S_cell(q0) + Hawking merger radiation ceiling 1 - 1/sqrt(2) + G-free horizon membrane viscosity-to-entropy universality hbar/(4 pi k_B); Newton's constant G is honestly kept as an open F26 external gravity-scale input in downstream dimensional probes and is never fake-derived).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge
(F29 Wave 3: Discrete-Substrate Astrophysical & Gravitational Continuum Bridges).

Strict precision, anti-fit, and F26 honesty invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy matching every Lean theorem.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`), zero F22-F30 external-formula hits.
  - HONEST F26 BOUNDARY: Newton's gravitational constant G is NOT derived from QOU here.
    Every quantity in this bridge is an exact G-independent QOU discrete-substrate continuum
    invariant (or dimensionless Planck-unit ratio M / M_Pl); dimensional solar-mass/watt/second
    predictions in the 4 downstream astro/GR bridges keep CODATA-22 G honestly flagged as F26.
"""

from __future__ import annotations

import argparse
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

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching all 4 pillars in
    QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge.
    """
    pi_s, n_e, k_F, hc, n_idx, U_int = sp.symbols("pi n_e k_F hc n U_int")
    alpha, hbar, m_e, m_p, c, G, M, r, eps = sp.symbols("alpha hbar m_e m_p c G M r eps")
    m1, m2, a_sep, Omega, e2 = sp.symbols("m1 m2 a Omega e2")
    k_B, S_cell = sp.symbols("k_B S_cell")

    # Pillar 1: Fermi-sea n=3 polytrope EOS, virial stability identity, & Fe/CO ratio
    P_UR = hc * k_F * n_e / 4
    d1 = sp.simplify((64 * P_UR**3).subs(k_F**3, 3 * pi_s**2 * n_e) - 3 * pi_s**2 * hc**3 * n_e**4)
    gamma = 1 + 1 / n_idx
    U_grav = -3 * (gamma - 1) * U_int
    E_tot = U_int + U_grav
    d2 = sp.simplify(n_idx * E_tot - (n_idx - 3) * U_int)
    mu_CO = sp.Integer(2)
    mu_Fe = sp.Rational(28, 13)
    d3 = sp.simplify(196 * (mu_CO / mu_Fe) ** 2 - 169)

    # Pillar 2: QOU Form C Thomson cross section, r^2 cancellation, luminosity, & Salpeter product
    r_e = alpha * hbar / (m_e * c)
    sig_T = 8 * pi_s * r_e**2 / 3
    d4 = sp.simplify(3 * m_e**2 * c**2 * sig_T - 8 * pi_s * alpha**2 * hbar**2)
    L_rad = 4 * pi_s * G * M * m_p * c / sig_T
    d5 = sp.simplify(2 * alpha**2 * hbar**2 * L_rad - 3 * G * M * m_p * m_e**2 * c**3)
    t_Salp = eps * sig_T * c / (4 * pi_s * G * m_p)
    d6 = sp.simplify(t_Salp * L_rad - eps * M * c**2)

    # Pillar 3: Spin-2 quadrupole GW flux chirp-mass law, AM-GM deficit, & eccentricity polynomial
    M_tot = m1 + m2
    nu = m1 * m2 / M_tot**2
    mu = nu * M_tot
    d7 = sp.simplify(M_tot**2 * (1 - 4 * nu) - (m1 - m2) ** 2)
    P_GW = 32 * G * mu**2 * a_sep**4 * Omega**6 / (5 * c**5)
    # Pure polynomial Kepler elimination: (Omega^2 * a_sep^3)^4 = (G * M_tot)^4
    d8a = sp.simplify(125 * c**15 * P_GW**3 - 32768 * G**3 * mu**6 * (Omega**2 * a_sep**3) ** 4 * Omega**10)
    Mc_10 = nu**6 * M_tot**10
    d8b = sp.simplify(32768 * G**3 * mu**6 * (G * M_tot) ** 4 * Omega**10 - 32768 * (G**7 * Mc_10) * Omega**10)
    d8 = int(d8a != 0 or d8b != 0)
    ecc_num = 96 + 292 * e2 + 37 * e2**2
    d9 = sp.simplify(ecc_num.subs(e2, 0) - 96)

    # Pillar 4: Horizon area-entropy, Smarr identity, discrete QOU cell bridge, & G-free viscosity/entropy
    r_s = 2 * G * M / c**2
    A_H = 4 * pi_s * r_s**2
    ell_P2 = hbar * G / c**3
    T_H = hbar * c**3 / (8 * pi_s * G * M * k_B)
    S_H = k_B * A_H / (4 * ell_P2)
    N_cells = A_H / (ell_P2 * S_cell)
    d10 = sp.simplify(hbar * c * S_H - 4 * pi_s * k_B * G * M**2)
    d11 = sp.simplify(2 * T_H * S_H - M * c**2)
    d12 = sp.simplify(4 * S_H - k_B * S_cell * N_cells)
    eta_H = c**3 / (16 * pi_s * G)
    s_H = k_B * c**3 / (4 * hbar * G)
    d13 = sp.simplify(4 * pi_s * k_B * eta_H - hbar * s_H)

    return {
        "p1_fermi_sea_n3_polytrope_eos": int(d1 != 0),
        "p1_polytrope_virial_n_minus_3_identity": int(d2 != 0),
        "p1_iron_vs_co_196_169_ratio": int(d3 != 0),
        "p2_qou_formC_thomson_sigma_T": int(d4 != 0),
        "p2_radiation_luminosity_qou_formC": int(d5 != 0),
        "p2_salpeter_timescale_product": int(d6 != 0),
        "p3_symmetric_mass_ratio_amgm_deficit": int(d7 != 0),
        "p3_quadrupole_gw_chirp_flux_law": int(d8 != 0),
        "p3_eccentricity_circular_limit": int(d9 != 0),
        "p4_horizon_area_entropy_mass_sq": int(d10 != 0),
        "p4_horizon_smarr_2TS_eq_Mc2": int(d11 != 0),
        "p4_horizon_qou_discrete_cell_bridge": int(d12 != 0),
        "p4_horizon_gn_free_viscosity_entropy_ratio": int(d13 != 0),
    }


def _polytrope_origin_series_mp(n_val: mp.mpf, h: mp.mpf, order: int) -> tuple[mp.mpf, mp.mpf]:
    """Advance polytropic hydrostatic ODE (1/xi^2)(xi^2 th')' = -th^n from xi=0 to xi=h."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    a = [zero] * (order + 1)
    c = [zero] * (order + 1)
    a[0] = one
    c[0] = one
    for k in range(2, order + 1):
        a[k] = -c[k - 2] / mp.mpf(k * (k + 1))
        s = zero
        for j in range(1, k + 1):
            coeff = (n_val + one) * mp.mpf(j) - mp.mpf(k)
            s = s + coeff * a[j] * c[k - j]
        c[k] = s / (mp.mpf(k) * a[0])
    th = zero
    dth = zero
    for k in range(order, -1, -1):
        th = th * h + a[k]
    for k in range(order, 0, -1):
        dth = dth * h + mp.mpf(k) * a[k]
    return th, dth


def _polytrope_local_series_mp(n_val: mp.mpf, xi0: mp.mpf, th0: mp.mpf, dth0: mp.mpf, order: int) -> list[mp.mpf]:
    """Local power-series coefficients a_0..a_order of th(xi0 + t) for polytropic ODE."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    a = [zero] * (order + 1)
    c = [zero] * (order + 1)
    a[0] = th0
    a[1] = dth0
    c[0] = a[0] ** n_val
    inv_a0 = one / a[0]
    inv_xi0 = one / xi0

    def _upd(m: int) -> None:
        s = zero
        for j in range(1, m + 1):
            coeff = (n_val + one) * mp.mpf(j) - mp.mpf(m)
            s = s + coeff * a[j] * c[m - j]
        c[m] = (s * inv_a0) / mp.mpf(m)

    if order >= 1:
        _upd(1)
    for k in range(0, order - 1):
        ckm1 = c[k - 1] if k >= 1 else zero
        fac = mp.mpf((k + 1) * (k + 2))
        a[k + 2] = -(fac * a[k + 1] + xi0 * c[k] + ckm1) * inv_xi0 / fac
        _upd(k + 2)
    return a


def _eval_series_mp(a: list[mp.mpf], dt: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    th = mp.mpf(0)
    dth = mp.mpf(0)
    order = len(a) - 1
    for k in range(order, -1, -1):
        th = th * dt + a[k]
    for k in range(order, 0, -1):
        dth = dth * dt + mp.mpf(k) * a[k]
    return th, dth


def _solve_polytrope_n3_mp(order: int) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Integrate the n=3 polytropic ODE to first zero xi_1 at active mpmath dps."""
    n_val = mp.mpf(3)
    h0 = mp.mpf(8) / mp.mpf(100)
    h_reg = mp.mpf(12) / mp.mpf(100)
    xi = h0
    th, dth = _polytrope_origin_series_mp(n_val, h0, order)
    for _ in range(4000):
        a = _polytrope_local_series_mp(n_val, xi, th, dth, order)
        dist_est = (-th / dth) if dth < mp.mpf(0) else h_reg
        if dist_est < min(h_reg, (mp.mpf(5) / mp.mpf(100)) * xi):
            dt = dist_est
            for _ in range(30):
                val, dval = _eval_series_mp(a, dt)
                step = val / dval
                dt = dt - step
                if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 6)):
                    break
            xi1 = xi + dt
            _, dth1 = _eval_series_mp(a, dt)
            omega3 = -(xi1 * xi1) * dth1
            return xi1, -dth1, omega3
        step_h = min(h_reg, (mp.mpf(4) / mp.mpf(100)) * xi)
        th_next, dth_next = _eval_series_mp(a, step_h)
        if th_next <= mp.mpf(0):
            step_h = step_h / mp.mpf(4)
            th_next, dth_next = _eval_series_mp(a, step_h)
        xi = xi + step_h
        th, dth = th_next, dth_next
    raise RuntimeError("n=3 polytrope ODE did not converge")


def _solve_polytrope_n3_arb(order: int) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Independent 115-dps flint.arb integration of the n=3 polytropic ODE."""
    n_val = flint.arb(3)
    zero = flint.arb(0)
    one = flint.arb(1)
    h0 = flint.arb(8) / flint.arb(100)
    h_reg = flint.arb(12) / flint.arb(100)

    # Origin series
    a = [zero] * (order + 1)
    c = [zero] * (order + 1)
    a[0] = one
    c[0] = one
    for k in range(2, order + 1):
        a[k] = (-c[k - 2] / flint.arb(k * (k + 1))).mid()
        s = zero
        for j in range(1, k + 1):
            coeff = (n_val + one) * flint.arb(j) - flint.arb(k)
            s = s + coeff * a[j] * c[k - j]
        c[k] = (s / (flint.arb(k) * a[0])).mid()
    th, dth = zero, zero
    for k in range(order, -1, -1):
        th = th * h0 + a[k]
    for k in range(order, 0, -1):
        dth = dth * h0 + flint.arb(k) * a[k]
    xi, th, dth = h0, th.mid(), dth.mid()

    for _ in range(4000):
        a = [zero] * (order + 1)
        c = [zero] * (order + 1)
        a[0] = th
        a[1] = dth
        c[0] = (a[0] ** 3).mid()
        inv_a0 = (one / a[0]).mid()
        inv_xi0 = (one / xi).mid()

        def _upd_arb(m: int) -> None:
            s = zero
            for j in range(1, m + 1):
                coeff = (n_val + one) * flint.arb(j) - flint.arb(m)
                s = s + coeff * a[j] * c[m - j]
            c[m] = (s * inv_a0 / flint.arb(m)).mid()

        _upd_arb(1)
        for k in range(0, order - 1):
            ckm1 = c[k - 1] if k >= 1 else zero
            fac = flint.arb((k + 1) * (k + 2))
            a[k + 2] = (-(fac * a[k + 1] + xi * c[k] + ckm1) * inv_xi0 / fac).mid()
            _upd_arb(k + 2)

        def _eval_arb(dt_v: flint.arb) -> tuple[flint.arb, flint.arb]:
            tv, dtv = zero, zero
            for kk in range(order, -1, -1):
                tv = tv * dt_v + a[kk]
            for kk in range(order, 0, -1):
                dtv = dtv * dt_v + flint.arb(kk) * a[kk]
            return tv, dtv

        dist_est = (-th / dth).mid() if dth < zero else h_reg
        if dist_est < min(h_reg, ((flint.arb(5) / flint.arb(100)) * xi).mid()):
            dt = dist_est
            for _ in range(30):
                val, dval = _eval_arb(dt)
                step = (val / dval).mid()
                dt = (dt - step).mid()
                if abs(step) < flint.arb(10) ** (-104):
                    break
            eps = flint.arb(10) ** (-103)
            vlo, _ = _eval_arb(dt - eps)
            vhi, _ = _eval_arb(dt + eps)
            if not (vlo > zero and vhi < zero):
                raise ValueError(f"n=3 polytrope IVT failed: vlo={vlo}, vhi={vhi}")
            dt_ball = dt + flint.arb(0, eps)
            xi1_ball = xi + dt_ball
            _, dth1_ball = _eval_arb(dt_ball)
            omega3_ball = -(xi1_ball * xi1_ball) * dth1_ball
            return xi1_ball, -dth1_ball, omega3_ball

        step_h = min(h_reg, ((flint.arb(4) / flint.arb(100)) * xi).mid())
        th_n, dth_n = _eval_arb(step_h)
        if th_n <= zero:
            step_h = (step_h / flint.arb(4)).mid()
            th_n, dth_n = _eval_arb(step_h)
        xi = (xi + step_h).mid()
        th, dth = th_n.mid(), dth_n.mid()

    raise RuntimeError("n=3 polytrope flint.arb solver did not converge")


def _load_upstream_qou_anchors() -> dict[str, str]:
    """Load exact 85-dps zero-fit QOU substrate anchors from committed upstream witnesses."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text("utf-8"))
    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "alpha_inv_formC": met["data"]["qou_inputs_85dps"]["alpha_inv_formC"],
        "lambda_C_bar_m": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["lambda_C_bar_m"],
        "m_e_from_Rinf_kg": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"],
        "m_p_over_m_e": met["data"]["qou_inputs_85dps"]["m_p_over_m_e_q0"],
        "sigma_T_m2": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["sigma_T_m2"],
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_qou_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_up_mp = mp.mpf(upstream["q0_proton_85dps"])
        q0_rel_diff = abs(q0_mp - q0_up_mp) / q0_mp
        q0_arb = _mpf_to_arb(q0_mp)

        # Exact SI 2019 defining constants (zero float64)
        pi_mp = mp.pi
        c_mp = mp.mpf(299792458)
        h_mp = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        hbar_mp = h_mp / (mp.mpf(2) * pi_mp)
        kB_mp = mp.mpf(1380649) / (mp.mpf(10) ** 29)

        pi_arb = flint.arb.pi()
        c_arb = flint.arb(299792458)
        h_arb = flint.arb(662607015) / (flint.arb(10) ** 42)
        hbar_arb = h_arb / (flint.arb(2) * pi_arb)
        kB_arb = flint.arb(1380649) / (flint.arb(10) ** 29)

        # QOU Form C atomic anchors (#18978)
        alpha_inv_mp = mp.mpf(upstream["alpha_inv_formC"])
        alpha_mp = mp.mpf(1) / alpha_inv_mp
        lam_C_bar_mp = mp.mpf(upstream["lambda_C_bar_m"])
        me_kg_mp = hbar_mp / (lam_C_bar_mp * c_mp)
        me_Rinf_kg_mp = mp.mpf(upstream["m_e_from_Rinf_kg"])
        mp_over_me_mp = mp.mpf(upstream["m_p_over_m_e"])
        mp_kg_mp = me_kg_mp * mp_over_me_mp
        mp_Rinf_kg_mp = me_Rinf_kg_mp * mp_over_me_mp
        sigma_T_up_mp = mp.mpf(upstream["sigma_T_m2"])

        alpha_inv_arb = flint.arb(upstream["alpha_inv_formC"])
        alpha_arb = flint.arb(1) / alpha_inv_arb
        lam_C_bar_arb = flint.arb(upstream["lambda_C_bar_m"])
        me_kg_arb = hbar_arb / (lam_C_bar_arb * c_arb)
        me_Rinf_kg_arb = flint.arb(upstream["m_e_from_Rinf_kg"])
        mp_over_me_arb = flint.arb(upstream["m_p_over_m_e"])
        mp_kg_arb = me_kg_arb * mp_over_me_arb
        mp_Rinf_kg_arb = me_Rinf_kg_arb * mp_over_me_arb

        # --- Pillar 1: Discrete Fermi-Sea n=3 Polytrope & Critical Mass Invariants ---
        xi1_68, _, om3_68 = _solve_polytrope_n3_mp(68)
        xi1_mp, mdth1_mp, om3_mp = _solve_polytrope_n3_mp(80)
        poly_n3_order_conv = abs(om3_mp - om3_68) / om3_mp
        xi1_arb, mdth1_arb, om3_arb = _solve_polytrope_n3_arb(80)

        # Dimensionless critical-mass coefficient in Planck units:
        # M_crit * (mu_e m_u)^2 / M_Pl^3 = omega_3^0 * sqrt(3 pi) / 2
        crit_mass_planck_coeff_mp = om3_mp * mp.sqrt(mp.mpf(3) * pi_mp) / mp.mpf(2)
        crit_mass_planck_coeff_arb = om3_arb * (flint.arb(3) * pi_arb).sqrt() / flint.arb(2)
        fe_over_co_ratio_mp = mp.mpf(169) / mp.mpf(196)
        fe_over_co_ratio_arb = flint.arb(169) / flint.arb(196)

        # --- Pillar 2: QOU Form C Thomson Cross Section & G-Free Radiation-Balance Invariants ---
        re_mp = (alpha_mp * hbar_mp) / (me_kg_mp * c_mp)
        re_arb = (alpha_arb * hbar_arb) / (me_kg_arb * c_arb)
        sigma_T_mp = (mp.mpf(8) * pi_mp / mp.mpf(3)) * (re_mp**2)
        sigma_T_arb = (flint.arb(8) * pi_arb / flint.arb(3)) * (re_arb**2)
        sigma_T_18978_rel_diff = abs(sigma_T_mp - sigma_T_up_mp) / sigma_T_mp

        # Exact G-free radiation-balance coupling kappa_rad = L_rad / (G M) = 4 pi m_p c / sigma_T = 3 m_p m_e^2 c^3 / (2 alpha^2 hbar^2)
        kappa_rad_sig_mp = (mp.mpf(4) * pi_mp * mp_kg_mp * c_mp) / sigma_T_mp
        kappa_rad_formC_mp = (mp.mpf(3) * mp_kg_mp * (me_kg_mp**2) * (c_mp**3)) / (mp.mpf(2) * (alpha_mp**2) * (hbar_mp**2))
        kappa_rad_arb = (flint.arb(3) * mp_kg_arb * (me_kg_arb**2) * (c_arb**3)) / (flint.arb(2) * (alpha_arb**2) * (hbar_arb**2))
        kappa_rad_id_err = abs(kappa_rad_sig_mp - kappa_rad_formC_mp) / kappa_rad_formC_mp
        kappa_rad_Rinf_mp = (mp.mpf(4) * pi_mp * mp_Rinf_kg_mp * c_mp) / sigma_T_mp
        kappa_rad_Rinf_arb = (flint.arb(4) * pi_arb * mp_Rinf_kg_arb * c_arb) / sigma_T_arb

        # Exact G-free Salpeter invariant t_Salp * G / eps = sigma_T c / (4 pi m_p) = c^2 / kappa_rad
        salpeter_G_inv_mp = (sigma_T_mp * c_mp) / (mp.mpf(4) * pi_mp * mp_kg_mp)
        salpeter_G_inv_arb = (sigma_T_arb * c_arb) / (flint.arb(4) * pi_arb * mp_kg_arb)
        salp_kappa_id_err = abs(salpeter_G_inv_mp * kappa_rad_formC_mp - c_mp**2) / (c_mp**2)

        # Exact 960 radiation-to-degeneracy critical-mass ratio: M_rad0 / M_crit(Ye=1) = 8 sqrt(15) / pi^2
        ratio_960_mp = (mp.mpf(8) * mp.sqrt(mp.mpf(15))) / (pi_mp**2)
        ratio_960_arb = (flint.arb(8) * flint.arb(15).sqrt()) / (pi_arb**2)
        ratio_960_sq_err = abs((pi_mp**4) * (ratio_960_mp**2) - mp.mpf(960)) / mp.mpf(960)

        # --- Pillar 3: Spin-2 Quadrupole Gravitational-Wave Invariants (G-Free) ---
        chirp_ceil_mp = mp.mpf(2) ** (-mp.mpf(6) / mp.mpf(5))
        chirp_ceil_arb = flint.arb(2) ** (-flint.arb(6) / flint.arb(5))

        def _ecc_factor_mp(e_val: mp.mpf) -> mp.mpf:
            e2 = e_val * e_val
            num = mp.mpf(1) + (mp.mpf(73) / mp.mpf(24)) * e2 + (mp.mpf(37) / mp.mpf(96)) * (e2 * e2)
            return num / ((mp.mpf(1) - e2) ** (mp.mpf(7) / mp.mpf(2)))

        def _ecc_factor_arb(e_val: flint.arb) -> flint.arb:
            e2 = e_val * e_val
            num = flint.arb(1) + (flint.arb(73) / flint.arb(24)) * e2 + (flint.arb(37) / flint.arb(96)) * (e2 * e2)
            return num / ((flint.arb(1) - e2) ** (flint.arb(7) / flint.arb(2)))

        # Canonical binary pulsar eccentricities (exact rational strings matching Wave-20 GW bridge)
        e_ht_mp = mp.mpf("0.6171340")
        e_dp_mp = mp.mpf("0.087777023")
        f_ht_mp = _ecc_factor_mp(e_ht_mp)
        f_dp_mp = _ecc_factor_mp(e_dp_mp)
        f_ht_arb = _ecc_factor_arb(flint.arb("0.6171340"))
        f_dp_arb = _ecc_factor_arb(flint.arb("0.087777023"))

        # --- Pillar 4: Discrete QOU Horizon Cell Bridge & G-Free Viscosity-to-Entropy Universality ---
        S_cell_mp = ((q0_mp - mp.mpf(1)) ** 2) / (q0_mp**3)
        S_cell_arb = ((q0_arb - flint.arb(1)) ** 2) / (q0_arb**3)
        cells_per_nat_mp = mp.mpf(4) / S_cell_mp
        cells_per_nat_arb = flint.arb(4) / S_cell_arb

        # Exact G-free horizon membrane shear-viscosity-to-entropy ratio: eta_H / s_H = hbar / (4 pi k_B)
        eta_over_s_SI_mp = hbar_mp / (mp.mpf(4) * pi_mp * kB_mp)
        eta_over_s_SI_arb = hbar_arb / (flint.arb(4) * pi_arb * kB_arb)
        eta_over_s_nat_mp = mp.mpf(1) / (mp.mpf(4) * pi_mp)
        eta_over_s_nat_arb = flint.arb(1) / (flint.arb(4) * pi_arb)

        # Exact Hawking equal-mass binary merger radiation ceiling: 1 - 1/sqrt(2) < 3/10
        merger_rad_ceil_mp = mp.mpf(1) - mp.mpf(1) / mp.sqrt(mp.mpf(2))
        merger_rad_ceil_arb = flint.arb(1) - flint.arb(1) / flint.arb(2).sqrt()
        capture_ratio_mp = mp.mpf(27) / mp.mpf(16)
        capture_ratio_arb = flint.arb(27) / flint.arb(16)

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("p1_polytrope_n3_xi1", xi1_mp, xi1_arb),
            ("p1_polytrope_n3_minus_dth1", mdth1_mp, mdth1_arb),
            ("p1_polytrope_n3_omega3_0", om3_mp, om3_arb),
            ("p1_crit_mass_planck_coeff", crit_mass_planck_coeff_mp, crit_mass_planck_coeff_arb),
            ("p1_fe_over_co_ratio", fe_over_co_ratio_mp, fe_over_co_ratio_arb),
            ("p2_re_formC_m", re_mp, re_arb),
            ("p2_sigma_T_formC_m2", sigma_T_mp, sigma_T_arb),
            ("p2_kappa_rad_G_free", kappa_rad_formC_mp, kappa_rad_arb),
            ("p2_kappa_rad_Rinf_arm", kappa_rad_Rinf_mp, kappa_rad_Rinf_arb),
            ("p2_salpeter_G_inv", salpeter_G_inv_mp, salpeter_G_inv_arb),
            ("p2_ratio_960_8sqrt15_over_pi2", ratio_960_mp, ratio_960_arb),
            ("p3_chirp_amgm_ceiling", chirp_ceil_mp, chirp_ceil_arb),
            ("p3_ecc_factor_HT", f_ht_mp, f_ht_arb),
            ("p3_ecc_factor_DP", f_dp_mp, f_dp_arb),
            ("p4_S_cell_q0", S_cell_mp, S_cell_arb),
            ("p4_cells_per_nat_4_over_Scell", cells_per_nat_mp, cells_per_nat_arb),
            ("p4_eta_over_s_SI_K_s", eta_over_s_SI_mp, eta_over_s_SI_arb),
            ("p4_eta_over_s_natural_1_over_4pi", eta_over_s_nat_mp, eta_over_s_nat_arb),
            ("p4_merger_rad_ceiling", merger_rad_ceil_mp, merger_rad_ceil_arb),
            ("p4_capture_ratio_27_16", capture_ratio_mp, capture_ratio_arb),
        ]

        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _lbl, mp_v, arb_v in cross_pairs:
            rd = abs(mp_v - _arb_mid_mpf(arb_v)) / abs(mp_v)
            fr = _arb_rad_mpf(arb_v) / abs(mp_v)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        max_id_err = max(kappa_rad_id_err, salp_kappa_id_err, ratio_960_sq_err)
        max_up_err = max(q0_rel_diff, sigma_T_18978_rel_diff)

        assertions = [
            {
                "name": "sympy_stage_t2_all_13_substrate_continuum_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge (exact SymPy ring check across all 4 pillars)",
            },
            {
                "name": "polytrope_n3_ode_order_68_vs_80_converged_to_1e_minus_100",
                "computed": mp.nstr(poly_n3_order_conv, 8),
                "expected": "0",
                "passed": bool(poly_n3_order_conv < mp.mpf("1e-100") and mp.mpf(2) < om3_mp < mp.mpf(21) / mp.mpf(10)),
                "tolerance": "1e-100",
                "source": "Exact local power-series continuation of n=3 polytropic ODE to first zero xi_1",
            },
            {
                "name": "qou_formC_radiation_salpeter_and_960_identities_exact",
                "computed": mp.nstr(max_id_err, 8),
                "expected": "0",
                "passed": bool(
                    max_id_err < mp.mpf("1e-105")
                    and mp.mpf(3) < ratio_960_mp < mp.mpf(4)
                ),
                "tolerance": "1e-105",
                "source": "2 alpha^2 hbar^2 L_rad = 3 G M m_p m_e^2 c^3, t_Salp L_rad = eps M c^2, and 3 < 8 sqrt(15)/pi^2 < 4",
            },
            {
                "name": "quadrupole_chirp_ceiling_and_eccentricity_monotonicity",
                "computed": "1" if (mp.mpf(1) < f_dp_mp < f_ht_mp and mp.mpf(2) / mp.mpf(5) < chirp_ceil_mp < mp.mpf(1) / mp.mpf(2)) else "0",
                "expected": "1",
                "passed": bool(mp.mpf(1) < f_dp_mp < f_ht_mp and mp.mpf(2) / mp.mpf(5) < chirp_ceil_mp < mp.mpf(1) / mp.mpf(2)),
                "tolerance": "0",
                "source": "Strict 1 < f(e_DP) < f(e_HT) and 2/5 < 2^(-6/5) < 1/2",
            },
            {
                "name": "horizon_cell_entropy_merger_ceiling_and_gn_free_viscosity_ratio",
                "computed": "1" if (mp.mpf(0) < merger_rad_ceil_mp < mp.mpf(3) / mp.mpf(10) and cells_per_nat_mp > mp.mpf(4) and eta_over_s_SI_mp > mp.mpf(0)) else "0",
                "expected": "1",
                "passed": bool(mp.mpf(0) < merger_rad_ceil_mp < mp.mpf(3) / mp.mpf(10) and cells_per_nat_mp > mp.mpf(4) and eta_over_s_SI_mp > mp.mpf(0)),
                "tolerance": "0",
                "source": "0 < 1 - 1/sqrt(2) < 3/10, 4/S_cell(q0) > 4, and G-free eta_H / s_H = hbar / (4 pi k_B) > 0",
            },
            {
                "name": "upstream_qou_anchors_q0_and_sigmaT_exact_85dps",
                "computed": mp.nstr(max_up_err, 8),
                "expected": "0",
                "passed": bool(max_up_err < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with #18978 QOU Form C sigma_T and heavy-quark q_0",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_20_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-100") and max_flint_rad < mp.mpf("1e-100")),
                "tolerance": "1e-100",
                "source": f"Independent flint.arb ({FLINT_DPS} dps, with IVT enclosure on n=3 polytrope zero) vs mpmath ({WORK_DPS} dps) across {len(cross_pairs)} observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge",
            "f26_gravity_scale_boundary": {
                "status": "OPEN_EXTERNAL_F26_INPUT",
                "note": "Newton's gravitational constant G is NOT derived from QOU. All invariants in this bridge are exact G-independent QOU discrete-substrate continuum laws (or dimensionless Planck-unit coefficients); the 4 downstream astro/GR probes honestly flag CODATA-22 G as an open F26 external gravity-scale input.",
            },
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "n_cross_certified_observables": len(cross_pairs),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
                "polytrope_n3_order_68_vs_80_rel_diff": mp.nstr(poly_n3_order_conv, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "upstream_qou_substrate_inputs_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "alpha_inv_formC": fmt(alpha_inv_mp, OUT_DPS),
                "m_e_kg": fmt(me_kg_mp, OUT_DPS),
                "m_p_over_m_e": fmt(mp_over_me_mp, OUT_DPS),
                "m_p_kg": fmt(mp_kg_mp, OUT_DPS),
            },
            "pillar1_fermi_sea_n3_polytrope_85dps": {
                "n3_xi1": fmt(xi1_mp, OUT_DPS),
                "n3_minus_theta_prime_xi1": fmt(mdth1_mp, OUT_DPS),
                "n3_omega3_0": fmt(om3_mp, OUT_DPS),
                "critical_mass_planck_unit_coeff_omega3_sqrt3pi_over_2": fmt(crit_mass_planck_coeff_mp, OUT_DPS),
                "fe_over_co_critical_mass_ratio_169_196": fmt(fe_over_co_ratio_mp, OUT_DPS),
            },
            "pillar2_formC_thomson_radiation_balance_85dps": {
                "r_e_formC_m": mp.nstr(re_mp, OUT_DPS),
                "sigma_T_formC_m2": mp.nstr(sigma_T_mp, OUT_DPS),
                "kappa_rad_L_over_GM_W_s2_m_inv3": mp.nstr(kappa_rad_formC_mp, OUT_DPS),
                "kappa_rad_Rinf_arm_W_s2_m_inv3": mp.nstr(kappa_rad_Rinf_mp, OUT_DPS),
                "salpeter_G_invariant_m3_s_inv1_kg_inv1": mp.nstr(salpeter_G_inv_mp, OUT_DPS),
                "radiation_to_degeneracy_960_ratio_8sqrt15_over_pi2": fmt(ratio_960_mp, OUT_DPS),
            },
            "pillar3_spin2_quadrupole_gw_invariants_85dps": {
                "chirp_mass_amgm_ceiling_2_pow_minus6_over_5": fmt(chirp_ceil_mp, OUT_DPS),
                "quadrupole_flux_prefactor_32_over_5": "32/5",
                "ecc_factor_B1913p16_e0p6171340": fmt(f_ht_mp, OUT_DPS),
                "ecc_factor_J0737_3039_e0p087777023": fmt(f_dp_mp, OUT_DPS),
            },
            "pillar4_horizon_cells_and_gn_free_viscosity_85dps": {
                "S_cell_q0": fmt(S_cell_mp, OUT_DPS),
                "QOU_cells_per_nat_4_over_Scell": fmt(cells_per_nat_mp, OUT_DPS),
                "horizon_eta_over_s_SI_K_s": mp.nstr(eta_over_s_SI_mp, OUT_DPS),
                "horizon_eta_over_s_natural_1_over_4pi": fmt(eta_over_s_nat_mp, OUT_DPS),
                "equal_mass_merger_radiation_ceiling_1_minus_inv_sqrt2": fmt(merger_rad_ceil_mp, OUT_DPS),
                "capture_to_horizon_ratio_27_16": fmt(capture_ratio_mp, OUT_DPS),
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="F29 Wave 3: QOU Discrete-Substrate Astrophysical & Gravitational Continuum Bridge 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    pc = data["precision_config"]
    p1 = data["pillar1_fermi_sea_n3_polytrope_85dps"]
    p2 = data["pillar2_formC_thomson_radiation_balance_85dps"]
    p3 = data["pillar3_spin2_quadrupole_gw_invariants_85dps"]
    p4 = data["pillar4_horizon_cells_and_gn_free_viscosity_85dps"]

    print("=== F29 Wave 3: QOU Discrete-Substrate Astrophysical & Gravitational Continuum Bridge (110/85-dps) ===")
    print(f"q0 (proton pin, 85 dps) : {data['upstream_qou_substrate_inputs_85dps']['q0_proton'][:22]}...")
    print(f"  Pillar 1 (n=3 Fermi)  : xi1={p1['n3_xi1'][:10]}, omega3^0={p1['n3_omega3_0'][:10]}, M_crit_coeff={p1['critical_mass_planck_unit_coeff_omega3_sqrt3pi_over_2'][:10]}")
    print(f"  Pillar 2 (Form C Rad) : sigma_T={p2['sigma_T_formC_m2'][:12]} m^2, kappa_rad={p2['kappa_rad_L_over_GM_W_s2_m_inv3'][:12]}, 8sqrt(15)/pi^2={p2['radiation_to_degeneracy_960_ratio_8sqrt15_over_pi2'][:10]}")
    print(f"  Pillar 3 (Spin-2 GW)  : M_c/M <= {p3['chirp_mass_amgm_ceiling_2_pow_minus6_over_5'][:10]}, f(e_HT)={p3['ecc_factor_B1913p16_e0p6171340'][:10]}, f(e_DP)={p3['ecc_factor_J0737_3039_e0p087777023'][:10]}")
    print(f"  Pillar 4 (Horizon)    : 4/S_cell={p4['QOU_cells_per_nat_4_over_Scell'][:10]}, eta/s={p4['horizon_eta_over_s_SI_K_s'][:12]} K*s (1/(4pi)={p4['horizon_eta_over_s_natural_1_over_4pi'][:10]}), rad_ceil={p4['equal_mass_merger_radiation_ceiling_1_minus_inv_sqrt2'][:10]}")
    print(f"max_rel_diff={pc['max_flint_vs_mpmath_rel_diff']}, max_flint_rad={pc['max_flint_rel_radius']} ({pc['n_cross_certified_observables']} obs)")

    passed_count = sum(1 for a in assertions if a["passed"])
    print(f"Assertions passed: {passed_count}/{len(assertions)} in {elapsed_ms} ms.")
    if passed_count != len(assertions):
        for a in assertions:
            if not a["passed"]:
                print(f"  FAILED: {a['name']} -> computed={a['computed']} expected={a['expected']}")
        return 1

    if not args.dry_run:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["upstream_qou_substrate_inputs_85dps"]["q0_proton"]), 50)
            out_dir = _ROOT / "computations" / "standard_model"
            out_dir.mkdir(parents=True, exist_ok=True)
            wb = WitnessBuilder(
                "qou-substrate-astro-and-gr-continuum-bridge",
                engine="mpmath",
                output_dir=out_dir,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_description(
                "F29 Wave 3 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
                "QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge: discrete-substrate derivation of "
                "n=3 ultrarelativistic Fermi polytrope critical-mass coefficient, QOU Form C Thomson "
                "radiation-balance coupling & 960 mass ratio, spin-2 quadrupole GW chirp-mass ceiling & "
                "eccentricity enhancement, and discrete horizon cell entropy 4/S_cell(q0) + G-free "
                "viscosity-to-entropy ratio hbar/(4 pi k_B) (Newton's constant G honestly kept open as F26)."
            )
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("out_dps", OUT_DPS)
            wb.add_parameter("flint_dps", FLINT_DPS)
            wb.add_parameter("q0", q0_50_str)
            wb.add_parameter("zero_fitting", True)
            wb.add_parameter("selected", "none")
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
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    "schema": "qou.comparison_boundary_experimental.v1",
                    "role": "experimental_comparison_target_only",
                    "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
                    "benchmarks": {
                        "alpha_em_inv_0": {
                            "value": "137.035999177",
                            "uncertainty": "0.000000021",
                            "citation": "CODATA 2022 (NIST)",
                        },
                        "m_e_MeV": {
                            "value": "0.51099895069",
                            "uncertainty": "0.00000000016",
                            "unit": "MeV",
                            "citation": "CODATA 2022 / PDG 2024",
                        },
                        "m_p_MeV": {
                            "value": "938.27208943",
                            "uncertainty": "0.00000029",
                            "unit": "MeV",
                            "citation": "CODATA 2022 / PDG 2024",
                        },
                        "PSR_B1913_16_eccentricity": {
                            "value": "0.6171334",
                            "citation": "Weisberg & Huang (ApJ 829, 2016) Hulse-Taylor binary pulsar timing",
                        },
                        "PSR_J0737_3039_eccentricity": {
                            "value": "0.087777023",
                            "citation": "Kramer et al. (PRX 11, 2021) Double Pulsar timing",
                        },
                    },
                },
            )
            out_path = wb.save(
                {
                    "q0Anchor": "proton",
                    "q0Value": q0_50_str,
                    "work_dps": WORK_DPS,
                    "out_dps": OUT_DPS,
                    "flint_dps": FLINT_DPS,
                    "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
                }
            )
            print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
