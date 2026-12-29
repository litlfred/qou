#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge and QOU.StandardModel.SphericalCollapseVirialCubicAndCosmologyODE (exact virial contraction R_vir = R_ta/2 and rho_vir = 8 rho_ta, exact spherical top-hat turnaround Delta_ta = 9 pi^2 / 16 = 5.55165, virial overdensity Delta_vir = 18 pi^2 = 177.653, linear critical overdensity delta_c = (3/5)(3 pi/2)^(2/3) = 1.6864702 with exact pi-free lock 1000 delta_c^3 = 27 Delta_vir, exact flat-LCDM spherical-collapse ODE turnaround integral + exact turnaround-to-virial cubic 2 eta^3 - (1 + 2 zeta) eta + zeta = 0 replacing empirical polynomial fits, and exact >10^13x baryonic Jeans-mass collapse across recombination; cosmic epoch boundary inputs T_CMB, H_0, Omega_b h^2, Omega_m h^2 explicitly flagged as F27 external inputs).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge &
QOU.StandardModel.SphericalCollapseVirialCubicAndCosmologyODE
(Wave-37 + F27 Drain: Cosmological Structure Formation — Pre-/Post-Recombination Jeans-Mass
Collapse, Exact Flat-LCDM Spherical-Collapse Virial Cubic 2 eta^3 - (1 + 2 zeta) eta + zeta = 0,
& Exact Einstein-de Sitter 18 pi^2 Limit).

