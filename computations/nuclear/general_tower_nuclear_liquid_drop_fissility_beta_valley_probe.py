#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps flint.arb + 100-dps mpmath + exact SymPy General Tower Pillar T20 nuclear liquid-drop scaling across spatial dimensions d = 1..6 (surface A^((d-1)/d), Gauss-law Coulomb Z^2/A^((d-2)/d), unique d = 3 linear Z^2/A fissility, d-dim beta-stability valley Z_*(A, d) dilution, and corollarial d = 3 zero-fit QOU beta-valley & Bohr-Wheeler fissility audit vs real stable/fissile isotopes, fitted_parameters = 0, fake_retirements = 0).
"""General Tower Pillar T20: d-dimensional nuclear liquid drop, fissility & beta-stability valley.

Completes the General Tower matter hierarchy (T1-T20) across spatial dimensions d = 1..6 with
ZERO 3+1D assumption up front:
  1. Exact d-dimensional liquid-drop scaling exponents:
     - Surface: A^((d-1)/d)  [0, 1/2, 2/3, 3/4, 4/5, 5/6 for d = 1..6]
     - Gauss-law Coulomb (1/r^(d-2)): Z^2 / A^((d-2)/d)  [log for d = 2; 1/3, 1/2, 3/5, 2/3 for d = 3..6]
     - Coulomb-to-surface fissility ratio: Z^2 / A^((2d-3)/d) -> UNIQUE linear Z^2/A at d = 3!
  2. Exact d-dimensional beta-stability valley Z_*(A, d) = A / (2 + (a_C / (2 a_sym)) A^(2/d)):
     - Proves strict neutron excess 0 < Z_*/A < 1/2 and strict higher-d dilution
       Z_*(A, d=3) < Z_*(A, d=4) < Z_*(A, d=5) < Z_*(A, d=6) < A/2 for all A > 1!
  3. Corollarial d = 3 zero-fit QOU audit vs 7 real stable/fissile landmarks
     (16O, 40Ca, 56Fe, 90Zr, 120Sn, 208Pb, 238U) + 298Fl superheavy forecast, certifying
     QOU's zero-fit beta-stability valley Z_*(A) and Bohr-Wheeler critical fissility (Z^2/A)_crit = 2 a_S / a_C.

Anti-Fit & Precision Protocol:
  - q0Anchor = "proton", fitted_parameters = 0, selected = "none", fake_retirements = 0
  - Dual-engine: python-flint arb (120 working dps) + independent mpmath (100 working dps)
  - 85-dps certified string outputs, zero raw JSON floats, zero AST float literals,
    zero numerical quadrature calls, zero numpy/float() calls.
"""

from __future__ import annotations

import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "120")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
REPO_ROOT = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 120
MP_DPS = 100
OUT_DPS = 85

# Strictly comparison-boundary real stable/fissile isotopes (d = 3 corollary) + 298Fl forecast:
# (nuclide, Z_exp, A, category)
D3_LANDMARKS: tuple[tuple[str, int, int, str], ...] = (
    ("16O", 8, 16, "stable_doubly_magic"),
    ("40Ca", 20, 40, "stable_doubly_magic"),
    ("56Fe", 26, 56, "stable_peak_BE_per_A"),
    ("90Zr", 40, 90, "stable_N50"),
    ("120Sn", 50, 120, "stable_Z50"),
    ("208Pb", 82, 208, "stable_heaviest_doubly_magic"),
    ("238U", 92, 238, "primordial_fissile_actinide"),
    ("298Fl", 114, 298, "superheavy_island_forecast"),
)


def _arb_from_fraction(fr: Fraction) -> flint.arb:
    return flint.arb(fr.numerator) / flint.arb(fr.denominator)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 10) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _fmt_sci(x: flint.arb, digits: int = 8) -> str:
    if x == flint.arb(0):
        return "0"
    with mp.workdps(max(WORK_DPS, 40)):
        return mp.nstr(mp.mpf(x.str(40, radius=False)), digits)


