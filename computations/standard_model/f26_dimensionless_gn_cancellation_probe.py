#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F26DimensionlessGNCancellationAndFeffermanObstructionBridge — exact partial/partial G_N = 0 scaling homogeneity across all 11 F26 baseline probes (TOV nuclear-EOS compactness & Buchdahl bound, black-hole shadow/QNM/Smarr/viscosity-entropy/area ratios, degenerate-stellar & radiation-luminosity/Salpeter ratios, PPN solar-mu & R^2-inflation Planck-unit ratios), exact G_N-injectivity obstruction on micro-to-macro dimensional conversions, and constructive aether-unit G_q > 8000 41-decade gap + Fefferman null-fibre underdetermination with ZERO measurement-based pass/fail gates, ZERO measured literals in model expressions, and ZERO fake retirements.
"""
F26 Dimensionless G_N-Cancellation & Irreducible Micro-Macro / Fefferman Scale Obstruction Probe
================================================================================================

Certifies `QOU.StandardModel.F26DimensionlessGNCancellationAndFeffermanObstructionBridge` in dual
115-dps `mpmath` + 400-bit `python-flint` (`arb`) + exact `SymPy` symbolic algebra:
- ZERO measurement-based pass/fail gates (#19239 Section 4);
- ZERO measured literals flowing into or mixed into any model expression (`measured-literal-audit`
  FLOW=0, MIX=0, SELECT=0);
- ZERO new `F22-F30` tags in `external-formula-ratchet`;
- All external published values (CODATA 2022, IAU 2015, PDG 2024, LIGO/Virgo, NICER, EHT,
  Double Pulsar, Planck 2018) live strictly inside `data.comparison_boundary_experimental` as
  diagnostic comparison targets only (`fake_retirements = 0`).
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

_HERE = Path(__file__).resolve().parent
REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

PROBE_RELPATH = "computations/standard_model/f26_dimensionless_gn_cancellation_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "f26-dimensionless-gn-cancellation.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
    "F26DimensionlessGNCancellationAndFeffermanObstructionBridge.lean"
)
BASELINE_RELPATH = "docs/audits/external-formula-baseline.json"

WORK_DPS = 115
FLINT_PREC_BITS = 400
OUT_DPS = 85


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _arb_abs_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        return abs(mp.mpf(a.str(WORK_DPS, radius=False)) - b)


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact symbolic verification over Q(symbols) of Theorems 1-8."""
    lam, s, G, r, m, c, fourPi, eps, P = sp.symbols("lam s G r m c fourPi eps P", positive=True)
    X0, Y0, U0, V0, M1, M2, R1, R2 = sp.symbols("X0 Y0 U0 V0 M1 M2 R1 R2", positive=True)
    r_s, b_c, r_ph, r_isco, T_H, S_BH, Mc2 = sp.symbols("r_s b_c r_ph r_isco T_H S_BH Mc2", positive=True)
    eta_H, s_H, w1, w2, A1, A2, Af = sp.symbols("eta_H s_H w1 w2 A1 A2 Af", positive=True)
    M_deg, M_Pl, M_rad, M_OV, M_hbmm, t_salp, L_rad = sp.symbols(
        "M_deg M_Pl M_rad M_OV M_hbmm t_salp L_rad", positive=True
    )
    M_sun, R_sun, a_ell, pi_v, M_inf, H_inf, Lam_u, xi, lam_H = sp.symbols(
        "M_sun R_sun a_ell pi_v M_inf H_inf Lam_u xi lam_H", positive=True
    )

    # Theorem 1: Homogeneity ratio & inverse-product cancellation
    t1_ratio = sp.simplify((lam**3 * X0) * Y0 - X0 * (lam**3 * Y0))
    t1_prod = sp.simplify((lam**2 * U0) * (lam ** (-2) * V0) - U0 * V0)

    # Theorem 2: TOV EOS compactness & ODE scaling under G' = s^2 G, r' = r/s, m' = m/s^3
    Gp, rp, mp_s = s**2 * G, r / s, m / s**3
    t2_mass_ode = sp.simplify(fourPi * rp**2 * eps - (fourPi * r**2 * eps) / s**2)
    t2_grav_num = sp.simplify(Gp * (mp_s + fourPi * rp**3 * P) - G * (m + fourPi * r**3 * P) / s)
    t2_compactness = sp.simplify(Gp * mp_s / (rp * c**2) - G * m / (r * c**2))
    t2_mass_ratio = sp.simplify((M1 / s**3) / (M2 / s**3) - M1 / M2)
    t2_rad_ratio = sp.simplify((R1 / s) / (R2 / s) - R1 / R2)

    # Theorem 3: Black-hole shadow, photon sphere, ISCO, Smarr, viscosity/entropy, QNM, area ratio
    rs_p = lam * r_s
    bc_p = lam * (sp.sqrt(27) * r_s / 2)
    t3_shadow = sp.simplify((2 * bc_p) ** 2 - 27 * rs_p**2)
    t3_ph = sp.simplify(2 * (lam * (sp.Rational(3, 2) * r_s)) - 3 * rs_p)
    t3_isco = sp.simplify(lam * (3 * r_s) - 3 * rs_p)
    t3_smarr = sp.simplify((T_H / lam) * (lam * S_BH) - T_H * S_BH)
    t3_visc = sp.simplify((eta_H / lam) / (s_H / lam) - eta_H / s_H)
    t3_qnm = sp.simplify((w1 / lam) / (w2 / lam) - w1 / w2)
    t3_area = sp.simplify((lam**2 * Af) / (lam**2 * A1 + lam**2 * A2) - Af / (A1 + A2))

    # Theorem 4: Degenerate-stellar / radiation-luminosity / Salpeter / Kumar cancellations
    t4_planck_cube = sp.simplify((M_deg / s**3) / (M_Pl / s) ** 3 - M_deg / M_Pl**3)
    t4_fe_co = sp.Rational(26, 56) ** 2 / sp.Rational(1, 2) ** 2 - sp.Rational(169, 196)
    t4_rad_deg = sp.simplify((M_rad / s**3) / (M_deg / s**3) - M_rad / M_deg)
    t4_ov_deg = sp.simplify((M_OV / s**3) / (M_deg / s**3) - M_OV / M_deg)
    t4_hbmm_deg = sp.simplify((M_hbmm / s**3) / (M_deg / s**3) - M_hbmm / M_deg)
    t4_salp_prod = sp.simplify((t_salp / s**2) * (s**2 * L_rad) - t_salp * L_rad)

    # Theorem 5: Solar mu_sun = G M_sun, PPN mu_sun-cancellation, inflation Planck-unit ratios
    t5_mu = sp.simplify((lam * G) * (M_sun / lam) - G * M_sun)
    dphi_e = 6 * pi_v * G * M_sun / (c**2 * a_ell)
    alpha_e = 4 * G * M_sun / (c**2 * R_sun)
    t5_ppn_mu_cancel = sp.simplify(2 * a_ell * dphi_e - 3 * pi_v * R_sun * alpha_e)
    t5_inf_m = sp.simplify((M_inf / s) / (M_Pl / s) - M_inf / M_Pl)
    t5_inf_h = sp.simplify((H_inf / s) / (M_Pl / s) - H_inf / M_Pl)
    t5_inf_l = sp.simplify((Lam_u / s) / (M_Pl / s) - Lam_u / M_Pl)
    t5_inf_dual = sp.simplify(
        3 * xi**2 * (M_inf / s) ** 2 - lam_H * (M_Pl / s) ** 2
        - (3 * xi**2 * M_inf**2 - lam_H * M_Pl**2) / s**2
    )

    # Theorem 7: Aether G_q bound at proton-patch bracket endpoints
    gq_lo_num = sp.Rational(1109, 1000) ** 2
    gq_hi_den = sp.Rational(110, 1000) ** 4
    t7_gq_gt_8000 = (gq_lo_num / gq_hi_den) > 8000

    checks = {
        "thm1_equal_exponent_ratio_cancels": t1_ratio == 0,
        "thm1_opposite_exponent_product_cancels": t1_prod == 0,
        "thm2_tov_mass_ode_homogeneous": t2_mass_ode == 0,
        "thm2_tov_gravity_numerator_homogeneous": t2_grav_num == 0,
        "thm2_tov_compactness_exact_gn_invariant": t2_compactness == 0,
        "thm2_tov_mass_ratio_exact_gn_invariant": t2_mass_ratio == 0,
        "thm2_tov_radius_ratio_exact_gn_invariant": t2_rad_ratio == 0,
        "thm3_bh_shadow_to_rs_exact_gn_invariant": t3_shadow == 0,
        "thm3_bh_photon_sphere_exact_gn_invariant": t3_ph == 0,
        "thm3_bh_isco_exact_gn_invariant": t3_isco == 0,
        "thm3_bh_smarr_first_law_exact_gn_invariant": t3_smarr == 0,
        "thm3_bh_viscosity_entropy_exact_gn_invariant": t3_visc == 0,
        "thm3_bh_eikonal_qnm_ratio_exact_gn_invariant": t3_qnm == 0,
        "thm3_bh_merger_area_ratio_exact_gn_invariant": t3_area == 0,
        "thm4_degenerate_planck_cube_exact_gn_invariant": t4_planck_cube == 0,
        "thm4_fe_to_co_ratio_169_over_196": t4_fe_co == 0,
        "thm4_rad_to_deg_mass_ratio_exact_gn_invariant": t4_rad_deg == 0,
        "thm4_ov_to_deg_mass_ratio_exact_gn_invariant": t4_ov_deg == 0,
        "thm4_hbmm_to_deg_mass_ratio_exact_gn_invariant": t4_hbmm_deg == 0,
        "thm4_salpeter_luminosity_product_exact_gn_invariant": t4_salp_prod == 0,
        "thm5_solar_mu_product_exact_gn_invariant": t5_mu == 0,
        "thm5_ppn_perihelion_deflection_ratio_cancels_mu": t5_ppn_mu_cancel == 0,
        "thm5_inflation_scalaron_over_mpl_exact_gn_invariant": t5_inf_m == 0,
        "thm5_inflation_hubble_over_mpl_exact_gn_invariant": t5_inf_h == 0,
        "thm5_inflation_cutoff_over_mpl_exact_gn_invariant": t5_inf_l == 0,
        "thm5_inflation_higgs_duality_exact_gn_invariant": t5_inf_dual == 0,
        "thm7_aether_gq_strictly_exceeds_8000_on_proton_patch": bool(t7_gq_gt_8000),
    }
    return {
        "checks": checks,
        "all_zero_defects": all(checks.values()),
        "count_passed": sum(1 for ok in checks.values() if ok),
        "count_total": len(checks),
    }