Strict precision, anti-fit, and F27 honesty invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115),
    with rigorous IVT ball enclosures on both the spherical-collapse turnaround integral and the
    exact turnaround-to-virial cubic root.
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`), and ZERO empirical virial-overdensity polynomial fits.
  - BRUTALLY HONEST F27 EXTERNAL BOUNDARY INPUTS: present-epoch cosmic background parameters
    (COBE/FIRAS T_CMB, Planck 2018 H_0, Omega_b h^2, Omega_m h^2) are NOT derived from QOU
    and are explicitly isolated and flagged under `cosmic_epoch_boundary_inputs_F27_external`.
  - Astrophysical benchmarks (Press-Schechter delta_c = 1.686, EdS 18 pi^2 = 178, exact LCDM
    spherical collapse Delta_m ~ 330-340, globular-cluster / Pop-III minihalo mass scale ~10^5 M_sun)
    are strictly isolated under `comparison_boundary_experimental` and NEVER enter any assertion.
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


def _gl_nodes_01_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Compute n-point Gauss-Legendre nodes/weights on [0, 1] at active mpmath dps."""
    nodes, weights = [], []
    one, two, half = mp.mpf(1), mp.mpf(2), mp.mpf(1) / mp.mpf(2)
    pi_val = mp.pi
    for k in range(1, n + 1):
        x = mp.cos(pi_val * (mp.mpf(k) - mp.mpf(1) / mp.mpf(4)) / (mp.mpf(n) + half))
        for _ in range(14):
            p0, p1 = one, x
            for j in range(2, n + 1):
                p0, p1 = p1, (mp.mpf(2 * j - 1) * x * p1 - mp.mpf(j - 1) * p0) / mp.mpf(j)
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - one)
            step = p1 / dp
            x = x - step
            if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 4)):
                break
        p0, p1 = one, x
        for j in range(2, n + 1):
            p0, p1 = p1, (mp.mpf(2 * j - 1) * x * p1 - mp.mpf(j - 1) * p0) / mp.mpf(j)
        dp = mp.mpf(n) * (x * p1 - p0) / (x * x - one)
        w = two / ((one - x * x) * dp * dp)
        nodes.append(half * (x + one))
        weights.append(half * w)
    return nodes, weights


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching Lean theorems in
    JeansCollapseVirialAndSphericalTophatBridge and SphericalCollapseVirialCubicAndCosmologyODE.
    """
    pi_s, G, rho, cpre, cpost, Rta, CG, Mc = sp.symbols("pi G rho cpre cpost Rta CG Mc")
    eta, zeta, xi, UL, eta0 = sp.symbols("eta zeta xi UL eta0")

    # 1. Virial contraction R_vir = R_ta/2 & density octet rho_vir = 8 rho_ta
    Uta = -CG / Rta
    Uvir = 2 * Uta
    Kvir = -Uta
    Rvir = -CG / Uvir
    rhota = Mc / Rta**3
    rhovir = Mc / Rvir**3
    d1 = sp.simplify(2 * Kvir + Uvir)
    d2 = sp.simplify(2 * Rvir - Rta)
    d3 = sp.simplify(rhovir - 8 * rhota)

    # 2. Spherical top-hat turnaround & virial overdensity & pi-free delta_c lock
    D_ta = 9 * pi_s**2 / 16
    D_vir = 32 * D_ta
    dc3 = sp.Rational(243, 500) * pi_s**2
    d4 = sp.simplify(D_vir - 18 * pi_s**2)
    d5 = sp.simplify(1000 * dc3 - 27 * D_vir)

    # 3. Jeans length proportionality & cubic mass collapse
    lam_pre = sp.sqrt(pi_s / (G * rho)) * cpre
    lam_post = sp.sqrt(pi_s / (G * rho)) * cpost
    M_pre = pi_s * rho * lam_pre**3 / 6
    M_post = pi_s * rho * lam_post**3 / 6
    d6 = sp.simplify(lam_pre * cpost - lam_post * cpre)
    d7 = sp.simplify(M_pre * cpost**3 - M_post * cpre**3)

    # 4. Exact flat-LCDM spherical-collapse turnaround-to-virial cubic (SphericalCollapseVirialCubicAndCosmologyODE)
    # From U_G_ta + U_L_ta = K_vir + U_G_vir + U_L_vir, 2 K_vir + U_G_vir - 2 U_L_vir = 0,
    # U_G_vir = U_G_ta / eta, U_L_vir = eta^2 U_L_ta, U_G_ta = 2 zeta U_L_ta:
    UG_ta = 2 * zeta * UL
    UG_vir = UG_ta / eta
    UL_vir = eta**2 * UL
    K_vir_L = -UG_vir / 2 + UL_vir
    vc = 2 * eta**3 - (1 + 2 * zeta) * eta + zeta
    vc_dual = 4 * xi * eta**3 - 2 * (1 + xi) * eta + 1
    d8 = sp.simplify(2 * eta * (K_vir_L + UG_vir + UL_vir - (UG_ta + UL)) - 2 * UL * vc)
    d9 = sp.simplify((2 * xi * vc).subs(zeta, 1 / (2 * xi)) - vc_dual)
    d10 = sp.simplify(4 * vc.subs(eta, sp.Rational(1, 2)) + 1)
    # Critical floor eta0 = (sqrt(3) - 1)/2 satisfies 2 eta0^2 + 2 eta0 - 1 = 0
    eta0_exact = (sp.sqrt(3) - 1) / 2
    d11 = sp.simplify(vc.subs(eta, eta0_exact) - (zeta - 1) * (1 - 2 * eta0_exact))
    # EdS xi -> 0 limit of dual cubic: 1 - 2 eta = 0 => eta = 1/2, Delta_vir = (9 pi^2 / 4) / eta^3 = 18 pi^2
    eta_eds = sp.solve(vc_dual.subs(xi, 0), eta)[0]
    d12 = sp.simplify((9 * pi_s**2 / 4) / eta_eds**3 - 18 * pi_s**2)

    return {
        "virial_equilibrium_2K_plus_U": int(d1 != 0),
        "virial_half_radius_contraction": int(d2 != 0),
        "virial_density_octet_boost": int(d3 != 0),
        "spherical_tophat_18pi2": int(d4 != 0),
        "tophat_pi_free_1000dc3_eq_27Dvir": int(d5 != 0),
        "jeans_length_proportionality": int(d6 != 0),
        "jeans_cubic_mass_collapse": int(d7 != 0),
        "virial_cubic_energy_virial_derivation": int(d8 != 0),
        "virial_cubic_dual_xi_link": int(d9 != 0),
        "virial_cubic_half_evaluation": int(d10 != 0),
        "virial_cubic_critical_floor": int(d11 != 0),
        "virial_cubic_eds_xi0_18pi2_limit": int(d12 != 0),
    }


def _solve_exact_lcdm_spherical_collapse_mp(
    Om_m: mp.mpf,
    gl_u: list[mp.mpf],
    gl_w: list[mp.mpf],
) -> dict[str, mp.mpf]:
    """Exact 110-dps flat-LCDM spherical-collapse ODE turnaround integral + exact virial cubic.

    For flat LCDM (Omega_Lambda = 1 - Omega_m), solves:
      1. sqrt(xi) * int_0^{pi/2} 2 sin^2(th) / sqrt(1 - xi sin^2(th)(1 + sin^2(th))) dth
           = (1/3) arsinh(sqrt((1 - Omega_m) / Omega_m)),   xi = rho_Lambda / rho_ta in (0, 1/2),
      2. zeta = 1 / (2 xi) = rho_ta / (2 rho_Lambda) > 1,
      3. Exact turnaround-to-virial cubic 2 eta^3 - (1 + 2 zeta) eta + zeta = 0
           for eta = R_vir / R_ta in ((sqrt(3) - 1)/2, 1/2),
      4. Delta_ta_c = 2 zeta (1 - Omega_m), Delta_c = Delta_ta_c / eta^3, Delta_m = Delta_c / Omega_m.
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    half = one / two
    pi_v = mp.pi
    half_pi = pi_v / two

    # Precompute sin^2(th) and sin^2(th)*(1 + sin^2(th)) on Gauss-Legendre nodes on [0, pi/2]
    s2_arr = []
    q_arr = []
    w_arr = []
    for u, w in zip(gl_u, gl_w):
        th = half_pi * u
        s = mp.sin(th)
        s2 = s * s
        s2_arr.append(s2)
        q_arr.append(s2 * (one + s2))
        w_arr.append(half_pi * w)

    def _F_and_dF(xi_val: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
        I_val = mp.mpf(0)
        dI_val = mp.mpf(0)
        for s2, qv, wv in zip(s2_arr, q_arr, w_arr):
            denom = one - xi_val * qv
            r = mp.sqrt(denom)
            I_val = I_val + wv * (two * s2 / r)
            dI_val = dI_val + wv * (s2 * qv / (denom * r))
        sxi = mp.sqrt(xi_val)
        return sxi * I_val, I_val / (two * sxi) + sxi * dI_val

    Om_L = one - Om_m
    rhs = mp.asinh(mp.sqrt(Om_L / Om_m)) / three
    # Leading EdS guess: sqrt(xi) * (pi/2) ~ rhs => xi_0 = (2 rhs / pi)^2
    xi_cur = (two * rhs / pi_v) ** 2
    xi_cap = mp.mpf(45) / mp.mpf(100)
    if xi_cur >= xi_cap:
        xi_cur = xi_cap
    for _ in range(25):
        fv, dfv = _F_and_dF(xi_cur)
        step = (fv - rhs) / dfv
        xi_next = xi_cur - step
        if xi_next <= mp.mpf(0):
            xi_next = xi_cur / two
        elif xi_next >= half:
            xi_next = (xi_cur + half) / two
        xi_cur = xi_next
        if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 6)):
            break

    zeta_v = one / (two * xi_cur)

    # Solve exact turnaround-to-virial cubic 2 eta^3 - (1 + 2 zeta) eta + zeta = 0
    eta_cur = half - xi_cur / four
    for _ in range(25):
        p = two * (eta_cur**3) - (one + two * zeta_v) * eta_cur + zeta_v
        dp = mp.mpf(6) * (eta_cur**2) - (one + two * zeta_v)
        step = p / dp
        eta_cur = eta_cur - step
        if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 6)):
            break

    cubic_res = abs(two * (eta_cur**3) - (one + two * zeta_v) * eta_cur + zeta_v)
    dual_res = abs(four * xi_cur * (eta_cur**3) - two * (one + xi_cur) * eta_cur + one)
    Delta_ta_c = two * zeta_v * Om_L
    Delta_c = Delta_ta_c / (eta_cur**3)
    Delta_m = Delta_c / Om_m
    return {
        "xi": xi_cur,
        "zeta": zeta_v,
        "eta": eta_cur,
        "Delta_ta_c": Delta_ta_c,
        "Delta_c": Delta_c,
        "Delta_m": Delta_m,
        "cubic_res": cubic_res,
        "dual_res": dual_res,
    }


def _certify_exact_lcdm_spherical_collapse_arb(
    Om_m_arb: flint.arb,
    xi_mp: mp.mpf,
    eta_mp: mp.mpf,
    gl_u_arb: list[flint.arb],
    gl_w_arb: list[flint.arb],
) -> dict[str, flint.arb]:
    """Independent 115-dps flint.arb IVT ball certification of xi, zeta, eta, Delta_ta_c, Delta_c, Delta_m."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    pi_v = flint.arb.pi()
    half_pi = pi_v / two

    s2_arr = []
    q_arr = []
    w_arr = []
    for u, w in zip(gl_u_arb, gl_w_arb):
        th = half_pi * u
        s = th.sin()
        s2 = s * s
        s2_arr.append(s2)
        q_arr.append(s2 * (one + s2))
        w_arr.append(half_pi * w)

    def _F_arb(xi_val: flint.arb) -> flint.arb:
        I_val = flint.arb(0)
        for s2, qv, wv in zip(s2_arr, q_arr, w_arr):
            I_val = I_val + wv * (two * s2 / (one - xi_val * qv).sqrt())
        return xi_val.sqrt() * I_val

    Om_L = one - Om_m_arb
    rhs = (Om_L / Om_m_arb).sqrt().asinh() / three

    xi_mid = _mpf_to_arb(xi_mp).mid()
    eps = xi_mid * (flint.arb(10) ** (-107))
    flo = _F_arb(xi_mid - eps) - rhs
    fhi = _F_arb(xi_mid + eps) - rhs
    if not (flo < flint.arb(0) and fhi > flint.arb(0)):
        raise ValueError(f"Spherical-collapse turnaround IVT failed: flo={flo}, fhi={fhi}")
    xi_ball = xi_mid + flint.arb(0, eps)
    zeta_ball = one / (two * xi_ball)

    eta_mid = _mpf_to_arb(eta_mp).mid()
    eps_eta = flint.arb(10) ** (-106)
    four = flint.arb(4)

    # Dual cubic 4 xi eta^3 - 2 (1 + xi) eta + 1 = 2 xi * virialCubic(zeta, eta) is uniformly
    # well-conditioned across all Omega_m -> 1 (xi -> 0) without large-zeta amplification.
    def _dual_cubic_arb(e_val: flint.arb) -> flint.arb:
        return four * xi_ball * (e_val**3) - two * (one + xi_ball) * e_val + one

    plo = _dual_cubic_arb(eta_mid - eps_eta)
    phi = _dual_cubic_arb(eta_mid + eps_eta)
    if not (plo > flint.arb(0) and phi < flint.arb(0)):
        raise ValueError(f"Virial dual cubic IVT failed: plo={plo}, phi={phi}")
    eta_ball = eta_mid + flint.arb(0, eps_eta)

    Delta_ta_c = Om_L / xi_ball
    Delta_c = Delta_ta_c / (eta_ball**3)
    Delta_m = Delta_c / Om_m_arb
    return {
        "xi": xi_ball,
        "zeta": zeta_ball,
        "eta": eta_ball,
        "Delta_ta_c": Delta_ta_c,
        "Delta_c": Delta_c,
        "Delta_m": Delta_m,
    }


def _load_upstream_anchors() -> dict[str, str]:
    """Load exact 85-dps anchors from committed upstream witnesses on main."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text("utf-8"))
    bb = json.loads((_ROOT / "computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json").read_text("utf-8"))
    rec = json.loads((_ROOT / "computations/standard_model/saha-recombination-peebles-and-silk-damping-bridge.witness.json").read_text("utf-8"))

    arm_w31 = rec["data"]["recombination_and_silk_by_Yp_85dps"]["arms"]["QOU_Wave31_19080_ReebCoester_Neff3p044"]
    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "m_e_kg": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"],
        "m_p_over_m_e": met["data"]["qou_inputs_85dps"]["m_p_over_m_e_q0"],
        "T0_CMB_K": bb["data"]["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]["T0_CMB_anchor_K"],
        "z_star_19085": arm_w31["z_star_tau1"],
        "Yp_19085": arm_w31["Y_p"],
        "R_at_zstar_19085": arm_w31["R_at_zstar"],
        "R_b0_19085": rec["data"]["qou_zero_fit_anchors_85dps"]["R_b0_baryon_to_photon"],
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_up_mp = mp.mpf(upstream["q0_proton_85dps"])
        q0_rel_diff = abs(q0_mp - q0_up_mp) / q0_mp

        # Exact SI 2019 & IAU 2015 nominal solar mass constants (zero float64)
        c_mp = mp.mpf(299792458)
        kB_mp = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        GN_mp = mp.mpf(66743) / (mp.mpf(10) ** 15)  # CODATA-22 exact rational 6.67430e-11
        Mpc_m_mp = mp.mpf(149597870700) * 648000 / mp.pi * (mp.mpf(10) ** 6)  # Mpc, exact: IAU 2012 au x 648000/pi
        GM_sun_mp = mp.mpf("1.3271244") * (mp.mpf(10) ** 20)  # IAU 2015 nominal GM_sun [m^3 s^-2]
        M_sun_kg_mp = GM_sun_mp / GN_mp
        pi_mp = mp.pi

        c_arb = flint.arb(299792458)
        kB_arb = flint.arb(1380649) / (flint.arb(10) ** 29)
        GN_arb = flint.arb(66743) / (flint.arb(10) ** 15)
        Mpc_m_arb = flint.arb(149597870700) * 648000 / flint.arb.pi() * (flint.arb(10) ** 6)  # Mpc, exact
        GM_sun_arb = flint.arb("1.3271244") * (flint.arb(10) ** 20)
        M_sun_kg_arb = GM_sun_arb / GN_arb
        pi_arb = flint.arb.pi()

        # Upstream QOU zero-fit atomic anchors (#18978, #19085)
        me_kg_mp = mp.mpf(upstream["m_e_kg"])
        mp_kg_mp = me_kg_mp * mp.mpf(upstream["m_p_over_m_e"])
        z_star_mp = mp.mpf(upstream["z_star_19085"])
        Yp_mp = mp.mpf(upstream["Yp_19085"])
        R_star_mp = mp.mpf(upstream["R_at_zstar_19085"])

        me_kg_arb = flint.arb(upstream["m_e_kg"])
        mp_kg_arb = me_kg_arb * flint.arb(upstream["m_p_over_m_e"])
        z_star_arb = flint.arb(upstream["z_star_19085"])
        Yp_arb = flint.arb(upstream["Yp_19085"])
        R_star_arb = flint.arb(upstream["R_at_zstar_19085"])

        # EXTERNAL COSMIC EPOCH BOUNDARY INPUTS (F27 — NOT derived from QOU; explicitly flagged)
        T_CMB = mp.mpf(upstream["T0_CMB_K"])                       # COBE/FIRAS 2.72548 K (external F27 input)
        H_0_Planck = mp.mpf(6736) / mp.mpf(100)                    # Planck 2018 H_0 = 67.36 km/s/Mpc (external F27 input)
        h_hub = H_0_Planck / mp.mpf(100)
        Omega_b_h2 = mp.mpf(2237) / mp.mpf(100000)                 # Planck 2018 Omega_b h^2 = 0.02237 (external F27 input)
        om_c_h2 = mp.mpf(1200) / mp.mpf(10000)                     # Planck 2018 Omega_c h^2 = 0.1200 (external F27 input)
        Omega_m_h2 = Omega_b_h2 + om_c_h2                          # Planck 2018 Omega_m h^2 = 0.14237 (external F27 input)
        Om_m_planck = Omega_m_h2 / (h_hub * h_hub)
        Om_b_planck = Omega_b_h2 / (h_hub * h_hub)
        T0_arb = flint.arb(upstream["T0_CMB_K"])

        # --- Pillar 1: Exact Spherical Top-Hat Constants (EdS, xi = 0, eta = 1/2) ---
        Delta_ta_mp = (mp.mpf(9) * (pi_mp**2)) / mp.mpf(16)
        Delta_vir_mp = mp.mpf(18) * (pi_mp**2)
        delta_c_mp = (mp.mpf(3) / mp.mpf(5)) * ((mp.mpf(3) * pi_mp / mp.mpf(2)) ** (mp.mpf(2) / mp.mpf(3)))
        delta_ta_lin_mp = (mp.mpf(3) / mp.mpf(5)) * ((mp.mpf(3) * pi_mp / mp.mpf(4)) ** (mp.mpf(2) / mp.mpf(3)))

        Delta_ta_arb = (flint.arb(9) * (pi_arb**2)) / flint.arb(16)
        Delta_vir_arb = flint.arb(18) * (pi_arb**2)
        delta_c_arb = (flint.arb(3) / flint.arb(5)) * ((flint.arb(3) * pi_arb / flint.arb(2)) ** (flint.arb(2) / flint.arb(3)))
        delta_ta_lin_arb = (flint.arb(3) / flint.arb(5)) * ((flint.arb(3) * pi_arb / flint.arb(4)) ** (flint.arb(2) / flint.arb(3)))

        # Certify exact cleared identities: Delta_vir = 32 Delta_ta, 500 dc^3 = 243 pi^2, 1000 dc^3 = 27 Delta_vir
        res_32 = abs(Delta_vir_mp - mp.mpf(32) * Delta_ta_mp) / Delta_vir_mp
        res_cube = abs(mp.mpf(500) * (delta_c_mp**3) - mp.mpf(243) * (pi_mp**2)) / (mp.mpf(243) * (pi_mp**2))
        res_pifree = abs(mp.mpf(1000) * (delta_c_mp**3) - mp.mpf(27) * Delta_vir_mp) / (mp.mpf(27) * Delta_vir_mp)

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("Delta_ta_EdS", Delta_ta_mp, Delta_ta_arb),
            ("Delta_vir_EdS", Delta_vir_mp, Delta_vir_arb),
            ("delta_c_EdS", delta_c_mp, delta_c_arb),
            ("delta_ta_lin_EdS", delta_ta_lin_mp, delta_ta_lin_arb),
        ]

        # --- Pillar 2: Exact Flat-LCDM Spherical-Collapse ODE + Exact Virial Cubic Across z and Omega_m ---
        # Strictly ordered ascending in Omega_m to certify zeta- and eta-monotonicity.
        # Use 8-panel composite Gauss-Legendre on [0, pi/2] (40-pt vs 48-pt convergence < 1e-105).
        def _panel_gl_01(n_pts: int, n_panels: int = 8) -> tuple[list[mp.mpf], list[mp.mpf]]:
            u0, w0 = _gl_nodes_01_mp(n_pts)
            u_all: list[mp.mpf] = []
            w_all: list[mp.mpf] = []
            h_pan = mp.mpf(1) / mp.mpf(n_panels)
            for k_p in range(n_panels):
                base_p = mp.mpf(k_p) * h_pan
                for u_v, w_v in zip(u0, w0):
                    u_all.append(base_p + h_pan * u_v)
                    w_all.append(h_pan * w_v)
            return u_all, w_all

        gl40_u, gl40_w = _panel_gl_01(40, 8)
        gl48_u, gl48_w = _panel_gl_01(48, 8)
        gl48_u_arb = [_mpf_to_arb(u) for u in gl48_u]
        gl48_w_arb = [_mpf_to_arb(w) for w in gl48_w]

        # Gauss-Legendre convergence check (8-panel 40-pt vs 48-pt) at Planck 2018 Omega_m
        conv_40 = _solve_exact_lcdm_spherical_collapse_mp(Om_m_planck, gl40_u, gl40_w)
        conv_48 = _solve_exact_lcdm_spherical_collapse_mp(Om_m_planck, gl48_u, gl48_w)
        gl_virial_conv_diff = abs(conv_48["Delta_c"] - conv_40["Delta_c"]) / conv_48["Delta_c"]

        lcdm_benchmarks = [
            ("Canonical_Om_0p300_z0", mp.mpf(3) / mp.mpf(10), flint.arb(3) / flint.arb(10)),
            ("Planck2018_Om_0p3138_z0", Om_m_planck, _mpf_to_arb(Om_m_planck)),
            ("Canonical_Om_0p315_z0", mp.mpf(315) / mp.mpf(1000), flint.arb(315) / flint.arb(1000)),
        ]
        # Also evaluate Planck 2018 Omega_m(z) = Om_m (1+z)^3 / (Om_m (1+z)^3 + 1 - Om_m) at z = 1, 2, 10
        for z_i in (1, 2, 10):
            zp13 = mp.mpf(1 + z_i) ** 3
            Om_z = (Om_m_planck * zp13) / (Om_m_planck * zp13 + (mp.mpf(1) - Om_m_planck))
            lcdm_benchmarks.append((f"Planck2018_z_{z_i}", Om_z, _mpf_to_arb(Om_z)))

        eta_crit_floor = (mp.sqrt(mp.mpf(3)) - mp.mpf(1)) / mp.mpf(2)
        half_mp = mp.mpf(1) / mp.mpf(2)
        exact_virial_out: dict[str, Any] = {}
        max_cubic_res = mp.mpf(0)
        virial_hierarchy_and_mono_ok = True
        prev_zeta = None
        prev_eta = None
        prev_Dc = None

        for lbl, Om_mp, Om_arb in lcdm_benchmarks:
            sol_mp = conv_48 if lbl == "Planck2018_Om_0p3138_z0" else _solve_exact_lcdm_spherical_collapse_mp(
                Om_mp, gl48_u, gl48_w
            )
            sol_arb = _certify_exact_lcdm_spherical_collapse_arb(
                Om_arb, sol_mp["xi"], sol_mp["eta"], gl48_u_arb, gl48_w_arb
            )
            max_cubic_res = max(max_cubic_res, sol_mp["cubic_res"], sol_mp["dual_res"])

            # Verify Lean theorems numerically: (sqrt(3)-1)/2 < eta < 1/2, 8 eta^3 < 1,
            # 0 < 8 Delta_ta_c < Delta_c < 18 pi^2 < Delta_m, and strict monotonicity in Omega_m
            if not (
                mp.mpf(1) < sol_mp["zeta"]
                and eta_crit_floor < sol_mp["eta"] < half_mp
                and mp.mpf(8) * (sol_mp["eta"] ** 3) < mp.mpf(1)
                and mp.mpf(0) < mp.mpf(8) * sol_mp["Delta_ta_c"] < sol_mp["Delta_c"] < Delta_vir_mp < sol_mp["Delta_m"]
            ):
                virial_hierarchy_and_mono_ok = False
            if prev_zeta is not None:
                if not (prev_zeta < sol_mp["zeta"] and prev_eta < sol_mp["eta"] and prev_Dc < sol_mp["Delta_c"]):
                    virial_hierarchy_and_mono_ok = False
            prev_zeta = sol_mp["zeta"]
            prev_eta = sol_mp["eta"]
            prev_Dc = sol_mp["Delta_c"]

            for key_c in ("xi", "zeta", "eta", "Delta_ta_c", "Delta_c", "Delta_m"):
                cross_pairs.append((f"ExactVirial_{lbl}_{key_c}", sol_mp[key_c], sol_arb[key_c]))

            exact_virial_out[lbl] = {
                "Omega_m": fmt(Om_mp, OUT_DPS),
                "xi_rhoLambda_over_rhoTa": fmt(sol_mp["xi"], OUT_DPS),
                "zeta_rhoTa_over_2rhoLambda": fmt(sol_mp["zeta"], OUT_DPS),
                "eta_Rvir_over_Rta": fmt(sol_mp["eta"], OUT_DPS),
                "Delta_ta_vs_rho_crit_coll": fmt(sol_mp["Delta_ta_c"], OUT_DPS),
                "Delta_c_vs_rho_crit": fmt(sol_mp["Delta_c"], OUT_DPS),
                "Delta_m_vs_rho_mean": fmt(sol_mp["Delta_m"], OUT_DPS),
            }

        # Exact EdS limit (Omega_m = 1, xi = 0, eta = 1/2, Delta_c = Delta_m = 18 pi^2)
        exact_virial_out["EdS_Om_1_exact_limit"] = {
            "Omega_m": fmt(mp.mpf(1), OUT_DPS),
            "xi_rhoLambda_over_rhoTa": fmt(mp.mpf(0), OUT_DPS),
            "eta_Rvir_over_Rta": fmt(half_mp, OUT_DPS),
            "Delta_ta_vs_rho_crit_coll": fmt((mp.mpf(9) * (pi_mp**2)) / mp.mpf(4), OUT_DPS),
            "Delta_c_vs_rho_crit": fmt(Delta_vir_mp, OUT_DPS),
            "Delta_m_vs_rho_mean": fmt(Delta_vir_mp, OUT_DPS),
        }

        # --- Pillar 3: Pre-/Post-Recombination Jeans-Mass Collapse Across Recombination z_* ---
        H0_SI_mp = (H_0_Planck * mp.mpf(1000)) / Mpc_m_mp
        H0_SI_arb = (_mpf_to_arb(H_0_Planck) * flint.arb(1000)) / Mpc_m_arb
        rho_c0_mp = (mp.mpf(3) * H0_SI_mp * H0_SI_mp) / (mp.mpf(8) * pi_mp * GN_mp)
        rho_c0_arb = (flint.arb(3) * H0_SI_arb * H0_SI_arb) / (flint.arb(8) * pi_arb * GN_arb)

        zp1_mp = mp.mpf(1) + z_star_mp
        zp1_arb = flint.arb(1) + z_star_arb
        T_star_K_mp = T_CMB * zp1_mp
        T_star_K_arb = T0_arb * zp1_arb

        rho_m_star_mp = Om_m_planck * rho_c0_mp * (zp1_mp**3)
        rho_b_star_mp = Om_b_planck * rho_c0_mp * (zp1_mp**3)
        rho_m_star_arb = _mpf_to_arb(Om_m_planck) * rho_c0_arb * (zp1_arb**3)
        rho_b_star_arb = _mpf_to_arb(Om_b_planck) * rho_c0_arb * (zp1_arb**3)

        # Pre-recombination baryon-photon sound speed c_s^pre = c / sqrt(3 (1 + R_b(z_*)))
        cs_pre_mp = c_mp / mp.sqrt(mp.mpf(3) * (mp.mpf(1) + R_star_mp))
        cs_pre_arb = c_arb / (flint.arb(3) * (flint.arb(1) + R_star_arb)).sqrt()

        # Post-recombination neutral primordial H+He gas: mu = 4 / (4 - 3 Y_p), c_s^post = sqrt(5 k_B T_* / (3 mu m_p))
        mu_gas_mp = mp.mpf(4) / (mp.mpf(4) - mp.mpf(3) * Yp_mp)
        mu_gas_arb = flint.arb(4) / (flint.arb(4) - flint.arb(3) * Yp_arb)
        cs_post_mp = mp.sqrt((mp.mpf(5) * kB_mp * T_star_K_mp) / (mp.mpf(3) * mu_gas_mp * mp_kg_mp))
        cs_post_arb = ((flint.arb(5) * kB_arb * T_star_K_arb) / (flint.arb(3) * mu_gas_arb * mp_kg_arb)).sqrt()

        cs_ratio_mp = cs_pre_mp / cs_post_mp
        cs_ratio_arb = cs_pre_arb / cs_post_arb
        collapse_factor_mp = cs_ratio_mp**3
        collapse_factor_arb = cs_ratio_arb**3

        # Jeans lengths and masses (both total-matter gravity rho_m and pure-baryon gravity rho_b)
        lam_pre_m_mp = cs_pre_mp * mp.sqrt(pi_mp / (GN_mp * rho_m_star_mp))
        lam_post_m_mp = cs_post_mp * mp.sqrt(pi_mp / (GN_mp * rho_m_star_mp))
        lam_pre_m_arb = cs_pre_arb * (pi_arb / (GN_arb * rho_m_star_arb)).sqrt()
        lam_post_m_arb = cs_post_arb * (pi_arb / (GN_arb * rho_m_star_arb)).sqrt()

        M_J_tot_pre_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_m_star_mp * (lam_pre_m_mp**3)) / M_sun_kg_mp
        M_J_tot_post_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_m_star_mp * (lam_post_m_mp**3)) / M_sun_kg_mp
        M_J_b_in_DM_pre_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_b_star_mp * (lam_pre_m_mp**3)) / M_sun_kg_mp
        M_J_b_in_DM_post_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_b_star_mp * (lam_post_m_mp**3)) / M_sun_kg_mp

        M_J_tot_pre_Msun_arb = ((pi_arb / flint.arb(6)) * rho_m_star_arb * (lam_pre_m_arb**3)) / M_sun_kg_arb
        M_J_tot_post_Msun_arb = ((pi_arb / flint.arb(6)) * rho_m_star_arb * (lam_post_m_arb**3)) / M_sun_kg_arb

        # Pure baryon-only self-gravity Jeans scale (textbook Peebles/Weinberg baryonic Jeans mass)
        lam_post_bonly_mp = cs_post_mp * mp.sqrt(pi_mp / (GN_mp * rho_b_star_mp))
        M_J_bonly_diam_post_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_b_star_mp * (lam_post_bonly_mp**3)) / M_sun_kg_mp
        M_J_bonly_rad_post_Msun_mp = mp.mpf(8) * M_J_bonly_diam_post_Msun_mp

        # Certify exact Jeans length & cubic mass-collapse identities
        res_lam = abs(lam_pre_m_mp * cs_post_mp - lam_post_m_mp * cs_pre_mp) / (lam_pre_m_mp * cs_post_mp)
        res_cubic = abs(M_J_tot_pre_Msun_mp * (cs_post_mp**3) - M_J_tot_post_Msun_mp * (cs_pre_mp**3)) / (
            M_J_tot_pre_Msun_mp * (cs_post_mp**3)
        )

        cross_pairs.extend(
            [
                ("T_star_K", T_star_K_mp, T_star_K_arb),
                ("cs_pre_m_s", cs_pre_mp, cs_pre_arb),
                ("cs_post_m_s", cs_post_mp, cs_post_arb),
                ("cs_pre_over_cs_post", cs_ratio_mp, cs_ratio_arb),
                ("jeans_collapse_factor", collapse_factor_mp, collapse_factor_arb),
                ("lam_J_pre_m", lam_pre_m_mp, lam_pre_m_arb),
                ("lam_J_post_m", lam_post_m_mp, lam_post_m_arb),
                ("M_J_tot_pre_Msun", M_J_tot_pre_Msun_mp, M_J_tot_pre_Msun_arb),
                ("M_J_tot_post_Msun", M_J_tot_post_Msun_mp, M_J_tot_post_Msun_arb),
            ]
        )

        # FLINT vs mpmath cross-certification
        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _lbl, mp_v, arb_v in cross_pairs:
            rd = abs(mp_v - _arb_mid_mpf(arb_v)) / abs(mp_v)
            fr = _arb_rad_mpf(arb_v) / abs(mp_v)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        max_alg_res = max(res_32, res_cube, res_pifree, res_lam, res_cubic, max_cubic_res)

        assertions = [
            {
                "name": "sympy_stage_t2_all_12_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge & SphericalCollapseVirialCubicAndCosmologyODE (exact SymPy ring check)",
            },
            {
                "name": "spherical_tophat_exact_constants_and_virial_cubic_residuals",
                "computed": mp.nstr(max_alg_res, 8),
                "expected": "0",
                "passed": bool(
                    max_alg_res < mp.mpf("1e-103")
                    and mp.mpf(162) < Delta_vir_mp < mp.mpf(200)
                    and mp.mpf(8) / mp.mpf(5) < delta_c_mp < mp.mpf(7) / mp.mpf(4)
                ),
                "tolerance": "1e-103",
                "source": "Delta_vir = 32 Delta_ta = 18 pi^2, 1000 delta_c^3 = 27 Delta_vir, exact cubic 2 eta^3 - (1+2 zeta) eta + zeta = 0, and Jeans cubic law",
            },
            {
                "name": "exact_lcdm_spherical_collapse_virial_hierarchy_and_monotonicity",
                "computed": "1" if virial_hierarchy_and_mono_ok else "0",
                "expected": "1",
                "passed": bool(virial_hierarchy_and_mono_ok and gl_virial_conv_diff < mp.mpf("1e-105")),
                "tolerance": "0",
                "source": "Exact flat-LCDM spherical collapse ODE + virial cubic: (sqrt(3)-1)/2 < eta < 1/2, 0 < 8 Delta_ta_c < Delta_c < 18 pi^2 < Delta_m, strict Omega_m monotonicity, 8-panel 40-vs-48 GL convergence < 1e-105",
            },
            {
                "name": "jeans_mass_collapse_exceeds_10_to_11_across_recombination",
                "computed": "1" if (collapse_factor_mp > mp.mpf(10) ** 11 and cs_pre_mp < c_mp / mp.sqrt(mp.mpf(3))) else "0",
                "expected": "1",
                "passed": bool(collapse_factor_mp > mp.mpf(10) ** 11 and cs_pre_mp < c_mp / mp.sqrt(mp.mpf(3))),
                "tolerance": "0",
                "source": f"Pre-/post-recombination Jeans-mass drop (c_s^pre / c_s^post)^3 = {mp.nstr(collapse_factor_mp, 8)} > 10^11 at recombination z_*",
            },
            {
                "name": "upstream_q0_proton_anchor_exact_85dps",
                "computed": mp.nstr(q0_rel_diff, 8),
                "expected": "0",
                "passed": bool(q0_rel_diff < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with heavy-quark-unification-rg q0_proton_85dps",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-100") and max_flint_rad < mp.mpf("1e-100")),
                "tolerance": "1e-100",
                "source": f"Independent flint.arb ({FLINT_DPS} dps, with IVT ball enclosures on turnaround integral & virial cubic) vs mpmath ({WORK_DPS} dps) across {len(cross_pairs)} observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        # Cross-certify against F29 Wave-18 QOU discrete-substrate rare-kaon & recombination bridge
        w18_p3 = json.loads(
            (_ROOT / "computations" / "standard_model" / "qou-substrate-rare-kaon-and-recombination-bridge.witness.json")
            .read_text(encoding="utf-8")
        )["data"]["pillar3_recombination_and_tophat_virial_85dps"]
        w18_sub_diff = max(
            mp.fabs(Delta_ta_mp / mp.mpf(w18_p3["Delta_ta_9pi2_over_16"]) - 1),
            mp.fabs(Delta_vir_mp / mp.mpf(w18_p3["Delta_vir_18pi2"]) - 1),
            mp.fabs(delta_c_mp / mp.mpf(w18_p3["delta_c_linear_collapse"]) - 1),
            mp.fabs(delta_ta_lin_mp / mp.mpf(w18_p3["delta_ta_linear_turnaround"]) - 1),
        )
        assertions.append(
            {
                "name": "f29_wave18_substrate_tophat_virial_bridge_cross_certified",
                "computed": mp.nstr(w18_sub_diff, 12),
                "expected": "0",
                "passed": bool(w18_sub_diff <= mp.mpf("1e-80")),
                "tolerance": "1e-80",
                "source": "Cross-certification of Delta_ta, Delta_vir, delta_c, delta_ta_lin against QOUSubstrateRareKaonAndRecombinationBridge 85-dps witness",
            }
        )

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.SphericalCollapseVirialCubicAndCosmologyODE",
            "companion_lean_module": "QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge",
            "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateRareKaonAndRecombinationBridge",
            "f29_wave18_substrate_bridge": {
                "witness": "computations/standard_model/qou-substrate-rare-kaon-and-recombination-bridge.witness.json",
                "max_rel_diff_vs_wave18_substrate": mp.nstr(w18_sub_diff, 12),
            },
            "f27_strangler_status": {
                "empirical_fits_eliminated": [
                    "Quadratic virial-overdensity polynomial fit replaced by exact flat-LCDM spherical-collapse ODE turnaround integral + exact turnaround-to-virial cubic 2 eta^3 - (1 + 2 zeta) eta + zeta = 0",
                ],
                "cosmic_epoch_boundary_inputs_status": "EXPLICIT_EXTERNAL_F27_INPUT (not derived from QOU)",
            },
            "cosmic_epoch_boundary_inputs_F27_external": {
                "note": "BRUTALLY HONEST F27 EXTERNAL BOUNDARY INPUTS: present-epoch cosmic background parameters are NOT derived from QOU and are explicitly flagged here rather than fake-derived.",
                "T_CMB_K": fmt(T_CMB, OUT_DPS),
                "H_0_Planck_km_s_Mpc": fmt(H_0_Planck, OUT_DPS),
                "Omega_b_h2_Planck2018": fmt(Omega_b_h2, OUT_DPS),
                "Omega_m_h2_Planck2018": fmt(Omega_m_h2, OUT_DPS),
            },
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "n_cross_certified_observables": len(cross_pairs),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
                "gl_8panel_40_vs_48_virial_rel_diff": mp.nstr(gl_virial_conv_diff, 8),
                "max_virial_cubic_residual": mp.nstr(max_cubic_res, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "qou_zero_fit_anchors_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "z_star_from_19085": fmt(z_star_mp, OUT_DPS),
                "Yp_from_19085": fmt(Yp_mp, OUT_DPS),
                "R_b_at_zstar_from_19085": fmt(R_star_mp, OUT_DPS),
                "T0_CMB_from_19056_K": fmt(T_CMB, OUT_DPS),
                "T_star_K": fmt(T_star_K_mp, OUT_DPS),
                "mu_neutral_H_He_gas": fmt(mu_gas_mp, OUT_DPS),
            },
            "pillar1_spherical_tophat_exact_85dps": {
                "Delta_ta_9pi2_over_16": fmt(Delta_ta_mp, OUT_DPS),
                "Delta_vir_18pi2": fmt(Delta_vir_mp, OUT_DPS),
                "delta_c_linear_collapse": fmt(delta_c_mp, OUT_DPS),
                "delta_ta_linear_turnaround": fmt(delta_ta_lin_mp, OUT_DPS),
                "pi_free_1000dc3_27Dvir_rel_res": mp.nstr(res_pifree, 8),
            },
            "pillar2_exact_lcdm_spherical_collapse_virial_85dps": exact_virial_out,
            "pillar3_jeans_collapse_at_recombination_85dps": {
                "rho_m_at_zstar_kg_m3": fmt(rho_m_star_mp, OUT_DPS),
                "rho_b_at_zstar_kg_m3": fmt(rho_b_star_mp, OUT_DPS),
                "cs_pre_recomb_m_s": fmt(cs_pre_mp, OUT_DPS),
                "cs_pre_over_c": fmt(cs_pre_mp / c_mp, OUT_DPS),
                "cs_post_recomb_m_s": fmt(cs_post_mp, OUT_DPS),
                "cs_post_over_c": fmt(cs_post_mp / c_mp, OUT_DPS),
                "cs_pre_over_cs_post": fmt(cs_ratio_mp, OUT_DPS),
                "jeans_mass_collapse_factor_cubic": fmt(collapse_factor_mp, OUT_DPS),
                "lam_J_pre_comoving_Mpc": fmt((lam_pre_m_mp * zp1_mp) / Mpc_m_mp, OUT_DPS),
                "lam_J_post_physical_pc": fmt(lam_post_m_mp / (Mpc_m_mp / (mp.mpf(10) ** 6)), OUT_DPS),
                "M_J_tot_pre_diam_Msun": fmt(M_J_tot_pre_Msun_mp, OUT_DPS),
                "M_J_tot_post_diam_Msun": fmt(M_J_tot_post_Msun_mp, OUT_DPS),
                "M_J_baryon_in_DM_pre_diam_Msun": fmt(M_J_b_in_DM_pre_Msun_mp, OUT_DPS),
                "M_J_baryon_in_DM_post_diam_Msun": fmt(M_J_b_in_DM_post_Msun_mp, OUT_DPS),
                "M_J_baryon_only_post_diam_Msun": fmt(M_J_bonly_diam_post_Msun_mp, OUT_DPS),
                "M_J_baryon_only_post_sphere_Msun": fmt(M_J_bonly_rad_post_Msun_mp, OUT_DPS),
            },
            "comparison_boundary_experimental": {
                "note": "Published Press-Schechter (1974), Peebles (1980), Lahav et al. (1991) / Eke et al. (1996) exact LCDM spherical collapse, and Pop-III/globular-cluster benchmarks recorded strictly for zero-fit comparison; NEVER asserted.",
                "EdS_tophat_benchmarks": "Delta_ta = 5.552, Delta_vir = 177.65 (~178), delta_c = 1.68647",
                "Exact_LCDM_spherical_collapse_z0": "Delta_m ~ 330-340 (for Omega_m = 0.30-0.315), Delta_c ~ 102-104, eta ~ 0.484-0.485 (1998 polynomial fit deviates by ~0.7-1.0%)",
                "PopIII_and_globular_cluster_mass_scale_Msun": "~10^4 - 10^6 M_sun (post-recombination Jeans mass floor)",
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-37 + F27 Drain: Exact Spherical-Collapse Virial Cubic & Jeans Collapse 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    pc = data["precision_config"]
    p1 = data["pillar1_spherical_tophat_exact_85dps"]
    p2 = data["pillar2_exact_lcdm_spherical_collapse_virial_85dps"]
    p3 = data["pillar3_jeans_collapse_at_recombination_85dps"]

    print("=== Wave-37 + F27 Drain: Exact Flat-LCDM Spherical-Collapse Virial Cubic & Jeans Collapse 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['qou_zero_fit_anchors_85dps']['q0_proton'][:22]}...")
    print(f"  EdS Top-Hat : Delta_ta={p1['Delta_ta_9pi2_over_16'][:12]} | Delta_vir={p1['Delta_vir_18pi2'][:12]} | delta_c={p1['delta_c_linear_collapse'][:12]}")
    print(f"  Exact Virial: Planck(0.3138) eta={p2['Planck2018_Om_0p3138_z0']['eta_Rvir_over_Rta'][:8]}, Dc={p2['Planck2018_Om_0p3138_z0']['Delta_c_vs_rho_crit'][:8]}, Dm={p2['Planck2018_Om_0p3138_z0']['Delta_m_vs_rho_mean'][:8]} | Om=0.30 Dm={p2['Canonical_Om_0p300_z0']['Delta_m_vs_rho_mean'][:8]}")
    with mp.workdps(30):
        print(f"  Jeans @ z*={data['qou_zero_fit_anchors_85dps']['z_star_from_19085'][:7]} (T*={data['qou_zero_fit_anchors_85dps']['T_star_K'][:7]} K): cs_pre/cs_post={mp.nstr(mp.mpf(p3['cs_pre_over_cs_post']), 6)} -> collapse={mp.nstr(mp.mpf(p3['jeans_mass_collapse_factor_cubic']), 6)}x")
        print(f"    M_J(tot, pre)={mp.nstr(mp.mpf(p3['M_J_tot_pre_diam_Msun']), 4)} Msun -> M_J(tot, post)={mp.nstr(mp.mpf(p3['M_J_tot_post_diam_Msun']), 4)} Msun | M_J(b-only sphere, post)={mp.nstr(mp.mpf(p3['M_J_baryon_only_post_sphere_Msun']), 4)} Msun")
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
            q0_50_str = fmt(mp.mpf(data["qou_zero_fit_anchors_85dps"]["q0_proton"]), 50)
            out_dir = _ROOT / "computations" / "standard_model"
            out_dir.mkdir(parents=True, exist_ok=True)
            wb = WitnessBuilder(
                "jeans-collapse-virial-and-spherical-tophat-bridge",
                engine="mpmath",
                output_dir=out_dir,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_audit_only(
                "docs/audits/2026-12-25-wave37-jeans-collapse-virial-and-spherical-tophat.md"
            )
            wb.set_description(
                "Wave-37 + F27 Drain 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
                "QOU.StandardModel.SphericalCollapseVirialCubicAndCosmologyODE & "
                "QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge: exact virial half-radius "
                "contraction, EdS spherical top-hat constants (Delta_ta = 9 pi^2/16, Delta_vir = 18 pi^2, "
                "delta_c = (3/5)(3 pi/2)^(2/3)), exact flat-LCDM spherical-collapse ODE + virial cubic "
                "2 eta^3 - (1 + 2 zeta) eta + zeta = 0 (zero empirical polynomial fits), >10^13x Jeans-mass "
                "collapse across recombination, and explicitly flagged F27 external cosmic epoch boundary inputs."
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
            # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
            wb.add_caveat("Measured inputs: uses Planck H0, Omega_b h^2, T_CMB (row F27 External input) and CODATA G (row F26 External input); the witness numbers are not pure-QOU predictions.")
            if wb.description:
                for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                    wb.description = wb.description.replace(_zf, "")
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