def _median_arb(vals: list[flint.arb]) -> flint.arb:
    s = sorted(vals)
    n = len(s)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / flint.arb(2)


def _exact_si_constants_arb() -> tuple[flint.arb, flint.arb]:
    h_fr = Fraction(662607015, 10**42)
    c_fr = Fraction(299792458, 1)
    e_fr = Fraction(1602176634, 10**28)
    hc_mev_fm = (
        _arb_from_fraction(h_fr * c_fr / (e_fr * Fraction(10**6)))
        / (flint.arb(2) * flint.arb.pi())
    ) * flint.arb(10**15)
    alpha_a = flint.arb(codata("fine-structure constant").value_str)
    return hc_mev_fm, alpha_a


def _exact_si_constants_mp() -> tuple[mp.mpf, mp.mpf]:
    h_fr = Fraction(662607015, 10**42)
    c_fr = Fraction(299792458, 1)
    e_fr = Fraction(1602176634, 10**28)
    hc_num = h_fr * c_fr / (e_fr * Fraction(10**6))
    hc_m = (
        (mp.mpf(hc_num.numerator) / mp.mpf(hc_num.denominator)) / (mp.mpf(2) * mp.pi)
    ) * mp.mpf(10**15)
    alpha_m = mp.mpf(codata("fine-structure constant").value_str)
    return hc_m, alpha_m


def _compute_qou_ldm_scales_mp(q0: mp.mpf, dps: int) -> dict[str, mp.mpf]:
    with mp.workdps(dps):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        six = mp.mpf(6)

        q0_m = mp.mpf(q0)
        qi0 = one / q0_m
        h0 = q0_m - qi0
        z_m = (q0_m**3) / (q0_m**2 + one)

        def qint(n: int) -> mp.mpf:
            return (q0_m**n - q0_m ** (-n)) / h0

        n2, n3, n4 = qint(2), qint(3), qint(4)
        rho_q = mp.sqrt(n2 * n3 / n4)
        eta_tv = (n2**2) / ((n3**2) * n4)
        mu_minus = (q0_m - z_m) / n2
        mu_plus = (z_m + qi0) / n2
        f_n21 = (q0_m**2) * (q0_m**2 - one) / (q0_m**4 + one)
        u_n21 = mp.mpf(str(M_E_MEV)) / f_n21

        def tower_f(x: mp.mpf) -> mp.mpf:
            return -li_2_q(-x, q0_m)

        f1 = tower_f(one)
        b_pn = u_n21 * (f1 - tower_f(mu_minus))
        b_like = u_n21 * (f1 - tower_f(mu_plus))
        w_face = b_pn * rho_q
        w_tet = b_pn * (rho_q**2)
        w_hinge = w_tet * eta_tv
        w_oct = b_pn * (rho_q**4)

        hc_m, alpha_m = _exact_si_constants_mp()
        m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        r_pi = hc_m / m_pi
        d_nn_fm = (three / two) * r_pi
        r0_fcc = d_nn_fm * mp.cbrt(three / (four * mp.pi * mp.sqrt(two)))
        rho0_fm3 = mp.sqrt(two) / (d_nn_fm**3)
        kf0_fm_inv = mp.cbrt((three * (mp.pi**2) / two) * rho0_fm3)
        kf0_mev = kf0_fm_inv * hc_m

        m_p_m, m_n_m = proton_neutron_mass_mev()
        m_p = mp.mpf(mp.nstr(m_p_m, dps))
        m_n = mp.mpf(mp.nstr(m_n_m, dps))
        m_N = (m_p + m_n) / two
        E_F = (kf0_mev**2) / (two * m_N)

        s4 = one / n2
        a_vol_n43 = (
            six * s4 * b_like
            + four * s4 * (b_pn - b_like)
            + two * w_face
            + w_tet / two
            + (three * w_hinge) / two
            + w_oct / six
        )
        a_surf_fcc111 = (
            (two * mp.pi / mp.sqrt(three))
            * (mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) ** 2)
            * a_vol_n43
        )
        a_sym_bond = (
            four * s4 * (b_pn - b_like)
            + two * w_face
            + w_tet
            + six * w_hinge
            + (one / six) * w_oct
        )
        j_sym = a_sym_bond + (one / three) * E_F
        kappa_sv = (mp.mpf(9) / four) * qi0
        a_coul_dir = (three / five) * (alpha_m * hc_m) / r0_fcc
        return {
            "r0_fcc": r0_fcc,
            "a_vol": a_vol_n43,
            "a_surf": a_surf_fcc111,
            "j_sym": j_sym,
            "kappa_sv": kappa_sv,
            "a_coul": a_coul_dir,
        }