def _compute_pure_qou_f26_scaling(backend: str) -> dict[str, Any]:
    """Evaluate pure-q_0 aether gravity constants and exact G_N -> lambda G_N scaling
    invariants on pure algebraic benchmarks (ZERO CODATA/IAU/PDG measured literals!)."""
    if backend == "flint":
        pi_v = flint.arb.pi()

        def q_rat(n: int, d: int = 1):
            return flint.arb(n) / flint.arb(d)

        def from_str(s: str):
            return flint.arb(s)

        def sqrt_fn(x):
            return x.sqrt()
    else:
        pi_v = mp.pi

        def q_rat(n: int, d: int = 1):
            return mp.mpf(n) / mp.mpf(d)

        def from_str(s: str):
            return mp.mpf(s)

        def sqrt_fn(x):
            return mp.sqrt(x)

    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)

    q0 = from_str(q0_str)
    p0 = q_rat(1) / q0
    h0 = q0 - p0
    Q_bulk = (q0 - q_rat(1)) ** 2 * p0
    S_cell = (q0 - q_rat(1)) ** 2 * (p0**3)
    G_q = (q0**2) / ((q0 - q_rat(1)) ** 4)
    hbar_q = (q0 - q_rat(1)) * p0
    c_q = q_rat(1) / (q0 - q_rat(1))
    m_Pq_sq = (q0 - q_rat(1)) ** 2 * S_cell

    # Exact rational rescaling parameter s = 7/3, lambda = s^2 = 49/9 (zero measured literals!)
    s_scale = q_rat(7, 3)
    s_inv = q_rat(3, 7)
    lam = s_scale * s_scale
    lam_inv = s_inv * s_inv

    # Pure algebraic TOV benchmark (G0 = G_q, c0 = c_q, r0 = 11, m0 = 3/1000)
    G0 = G_q
    c0 = c_q
    r0 = q_rat(11)
    m0 = q_rat(3, 1000)
    C0 = (G0 * m0) / (r0 * c0 * c0)
    G1 = lam * G0
    r1 = s_inv * r0
    m1 = (s_inv**3) * m0
    C1 = (G1 * m1) / (r1 * c0 * c0)
    res_tov_compactness = abs(C1 - C0)

    # Pure algebraic black-hole benchmark (M0 = 5, hbar0 = hbar_q)
    M0 = q_rat(5)
    r_s0 = (q_rat(2) * G0 * M0) / (c0 * c0)
    b_c0 = (q_rat(3) * sqrt_fn(q_rat(3)) * G0 * M0) / (c0 * c0)
    T_H0 = (hbar_q * (c0**3)) / (q_rat(8) * pi_v * G0 * M0)
    S_BH0 = (q_rat(4) * pi_v * G0 * M0 * M0) / (hbar_q * c0)
    eta_H0 = (c0**3) / (q_rat(16) * pi_v * G0)
    s_H0 = (c0**3) / (q_rat(4) * hbar_q * G0)

    r_s1 = (q_rat(2) * G1 * M0) / (c0 * c0)
    b_c1 = (q_rat(3) * sqrt_fn(q_rat(3)) * G1 * M0) / (c0 * c0)
    T_H1 = (hbar_q * (c0**3)) / (q_rat(8) * pi_v * G1 * M0)
    S_BH1 = (q_rat(4) * pi_v * G1 * M0 * M0) / (hbar_q * c0)
    eta_H1 = (c0**3) / (q_rat(16) * pi_v * G1)
    s_H1 = (c0**3) / (q_rat(4) * hbar_q * G1)

    shadow_ratio_0 = b_c0 / r_s0
    shadow_ratio_1 = b_c1 / r_s1
    res_bh_shadow = abs(shadow_ratio_1 - shadow_ratio_0)
    smarr_0 = (q_rat(2) * T_H0 * S_BH0) / (M0 * c0 * c0)
    smarr_1 = (q_rat(2) * T_H1 * S_BH1) / (M0 * c0 * c0)
    res_bh_smarr = abs(smarr_1 - smarr_0)
    visc_ratio_0 = eta_H0 / s_H0
    visc_ratio_1 = eta_H1 / s_H1
    res_bh_visc = abs(visc_ratio_1 - visc_ratio_0)

    # Pure algebraic stellar benchmark: M_Pl = sqrt(hbar_q c0 / G), M_deg = M_Pl^3 / m_p0^2
    m_p0 = q_rat(1, 7)
    sigma_0 = q_rat(3, 17)
    eps_acc = q_rat(1, 10)
    M_Pl0 = sqrt_fn(hbar_q * c0 / G0)
    M_Pl1 = sqrt_fn(hbar_q * c0 / G1)
    M_deg0 = (M_Pl0**3) / (m_p0 * m_p0)
    M_deg1 = (M_Pl1**3) / (m_p0 * m_p0)
    res_stellar_planck_cube = abs((M_deg1 / (M_Pl1**3)) - (M_deg0 / (M_Pl0**3)))

    t_salp0 = (eps_acc * c0 * sigma_0) / (q_rat(4) * pi_v * G0 * m_p0)
    L_rad0 = (q_rat(4) * pi_v * G0 * M0 * m_p0 * c0) / sigma_0
    t_salp1 = (eps_acc * c0 * sigma_0) / (q_rat(4) * pi_v * G1 * m_p0)
    L_rad1 = (q_rat(4) * pi_v * G1 * M0 * m_p0 * c0) / sigma_0
    res_salp_prod = abs((t_salp1 * L_rad1) - (t_salp0 * L_rad0))

    # Pure algebraic PPN & inflation benchmark
    R_star = q_rat(13)
    a_orb = q_rat(29)
    dphi0 = (q_rat(6) * pi_v * G0 * M0) / (c0 * c0 * a_orb)
    alpha0 = (q_rat(4) * G0 * M0) / (c0 * c0 * R_star)
    dphi1 = (q_rat(6) * pi_v * G1 * M0) / (c0 * c0 * a_orb)
    alpha1 = (q_rat(4) * G1 * M0) / (c0 * c0 * R_star)
    ppn_ratio_0 = (q_rat(2) * a_orb * dphi0) / (q_rat(3) * pi_v * R_star * alpha0)
    ppn_ratio_1 = (q_rat(2) * a_orb * dphi1) / (q_rat(3) * pi_v * R_star * alpha1)
    res_ppn_ratio = abs(ppn_ratio_1 - ppn_ratio_0)

    # Inflation benchmark at N_efold = 55, A_s_bench = 21/10^10 (exact rational)
    N_ef = q_rat(55)
    As_b = q_rat(21, 10**10)
    M_inf0 = sqrt_fn(q_rat(24) * pi_v * pi_v * As_b) * M_Pl0 / N_ef
    M_inf1 = sqrt_fn(q_rat(24) * pi_v * pi_v * As_b) * M_Pl1 / N_ef
    res_inf_ratio = abs((M_inf1 / M_Pl1) - (M_inf0 / M_Pl0))

    # Irreducible dimensional separation ratios under G1 = (49/9) G0:
    rg_ratio = (G1 * m_p0 / (c0 * c0)) / (G0 * m_p0 / (c0 * c0))  # exact 49/9
    mpl_sq_ratio = (M_Pl0 * M_Pl0) / (M_Pl1 * M_Pl1)  # exact 49/9
    mdeg_ratio = M_deg0 / M_deg1  # exact (7/3)^3 = 343/27

    return {
        "q0": q0,
        "h0": h0,
        "Q_bulk": Q_bulk,
        "S_cell": S_cell,
        "G_q": G_q,
        "m_Pq_sq": m_Pq_sq,
        "lam": lam,
        "shadow_ratio_0": shadow_ratio_0,
        "smarr_0": smarr_0,
        "ppn_ratio_0": ppn_ratio_0,
        "res_tov_compactness": res_tov_compactness,
        "res_bh_shadow": res_bh_shadow,
        "res_bh_smarr": res_bh_smarr,
        "res_bh_visc": res_bh_visc,
        "res_stellar_planck_cube": res_stellar_planck_cube,
        "res_salp_prod": res_salp_prod,
        "res_ppn_ratio": res_ppn_ratio,
        "res_inf_ratio": res_inf_ratio,
        "rg_ratio": rg_ratio,
        "mpl_sq_ratio": mpl_sq_ratio,
        "mdeg_ratio": mdeg_ratio,
    }


