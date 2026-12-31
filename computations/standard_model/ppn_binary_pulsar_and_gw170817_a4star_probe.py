#!/usr/bin/env python3
"""Post-Newtonian Precision Gravity (PPN), Binary-Pulsar Quadrupole Decay
(PSR B1913+16, Double Pulsar PSR J0737-3039A/B), & GW170817 Graviton-Speed /
4D A_4* Lattice Dispersion Bounds (Zero-Fit, 115/85-dps Dual-Engine Witness).

Certifies at 384-bit (~115-dps) python-flint `arb` ball arithmetic cross-checked
against 115-dps `mpmath` inside `with mp.workdps(115):` (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero
fitted parameters, `selected = "none"`, `fake_retirements = 0`) plus exact
SymPy verification:
  1. All Stage-T2 algebraic identities formalized in
     `QOU/Gravity/PPNBinaryPulsarAndGW170817A4StarBridge.lean`,
  2. Exact 4D A_4* Voronoi shell (`3 S_1 + S_2`) O(k^4) isotropy (`C_2 = 12`,
     `C_4 = 6`, zero anisotropy defect, `alpha_lat = 1/24`) vs 4D hypercubic
     `Z^4` (`4:1` axial/diagonal anisotropy),
  3. Zero-fit GR PPN predictions (`gamma = beta = 1`, Mercury perihelion
     `42.9805"/cy`, solar-limb deflection `1.7512"`, Nordtvedt `eta_N = 0`),
  4. Zero-fit Peters-Mathews quadrupole orbital decay for Hulse-Taylor
     `PSR B1913+16` and Double Pulsar `PSR J0737-3039A/B`,
  5. Exact 4D A_4* `O(k^4)` gravitational-wave dispersion shifts at `f = 100 Hz`
     across Planck (`a_Pl`) and QOU `#21778` Super-K-allowed `SO(10)` GUT
     spacings (`Bidoublet_100`, `Doublet_110`, `HiggsPair_010`), exact
     macroscopic cell-size ceiling `a_max` from `GW170817`, and LVK GWTC-3
     graviton-mass Compton wavelength bound.

Strict anti-fit contract:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Every assertion tests a pure algebraic, exact SymPy, dual-engine
    FLINT-vs-mpmath parity, or strict ordering / bound identity.
  - All external empirical benchmarks (MESSENGER, Cassini, LLR, Weisberg &
    Huang 2016, Kramer et al. 2021, LVK GW170817, LVK GWTC-3) are strictly
    isolated to `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.prec = 384
WORK_DPS = 115
OUT_DPS = 85

WITNESS_OUT = THIS.parent / "ppn-binary-pulsar-and-gw170817-a4star.witness.json"
SO10_WITNESS_PATH = THIS.parent / "so10-heavy-threshold-and-weinberg-alphas-closure.witness.json"


def arb_str(val: arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def mp_str(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps)


def diff_str(a: arb, b: mp.mpf) -> str:
    with mp.workdps(WORK_DPS):
        a_mp = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        return mp.nstr(abs(a_mp - b), 12)


def assert_no_raw_floats(obj: object, path: str = "root") -> None:
    if isinstance(obj, float):
        raise AssertionError(f"Raw JSON float forbidden at {path}: {obj!r}")
    if isinstance(obj, dict):
        for k, v in obj.items():
            assert_no_raw_floats(v, f"{path}.{k}")
    elif isinstance(obj, list):
        for idx, item in enumerate(obj):
            assert_no_raw_floats(item, f"{path}[{idx}]")


def verify_symbolic_stage_t2_and_a4star() -> dict[str, object]:
    """Exact SymPy verification of all Stage-T2 Lean identities and 4D A_4* O(k^4) isotropy."""
    gamma, beta, ks, kp, eta_N = sp.symbols("gamma beta ks kp eta_N")
    e, e1, e2, c, k, a_lat, x, om, vg, om_g = sp.symbols(
        "e e1 e2 c k alpha_lat x omega v_g omega_g"
    )
    m1, m2, nu = sp.symbols("m1 m2 nu")

    ks_expr = (1 + gamma) / 2
    kp_expr = (2 + 2 * gamma - beta) / 3
    eta_expr = 4 * beta - gamma - 3

    ppn_checks = {
        "shapiro_residual_zero": sp.simplify(2 * (ks_expr - 1) - (gamma - 1)) == 0,
        "perihelion_residual_zero": sp.simplify(
            3 * (kp_expr - 1) - (2 * (gamma - 1) - (beta - 1))
        )
        == 0,
        "nordtvedt_residual_zero": sp.simplify(
            eta_expr - (4 * (beta - 1) - (gamma - 1))
        )
        == 0,
        "beta_free_triangle_zero": sp.simplify(
            12 * (kp_expr - 1) + eta_expr - 7 * (gamma - 1)
        )
        == 0,
        "observable_triangle_zero": sp.simplify(
            12 * (kp_expr - 1) + eta_expr - 14 * (ks_expr - 1)
        )
        == 0,
        "gamma_free_beta_inv_zero": sp.simplify(
            2 * eta_expr + 3 * (kp_expr - 1) - 7 * (beta - 1)
        )
        == 0,
        "shapiro_peri_beta_inv_zero": sp.simplify(
            (beta - 1) - (4 * (ks_expr - 1) - 3 * (kp_expr - 1))
        )
        == 0,
    }

    pm_num = lambda u: 96 + 292 * u**2 + 37 * u**4
    pm_diff = sp.expand(
        (pm_num(e2) - pm_num(e1)) - (e2 - e1) * (e2 + e1) * (292 + 37 * (e2**2 + e1**2))
    )
    nu_expr = m1 * m2 / (m1 + m2) ** 2
    nu_ceiling = sp.simplify((m1 + m2) ** 2 * (1 - 4 * nu_expr) - (m1 - m2) ** 2)

    vg2_expr = c**2 * (1 - 2 * a_lat * x) ** 2 / (1 - a_lat * x)
    defect_expr = sp.simplify(
        (1 - a_lat * x) * (c**2 - vg2_expr)
        - c**2 * (a_lat * x) * (3 - 4 * a_lat * x)
    )
    defect_a4_expr = sp.simplify(
        6 * (24 - x) * (c**2 - vg2_expr.subs(a_lat, sp.Rational(1, 24)))
        - c**2 * x * (18 - x)
    )
    mg_vg = c**2 * k / om
    mg_defect = sp.simplify(
        (c**2 * k**2 + om_g**2) * (c**2 - mg_vg.subs(om**2, c**2 * k**2 + om_g**2) ** 2)
        if False
        else om**2 * (c**2 - (c**2 * k / om) ** 2) - c**2 * om_g**2
    ).subs(om**2, c**2 * k**2 + om_g**2)
    mg_defect = sp.simplify(mg_defect)

    # Exact 4D A_4* Voronoi shell (3 S_1 + S_2) in the 4D hyperplane sum_{i=1}^5 y_i = 0.
    # Type-I S_1 (10 vectors): permutations of (4, -1, -1, -1, -1)/5 and negatives (|v|^2 = 4/5).
    # Type-II S_2 (20 vectors): permutations of (3, 3, -2, -2, -2)/5 and negatives (|v|^2 = 6/5).
    s1_vecs: list[tuple[sp.Rational, ...]] = []
    for i in range(5):
        v = tuple(sp.Rational(4, 5) if j == i else sp.Rational(-1, 5) for j in range(5))
        s1_vecs.append(v)
        s1_vecs.append(tuple(-coord for coord in v))

    s2_vecs: list[tuple[sp.Rational, ...]] = []
    for i in range(5):
        for j in range(i + 1, 5):
            v = tuple(
                sp.Rational(3, 5) if m in (i, j) else sp.Rational(-2, 5)
                for m in range(5)
            )
            s2_vecs.append(v)
            s2_vecs.append(tuple(-coord for coord in v))

    k1, k2, k3, k4 = sp.symbols("k1 k2 k3 k4")
    k_vec = (k1, k2, k3, k4, -(k1 + k2 + k3 + k4))
    k_norm2 = sp.expand(sum(comp**2 for comp in k_vec))

    def dot(u: tuple[sp.Expr, ...], v: tuple[sp.Expr, ...]) -> sp.Expr:
        return sum(a * b for a, b in zip(u, v))

    s1_m2 = sp.expand(sum(dot(v, k_vec) ** 2 for v in s1_vecs))
    s2_m2 = sp.expand(sum(dot(v, k_vec) ** 2 for v in s2_vecs))
    comb_m2 = sp.expand(3 * s1_m2 + s2_m2)

    s1_m4 = sp.expand(sum(dot(v, k_vec) ** 4 for v in s1_vecs))
    s2_m4 = sp.expand(sum(dot(v, k_vec) ** 4 for v in s2_vecs))
    comb_m4 = sp.expand(3 * s1_m4 + s2_m4)

    c2_defect = sp.expand(comb_m2 - 12 * k_norm2)
    c4_defect = sp.expand(comb_m4 - 6 * k_norm2**2)
    alpha_lat_a4 = sp.Rational(6, 12 * 12)

    # Leading Taylor expansion of (c - v_g)/c for omega^2 = c^2 k^2 (1 - alpha_lat x)
    x_sym = sp.symbols("x_sym", positive=True)
    vg_over_c_a4 = (1 - 2 * alpha_lat_a4 * x_sym) / sp.sqrt(1 - alpha_lat_a4 * x_sym)
    shift_series = sp.series(1 - vg_over_c_a4, x_sym, 0, 3).removeO()
    leading_coeff_a4 = sp.simplify(shift_series.coeff(x_sym, 1))
    second_coeff_a4 = sp.simplify(shift_series.coeff(x_sym, 2))

    # Compare 4D hypercubic Z^4 (8 nearest-neighbor unit vectors)
    z4_alpha_axis = sp.Rational(1, 12)
    z4_alpha_diag = sp.Rational(1, 48)
    z4_anisotropy_ratio = sp.Rational(z4_alpha_axis, z4_alpha_diag)

    return {
        "ppn_identities_all_exact": all(ppn_checks.values()),
        "ppn_identities_detail": ppn_checks,
        "peters_mathews_diff_factor_zero": pm_diff == 0,
        "symmetric_mass_ratio_ceiling_zero": nu_ceiling == 0,
        "a4star_subluminal_defect_zero": defect_expr == 0,
        "a4star_exact_24_defect_zero": defect_a4_expr == 0,
        "massive_graviton_defect_zero": mg_defect == 0,
        "a4star_shell_counts": {
            "S1_count": len(s1_vecs),
            "S2_count": len(s2_vecs),
            "total_voronoi_neighbors": len(s1_vecs) + len(s2_vecs),
            "S1_norm2": str(sum(c0**2 for c0 in s1_vecs[0])),
            "S2_norm2": str(sum(c0**2 for c0 in s2_vecs[0])),
            "hodge_weight_ratio_wI_over_wII": "3",
        },
        "a4star_isotropy_moments": {
            "C2_exact": "12",
            "C4_exact": "6",
            "C2_anisotropy_defect_zero": c2_defect == 0,
            "C4_anisotropy_defect_zero": c4_defect == 0,
            "alpha_lat_exact": str(alpha_lat_a4),
            "leading_dvg_over_c_coeff_of_ak2": str(leading_coeff_a4),
            "next_order_dvg_over_c_coeff_of_ak4": str(second_coeff_a4),
            "z4_hypercubic_alpha_axis": str(z4_alpha_axis),
            "z4_hypercubic_alpha_diag": str(z4_alpha_diag),
            "z4_hypercubic_anisotropy_ratio": str(z4_anisotropy_ratio),
        },
    }


def load_so10_gut_scales() -> dict[str, dict[str, str]]:
    """Read landed Super-K-allowed SO(10) M_GUT benchmarks from #21778 witness."""
    doc = json.loads(SO10_WITNESS_PATH.read_text(encoding="utf-8"))
    bench = doc["so10_threshold_and_proton_decay_benchmarks"]
    keys = [
        "Bidoublet_100__k15__k22__kH1__WHfin",
        "Doublet_110__p45vR__Seesaw_k12__kH1__WHfin",
        "HiggsPair_010__p54MWR__k23__NH1__WHfin",
    ]
    out: dict[str, dict[str, str]] = {}
    for k in keys:
        entry = bench[k]
        out[k] = {
            "log10_M_U_GeV": str(entry["log10_M_U_GeV"]),
            "inv_alpha_U": str(entry["inv_alpha_U"]),
            "tau_p_SO10_yr": str(entry["tau_p_SO10_yr"]),
            "superk_status": str(entry["superk_comparison_status_descriptive"]),
        }
    return out