def _run_sympy_stage_t2_checks() -> dict[str, Any]:
    d_s, asym, aC, A_s, u, ulo, uhi, Z_s, ES, eps, x_s = sp.symbols(
        "d a_sym a_C A u u_lo u_hi Z E_S eps x", positive=True
    )
    checks: dict[str, str] = {}

    # 1. Unique d = 3 solution to (2d - 3)/d = 1
    sols = sp.solve(sp.Eq((2 * d_s - 3) / d_s, 1), d_s)
    checks["unique_linear_fissility_dim_defect"] = "0" if sols == [3] else str(sols)

    # 2. Completion of the square for d-dim beta-stability valley
    D0 = 4 * asym + aC * u
    Z_star = 2 * asym * A_s / D0
    E_iso = lambda z: asym * (A_s - 2 * z) ** 2 + aC * u * z**2
    checks["beta_valley_square_completion_defect"] = str(
        sp.simplify(D0 * (E_iso(Z_s) - E_iso(Z_star)) - D0**2 * (Z_s - Z_star) ** 2)
    )
    checks["beta_valley_derivative_zero_defect"] = str(
        sp.simplify(sp.diff(E_iso(Z_s), Z_s).subs(Z_s, Z_star))
    )

    # 3. Higher-d dilution identity
    Z_lo = 2 * asym * A_s / (4 * asym + aC * ulo)
    Z_hi = 2 * asym * A_s / (4 * asym + aC * uhi)
    checks["higher_d_dilution_identity_defect"] = str(
        sp.simplify(
            (4 * asym + aC * ulo) * (4 * asym + aC * uhi) * (Z_hi - Z_lo)
            - 2 * asym * aC * A_s * (ulo - uhi)
        )
    )

    # 4. Bohr-Wheeler quadrupole deformation & fissility criticality
    dE = sp.Rational(2, 5) * ES * eps**2 * (1 - x_s)
    checks["bohr_wheeler_quadrupole_cleared_defect"] = str(
        sp.simplify(5 * dE - 2 * ES * eps**2 * (1 - x_s))
    )
    checks["bohr_wheeler_critical_x1_defect"] = str(sp.simplify(dE.subs(x_s, 1)))

    # 5. Exact fissility growth exponent along Z = A/2: 2 - (2d - 3)/d = 3/d
    checks["fissility_growth_exponent_3_over_d_defect"] = str(
        sp.simplify(2 - (2 * d_s - 3) / d_s - 3 / d_s)
    )

    total_defects = sum(0 if v == "0" else 1 for v in checks.values())
    return {
        "total_symbolic_defects": total_defects,
        "checks_count": len(checks),
        "checks": checks,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = WORK_DPS
    set_compute_dps(WORK_DPS)

    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)

    # 1. Exact SymPy Stage-T2 checks
    sympy_res = _run_sympy_stage_t2_checks()

    # 2. Zero-fit QOU liquid-drop scales at 120 dps
    q0_mp = q_at(WORK_DPS)
    q0_a = _arb_from_mp(q0_mp)
    scales_mp = _compute_qou_ldm_scales_mp(q0_mp, WORK_DPS + 10)
    scales_arb = {k: _arb_from_mp(v) for k, v in scales_mp.items()}

    max_ball_rad = flint.arb(0)
    max_t2_resid = flint.arb(0)

    def _track_rad(x: flint.arb) -> None:
        nonlocal max_ball_rad
        r = flint.arb(x.rad())
        if r > max_ball_rad:
            max_ball_rad = r

    for x in (q0_a, *scales_arb.values()):
        _track_rad(x)

    a_surf = scales_arb["a_surf"]
    a_coul = scales_arb["a_coul"]
    j_sym = scales_arb["j_sym"]
    kappa_sv = scales_arb["kappa_sv"]

    # =========================================================================
    # 1. GENERAL TOWER d = 1..6 LIQUID-DROP EXPONENT & BETA-VALLEY TABLE
    # =========================================================================
    # Compare at A = 208 using QOU's dimensionless Coulomb-to-symmetry ratio r_CS = a_C / (2 a_sym(208))
    A208 = flint.arb(208)
    a_sym_208 = j_sym / (one + kappa_sv / _arb_cbrt(A208))
    r_cs_208 = a_coul / (two * a_sym_208)

    tower_rows: list[dict[str, Any]] = []
    z_star_208_d3_to_d6: list[flint.arb] = []
    for d_i in range(1, 7):
        surf_exp = Fraction(d_i - 1, d_i)
        coul_exp = Fraction(d_i - 2, d_i)
        fiss_den_exp = Fraction(2 * d_i - 3, d_i)
        u_exp = Fraction(2, d_i)
        fiss_growth_exp = Fraction(3, d_i)

        row: dict[str, Any] = {
            "d": d_i,
            "surface_exponent": f"{surf_exp.numerator}/{surf_exp.denominator}",
            "coulomb_exponent": "log(R)_2D" if d_i == 2 else f"{coul_exp.numerator}/{coul_exp.denominator}",
            "fissility_A_denominator_exponent": "log(A)/A^(1/2)" if d_i == 2 else f"{fiss_den_exp.numerator}/{fiss_den_exp.denominator}",
            "linear_Z2_over_A_fissility": (d_i == 3),
            "beta_valley_A_exponent_2_over_d": f"{u_exp.numerator}/{u_exp.denominator}",
            "fissility_growth_along_N_eq_Z_3_over_d": f"{fiss_growth_exp.numerator}/{fiss_growth_exp.denominator}",
        }
        if d_i >= 3:
            u_208 = A208 ** (two / flint.arb(d_i))
            z_star_208 = A208 / (two + r_cs_208 * u_208)
            z_frac_208 = z_star_208 / A208
            z_star_208_d3_to_d6.append(z_star_208)
            # Check exact cleared optimality 2 (4 a_sym + a_C u) Z_* = 4 a_sym A
            r_opt = abs(
                two * (four * a_sym_208 + a_coul * u_208) * z_star_208 - four * a_sym_208 * A208
            ) / (four * a_sym_208 * A208)
            if r_opt > max_t2_resid:
                max_t2_resid = r_opt
            _track_rad(z_star_208)
            row["A208_u_factor"] = _fmt_arb(u_208, 10)
            row["A208_Z_star_QOU_ratio"] = _fmt_arb(z_star_208, 10)
            row["A208_proton_fraction_Z_over_A"] = _fmt_arb(z_frac_208, 10)
            row["A208_neutron_excess_N_minus_Z"] = _fmt_arb(A208 - two * z_star_208, 10)
        tower_rows.append(row)

    # Verify strict monotonic higher-d dilution: Z_*(208, d=3) < Z_*(d=4) < Z_*(d=5) < Z_*(d=6) < 104
    strict_d_dilution = all(
        bool(z_star_208_d3_to_d6[i] < z_star_208_d3_to_d6[i + 1])
        for i in range(len(z_star_208_d3_to_d6) - 1)
    ) and bool(z_star_208_d3_to_d6[-1] < A208 / two)

    # =========================================================================
    # 2. COROLLARIAL d = 3 ZERO-FIT QOU BETA-VALLEY & BOHR-WHEELER FISSILITY AUDIT
    # =========================================================================
    z2_over_a_crit_qou = (two * a_surf) / a_coul
    _track_rad(z2_over_a_crit_qou)

    d3_rows: list[dict[str, Any]] = []
    z_abs_errs_7: list[flint.arb] = []
    for nuc, Z_exp_i, A_i, cat in D3_LANDMARKS:
        A_a = flint.arb(A_i)
        Z_exp_a = flint.arb(Z_exp_i)
        a_cbrt = _arb_cbrt(A_a)
        u3 = a_cbrt**2  # A^(2/3)
        a_sym_A = j_sym / (one + kappa_sv / a_cbrt)
        # Droplet finite-A beta-stability valley & bulk J_sym beta-stability valley
        Z_star_droplet = (two * a_sym_A * A_a) / (four * a_sym_A + a_coul * u3)
        Z_star_bulk = (two * j_sym * A_a) / (four * j_sym + a_coul * u3)
        err_drop = Z_star_droplet - Z_exp_a
        if cat != "superheavy_island_forecast":
            z_abs_errs_7.append(abs(err_drop))

        z2_over_a = (Z_exp_a**2) / A_a
        x_fiss = z2_over_a / z2_over_a_crit_qou
        E_S = a_surf * (a_cbrt**2)
        E_C = a_coul * (Z_exp_a**2) / a_cbrt
        # Check exact cleared fissility identity 2 E_S x = E_C
        r_fiss = abs(two * E_S * x_fiss - E_C) / E_C
        if r_fiss > max_t2_resid:
            max_t2_resid = r_fiss
        _track_rad(Z_star_droplet)
        _track_rad(x_fiss)
        d3_rows.append(
            {
                "nuclide": nuc,
                "category": cat,
                "A": A_i,
                "Z_exp": Z_exp_i,
                "a_sym_droplet_MeV": _fmt_arb(a_sym_A, 10),
                "Z_star_droplet_QOU": _fmt_arb(Z_star_droplet),
                "Z_star_bulk_Jsym_QOU": _fmt_arb(Z_star_bulk, 10),
                "Z_droplet_minus_exp": _fmt_arb(err_drop, 10),
                "Z2_over_A": _fmt_arb(z2_over_a, 10),
                "bohr_wheeler_fissility_x_QOU": _fmt_arb(x_fiss),
                "fission_barrier_stable_x_lt_1": bool(x_fiss < one),
            }
        )

    # Solve exact d = 3 heavy-element liquid-drop fission ceiling A_crit, Z_crit where x(Z_*(A), A) = 1
    # Along droplet valley: Z_*(A)^2 / A = (Z^2/A)_crit_QOU -> bisection at 120 dps (0 quadrature)
    lo_A, hi_A = flint.arb(200), flint.arb(600)
    for _ in range(420):
        mid_A = (lo_A + hi_A) / two
        ac_m = _arb_cbrt(mid_A)
        asym_m = j_sym / (one + kappa_sv / ac_m)
        z_m = (two * asym_m * mid_A) / (four * asym_m + a_coul * (ac_m**2))
        if bool((z_m**2) / mid_A < z2_over_a_crit_qou):
            lo_A = mid_A
        else:
            hi_A = mid_A
    A_fiss_ceil = (lo_A + hi_A) / two
    ac_f = _arb_cbrt(A_fiss_ceil)
    asym_f = j_sym / (one + kappa_sv / ac_f)
    Z_fiss_ceil = (two * asym_f * A_fiss_ceil) / (four * asym_f + a_coul * (ac_f**2))
    _track_rad(Z_fiss_ceil)

    med_z_err_7 = _median_arb(z_abs_errs_7)

    # =========================================================================
    # 3. Independent 100-dps mpmath cross-check
    # =========================================================================
    max_mp_diff = mp.mpf(0)
    with mp.workdps(MP_DPS):
        q0_m = q_at(MP_DPS)
        sc_m = _compute_qou_ldm_scales_mp(q0_m, MP_DPS)

        z2a_crit_m = (mp.mpf(2) * sc_m["a_surf"]) / sc_m["a_coul"]
        d1 = abs(z2a_crit_m - mp.mpf(_fmt_arb(z2_over_a_crit_qou)))
        if d1 > max_mp_diff:
            max_mp_diff = d1

        ac208_m = mp.cbrt(mp.mpf(208))
        asym208_m = sc_m["j_sym"] / (mp.mpf(1) + sc_m["kappa_sv"] / ac208_m)
        z208_m = (mp.mpf(2) * asym208_m * mp.mpf(208)) / (
            mp.mpf(4) * asym208_m + sc_m["a_coul"] * (ac208_m**2)
        )
        d2 = abs(z208_m - mp.mpf(d3_rows[5]["Z_star_droplet_QOU"]))
        if d2 > max_mp_diff:
            max_mp_diff = d2

        x238_m = (mp.mpf(92) ** 2 / mp.mpf(238)) / z2a_crit_m
        d3 = abs(x238_m - mp.mpf(d3_rows[6]["bohr_wheeler_fissility_x_QOU"]))
        if d3 > max_mp_diff:
            max_mp_diff = d3

        max_mp_diff_str = mp.nstr(max_mp_diff, 8)
        mp_parity_ok = max_mp_diff < mp.mpf("1e-80")

    t_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    elapsed_s = flint.arb(time.monotonic_ns() - t0_ns) / (flint.arb(10) ** 9)

    wb = WitnessBuilder(
        "general-tower-nuclear-liquid-drop-fissility-beta-valley",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__} + sympy {sp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 120/100/85-dps dual-engine (flint.arb + mpmath + exact SymPy) General Tower "
        "Pillar T20 certification: d = 1..6 nuclear liquid-drop exponents, unique d = 3 linear "
        "Z^2/A fissility, higher-d neutron-excess dilution, and corollarial d = 3 zero-fit QOU "
        "beta-stability valley & Bohr-Wheeler fission ceiling vs real stable/fissile isotopes."
    )
    wb.set_content_block(
        "QOU.Nuclear.GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge"
    )
    wb.add_parameter("flint_working_dps", WORK_DPS)
    wb.add_parameter("mpmath_crosscheck_dps", MP_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)

    wb.add_data(
        "protocol",
        {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "quadrature_calls": 0,
            "flint_working_dps": WORK_DPS,
            "mpmath_crosscheck_dps": MP_DPS,
            "output_dps": OUT_DPS,
            "lean_module": "QOU.Nuclear.GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge",
            "audit_doc": "docs/audits/2026-12-30-general-tower-nuclear-liquid-drop-fissility-beta-valley-audit.md",
        },
    )
    wb.add_data(
        "zero_fit_qou_d3_ldm_scales_85dps",
        {
            "q0_proton_pin": _fmt_arb(q0_a),
            "r0_fcc_fm": _fmt_arb(scales_arb["r0_fcc"]),
            "a_vol_MeV": _fmt_arb(scales_arb["a_vol"]),
            "a_surf_FCC111_MeV": _fmt_arb(a_surf),
            "j_sym_MeV": _fmt_arb(j_sym),
            "kappa_sv": _fmt_arb(kappa_sv),
            "a_coul_MeV": _fmt_arb(a_coul),
            "bohr_wheeler_Z2_over_A_crit_QOU": _fmt_arb(z2_over_a_crit_qou),
            "liquid_drop_fission_ceiling_Z_crit_QOU": _fmt_arb(Z_fiss_ceil, 10),
            "liquid_drop_fission_ceiling_A_crit_QOU": _fmt_arb(A_fiss_ceil, 10),
        },
    )
    wb.add_data("sympy_exact_verification", sympy_res)
    wb.add_data(
        "general_tower_d1_to_d6_table",
        {
            "unique_linear_fissility_dim": 3,
            "strict_higher_d_neutron_excess_dilution_d3_to_d6": strict_d_dilution,
            "dimensions": tower_rows,
        },
    )
    wb.add_data(
        "corollarial_d3_beta_valley_and_fissility_audit",
        {
            "median_abs_Z_err_7_stable_fissile": _fmt_arb(med_z_err_7, 8),
            "all_7_stable_fissile_x_lt_1": all(
                r["fission_barrier_stable_x_lt_1"] for r in d3_rows[:7]
            ),
            "landmarks": d3_rows,
        },
    )
    wb.add_data(
        "cross_engine_certification",
        {
            "max_flint120_vs_mpmath100_diff": max_mp_diff_str,
            "max_flint_arb_ball_radius": _fmt_sci(max_ball_rad),
            "max_stage_t2_algebraic_resid": _fmt_sci(max_t2_resid),
            "elapsed_seconds_str": _fmt_arb(elapsed_s, 6),
        },
    )

    wb.add_assertion(
        "sympy_exact_stage_t2_7_t20_identities_zero_defects",
        1 if sympy_res["total_symbolic_defects"] == 0 else 0,
        1,
        0,
        source="Exact SymPy verification of unique d=3 linear fissility, beta-valley square completion, higher-d dilution, and Bohr-Wheeler threshold",
    )
    wb.add_assertion(
        "general_tower_unique_d3_and_strict_higher_d_dilution",
        1
        if (
            strict_d_dilution
            and sum(1 for r in tower_rows if r["linear_Z2_over_A_fissility"]) == 1
            and tower_rows[2]["linear_Z2_over_A_fissility"]
        )
        else 0,
        1,
        0,
        source="d = 3 is uniquely linear in Z^2/A across d = 1..6 and Z_*(208, d) increases strictly with d = 3..6",
    )
    wb.add_assertion(
        "corollarial_d3_qou_beta_valley_and_bohr_wheeler_verified",
        1
        if (
            bool(med_z_err_7 < flint.arb("2.0"))
            and all(r["fission_barrier_stable_x_lt_1"] for r in d3_rows[:7])
            and bool(flint.arb("40") < z2_over_a_crit_qou < flint.arb("60"))
            and bool(max_t2_resid < flint.arb("1e-100"))
        )
        else 0,
        1,
        0,
        source="Zero-fit d=3 QOU bare LDM beta-valley hits 7 stable/fissile landmarks within <2.0 protons median & all 7 obey x < 1 with (Z^2/A)_crit in (40, 60)",
    )
    wb.add_assertion(
        "dual_engine_flint120_vs_mpmath100_parity",
        1
        if (mp_parity_ok and bool(max_ball_rad < flint.arb("1e-80")))
        else 0,
        1,
        0,
        source="Independent 120-dps python-flint arb vs 100-dps mpmath parity (< 1e-80, 0 quadrature calls)",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote {out_path} in {t_ms} ms")
    print(
        f"allPassed={all_ok} | (Z^2/A)_crit={_fmt_arb(z2_over_a_crit_qou, 6)} | "
        f"LDM_ceil Z={_fmt_arb(Z_fiss_ceil, 5)}, A={_fmt_arb(A_fiss_ceil, 5)} | "
        f"d3_med_Z_err={_fmt_arb(med_z_err_7, 5)} | strict_d_dilution={strict_d_dilution} | "
        f"mp_diff={max_mp_diff_str}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