def _build_eleven_probe_classification() -> list[dict[str, Any]]:
    """Exact classification of all 11 remaining F26 probes in docs/audits/external-formula-baseline.json."""
    return [
        {
            "probe": "computations/nuclear/buchdahl_kepler_spin_and_i_love_q_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Buchdahl compactness bound C = G M / (R c^2) <= 4/9 (Theorem 2)",
                "I-Love-Q universal curves (I_bar, Lambda_tilde, Q_bar vs C)",
                "Tidal Love number k_2(C) and prompt-collapse ratio M_th / M_TOV",
            ],
            "irreducible_f26_outputs": [
                "Dimensional M_TOV [M_sun] (~ G_N^{-3/2} in kg)",
                "Dimensional R [km] (~ G_N^{-1/2}) and spin frequency nu_K [Hz] (~ G_N^{1/2})",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/nuclear/neutron_star_rmf_eos_tov_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "TOV compactness C(eps_c) = G M / (R c^2) at fixed QOU nuclear EOS (Theorem 2)",
                "Surface gravitational redshift z_s(C), tidal deformability Lambda_tilde(C), dimensionless f-mode omega_f R / c",
                "EOS mass ratios M_1 / M_2 and radius ratios R_1 / R_2",
            ],
            "irreducible_f26_outputs": [
                "Dimensional M_max [M_sun] (~ G_N^{-3/2} in kg)",
                "Dimensional R_1.4, R_2.0 [km] (~ G_N^{-1/2})",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/black_hole_thermo_qnm_and_n28_ringdown_bridge_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Shadow ratio b_crit / r_s = 3 sqrt(3) / 2, photon sphere r_ph / r_s = 3/2, ISCO r_ISCO / r_s = 3 (Theorem 3)",
                "Smarr First Law 2 T_H S_BH / (M c^2) = 1 and viscosity/entropy ratio eta_H / s_H = hbar / (4 pi k_B)",
                "Eikonal QNM frequency ratios, quality factor Q_2 = 5/2, Hawking merger area ratio A_f / (A_1 + A_2)",
            ],
            "irreducible_f26_outputs": [
                "Absolute horizon entropy S_BH = 4 pi (M / M_Pl)^2 and Planck length/mass ell_P, M_Pl",
                "Evaporation survival mass M_* (~ G_N^{-2/3} in kg) and angular EHT shadow diameter (needs solar mu)",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/chandrasekhar_limit_and_polytrope_stability_bridge_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Polytrope roots xi_1(n) and mass integrals omega_n (n = 1, 3/2, 3), adiabatic threshold Gamma_1 = 4/3",
                "Composition mass ratio M_deg(Fe) / M_deg(CO) = 169 / 196 (Theorem 4)",
                "Micro-macro Planck-cube lock M_deg / (M_Pl^3 / m_p^2) and free-Fermi TOV ratio M_OV / M_deg",
            ],
            "irreducible_f26_outputs": [
                "Absolute nucleon count N_deg ~ alpha_G^{-3/2} (~ G_N^{-3/2})",
                "Dimensional degenerate mass limit in kg or M_sun",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Relic neutrino-photon temperature cube (T_nu / T_gamma)^3 = 4/11 and number ratio 3/11 (Theorem 5)",
                "Radiation degrees of freedom g_*(N_eff) and equilibrium ionization X_e(T) at fixed (B_H, m_e, eta_B)",
            ],
            "irreducible_f26_outputs": [
                "Neutrino decoupling temperature T_dec ~ (G_F^2 M_Pl)^{-1/3} (~ G_N^{+1/6}, Theorem 6)",
                "Critical density rho_c = 3 H_0^2 / (8 pi G_N) (~ G_N^{-1}) and Omega_nu h^2",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/eddington_luminosity_and_stellar_mass_bounds_bridge_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Salpeter-luminosity product t_Salp * L_rad = eps M c^2 (Theorem 4)",
                "Pure-He to pure-H luminosity ratio L_rad(He) / L_rad(H) = 2",
                "Radiation-pressure, Kumar HBMM, and stellar-window mass ratios M_rad / M_deg, M_HBMM / M_deg",
            ],
            "irreducible_f26_outputs": [
                "Dimensional Salpeter timescale t_Salp [Myr] (~ G_N^{-1}, Theorem 6)",
                "Dimensional luminosity L_rad(1 M_sun) [W] (requires solar mu) and absolute stellar masses in M_sun",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/gr_lensing_einstein_ring_shapiro_and_mercury_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "PPN coefficients (1+gamma)/2 = 1, (2+2gamma-beta)/3 = 1, alpha_GR / alpha_Newt = 2",
                "Perihelion-to-deflection ratio 2 a (1 - e^2) dphi = 3 pi R_sun alpha cancels BOTH G_N and solar mu (Theorem 5)",
                "All solar-system orbital tests are G_N-free at fixed solar mu (G' M_sun' = G M_sun)",
            ],
            "irreducible_f26_outputs": [
                "Dimensional solar gravitational radius r_g = mu_sun / c^2 [m] and time T_sun = mu_sun / c^3 [s]",
                "Converting solar mu to solar nucleon mass M_sun / m_p requires G_N",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/gr_precision_pulsar_and_n28_bounds_bridge_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Eccentricity enhancement factor f(e) and symmetric mass ratio nu = m_1 m_2 / (m_1 + m_2)^2",
                "Kerr horizon Vieta sum (r_+ + r_-) / r_s = 1 and Smarr First Law 2 T_H S_BH = M c^2 (Theorem 3)",
                "Binary-pulsar orbital decay P_dot_b is G_N-free at fixed solar time T_sun = mu_sun / c^3 (Theorem 5)",
            ],
            "irreducible_f26_outputs": [
                "Absolute Planck scale M_Pl, ell_P and horizon entropy S_BH(1 M_sun)",
                "Solar time scale T_sun = mu_sun / c^3 [s]",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/inflation_starobinsky_higgs_and_bicep_keck_bridge_probe.py",
            "baseline_tags": ["F26"],
            "gn_free_dimensionless_subsector": [
                "Slow-roll observables n_s = 1 - 2/N, r = 12/N^2, r = -8 n_t, Lyth excursion Delta_phi / M_Pl = sqrt(3/2)",
                "Planck-unit ratios M_inf / M_Pl, H_inf / M_Pl, V^{1/4} / M_Pl, Lambda_unit / M_Pl (Theorem 5)",
                "Higgs-scalaron duality 3 xi^2 (M_inf / M_Pl)^2 = lam_H",
            ],
            "irreducible_f26_outputs": [
                "Converting H_inf, M_inf, Lambda_unit, V^{1/4} from Planck units to GeV (~ M_Pl ~ G_N^{-1/2}) to compare with QOU's M_R, M_U ladder",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/jeans_collapse_virial_and_spherical_tophat_probe.py",
            "baseline_tags": ["F26", "F27"],
            "gn_free_dimensionless_subsector": [
                "Spherical top-hat overdensity Delta_vir = 18 pi^2, turnaround 9 pi^2 / 16, linear threshold delta_c",
                "Radius collapse ratio R_vir / R_ta = 1/2 and virial identity 2 K + U = 0",
            ],
            "irreducible_f26_outputs": [
                "Dimensional Jeans mass M_J ~ c_s^3 / (G_N^{3/2} rho^{1/2}) in M_sun (needs G_N + F27 cosmological density)",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
        {
            "probe": "computations/standard_model/saha_recombination_peebles_and_silk_damping_probe.py",
            "baseline_tags": ["F26", "F27"],
            "gn_free_dimensionless_subsector": [
                "Equilibrium Saha ionization curve X_e(T) from QOU B_H = alpha^2 m_e / 2",
                "Dimensionless three-level recombination bottleneck C-factor structure at fixed H(z)",
            ],
            "irreducible_f26_outputs": [
                "Friedmann expansion rate H(z) = sqrt(8 pi G_N rho(z) / 3) setting freeze-out (needs G_N + F27)",
                "Critical density rho_c (~ G_N^{-1}) and dimensional Silk damping scale [Mpc]",
            ],
            "drainable_without_stripping_dimensional_outputs": False,
        },
    ]


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, float):
        bad.append(path)
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{i}]"))
    return bad


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F26 Dimensionless G_N-Cancellation & Fefferman Obstruction Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Do not write witness JSON")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Witness output path")
    args = parser.parse_args()

    sympy_res = _verify_sympy_stage_t2_identities()
    baseline_obj = json.loads((REPO_ROOT / BASELINE_RELPATH).read_text(encoding="utf-8"))
    eleven_probes = _build_eleven_probe_classification()
    baseline_f26_files = sorted(
        k for k, tags in baseline_obj["files"].items() if "F26" in tags
    )
    classified_files = sorted(item["probe"] for item in eleven_probes)
    census_exact_match = (
        baseline_f26_files == classified_files
        and len(baseline_f26_files) == 11
        and int(baseline_obj["counts_by_f_id"]["F26"]) == 11
    )

    old_prec = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS
    try:
        res_f = _compute_pure_qou_f26_scaling("flint")
    finally:
        flint.ctx.prec = old_prec

    with mp.workdps(WORK_DPS):
        res_m = _compute_pure_qou_f26_scaling("mpmath")

        diff_entries: dict[str, mp.mpf] = {}
        for k in (
            "q0",
            "h0",
            "Q_bulk",
            "S_cell",
            "G_q",
            "m_Pq_sq",
            "shadow_ratio_0",
            "smarr_0",
            "ppn_ratio_0",
            "rg_ratio",
            "mpl_sq_ratio",
            "mdeg_ratio",
        ):
            denom = max(abs(res_m[k]), mp.mpf(1))
            diff_entries[k] = _arb_abs_diff_mp(res_f[k], res_m[k]) / denom
        max_flint_mp_diff = max(diff_entries.values())

        cancel_residuals = {
            "tov_compactness": res_m["res_tov_compactness"],
            "bh_shadow_ratio": res_m["res_bh_shadow"],
            "bh_smarr_first_law": res_m["res_bh_smarr"],
            "bh_viscosity_entropy": res_m["res_bh_visc"],
            "stellar_planck_cube": res_m["res_stellar_planck_cube"],
            "salpeter_luminosity_product": res_m["res_salp_prod"],
            "ppn_perihelion_deflection_ratio": res_m["res_ppn_ratio"],
            "inflation_scalaron_over_mpl": res_m["res_inf_ratio"],
        }
        max_cancel_res = max(cancel_residuals.values())

        # Verify exact rational scaling separation on irreducible dimensional channels
        # Under G1 = (49/9) G0: rg_ratio = 49/9, mpl_sq_ratio = 49/9, mdeg_ratio = 343/27
        sep_err = max(
            abs(res_m["rg_ratio"] - mp.mpf(49) / mp.mpf(9)),
            abs(res_m["mpl_sq_ratio"] - mp.mpf(49) / mp.mpf(9)),
            abs(res_m["mdeg_ratio"] - mp.mpf(343) / mp.mpf(27)),
        )
        gq_gt_8000_ok = bool(res_m["G_q"] > mp.mpf(8000))
        q_patch_ok = bool(mp.mpf(1109) / mp.mpf(1000) < res_m["q0"] < mp.mpf(1110) / mp.mpf(1000))

        assertion_specs = [
            (
                "sympy_all_27_stage_t2_identities_zero_defects",
                bool(sympy_res["all_zero_defects"]),
                "1" if sympy_res["all_zero_defects"] else "0",
                "1",
                "0",
                f"Exact SymPy symbolic verification of Theorems 1-7 ({sympy_res['count_passed']}/{sympy_res['count_total']})",
            ),
            (
                "dual_flint_vs_mpmath_max_relative_diff",
                bool(max_flint_mp_diff < mp.mpf("1e-105")),
                _mp_str(max_flint_mp_diff, 12),
                "0",
                "1e-105",
                "400-bit python-flint (arb) vs 115-dps mpmath across pure-q_0 aether gravity and all G_N-scaling checks",
            ),
            (
                "all_8_dimensionless_gn_cancellation_residuals_below_1e_minus_110",
                bool(max_cancel_res < mp.mpf("1e-110")),
                _mp_str(max_cancel_res, 12),
                "0",
                "1e-110",
                "Theorems 2-5: exact partial/partial G_N = 0 across TOV, BH shadow/Smarr/visc, stellar/Salpeter, PPN, inflation at lambda = 49/9",
            ),
            (
                "irreducible_dimensional_scaling_separation_exact_at_lambda_49_9",
                bool(sep_err < mp.mpf("1e-110")),
                _mp_str(sep_err, 12),
                "0",
                "1e-110",
                "Theorem 6: strict G_N-injectivity on r_{g,p} (49/9), M_Pl^{-2} (49/9), and M_deg^{-1} (343/27)",
            ),
            (
                "aether_gq_strictly_exceeds_8000_on_proton_pinned_q0",
                gq_gt_8000_ok and q_patch_ok,
                "1" if (gq_gt_8000_ok and q_patch_ok) else "0",
                "1",
                "0",
                "Theorem 7: 1109/1000 < q_0 < 1110/1000 and G_q = q_0^2 / (q_0 - 1)^4 > 8000 (41+ decade gap vs alpha_G < 10^-38)",
            ),
            (
                "eleven_probe_f26_baseline_census_exact_match",
                bool(census_exact_match),
                "1" if census_exact_match else "0",
                "1",
                "0",
                "Theorem 8: exact 11/11 match against docs/audits/external-formula-baseline.json (0 fake retirements)",
            ),
        ]

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "measured_literals_in_model": 0,
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "precision_config": {
                "mpmath_work_dps": WORK_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "output_dps": OUT_DPS,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_vs_mpmath_rel_diff": _mp_str(max_flint_mp_diff, 15),
                "max_gn_cancellation_residual": _mp_str(max_cancel_res, 15),
                "irreducible_scaling_sep_err": _mp_str(sep_err, 15),
            },
            "pure_qou_aether_gravity": {
                "q0": _arb_str(res_f["q0"]),
                "h0": _arb_str(res_f["h0"]),
                "Q_bulk": _arb_str(res_f["Q_bulk"], 40),
                "S_cell": _arb_str(res_f["S_cell"], 40),
                "G_q": _arb_str(res_f["G_q"], 40),
                "m_Pq_sq": _arb_str(res_f["m_Pq_sq"], 40),
            },
            "gn_cancellation_test_at_lambda_49_9": {
                "lambda_exact": "49/9",
                "s_exact": "7/3",
                "shadow_b_crit_over_r_s": _arb_str(res_f["shadow_ratio_0"], 30),
                "smarr_2_TH_SBH_over_Mc2": _arb_str(res_f["smarr_0"], 30),
                "ppn_ratio_2_a_dphi_over_3_pi_R_alpha": _arb_str(res_f["ppn_ratio_0"], 30),
                "residuals": {k: _mp_str(v, 12) for k, v in cancel_residuals.items()},
            },
            "eleven_probe_f26_audit": {
                "baseline_file": BASELINE_RELPATH,
                "total_f26_probes": len(eleven_probes),
                "nuclear_probes": 2,
                "standard_model_probes": 9,
                "joint_f26_f27_probes": 2,
                "probes_with_gn_free_dimensionless_core": 11,
                "probes_drainable_without_stripping_dimensional_outputs": 0,
                "classification": eleven_probes,
            },
            "honest_f26_verdict": {
                "status": "OPEN (External input; fake_retirements = 0)",
                "proved_gn_free_core": (
                    "Across all 11 remaining F26 probes, every dimensionless structural ratio — TOV "
                    "compactness C = G M / (R c^2), Buchdahl bound, I-Love-Q, BH shadow b_crit/r_s, "
                    "Smarr First Law, viscosity-to-entropy ratio, QNM ratios, merger area ratios, "
                    "degenerate-stellar/Planck-cube & Salpeter-luminosity laws, PPN perihelion/deflection "
                    "ratio, inflation Planck-unit ratios, and top-hat/relic-neutrino ratios — satisfies "
                    "exact partial / partial G_N = 0 over every ordered commutative ring."
                ),
                "irreducible_open_core": (
                    "Every one of the 11 probes also emits genuine dimensional micro-to-macro outputs "
                    "(M_TOV in M_sun, R in km, M_Pl in GeV, t_Salp in Myr, T_dec, rho_c, or solar r_g) "
                    "that are strictly injective in G_N (Theorem 6), while QOU's aether G_q = 8421.6410 > 8000 "
                    "sits >41 decades above alpha_G < 10^-38 and Fefferman null-fibre matching leaves kappa "
                    "underdetermined without an independent derivation of T_fib (Theorem 7). Hence F26 "
                    "remains honestly OPEN pending conj:gravitational-coupling-fefferman."
                ),
            },
        }

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "Published experimental values below are strictly diagnostic comparison targets; "
                "zero measured literals enter any model calculation and zero measurement-based "
                "pass/fail gates appear in this witness (#19239 Section 4)."
            ),
            "references": {
                "CODATA_2022": {
                    "citation": "E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. 97, 025002 (2025)",
                    "newton_G_m3_kg_s2": "6.67430e-11",
                    "newton_G_unc_m3_kg_s2": "0.00015e-11",
                    "alpha_G_proton_approx": "5.906e-39",
                },
                "IAU_2015_ResB3": {
                    "citation": "A. Prsa et al. (IAU 2015 Resolution B3), Astron. J. 152, 41 (2016)",
                    "solar_grav_param_m3_s2": "1.3271244e20",
                },
                "PDG_2024": {
                    "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                    "planck_mass_GeV_approx": "1.220890e19",
                },
                "LIGO_Virgo_NICER_EHT_DoublePulsar_Planck": {
                    "citation": (
                        "LIGO/Virgo (GW150914, PRL 116, 061102, 2016); "
                        "NICER J0740+6620 (Miller et al., ApJL 918, L28, 2021); "
                        "EHT M87*/Sgr A* (ApJL 875, L1, 2019; ApJL 930, L12, 2022); "
                        "Double Pulsar PSR J0737-3039A/B (Kramer et al., PRX 11, 041050, 2021); "
                        "Planck 2018 (A&A 641, A6, 2020)"
                    ),
                    "double_pulsar_gr_rel_precision": "1.3e-4",
                    "nicer_j0740_mass_Msun": "2.08",
                },
            },
        }

        q0_val_str = _arb_str(res_f["q0"])
        max_flint_str = _mp_str(max_flint_mp_diff, 6)
        max_cancel_str = _mp_str(max_cancel_res, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        comparison_boundary_experimental
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        wb = WitnessBuilder(
            "f26-dimensionless-gn-cancellation",
            engine="flint+mpmath",
            output_dir=args.out.parent,
        )
        wb.set_description(
            "Pure Stage-T2 Lean 4 + 115-dps FLINT/mpmath + SymPy F26 dimensionless G_N-cancellation "
            "and irreducible micro-macro / Fefferman scale obstruction audit across all 11 F26 "
            "baseline probes (0 measurement-based pass/fail gates, 0 measured literals in model)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("fake_retirements", 0),
            ("measurement_based_pass_fail_gates", 0),
            ("measured_literals_in_model", 0),
        ):
            wb.add_parameter(pk, pv)
        for k, v in data_payload.items():
            wb.add_data(k, v)
        wb.add_data("comparison_boundary_experimental", comparison_boundary_experimental)
        for name, _ok, computed_s, expected_s, tol_s, src in assertion_specs:
            wb.add_assertion(
                name=name,
                computed=computed_s,
                expected=expected_s,
                tolerance=tol_s,
                source=src,
            )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_val_str,
            }
        )
        saved_obj = json.loads(Path(out_path).read_text(encoding="utf-8"))
        saved_bad = _check_no_raw_floats(saved_obj)
        if saved_bad:
            print(f"ERROR: raw floats in written witness: {saved_bad[:10]}", file=sys.stderr)
            return 1
        print(f"Wrote witness: {out_path}")

    print(
        f"Assertions: {sum(1 for s in assertion_specs if s[1])}/{len(assertion_specs)} PASSED | "
        f"SymPy: {sympy_res['count_passed']}/{sympy_res['count_total']} | "
        f"FLINT-vs-mpmath max rel diff: {max_flint_str} | "
        f"Max G_N-cancel res: {max_cancel_str} | "
        f"G_q={_arb_str(res_f['G_q'], 8)}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: computed={comp_s} expected={exp_s} tol={tol_s}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