def compute_dual_engine_physics(
    so10_chains: dict[str, dict[str, str]],
) -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 115-dps FLINT + mpmath computation of PPN, binary pulsars, and GW170817 A_4*."""
    # Exact SI 2019 / IAU 2015 / CODATA 2022 physical constants (as exact decimal strings)
    c_str = "299792458"  # m/s (SI 2019 exact)
    h_str = "6.62607015e-34"  # J*s (SI 2019 exact)
    e_charge_str = "1.602176634e-19"  # C (SI 2019 exact)
    G_N_str = "6.67430e-11"  # m^3 kg^-1 s^-2 (CODATA 2022)
    GM_sun_str = "1.3271244e20"  # m^3 s^-2 (IAU 2015 nominal)
    AU_str = "149597870700"  # m (IAU 2012 exact)
    R_sun_str = "6.957e8"  # m (IAU 2015 nominal)
    sec_per_day_str = "86400"
    julian_century_days_str = "36525"
    arcsec_per_rad_num = "648000"  # 180 * 3600 / pi

    # Mercury orbital elements (JPL/NASA J2000)
    a_M_au_str = "0.38709893"
    e_M_str = "0.20563069"
    T_M_day_str = "87.969257"

    # Hulse-Taylor PSR B1913+16 (Weisberg & Huang 2016, ApJ 829, 55)
    pb_ht_day_str = "0.322997448918"
    e_ht_str = "0.6171340"
    mp_ht_str = "1.438"
    mc_ht_str = "1.390"

    # Double Pulsar PSR J0737-3039A/B (Kramer et al. 2021, PRX 11, 041050)
    pb_dp_day_str = "0.1022515592973"
    e_dp_str = "0.087777023"
    mA_dp_str = "1.338185"
    mB_dp_str = "1.248868"

    # GW170817 reference frequency & speed bound, LVK GWTC-3 graviton mass ceiling
    f_gw_str = "100"  # Hz
    eps_gw_str = "3e-15"  # |c_GW - c|/c < 3e-15 (conservative two-sided upper envelope)
    mg_eV_str = "1.27e-23"  # eV (LVK GWTC-3 90% CL)

    # --- Engine 1: python-flint arb (384-bit) ---
    pi_f = arb.pi()
    c_f = arb(c_str)
    h_f = arb(h_str)
    hbar_f = h_f / (arb(2) * pi_f)
    eC_f = arb(e_charge_str)
    G_f = arb(G_N_str)
    GM_f = arb(GM_sun_str)
    AU_f = arb(AU_str)
    Rsun_f = arb(R_sun_str)
    sec_day_f = arb(sec_per_day_str)
    jcent_days_f = arb(julian_century_days_str)
    arcsec_per_rad_f = arb(arcsec_per_rad_num) / pi_f

    Tsun_f = GM_f / (c_f**3)
    rg_sun_f = GM_f / (c_f**2)
    l_Pl_f = (hbar_f * G_f / (c_f**3)).sqrt()
    hbar_c_GeV_m_f = hbar_f * c_f / (arb("1e9") * eC_f)

    # Mercury perihelion (GR kappa_peri = 1)
    a_M_f = arb(a_M_au_str) * AU_f
    e_M_f = arb(e_M_str)
    T_M_f = arb(T_M_day_str)
    dphi_orb_f = (arb(6) * pi_f * GM_f) / (c_f**2 * a_M_f * (arb(1) - e_M_f**2))
    dphi_cy_arcsec_f = dphi_orb_f * (jcent_days_f / T_M_f) * arcsec_per_rad_f

    # Solar-limb light deflection (GR kappa_shap = 1)
    theta_sun_rad_f = (arb(4) * GM_f) / (c_f**2 * Rsun_f)
    theta_sun_arcsec_f = theta_sun_rad_f * arcsec_per_rad_f

    # Peters-Mathews helper (FLINT)
    def pm_flint(
        pb_day: arb, e_val: arb, m1_val: arb, m2_val: arb
    ) -> dict[str, arb]:
        pb_sec = pb_day * sec_day_f
        mtot = m1_val + m2_val
        nu_val = (m1_val * m2_val) / (mtot**2)
        s_val = (arb(1) - e_val**2).sqrt()
        pm_num = arb(96) + arb(292) * e_val**2 + arb(37) * e_val**4
        fe_val = pm_num / (arb(96) * (s_val**7))
        v_over_c_cubed = (arb(2) * pi_f * Tsun_f * mtot) / pb_sec
        v_over_c_5 = v_over_c_cubed ** (arb(5) / arb(3))
        pdot = -(arb(192) * pi_f / arb(5)) * nu_val * v_over_c_5 * fe_val
        return {
            "pb_sec": pb_sec,
            "mtot_Msun": mtot,
            "nu": nu_val,
            "pm_num": pm_num,
            "f_e": fe_val,
            "v_over_c": v_over_c_cubed ** (arb(1) / arb(3)),
            "pdot_GR": pdot,
        }

    ht_f = pm_flint(arb(pb_ht_day_str), arb(e_ht_str), arb(mp_ht_str), arb(mc_ht_str))
    dp_f = pm_flint(arb(pb_dp_day_str), arb(e_dp_str), arb(mA_dp_str), arb(mB_dp_str))

    # GW170817 A_4* lattice dispersion (FLINT)
    alpha_lat_f = arb(1) / arb(24)
    f_gw_f = arb(f_gw_str)
    k_gw_f = (arb(2) * pi_f * f_gw_f) / c_f
    eps_gw_f = arb(eps_gw_str)

    ln10_f = arb(10).log()

    def a4_shift_flint(a_len: arb) -> dict[str, arb]:
        x_val = (a_len * k_gw_f) ** 2
        # Exact shift: 1 - (1 - 2 alpha_lat x) / sqrt(1 - alpha_lat x)
        # Use algebraic rationalization for full 115-dps precision at tiny x ~ 1e-80:
        # 1 - vg/c = (1 - vg^2/c^2) / (1 + vg/c)
        #          = [alpha_lat x (3 - 4 alpha_lat x) / (1 - alpha_lat x)] / [1 + (1 - 2 alpha_lat x)/sqrt(1 - alpha_lat x)]
        ax = alpha_lat_f * x_val
        vg_over_c = (arb(1) - arb(2) * ax) / (arb(1) - ax).sqrt()
        one_minus_vg2 = (ax * (arb(3) - arb(4) * ax)) / (arb(1) - ax)
        dvg_exact = one_minus_vg2 / (arb(1) + vg_over_c)
        dvg_leading = x_val / arb(16)
        margin_dex = (eps_gw_f / dvg_exact).log() / ln10_f
        return {
            "a_m": a_len,
            "ak": a_len * k_gw_f,
            "x_ak2": x_val,
            "dvg_over_c_exact": dvg_exact,
            "dvg_over_c_leading": dvg_leading,
            "margin_below_gw170817_dex": margin_dex,
        }

    gw_planck_f = a4_shift_flint(l_Pl_f)
    gw_so10_f: dict[str, dict[str, arb]] = {}
    for chain_key, info in so10_chains.items():
        M_U_GeV_f = arb(10) ** arb(info["log10_M_U_GeV"])
        a_gut_f = hbar_c_GeV_m_f / M_U_GeV_f
        res = a4_shift_flint(a_gut_f)
        res["M_U_GeV"] = M_U_GeV_f
        gw_so10_f[chain_key] = res

    # Macroscopic A_4* spacing upper bound from GW170817:
    # Leading exact: x_max = 16 * eps_gw => a_max_leading = 4 * sqrt(eps_gw) / k_gw.
    # Exact nonlinear inversion of (1 - vg/c) = eps_gw:
    # Let u = alpha_lat * x and r = 1 - eps_gw = vg/c.
    # (1 - u) r^2 = (1 - 2 u)^2 => 4 u^2 + (r^2 - 4) u + (1 - r^2) = 0.
    r_gw_f = arb(1) - eps_gw_f
    r2_f = r_gw_f**2
    one_minus_r2_f = eps_gw_f * (arb(2) - eps_gw_f)
    B_quad_f = arb(4) - r2_f  # 3 + 2 eps - eps^2
    disc_f = B_quad_f**2 - arb(16) * one_minus_r2_f
    # Small root: u = 2 (1 - r^2) / (B + sqrt(disc)) (avoids catastrophic cancellation)
    u_max_f = (arb(2) * one_minus_r2_f) / (B_quad_f + disc_f.sqrt())
    x_max_exact_f = arb(24) * u_max_f
    a_max_exact_f = x_max_exact_f.sqrt() / k_gw_f
    a_max_leading_f = (arb(4) * eps_gw_f.sqrt()) / k_gw_f
    a_max_over_lPl_dex_f = (a_max_exact_f / l_Pl_f).log() / ln10_f

    # LVK GWTC-3 graviton mass bound
    mg_eV_f = arb(mg_eV_str)
    mg_J_f = mg_eV_f * eC_f
    lambda_g_m_f = (h_f * c_f) / mg_J_f
    parsec_m_f = (arb(648000) / pi_f) * AU_f
    lambda_g_pc_f = lambda_g_m_f / parsec_m_f
    # Fractional speed shift at 100 Hz for massive graviton:
    # 1 - vg/c = 1 - sqrt(1 - (m_g c^2 / (h f))^2) = y / (1 + sqrt(1 - y))
    y_mg_f = (mg_J_f / (h_f * f_gw_f)) ** 2
    dvg_mg_exact_f = y_mg_f / (arb(1) + (arb(1) - y_mg_f).sqrt())

    # --- Engine 2: mpmath (115-dps inside `with mp.workdps(WORK_DPS):`) ---
    parity_diffs: dict[str, str] = {}
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        c_m = mp.mpf(c_str)
        h_m = mp.mpf(h_str)
        hbar_m = h_m / (2 * pi_m)
        eC_m = mp.mpf(e_charge_str)
        G_m = mp.mpf(G_N_str)
        GM_m = mp.mpf(GM_sun_str)
        AU_m = mp.mpf(AU_str)
        Rsun_m = mp.mpf(R_sun_str)
        sec_day_m = mp.mpf(sec_per_day_str)
        jcent_days_m = mp.mpf(julian_century_days_str)
        arcsec_per_rad_m = mp.mpf(arcsec_per_rad_num) / pi_m

        Tsun_m = GM_m / (c_m**3)
        l_Pl_m = mp.sqrt(hbar_m * G_m / (c_m**3))
        hbar_c_GeV_m_m = hbar_m * c_m / (mp.mpf("1e9") * eC_m)

        a_M_m = mp.mpf(a_M_au_str) * AU_m
        e_M_m = mp.mpf(e_M_str)
        T_M_m = mp.mpf(T_M_day_str)
        dphi_orb_m = (6 * pi_m * GM_m) / (c_m**2 * a_M_m * (1 - e_M_m**2))
        dphi_cy_arcsec_m = dphi_orb_m * (jcent_days_m / T_M_m) * arcsec_per_rad_m

        theta_sun_arcsec_m = ((4 * GM_m) / (c_m**2 * Rsun_m)) * arcsec_per_rad_m

        def pm_mp(
            pb_day: mp.mpf, e_val: mp.mpf, m1_val: mp.mpf, m2_val: mp.mpf
        ) -> tuple[mp.mpf, mp.mpf]:
            pb_sec = pb_day * sec_day_m
            mtot = m1_val + m2_val
            nu_val = (m1_val * m2_val) / (mtot**2)
            s_val = mp.sqrt(1 - e_val**2)
            fe_val = (96 + 292 * e_val**2 + 37 * e_val**4) / (96 * (s_val**7))
            v_over_c_cubed = (2 * pi_m * Tsun_m * mtot) / pb_sec
            v_over_c_5 = mp.power(v_over_c_cubed, mp.mpf(5) / mp.mpf(3))
            pdot = -(192 * pi_m / 5) * nu_val * v_over_c_5 * fe_val
            return fe_val, pdot

        ht_fe_m, ht_pdot_m = pm_mp(
            mp.mpf(pb_ht_day_str),
            mp.mpf(e_ht_str),
            mp.mpf(mp_ht_str),
            mp.mpf(mc_ht_str),
        )
        dp_fe_m, dp_pdot_m = pm_mp(
            mp.mpf(pb_dp_day_str),
            mp.mpf(e_dp_str),
            mp.mpf(mA_dp_str),
            mp.mpf(mB_dp_str),
        )

        alpha_lat_m = mp.mpf(1) / mp.mpf(24)
        f_gw_m = mp.mpf(f_gw_str)
        k_gw_m = (2 * pi_m * f_gw_m) / c_m
        eps_gw_m = mp.mpf(eps_gw_str)

        def a4_shift_mp(a_len: mp.mpf) -> mp.mpf:
            x_val = (a_len * k_gw_m) ** 2
            ax = alpha_lat_m * x_val
            vg_over_c = (1 - 2 * ax) / mp.sqrt(1 - ax)
            one_minus_vg2 = (ax * (3 - 4 * ax)) / (1 - ax)
            return one_minus_vg2 / (1 + vg_over_c)

        dvg_planck_m = a4_shift_mp(l_Pl_m)

        M_U_bid_m = mp.power(10, mp.mpf(so10_chains["Bidoublet_100__k15__k22__kH1__WHfin"]["log10_M_U_GeV"]))
        dvg_bid_m = a4_shift_mp(hbar_c_GeV_m_m / M_U_bid_m)

        r_gw_m = 1 - eps_gw_m
        one_minus_r2_m = eps_gw_m * (2 - eps_gw_m)
        B_quad_m = 4 - r_gw_m**2
        disc_m = B_quad_m**2 - 16 * one_minus_r2_m
        u_max_m = (2 * one_minus_r2_m) / (B_quad_m + mp.sqrt(disc_m))
        a_max_exact_m = mp.sqrt(24 * u_max_m) / k_gw_m

        mg_J_m = mp.mpf(mg_eV_str) * eC_m
        lambda_g_m_m = (h_m * c_m) / mg_J_m
        y_mg_m = (mg_J_m / (h_m * f_gw_m)) ** 2
        dvg_mg_exact_m = y_mg_m / (1 + mp.sqrt(1 - y_mg_m))

        # Relative parity diffs (FLINT vs mpmath)
        def rel_diff(a_f: arb, b_m: mp.mpf) -> str:
            a_m = mp.mpf(a_f.mid().str(WORK_DPS, radius=False))
            return mp.nstr(abs(a_m - b_m) / abs(b_m), 12)

        parity_diffs = {
            "T_sun_rel": rel_diff(Tsun_f, Tsun_m),
            "l_Pl_rel": rel_diff(l_Pl_f, l_Pl_m),
            "mercury_dphi_cy_rel": rel_diff(dphi_cy_arcsec_f, dphi_cy_arcsec_m),
            "solar_limb_deflection_rel": rel_diff(theta_sun_arcsec_f, theta_sun_arcsec_m),
            "psr_b1913_fe_rel": rel_diff(ht_f["f_e"], ht_fe_m),
            "psr_b1913_pdot_rel": rel_diff(ht_f["pdot_GR"], ht_pdot_m),
            "psr_j0737_fe_rel": rel_diff(dp_f["f_e"], dp_fe_m),
            "psr_j0737_pdot_rel": rel_diff(dp_f["pdot_GR"], dp_pdot_m),
            "gw170817_dvg_planck_rel": rel_diff(gw_planck_f["dvg_over_c_exact"], dvg_planck_m),
            "gw170817_dvg_bidoublet_rel": rel_diff(
                gw_so10_f["Bidoublet_100__k15__k22__kH1__WHfin"]["dvg_over_c_exact"],
                dvg_bid_m,
            ),
            "gw170817_a_max_rel": rel_diff(a_max_exact_f, a_max_exact_m),
            "lvk_lambda_g_rel": rel_diff(lambda_g_m_f, lambda_g_m_m),
            "lvk_dvg_mg_rel": rel_diff(dvg_mg_exact_f, dvg_mg_exact_m),
        }

        # Descriptive comparison boundary metrics (never used in pass/fail assertions!)
        messenger_val = mp.mpf("42.9799")
        messenger_err = mp.mpf("0.0009")
        mercury_sigma = (dphi_cy_arcsec_m - messenger_val) / messenger_err

        cassini_gamma_m1 = mp.mpf("2.1e-5")
        cassini_err = mp.mpf("2.3e-5")
        cassini_sigma = (mp.mpf(0) - cassini_gamma_m1) / cassini_err

        ht_obs_ratio = mp.mpf("0.9983")
        ht_obs_err = mp.mpf("0.0016")
        ht_ratio_sigma = (mp.mpf(1) - ht_obs_ratio) / ht_obs_err

        dp_obs_ratio = mp.mpf("0.999963")
        dp_obs_err = mp.mpf("0.000063")
        dp_ratio_sigma = (mp.mpf(1) - dp_obs_ratio) / dp_obs_err

        comp_metrics = {
            "mercury_messenger_sigma": mp.nstr(mercury_sigma, 8),
            "cassini_gamma_sigma": mp.nstr(cassini_sigma, 8),
            "psr_b1913_wh2016_ratio_sigma": mp.nstr(ht_ratio_sigma, 8),
            "psr_j0737_kramer2021_ratio_sigma": mp.nstr(dp_ratio_sigma, 8),
        }

    so10_serialized: dict[str, object] = {}
    for chain_key, res in gw_so10_f.items():
        so10_serialized[chain_key] = {
            "M_U_GeV": arb_str(res["M_U_GeV"]),
            "a_GUT_m": arb_str(res["a_m"]),
            "ak_at_100Hz": arb_str(res["ak"]),
            "dvg_over_c_exact": arb_str(res["dvg_over_c_exact"]),
            "dvg_over_c_leading": arb_str(res["dvg_over_c_leading"]),
            "margin_below_gw170817_dex": arb_str(res["margin_below_gw170817_dex"], 20),
            "superk_status_from_21778": so10_chains[chain_key]["superk_status"],
        }

    results: dict[str, object] = {
        "constants_and_scales": {
            "T_sun_s": arb_str(Tsun_f),
            "r_g_sun_m": arb_str(rg_sun_f),
            "l_Pl_m": arb_str(l_Pl_f),
            "hbar_c_GeV_m": arb_str(hbar_c_GeV_m_f),
        },
        "pillar1_ppn_solar_system": {
            "gr_ppn_gamma": "1",
            "gr_ppn_beta": "1",
            "gr_kappa_shap": "1",
            "gr_kappa_peri": "1",
            "gr_nordtvedt_eta_N": "0",
            "mercury_dphi_per_orbit_rad": arb_str(dphi_orb_f),
            "mercury_dphi_arcsec_per_julian_century": arb_str(dphi_cy_arcsec_f),
            "solar_limb_deflection_rad": arb_str(theta_sun_rad_f),
            "solar_limb_deflection_arcsec": arb_str(theta_sun_arcsec_f),
        },
        "pillar2_binary_pulsars": {
            "PSR_B1913_16_Hulse_Taylor": {
                "P_b_days": pb_ht_day_str,
                "e": e_ht_str,
                "m_p_Msun": mp_ht_str,
                "m_c_Msun": mc_ht_str,
                "M_tot_Msun": arb_str(ht_f["mtot_Msun"], 20),
                "symmetric_mass_ratio_nu": arb_str(ht_f["nu"]),
                "peters_mathews_num_96f_s7": arb_str(ht_f["pm_num"]),
                "peters_mathews_f_e": arb_str(ht_f["f_e"]),
                "orbital_v_over_c": arb_str(ht_f["v_over_c"]),
                "Pdot_GR_s_per_s": arb_str(ht_f["pdot_GR"]),
            },
            "PSR_J0737_3039AB_Double_Pulsar": {
                "P_b_days": pb_dp_day_str,
                "e": e_dp_str,
                "m_A_Msun": mA_dp_str,
                "m_B_Msun": mB_dp_str,
                "M_tot_Msun": arb_str(dp_f["mtot_Msun"], 20),
                "symmetric_mass_ratio_nu": arb_str(dp_f["nu"]),
                "peters_mathews_num_96f_s7": arb_str(dp_f["pm_num"]),
                "peters_mathews_f_e": arb_str(dp_f["f_e"]),
                "orbital_v_over_c": arb_str(dp_f["v_over_c"]),
                "Pdot_GR_s_per_s": arb_str(dp_f["pdot_GR"]),
            },
        },
        "pillar3_gw170817_a4star_dispersion": {
            "reference_frequency_Hz": f_gw_str,
            "wavenumber_k_inv_m": arb_str(k_gw_f),
            "gw170817_speed_bound_envelope": eps_gw_str,
            "a4star_alpha_lat_exact": "1/24",
            "planck_spacing_a_Pl": {
                "a_Pl_m": arb_str(gw_planck_f["a_m"]),
                "ak_at_100Hz": arb_str(gw_planck_f["ak"]),
                "dvg_over_c_exact": arb_str(gw_planck_f["dvg_over_c_exact"]),
                "dvg_over_c_leading": arb_str(gw_planck_f["dvg_over_c_leading"]),
                "margin_below_gw170817_dex": arb_str(
                    gw_planck_f["margin_below_gw170817_dex"], 20
                ),
            },
            "so10_gut_spacings_from_21778": so10_serialized,
            "macroscopic_a4star_cell_ceiling_from_gw170817": {
                "a_max_exact_m": arb_str(a_max_exact_f),
                "a_max_leading_m": arb_str(a_max_leading_f),
                "log10_a_max_over_l_Pl": arb_str(a_max_over_lPl_dex_f, 20),
            },
            "lvk_gwtc3_massive_graviton_bound": {
                "m_g_upper_eV": mg_eV_str,
                "lambda_g_lower_m": arb_str(lambda_g_m_f),
                "lambda_g_lower_pc": arb_str(lambda_g_pc_f),
                "dvg_over_c_at_100Hz_upper": arb_str(dvg_mg_exact_f),
            },
        },
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical comparisons ONLY. Never used to fit parameters, "
                "select arms (`selected = none`), or gate mathematical pass/fail assertions."
            ),
            "mercury_messenger_park2017": {
                "observed_arcsec_per_century": "42.9799",
                "uncertainty_arcsec_per_century": "0.0009",
                "gr_minus_obs_sigma": comp_metrics["mercury_messenger_sigma"],
            },
            "cassini_bertotti2003": {
                "observed_gamma_minus_1": "2.1e-5",
                "uncertainty": "2.3e-5",
                "gr_minus_obs_sigma": comp_metrics["cassini_gamma_sigma"],
            },
            "llr_nordtvedt_hofmann_muller2018": {
                "upper_bound_abs_eta_N": "4.4e-4",
                "gr_prediction_eta_N": "0",
            },
            "psr_b1913_16_weisberg_huang2016": {
                "observed_intrinsic_over_gr_ratio": "0.9983",
                "uncertainty": "0.0016",
                "gr_minus_obs_sigma": comp_metrics["psr_b1913_wh2016_ratio_sigma"],
                "published_Pdot_GR_s_per_s": "-2.40263e-12",
            },
            "psr_j0737_3039ab_kramer2021_prx": {
                "observed_intrinsic_over_gr_ratio": "0.999963",
                "uncertainty": "0.000063",
                "gr_minus_obs_sigma": comp_metrics["psr_j0737_kramer2021_ratio_sigma"],
                "relative_precision_percent": "0.0063",
            },
            "gw170817_lvk_fermi2017": {
                "bounds_delta_c_over_c": "[-3e-15, +7e-16]",
                "a4star_planck_margin_dex": arb_str(
                    gw_planck_f["margin_below_gw170817_dex"], 12
                ),
                "a4star_bidoublet_gut_margin_dex": arb_str(
                    gw_so10_f["Bidoublet_100__k15__k22__kH1__WHfin"][
                        "margin_below_gw170817_dex"
                    ],
                    12,
                ),
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl_status": "OPEN",
            "fake_retirements": 0,
            "explanation": (
                "Solar-system PPN, binary-pulsar quadrupole decay, and GW170817 "
                "propagation confirm the Einstein-Hilbert continuum limit and clear "
                "the 4D A_4* UV lattice by >60 orders of magnitude, but they constrain "
                "deviations from GR rather than deriving the dimensionless Newton "
                "scale Mbar_Pl / M_GUT (F26 remains honestly OPEN per #21859 and #21872)."
            ),
        },
    }
    return results, parity_diffs


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify PPN, binary-pulsar quadrupole decay, and GW170817 A_4* dispersion."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for ppn-binary-pulsar-and-gw170817-a4star.witness.json.",
    )
    args = parser.parse_args()

    sym = verify_symbolic_stage_t2_and_a4star()
    so10_chains = load_so10_gut_scales()
    phys, parity_diffs = compute_dual_engine_physics(so10_chains)

    with mp.workdps(WORK_DPS):
        max_rel_diff = max(mp.mpf(v) for v in parity_diffs.values())
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

        fe_ht = mp.mpf(
            phys["pillar2_binary_pulsars"]["PSR_B1913_16_Hulse_Taylor"]["peters_mathews_f_e"]
        )
        fe_dp = mp.mpf(
            phys["pillar2_binary_pulsars"]["PSR_J0737_3039AB_Double_Pulsar"]["peters_mathews_f_e"]
        )
        pm_order_ok = mp.mpf(1) < fe_dp < fe_ht

        nu_ht = mp.mpf(
            phys["pillar2_binary_pulsars"]["PSR_B1913_16_Hulse_Taylor"]["symmetric_mass_ratio_nu"]
        )
        nu_dp = mp.mpf(
            phys["pillar2_binary_pulsars"]["PSR_J0737_3039AB_Double_Pulsar"]["symmetric_mass_ratio_nu"]
        )
        nu_ok = (4 * nu_ht <= 1) and (4 * nu_dp <= 1)

        margin_pl = mp.mpf(
            phys["pillar3_gw170817_a4star_dispersion"]["planck_spacing_a_Pl"][
                "margin_below_gw170817_dex"
            ]
        )
        margin_gut_min = min(
            mp.mpf(v["margin_below_gw170817_dex"])
            for v in phys["pillar3_gw170817_a4star_dispersion"][
                "so10_gut_spacings_from_21778"
            ].values()
        )
        gw_clearance_ok = (margin_pl > 60) and (margin_gut_min > 60)

        # Verify exact nonlinear A_4* inversion at a_max reproduces eps_gw = 3e-15 to < 1e-80 relative
        k_gw_m = mp.mpf(phys["pillar3_gw170817_a4star_dispersion"]["wavenumber_k_inv_m"])
        a_max_m = mp.mpf(
            phys["pillar3_gw170817_a4star_dispersion"][
                "macroscopic_a4star_cell_ceiling_from_gw170817"
            ]["a_max_exact_m"]
        )
        x_chk = (a_max_m * k_gw_m) ** 2
        ax_chk = x_chk / 24
        dvg_chk = (ax_chk * (3 - 4 * ax_chk) / (1 - ax_chk)) / (
            1 + (1 - 2 * ax_chk) / mp.sqrt(1 - ax_chk)
        )
        a_max_inv_rel_err_str = mp.nstr(
            abs(dvg_chk - mp.mpf("3e-15")) / mp.mpf("3e-15"), 12
        )

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    sym_t2_ok = bool(
        sym["ppn_identities_all_exact"]
        and sym["peters_mathews_diff_factor_zero"]
        and sym["symmetric_mass_ratio_ceiling_zero"]
        and sym["a4star_subluminal_defect_zero"]
        and sym["a4star_exact_24_defect_zero"]
        and sym["massive_graviton_defect_zero"]
    )
    a4_iso_ok = bool(
        sym["a4star_isotropy_moments"]["C2_anisotropy_defect_zero"]
        and sym["a4star_isotropy_moments"]["C4_anisotropy_defect_zero"]
        and sym["a4star_isotropy_moments"]["alpha_lat_exact"] == "1/24"
        and sym["a4star_isotropy_moments"]["leading_dvg_over_c_coeff_of_ak2"] == "1/16"
    )

    wb = WitnessBuilder(
        "ppn-binary-pulsar-and-gw170817-a4star",
        engine="python-flint",
        output_dir=args.out_dir,
    ).set_description(
        "Zero-fit Post-Newtonian Precision Gravity (PPN), Binary-Pulsar Quadrupole Decay "
        "(PSR B1913+16, Double Pulsar PSR J0737-3039A/B), and GW170817 4D A_4* Lattice "
        "Dispersion Bridge (115/85-dps FLINT+mpmath+SymPy)"
    )

    wb.add_assertion(
        name="sympy_stage_t2_ppn_pm_gw_identities_exact",
        computed=_flag(sym_t2_ok),
        expected="1",
        tolerance="0",
        source="SymPy exact polynomial verification of QOU/Gravity/PPNBinaryPulsarAndGW170817A4StarBridge.lean",
    )
    wb.add_assertion(
        name="sympy_4d_a4star_3S1_plus_S2_Ok4_isotropy_alpha_1_over_24",
        computed=_flag(a4_iso_ok),
        expected="1",
        tolerance="0",
        source="Exact 4D A_4* Voronoi 3*S_1 + S_2 fourth-order dispersion isotropy (C2=12, C4=6, alpha_lat=1/24)",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_parity",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-100",
        source="Cross-engine relative parity across all 13 physical observables (FLINT 384-bit vs mpmath 115-dps)",
    )
    wb.add_assertion(
        name="peters_mathews_eccentricity_ordering_and_mass_ratio_ceiling",
        computed=_flag(bool(pm_order_ok and nu_ok)),
        expected="1",
        tolerance="0",
        source="Stage-T2 Peters-Mathews strict monotonicity 1 < f(e_J0737) < f(e_B1913) and 4*nu <= 1",
    )
    wb.add_assertion(
        name="a4star_planck_and_so10_gut_clear_gw170817_by_gt_60_dex",
        computed=_flag(bool(gw_clearance_ok)),
        expected="1",
        tolerance="0",
        source="Exact A_4* O(k^4) group-velocity shift clears GW170817 3e-15 bound by > 60 dex",
    )
    wb.add_assertion(
        name="gw170817_exact_nonlinear_a_max_inversion_closure",
        computed=a_max_inv_rel_err_str,
        expected="0",
        tolerance="1e-80",
        source="Exact quadratic inversion of (1 - alpha_lat x) v_g^2 = c^2 (1 - 2 alpha_lat x)^2 at a_max",
    )

    payload: dict[str, object] = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads landed Super-K-allowed SO(10) M_GUT benchmarks from "
            "so10-heavy-threshold-and-weinberg-alphas-closure.witness.json (#21778) "
            "computed at the proton pin (does not call q_at directly)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.PPNBinaryPulsarAndGW170817A4StarBridge",
        "precisionMetadata": {
            "flint_bits": 384,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_diff": max_rel_diff_str,
            "parity_diffs_by_observable": parity_diffs,
        },
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean theorems certify cleared polynomial and order identities over "
            "[CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]. Physical SI/IAU "
            "numerical evaluations and empirical comparisons live strictly in this dual-engine "
            "witness with zero parameter fitting (`selected = none`, `fitted_parameters = 0`)."
        ),
        "symbolic_stage_t2_and_a4star_verification": sym,
        **phys,
    }

    assert_no_raw_floats(payload)
    out_path = Path(wb.save(extra=payload))
    # Normalize scriptFile to relative standard_model/<name> and drop cvxpy:"absent" for witness-parity.py
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    env_block = doc.get("environment")
    if isinstance(env_block, dict) and env_block.get("cvxpy") == "absent":
        env_block.pop("cvxpy", None)
    assert_no_raw_floats(doc)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(f"Wrote {out_path}")
    print(f"allPassed={doc['allPassed']} max_rel_diff={max_rel_diff_str}")
    return 0 if doc["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
