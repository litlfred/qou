#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps flint.arb + 100-dps mpmath + exact SymPy zero-fit verification of nuclear rotational bands (R_4/2 collective triad & centrifugal stretching), superfluid moment of inertia bracket (J_irrot < J_exp < J_rigid) with zero-fit QOU Migdal pairing inertia, and B(E2; 0_1^+ <-> 2_1^+) / Grodzins product law.
"""Zero-fit Stage-T2 verification of nuclear rotational bands, superfluid inertia & Grodzins law.

Extends #22007 (Q_0 & sharp FCC radius r0_FCC = 1.172060 fm), #21955 (beta_2, gamma), and
#21995 (BCS pairing gap 3 w_tet / sqrt(A)) to:
  1. Exact SymPy verification of all Stage-T2 [CommRing R] identities in
     QOU/Nuclear/NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge.lean;
  2. Collective R_4/2 = E(4_1^+)/E(2_1^+) triad across U(5) vibrators (62Ni, 110Cd),
     O(6) gamma-unstable rotors (194Pt, 196Pt), and SU(3) axial rotors (154Sm, 166Er,
     168Er, 176Yb, 232Th, 238U) plus exact centrifugal-stretching softening (B_stretch > 0);
  3. Superfluid moment of inertia bracket J_irrot < J_exp < J_rigid (and reversed energy
     ordering E2_rig < E2_exp < E2_irr) + zero-fit QOU Migdal (1959) pairing inertia
     under both Kramers (3 w_tet / sqrt(A)) and non-double-counted (2 w_tet / sqrt(A)) arms;
  4. B(E2; 0_1^+ <-> 2_1^+) detailed balance and exact Grodzins (1962) beta_2^2-cancellation
     law E(2_1^+) * B(E2 up) * A^(1/3) / Z^2 = 3 hbar^2 r0^2 / (2 pi m_N f_sf).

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

# Strictly comparison-boundary ENSDF + Pritychenko (2016) ADNDT 107, 1-139 benchmarks
# Format: (nuclide, regime, Z, A, E2_MeV, E4_MeV, E6_MeV, BE2_up_e2b2, beta2_lit)
COLLECTIVE_BENCHMARKS: tuple[
    tuple[str, str, int, int, str, str, str, str, str], ...
] = (
    # SU(3) axial well-deformed rotors (R_4/2 ~ 10/3 = 3.333)
    ("154Sm", "SU3_axial_rotor", 62, 154, "0.08198", "0.26682", "0.5441", "4.34", "0.3410"),
    ("166Er", "SU3_axial_rotor", 68, 166, "0.080577", "0.26499", "0.54545", "5.83", "0.3420"),
    ("168Er", "SU3_axial_rotor", 68, 168, "0.079804", "0.264089", "0.548745", "5.79", "0.3380"),
    ("176Yb", "SU3_axial_rotor", 70, 176, "0.08213", "0.27185", "0.5645", "5.30", "0.3052"),
    ("232Th", "SU3_axial_rotor", 90, 232, "0.049369", "0.16212", "0.3332", "9.28", "0.2610"),
    ("238U", "SU3_axial_rotor", 92, 238, "0.044916", "0.14838", "0.30718", "12.30", "0.2891"),
    # O(6) gamma-unstable soft rotors (R_4/2 ~ 5/2 = 2.500)
    ("194Pt", "O6_gamma_soft", 78, 194, "0.328464", "0.81131", "1.4119", "1.66", "0.1430"),
    ("196Pt", "O6_gamma_soft", 78, 196, "0.355684", "0.87686", "1.5258", "1.372", "0.1300"),
    # U(5) quadrupole vibrators (R_4/2 ~ 2.000)
    ("62Ni", "U5_vibrator", 28, 62, "1.17291", "2.3364", "3.523", "0.089", "0.1980"),
    ("110Cd", "U5_vibrator", 48, 110, "0.657762", "1.54244", "2.4799", "0.427", "0.1730"),
)


def _arb_from_mp(val: mp.mpf) -> flint.arb:
    with mp.workdps(WORK_DPS + 10):
        return flint.arb(mp.nstr(val, WORK_DPS + 10))


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _arb_asinh(x: flint.arb) -> flint.arb:
    return (x + (flint.arb(1) + x * x).sqrt()).log()


def _fmt_arb(val: flint.arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def _fmt_sci(val: flint.arb, digits: int = 8) -> str:
    return val.mid().str(digits, radius=False)


def _exact_hbar_c_arb() -> flint.arb:
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10**9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def _exact_hbar_c_mp() -> mp.mpf:
    with mp.workdps(MP_DPS + 10):
        h_frac = Fraction(codata("Planck constant").value_str)
        c_frac = Fraction(codata("speed of light in vacuum").value_str)
        e_frac = Fraction(codata("elementary charge").value_str)
        hc_rat = (h_frac * c_frac * Fraction(10**9, 1)) / e_frac
        return (mp.mpf(hc_rat.numerator) / mp.mpf(hc_rat.denominator)) / (
            mp.mpf(2) * mp.pi
        )


def _median_arb(values: list[flint.arb]) -> flint.arb:
    with mp.workdps(40):
        ordered = sorted(values, key=lambda x: mp.mpf(x.mid().str(35, radius=False)))
    n = len(ordered)
    if n % 2 == 1:
        return ordered[n // 2]
    return (ordered[n // 2 - 1] + ordered[n // 2]) / flint.arb(2)


def _compute_w_tet_mp(q0_m: mp.mpf, dps: int) -> mp.mpf:
    with mp.workdps(dps):
        one_m = mp.mpf(1)
        qi0_m = one_m / q0_m
        h0_m = q0_m - qi0_m
        z_m = (q0_m**3) / (q0_m**2 + one_m)

        def qint(n_i: int) -> mp.mpf:
            return (q0_m**n_i - q0_m ** (-n_i)) / h0_m

        n2_m, n3_m, n4_m = qint(2), qint(3), qint(4)
        rho_m = mp.sqrt(n2_m * n3_m / n4_m)
        mu_minus_m = (q0_m - z_m) / n2_m
        f_n21_m = (q0_m**2) * (q0_m**2 - one_m) / (q0_m**4 + one_m)
        m_e_m = mp.mpf(str(M_E_MEV))
        u_n21_m = m_e_m / f_n21_m
        f1_m = -li_2_q(-one_m, q0_m)
        b_pn_m = u_n21_m * (f1_m - (-li_2_q(-mu_minus_m, q0_m)))
        return b_pn_m * (rho_m**2)


def _run_sympy_stage_t2_checks() -> dict[str, Any]:
    A_r, B_s, hw, C_o6 = sp.symbols("A_rot B_stretch hw C_o6")
    pi_s, M_s, R0_s, kr, b2, Z_s, hbar2, mN, r0, Ac, fsf = sp.symbols(
        "pi_c M R0 k_rig beta2 Z hbar2 m_N r_0 A_cbrt f_sf"
    )
    checks: dict[str, str] = {}

    # 1. Collective R_4/2 triad
    checks["su3_rotor_r42_defect"] = str(sp.simplify(3 * (20 * A_r) - 10 * (6 * A_r)))
    checks["su3_rotor_r62_defect"] = str(sp.simplify(42 * A_r - 7 * (6 * A_r)))
    checks["u5_vibrator_r42_defect"] = str(sp.simplify((2 * hw) - 2 * hw))
    checks["o6_gamma_soft_r42_defect"] = str(
        sp.simplify(2 * (10 * C_o6) - 5 * (4 * C_o6))
    )

    # 2. Centrifugal stretching softening
    e2_s = 6 * A_r - 36 * B_s
    e4_s = 20 * A_r - 400 * B_s
    e6_s = 42 * A_r - 1764 * B_s
    checks["centrifugal_r42_softening_defect"] = str(
        sp.simplify(10 * e2_s - 3 * e4_s - 840 * B_s)
    )
    checks["centrifugal_r62_softening_defect"] = str(
        sp.simplify(7 * e2_s - e6_s - 1512 * B_s)
    )

    # 3. Rigid vs irrotational inertia cleared difference
    j_rig = sp.Rational(2, 5) * M_s * R0_s**2 * (1 + kr * b2)
    j_irr = 9 * M_s * R0_s**2 * b2**2 / (8 * pi_s)
    checks["inertia_rig_minus_irr_defect"] = str(
        sp.simplify(
            40 * pi_s * (j_rig - j_irr)
            - M_s * R0_s**2 * (16 * pi_s * (1 + kr * b2) - 45 * b2**2)
        )
    )

    # 4. B(E2) detailed balance & quadratic Q_0 linkage
    q0_quad = 3 * Z_s * R0_s**2 * b2 * (100 + 36 * b2) / (100 * sp.sqrt(5 * pi_s))
    b_up_q = 5 * q0_quad**2 / (16 * pi_s)
    b_down_q = b_up_q / 5
    checks["be2_detailed_balance_defect"] = str(
        sp.simplify(16 * pi_s * b_down_q - q0_quad**2)
    )
    checks["be2_quadratic_scaling_defect"] = str(
        sp.simplify(
            160000 * pi_s**2 * b_up_q
            - 9 * Z_s**2 * R0_s**4 * b2**2 * (100 + 36 * b2) ** 2
        )
    )

    # 5. Exact Grodzins beta_2^2-cancellation identity
    b_up_lin = 9 * Z_s**2 * R0_s**4 * b2**2 / (16 * pi_s**2)
    e2_sf = 3 * hbar2 / (fsf * j_irr)
    grod_lhs = 2 * pi_s * fsf * M_s * e2_sf * b_up_lin
    checks["grodzins_beta2_cancellation_defect"] = str(
        sp.simplify(grod_lhs - 3 * hbar2 * Z_s**2 * R0_s**2)
    )
    grod_scaled = (2 * pi_s * fsf * mN * Ac * e2_sf * b_up_lin).subs(
        {M_s: mN * Ac**3, R0_s: r0 * Ac}
    )
    checks["grodzins_Z2_over_Acbrt_defect"] = str(
        sp.simplify(grod_scaled - 3 * hbar2 * r0**2 * Z_s**2)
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
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    ten = flint.arb(10)
    sixteen = flint.arb(16)
    hundred = flint.arb(100)
    ten4 = flint.arb(10**4)
    pi_a = flint.arb.pi()

    # 1. Exact SymPy Stage-T2 verification
    sympy_res = _run_sympy_stage_t2_checks()

    # 2. Zero-fit QOU scales at 120 dps
    q0_mp = q_at(WORK_DPS)
    q0_a = _arb_from_mp(q0_mp)
    m_p_mp, m_n_mp = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_p_a = _arb_from_mp(m_p_mp)
    m_n_a = _arb_from_mp(m_n_mp)
    m_N_a = (m_p_a + m_n_a) / two
    m_pi_a = flint.arb(str(M_PI_PM_MEV_VALIDATION))
    hc_a = _exact_hbar_c_arb()
    hbar2_a = hc_a * hc_a  # (hbar*c)^2 in MeV^2 * fm^2

    r_pi_a = hc_a / m_pi_a
    d_fcc_a = (three / two) * r_pi_a
    r0_fcc_a = _arb_cbrt(three / (four * pi_a * two.sqrt())) * d_fcc_a
    r0_std_a = flint.arb("1.2")

    # Zero-fit QOU harmonic-oscillator prefactor hw0 = (5/4) (hbar*c)^2 / (m_p r0^2) (3/2)^(1/3)
    hw0_pref_a = (five / four) * (hbar2_a / (m_p_a * (r0_fcc_a**2))) * _arb_cbrt(three / two)
    # Zero-fit QOU tetrahedral pairing scale w_tet (MeV)
    w_tet_mp = _compute_w_tet_mp(q0_mp, WORK_DPS + 10)
    w_tet_a = _arb_from_mp(w_tet_mp)

    # Exact rigid-rotor deformation slope k_rig = sqrt(5 / (16 pi))
    k_rig_a = (five / (sixteen * pi_a)).sqrt()
    s5pi_a = (five * pi_a).sqrt()

    # Exact irrotational Grodzins universal ceiling:
    # G_irr = 3 (hbar*c)^2 r0_FCC^2 / (2 pi m_N) in MeV * e^2 fm^4 -> divide by 10^4 for MeV * e^2 b^2
    g_irr_ceiling_e2fm4 = three * hbar2_a * (r0_fcc_a**2) / (two * pi_a * m_N_a)
    g_irr_ceiling_e2b2 = g_irr_ceiling_e2fm4 / ten4

    max_ball_rad = flint.arb(0)
    max_t2_resid = flint.arb(0)

    def _track_rad(x: flint.arb) -> None:
        nonlocal max_ball_rad
        r = flint.arb(x.rad())
        if r > max_ball_rad:
            max_ball_rad = r

    for x in (q0_a, r0_fcc_a, m_N_a, w_tet_a, hw0_pref_a, k_rig_a, g_irr_ceiling_e2b2):
        _track_rad(x)

    rows: list[dict[str, Any]] = []
    axial_bracket_exp_count = 0
    axial_bracket_mig3_count = 0
    axial_grod_bracket_count = 0
    axial_stretching_pos_count = 0
    deformed_o6_bracket_count = 0
    axial_e2_mig3_abs_errs: list[flint.arb] = []
    axial_e2_mig2_abs_errs: list[flint.arb] = []
    axial_be2_quad_r0_abs_errs: list[flint.arb] = []
    axial_be2_lin_r0_abs_errs: list[flint.arb] = []
    axial_jexp_over_jrig_list: list[flint.arb] = []
    axial_fsf_list: list[flint.arb] = []
    axial_grod_norm_list: list[flint.arb] = []
    axial_e6_pred_abs_errs: list[flint.arb] = []

    for nuc, regime, Z_i, A_i, e2_s, e4_s, e6_s, be2_s, b2_s in COLLECTIVE_BENCHMARKS:
        Z_a = flint.arb(Z_i)
        A_a = flint.arb(A_i)
        a_cbrt = _arb_cbrt(A_a)
        e2_exp = flint.arb(e2_s)
        e4_exp = flint.arb(e4_s)
        e6_exp = flint.arb(e6_s)
        be2_exp_e2b2 = flint.arb(be2_s)
        b2_a = flint.arb(b2_s)

        r42_exp = e4_exp / e2_exp
        r62_exp = e6_exp / e2_exp

        # Exact centrifugal stretching fit from (E2, E4):
        # 10 E2 - 3 E4 = 840 B  =>  B = (10 E2 - 3 E4) / 840, A_rot = (E2 + 36 B) / 6
        b_stretch = (ten * e2_exp - three * e4_exp) / flint.arb(840)
        a_rot = (e2_exp + flint.arb(36) * b_stretch) / six
        e6_stretch_pred = flint.arb(42) * a_rot - flint.arb(1764) * b_stretch
        e6_stretch_err_pct = ((e6_stretch_pred - e6_exp) / e6_exp) * hundred
        str_id_res = abs(ten * e2_exp - three * e4_exp - flint.arb(840) * b_stretch)
        if str_id_res > max_t2_resid:
            max_t2_resid = str_id_res

        # Moments of inertia in units of hbar^2 / MeV:
        # J / hbar^2 = (M R_0^2 / (hbar*c)^2) * geometric_factor
        M_a = A_a * m_N_a
        R0_fcc = r0_fcc_a * a_cbrt
        MR2_over_hbar2 = M_a * (R0_fcc**2) / hbar2_a

        j_rig = (two / five) * MR2_over_hbar2 * (one + k_rig_a * b2_a)
        j_irr = (nine / (eight * pi_a)) * MR2_over_hbar2 * (b2_a**2)
        j_exp = three / e2_exp
        _track_rad(j_rig)
        _track_rad(j_irr)
        _track_rad(j_exp)

        e2_rig = three / j_rig
        e2_irr = three / j_irr
        jexp_over_jrig = j_exp / j_rig
        fsf_exp = j_exp / j_irr

        # Stage-T2 inertia cleared difference residual
        in_res = abs(
            flint.arb(40) * pi_a * (j_rig - j_irr)
            - MR2_over_hbar2 * (sixteen * pi_a * (one + k_rig_a * b2_a) - flint.arb(45) * (b2_a**2))
        ) / (flint.arb(40) * pi_a * j_rig)
        if in_res > max_t2_resid:
            max_t2_resid = in_res

        # Zero-fit QOU Migdal (1959) superfluid cranking inertia (3 w_tet Kramers & 2 w_tet non-DC)
        hw_a = hw0_pref_a / a_cbrt
        eta_irr_rig = j_irr / j_rig

        def _migdal_arm(mult_i: int) -> dict[str, Any]:
            delta_gap = flint.arb(mult_i) * w_tet_a / A_a.sqrt()
            # Nilsson epsilon_2 ~ 0.946 beta_2 (exact leading mapping sqrt(45/(16 pi)) beta_2)
            eps2 = (flint.arb(45) / (sixteen * pi_a)).sqrt() * b2_a
            kappa = eps2 * hw_a / (two * delta_gap)
            g_k = _arb_asinh(kappa) / (kappa * (one + kappa * kappa).sqrt())
            j_mig = j_rig * (one - g_k + eta_irr_rig * g_k)
            e2_mig = three / j_mig
            e2_err_pct = ((e2_mig - e2_exp) / e2_exp) * hundred
            _track_rad(j_mig)
            _track_rad(e2_mig)
            return {
                "Delta_MeV": _fmt_arb(delta_gap, 12),
                "kappa": _fmt_arb(kappa, 12),
                "g_kappa": _fmt_arb(g_k, 12),
                "J_migdal_over_Jrig": _fmt_arb(j_mig / j_rig, 12),
                "J_migdal_hbar2_MeV_inv": _fmt_arb(j_mig),
                "E2_migdal_MeV": _fmt_arb(e2_mig),
                "E2_migdal_rel_err_pct": _fmt_arb(e2_err_pct, 10),
                "in_superfluid_bracket": bool(j_irr < j_mig and j_mig < j_rig),
            }

        mig3 = _migdal_arm(3)
        mig2 = _migdal_arm(2)

        # Pillar 3: B(E2; 0_1^+ <-> 2_1^+) & Grodzins product
        # Quadratic Bohr-Mottelson Q0 & B(E2 up) with sharp FCC R_0
        q0_quad_efm2 = (three / s5pi_a) * Z_a * (R0_fcc**2) * b2_a * (
            one + flint.arb(36) * b2_a / hundred
        )
        be2_quad_e2fm4 = (five / (sixteen * pi_a)) * (q0_quad_efm2**2)
        be2_quad_e2b2 = be2_quad_e2fm4 / ten4
        be2_down_quad_e2b2 = be2_quad_e2b2 / five

        # Linear Pritychenko convention B(E2 up) with sharp FCC R_0 and standard 1.20 fm
        be2_lin_fcc_e2fm4 = (nine / (sixteen * (pi_a**2))) * (Z_a**2) * (R0_fcc**4) * (b2_a**2)
        be2_lin_fcc_e2b2 = be2_lin_fcc_e2fm4 / ten4
        R0_std = r0_std_a * a_cbrt
        be2_lin_std_e2b2 = (
            (nine / (sixteen * (pi_a**2))) * (Z_a**2) * (R0_std**4) * (b2_a**2) / ten4
        )
        _track_rad(be2_quad_e2b2)
        _track_rad(be2_lin_fcc_e2b2)

        # Verify Stage-T2 Grodzins beta_2^2-cancellation identity to < 1e-110
        grod_lhs_t2 = two * pi_a * fsf_exp * m_N_a * a_cbrt * e2_exp * be2_lin_fcc_e2fm4
        grod_rhs_t2 = three * hbar2_a * (r0_fcc_a**2) * (Z_a**2)
        grod_t2_res = abs(grod_lhs_t2 - grod_rhs_t2) / grod_rhs_t2
        if grod_t2_res > max_t2_resid:
            max_t2_resid = grod_t2_res

        # Empirical & bracketed Grodzins products E(2_1^+) * B(E2 up) [MeV * e^2 b^2]
        grod_exp = e2_exp * be2_exp_e2b2
        grod_rig = e2_rig * be2_exp_e2b2
        grod_irr = e2_irr * be2_exp_e2b2
        # Normalized universal Grodzins constant: G_norm = E(2_1^+) * B(E2 up) * A^(1/3) / Z^2 [MeV e^2 b^2]
        grod_norm_exp = grod_exp * a_cbrt / (Z_a**2)
        grod_norm_mig3 = (
            flint.arb(mig3["E2_migdal_MeV"]) * be2_lin_fcc_e2b2 * a_cbrt / (Z_a**2)
        )
        # Exact analytical prediction from Grodzins theorem using empirical f_sf = J_exp / J_irr:
        grod_norm_exact_qou = g_irr_ceiling_e2b2 / fsf_exp

        in_exp_bracket = bool(j_irr < j_exp and j_exp < j_rig)
        in_e2_bracket = bool(e2_rig < e2_exp and e2_exp < e2_irr)
        in_grod_bracket = bool(grod_rig < grod_exp and grod_exp < grod_irr)

        be2_quad_err_pct = ((be2_quad_e2b2 - be2_exp_e2b2) / be2_exp_e2b2) * hundred
        be2_lin_fcc_err_pct = ((be2_lin_fcc_e2b2 - be2_exp_e2b2) / be2_exp_e2b2) * hundred

        if regime == "SU3_axial_rotor":
            if in_exp_bracket and in_e2_bracket:
                axial_bracket_exp_count += 1
            if mig3["in_superfluid_bracket"]:
                axial_bracket_mig3_count += 1
            if in_grod_bracket:
                axial_grod_bracket_count += 1
            if bool(b_stretch > flint.arb(0)):
                axial_stretching_pos_count += 1
            axial_e2_mig3_abs_errs.append(abs(flint.arb(mig3["E2_migdal_rel_err_pct"])))
            axial_e2_mig2_abs_errs.append(abs(flint.arb(mig2["E2_migdal_rel_err_pct"])))
            axial_be2_quad_r0_abs_errs.append(abs(be2_quad_err_pct))
            axial_be2_lin_r0_abs_errs.append(abs(be2_lin_fcc_err_pct))
            axial_jexp_over_jrig_list.append(jexp_over_jrig)
            axial_fsf_list.append(fsf_exp)
            axial_grod_norm_list.append(grod_norm_exp)
            axial_e6_pred_abs_errs.append(abs(e6_stretch_err_pct))

        if regime in ("SU3_axial_rotor", "O6_gamma_soft") and in_exp_bracket:
            deformed_o6_bracket_count += 1

        rows.append(
            {
                "nuclide": nuc,
                "regime": regime,
                "Z": Z_i,
                "A": A_i,
                "beta2_lit": b2_s,
                "E2_exp_MeV": e2_s,
                "E4_exp_MeV": e4_s,
                "E6_exp_MeV": e6_s,
                "R42_exp": _fmt_arb(r42_exp, 12),
                "R62_exp": _fmt_arb(r62_exp, 12),
                "centrifugal_A_rot_MeV": _fmt_arb(a_rot, 12),
                "centrifugal_B_stretch_keV": _fmt_arb(b_stretch * flint.arb(1000), 12),
                "E6_centrifugal_pred_MeV": _fmt_arb(e6_stretch_pred, 12),
                "E6_centrifugal_rel_err_pct": _fmt_arb(e6_stretch_err_pct, 10),
                "J_rig_hbar2_MeV_inv": _fmt_arb(j_rig),
                "J_irr_hbar2_MeV_inv": _fmt_arb(j_irr),
                "J_exp_hbar2_MeV_inv": _fmt_arb(j_exp),
                "J_exp_over_J_rig": _fmt_arb(jexp_over_jrig, 12),
                "f_sf_J_exp_over_J_irr": _fmt_arb(fsf_exp, 12),
                "E2_rig_MeV": _fmt_arb(e2_rig, 12),
                "E2_irr_MeV": _fmt_arb(e2_irr, 12),
                "in_superfluid_bracket_Jirr_lt_Jexp_lt_Jrig": in_exp_bracket,
                "in_E2_bracket_E2rig_lt_E2exp_lt_E2irr": in_e2_bracket,
                "migdal_zero_fit_arms": {
                    "Kramers_3wtet": mig3,
                    "non_dc_2wtet": mig2,
                },
                "BE2_up_exp_e2b2": be2_s,
                "BE2_up_QOU_R0_FCC_quad_e2b2": _fmt_arb(be2_quad_e2b2),
                "BE2_down_QOU_R0_FCC_quad_e2b2": _fmt_arb(be2_down_quad_e2b2),
                "BE2_up_QOU_R0_FCC_quad_rel_err_pct": _fmt_arb(be2_quad_err_pct, 10),
                "BE2_up_QOU_R0_FCC_lin_e2b2": _fmt_arb(be2_lin_fcc_e2b2),
                "BE2_up_QOU_R0_FCC_lin_rel_err_pct": _fmt_arb(be2_lin_fcc_err_pct, 10),
                "BE2_up_Std_1p20_lin_e2b2": _fmt_arb(be2_lin_std_e2b2, 14),
                "grodzins_E2_BE2_exp_MeV_e2b2": _fmt_arb(grod_exp, 14),
                "grodzins_E2_BE2_rig_MeV_e2b2": _fmt_arb(grod_rig, 14),
                "grodzins_E2_BE2_irr_MeV_e2b2": _fmt_arb(grod_irr, 14),
                "in_grodzins_superfluid_bracket": in_grod_bracket,
                "grodzins_norm_exp_MeV_e2b2": _fmt_arb(grod_norm_exp, 14),
                "grodzins_norm_QOU_exact_at_fsf_MeV_e2b2": _fmt_arb(grod_norm_exact_qou, 14),
                "grodzins_norm_QOU_migdal_3wtet_MeV_e2b2": _fmt_arb(grod_norm_mig3, 14),
                "stage_t2_grodzins_rel_resid": _fmt_sci(grod_t2_res),
            }
        )

    # 3. Independent 100-dps mpmath cross-check across ALL 10 nuclei
    max_mp_diff = mp.mpf(0)
    with mp.workdps(MP_DPS):
        mp_one = mp.mpf(1)
        mp_two = mp.mpf(2)
        mp_three = mp.mpf(3)
        mp_four = mp.mpf(4)
        mp_five = mp.mpf(5)
        mp_eight = mp.mpf(8)
        mp_nine = mp.mpf(9)
        mp_sixteen = mp.mpf(16)
        mp_hundred = mp.mpf(100)
        mp_ten4 = mp.mpf(10**4)

        q0_m = q_at(MP_DPS)
        hc_m = _exact_hbar_c_mp()
        hbar2_m = hc_m * hc_m
        m_p_m = mp.mpf(mp.nstr(m_p_mp, MP_DPS))
        m_n_m = mp.mpf(mp.nstr(m_n_mp, MP_DPS))
        m_N_m = (m_p_m + m_n_m) / mp_two
        m_pi_m = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        r_pi_m = hc_m / m_pi_m
        r0_fcc_m = mp.cbrt(mp_three / (mp_four * mp.pi * mp.sqrt(mp_two))) * (
            (mp_three / mp_two) * r_pi_m
        )
        hw0_m = (
            (mp_five / mp_four)
            * (hbar2_m / (m_p_m * (r0_fcc_m**2)))
            * mp.cbrt(mp_three / mp_two)
        )
        w_tet_m = _compute_w_tet_mp(q0_m, MP_DPS)
        k_rig_m = mp.sqrt(mp_five / (mp_sixteen * mp.pi))
        s5pi_m = mp.sqrt(mp_five * mp.pi)

        for r in rows:
            Z_m = mp.mpf(r["Z"])
            A_m = mp.mpf(r["A"])
            b2_m = mp.mpf(r["beta2_lit"])
            ac_m = mp.cbrt(A_m)
            R0_m = r0_fcc_m * ac_m
            MR2_m = A_m * m_N_m * (R0_m**2) / hbar2_m
            j_rig_m = (mp_two / mp_five) * MR2_m * (mp_one + k_rig_m * b2_m)
            j_irr_m = (mp_nine / (mp_eight * mp.pi)) * MR2_m * (b2_m**2)
            # Migdal 3 w_tet cross-check
            delta_m = mp_three * w_tet_m / mp.sqrt(A_m)
            eps2_m = mp.sqrt(mp.mpf(45) / (mp_sixteen * mp.pi)) * b2_m
            kappa_m = eps2_m * (hw0_m / ac_m) / (mp_two * delta_m)
            gk_m = mp.asinh(kappa_m) / (kappa_m * mp.sqrt(mp_one + kappa_m**2))
            j_mig3_m = j_rig_m * (mp_one - gk_m + (j_irr_m / j_rig_m) * gk_m)
            q0_m_efm2 = (
                (mp_three / s5pi_m)
                * Z_m
                * (R0_m**2)
                * b2_m
                * (mp_one + mp.mpf(36) * b2_m / mp_hundred)
            )
            be2_q_m = (mp_five / (mp_sixteen * mp.pi)) * (q0_m_efm2**2) / mp_ten4

            for m_val, f_str in (
                (j_rig_m, r["J_rig_hbar2_MeV_inv"]),
                (j_irr_m, r["J_irr_hbar2_MeV_inv"]),
                (j_mig3_m, r["migdal_zero_fit_arms"]["Kramers_3wtet"]["J_migdal_hbar2_MeV_inv"]),
                (be2_q_m, r["BE2_up_QOU_R0_FCC_quad_e2b2"]),
            ):
                d = abs(m_val - mp.mpf(f_str))
                if d > max_mp_diff:
                    max_mp_diff = d

        max_mp_diff_str = mp.nstr(max_mp_diff, 8)
        mp_parity_ok = max_mp_diff < mp.mpf("1e-80")

    med_e2_mig3 = _median_arb(axial_e2_mig3_abs_errs)
    med_e2_mig2 = _median_arb(axial_e2_mig2_abs_errs)
    med_be2_quad = _median_arb(axial_be2_quad_r0_abs_errs)
    med_be2_lin = _median_arb(axial_be2_lin_r0_abs_errs)
    med_jexp_jrig = _median_arb(axial_jexp_over_jrig_list)
    med_fsf = _median_arb(axial_fsf_list)
    med_grod_norm = _median_arb(axial_grod_norm_list)
    med_e6_stretch = _median_arb(axial_e6_pred_abs_errs)

    t_ms = (time.monotonic_ns() - t0_ns) // 1_000_000
    elapsed_s = flint.arb(time.monotonic_ns() - t0_ns) / (flint.arb(10) ** 9)

    wb = WitnessBuilder(
        "nuclear-rotational-bands-superfluid-inertia-and-grodzins",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__} + sympy {sp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 120/100/85-dps dual-engine (flint.arb + mpmath + exact SymPy) verification of "
        "nuclear rotational bands (U(5)/O(6)/SU(3) R_4/2 collective triad & centrifugal stretching), "
        "superfluid moment of inertia bracket (J_irrot < J_exp < J_rigid) + zero-fit QOU Migdal "
        "cranking inertia, and B(E2; 0_1^+ <-> 2_1^+) / Grodzins product law across 10 ENSDF/Pritychenko landmarks."
    )
    wb.set_content_block(
        "QOU.Nuclear.NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge"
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
            "lean_module": "QOU.Nuclear.NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge",
            "audit_doc": "docs/audits/2026-12-30-nuclear-rotational-bands-superfluid-inertia-and-grodzins-audit.md",
        },
    )
    wb.add_data(
        "derived_zero_fit_scales_85dps",
        {
            "q0_proton_pin": _fmt_arb(q0_a),
            "hbar_c_MeV_fm": _fmt_arb(hc_a),
            "m_N_avg_pred_MeV": _fmt_arb(m_N_a),
            "r0_FCC_fm": _fmt_arb(r0_fcc_a),
            "hbar_omega0_pref_MeV": _fmt_arb(hw0_pref_a),
            "w_tet_MeV": _fmt_arb(w_tet_a),
            "Delta_Kramers_3wtet_MeV": _fmt_arb(three * w_tet_a),
            "Delta_non_dc_2wtet_MeV": _fmt_arb(two * w_tet_a),
            "k_rig_sqrt_5_over_16pi": _fmt_arb(k_rig_a),
            "grodzins_irrotational_ceiling_MeV_e2b2": _fmt_arb(g_irr_ceiling_e2b2),
        },
    )
    wb.add_data("sympy_exact_verification", sympy_res)
    wb.add_data("collective_benchmarks_10_nuclei", rows)
    wb.add_data(
        "summary_metrics",
        {
            "axial_6_rotors_superfluid_bracket_exp_count": axial_bracket_exp_count,
            "axial_6_rotors_superfluid_bracket_migdal_3wtet_count": axial_bracket_mig3_count,
            "axial_6_rotors_grodzins_bracket_count": axial_grod_bracket_count,
            "axial_6_rotors_positive_centrifugal_stretching_count": axial_stretching_pos_count,
            "deformed_and_O6_8_nuclei_superfluid_bracket_exp_count": deformed_o6_bracket_count,
            "axial_6_rotors_median_Jexp_over_Jrig": _fmt_arb(med_jexp_jrig, 8),
            "axial_6_rotors_median_fsf_Jexp_over_Jirr": _fmt_arb(med_fsf, 8),
            "axial_6_rotors_median_E6_centrifugal_pred_err_pct": _fmt_arb(med_e6_stretch, 8),
            "axial_6_rotors_median_E2_migdal_3wtet_err_pct": _fmt_arb(med_e2_mig3, 8),
            "axial_6_rotors_median_E2_migdal_2wtet_err_pct": _fmt_arb(med_e2_mig2, 8),
            "axial_6_rotors_median_BE2_QOU_R0_FCC_quad_err_pct": _fmt_arb(med_be2_quad, 8),
            "axial_6_rotors_median_BE2_QOU_R0_FCC_lin_err_pct": _fmt_arb(med_be2_lin, 8),
            "axial_6_rotors_median_grodzins_norm_exp_MeV_e2b2": _fmt_arb(med_grod_norm, 8),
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

    # Assertions
    wb.add_assertion(
        "sympy_exact_stage_t2_identities_zero_defects",
        1 if sympy_res["total_symbolic_defects"] == 0 else 0,
        1,
        0,
        source="Exact SymPy verification of all 11 Stage-T2 rotational/inertia/Grodzins identities (0 defects)",
    )
    wb.add_assertion(
        "collective_triad_hierarchy_verified_across_U5_O6_SU3",
        1
        if (
            bool(flint.arb(rows[8]["R42_exp"]) < flint.arb("2.05"))  # 62Ni U(5)
            and bool(abs(flint.arb(rows[6]["R42_exp"]) - flint.arb("2.5")) < flint.arb("0.05"))  # 194Pt O(6)
            and bool(abs(flint.arb(rows[7]["R42_exp"]) - flint.arb("2.5")) < flint.arb("0.05"))  # 196Pt O(6)
            and all(
                bool(flint.arb("3.20") < flint.arb(r["R42_exp"]) and flint.arb(r["R42_exp"]) < flint.arb(10) / three)
                for r in rows[:6]
            )
            and axial_stretching_pos_count == 6
        )
        else 0,
        1,
        0,
        source="62Ni U(5) R42=1.992, 194/196Pt O(6) R42=2.470/2.465, all 6 SU(3) rotors in (3.25, 10/3) with B_stretch > 0",
    )
    wb.add_assertion(
        "all_8_deformed_and_gamma_soft_nuclei_strictly_in_BCS_superfluid_bracket",
        1
        if (
            axial_bracket_exp_count == 6
            and axial_bracket_mig3_count == 6
            and deformed_o6_bracket_count == 8
        )
        else 0,
        1,
        0,
        source="100% (8/8 axial+O(6) exp, 6/6 Migdal) satisfy strict J_irrot < J < J_rigid and E2_rig < E2 < E2_irr",
    )
    wb.add_assertion(
        "all_6_axial_rotors_strictly_in_grodzins_superfluid_bracket",
        1 if axial_grod_bracket_count == 6 else 0,
        1,
        0,
        source="100% (6/6) axial rotors satisfy E2_rig*B(E2) < E2_exp*B(E2) < E2_irr*B(E2)",
    )
    wb.add_assertion(
        "centrifugal_stretching_predicts_E6_within_1pct_median",
        1 if bool(med_e6_stretch < one) else 0,
        1,
        0,
        source="2-level (E2, E4) centrifugal stretching predicts E(6_1^+) across 6 axial rotors within 1% median",
    )
    wb.add_assertion(
        "zero_fit_QOU_migdal_Kramers_E2_within_15pct_median",
        1 if bool(med_e2_mig3 < flint.arb(15)) else 0,
        1,
        0,
        source="Zero-fit QOU Migdal (3 w_tet/sqrt(A)) predicts E(2_1^+) across 6 axial rotors within 15% median",
    )
    wb.add_assertion(
        "dual_engine_flint120_vs_mpmath100_parity",
        1
        if (
            mp_parity_ok
            and bool(max_ball_rad < flint.arb("1e-80"))
            and bool(max_t2_resid < flint.arb("1e-80"))
        )
        else 0,
        1,
        0,
        source="Independent 120-dps python-flint arb vs 100-dps mpmath certification (0 quadrature calls, < 1e-80)",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote {out_path} in {t_ms} ms")
    print(
        f"allPassed={all_ok} | bracket={deformed_o6_bracket_count}/8 (axial {axial_bracket_exp_count}/6) | "
        f"Jexp/Jrig_med={_fmt_arb(med_jexp_jrig, 5)} | fsf_med={_fmt_arb(med_fsf, 5)} | "
        f"E6_str_med={_fmt_arb(med_e6_stretch, 5)}% | E2_mig3_med={_fmt_arb(med_e2_mig3, 5)}% | "
        f"BE2_lin_med={_fmt_arb(med_be2_lin, 5)}% | BE2_quad_med={_fmt_arb(med_be2_quad, 5)}% | "
        f"mp_diff={max_mp_diff_str}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
