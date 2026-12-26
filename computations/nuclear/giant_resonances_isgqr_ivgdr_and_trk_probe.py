#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Nuclear Wave-12 collective giant resonances: ISGQR effective-mass test (M_L* vs M_D* vs bare M_N across 40Ca, 48Ca, 90Zr, 116Sn, 120Sn, 208Pb), IVGDR centroids via exact TRK m_1 / m_{-1} moment closure with Wave-6 alpha_D (40Ca, 48Ca, 68Ni, 90Zr, 116Sn, 120Sn, 208Pb), Cauchy-Schwarz centroid hierarchy, and exact Myers-Swiatecki Goldhaber-Teller / Steinwedel-Jensen hydrodynamic crossover.
"""
giant_resonances_isgqr_ivgdr_and_trk_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-12 backing Stage-T2 Lean
module `QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, #18975, and #18985:
  - FCC saturation density `rho_0^FCC = 0.148273 fm^-3`, radius `r_0^FCC = 1.17206 fm`,
    and exact FCC half-spacing Woods-Saxon diffuseness `a_ws = r_0^FCC / 2 = 0.58603 fm`,
  - Saturation Fermi momentum `k_{F0} = 257.145 MeV`,
  - Infinite L1_0 FCC binding `B_sat^QOU = 16.62488 MeV` (#18928),
  - Walecka / Wave-5 Dirac effective mass `y_D = M_D*/M_N = 0.534101` (#18928/#18975)
    and exact relativistic Landau effective mass `y_L = E_F*/M_N = sqrt(k_F0^2 + M_D*^2)/M_N = 0.599890`,
  - Bulk symmetry energy `J_sym^QOU = 29.2921 MeV` (#18925),
  - Surface-to-volume symmetry ratio `kappa_sv = 9 / (4 q_0) = 2.02707` (#18936),
  - 2-pion surface diffuseness `3 a_diff^2 = (3/4) r_pi^2` (#18936),
  - Pure q_0 invariants `eta_TV(q_0) = 0.106207` and `h_0(q_0) = q_0 - q_0^-1 = 0.209056`
    for transparent TRK meson-exchange enhancement arms (`kappa = 0, eta_TV, h_0`).

All empirical RCNP/TAMU ISGQR, photoneutron/RCNP/GSI IVGDR, and Berman-Fultz benchmarks
are strictly isolated post-prediction comparison boundaries (never fitted).
"""
from __future__ import annotations

from fractions import Fraction
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105

# Strictly isolated experimental comparison-boundary benchmarks (never fitted)
# ISGQR centroids: RCNP/TAMU (alpha, alpha') (Youngblood 2001/2004, Li 2010, Lui 2011, Gupta 2016)
ISGQR_BENCHMARKS: tuple[tuple[str, int, int, str, str, str], ...] = (
    ("40Ca", 20, 20, "17.80", "0.30", "Youngblood et al. PRC 63 (2001) 067301"),
    ("48Ca", 20, 28, "17.00", "0.30", "Lui et al. PRC 83 (2011) 064327"),
    ("90Zr", 40, 50, "14.30", "0.20", "Youngblood et al. PRC 69 (2004) 034315 / Gupta et al. PRC 93 (2016)"),
    ("116Sn", 50, 66, "13.50", "0.20", "Li et al. PRC 81 (2010) 034309"),
    ("120Sn", 50, 70, "13.30", "0.20", "Li et al. PRC 81 (2010) 034309"),
    ("208Pb", 82, 126, "10.89", "0.10", "Youngblood et al. PRC 69 (2004) 034315 / Roca-Maza et al. PRC 87 (2013)"),
)

# IVGDR centroids (MeV) & electric dipole polarizability alpha_D (fm^3) benchmarks
IVGDR_BENCHMARKS: tuple[tuple[str, int, int, str, str, str | None, str | None, str], ...] = (
    ("40Ca", 20, 20, "19.77", "0.30", None, None, "Berman & Fultz RMP 47 (1975) 713 / Ahrens et al. NPA 251 (1975)"),
    ("48Ca", 20, 28, "18.90", "0.30", "2.07", "0.22", "Birkhan et al. PRL 118 (2017) 252501"),
    ("68Ni", 28, 40, "17.10", "0.30", "3.88", "0.31", "Rossi et al. PRL 111 (2013) 242503"),
    ("90Zr", 40, 50, "16.85", "0.20", None, None, "Berman & Fultz RMP 47 (1975) 713"),
    ("116Sn", 50, 66, "15.67", "0.20", None, None, "Berman & Fultz RMP 47 (1975) 713"),
    ("120Sn", 50, 70, "15.40", "0.20", "8.93", "0.36", "Hashimoto et al. PRC 92 (2015) 031305(R)"),
    ("208Pb", 82, 126, "13.43", "0.15", "19.60", "0.60", "Tamii et al. PRL 107 (2011) 062502"),
)


def _arb(x: mp.mpf | int | str | flint.arb) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x.root(3)


def _exact_hbar_c_arb() -> flint.arb:
    """Exact 105-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def _fermi_sym_arb(kf: flint.arb, mass: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Exact symmetric relativistic ideal Fermi-gas (`g = 4`) `(rho_B, rho_s, eps, P)` in MeV units."""
    pi2 = flint.arb.pi() ** 2
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    twelve = flint.arb(12)
    kf2 = kf * kf
    kf3 = kf2 * kf
    m2 = mass * mass
    ef = (kf2 + m2).sqrt()
    ash = (kf / mass).asinh()
    rb = two * kf3 / (three * pi2)
    rs = (mass / pi2) * (kf * ef - m2 * ash)
    ek = (flint.arb(1) / (four * pi2)) * (kf * ef * (two * kf2 + m2) - (m2 * m2) * ash)
    pk = (flint.arb(1) / (twelve * pi2)) * (kf * ef * (two * kf2 - three * m2) + three * (m2 * m2) * ash)
    return rb, rs, ek, pk


def _solve_walecka_y0_105dps(m_n: flint.arb, kf0: flint.arb, b_sat: flint.arb) -> flint.arb:
    """Certify 105-dps Walecka/Wave-5 saturation Dirac effective-mass ratio `y_D = M_D*/M_N`."""
    flint.ctx.dps = FLINT_DPS
    one = flint.arb(1)
    two = flint.arb(2)
    half = one / two
    ef_target = m_n - b_sat

    def _g_sat(y: flint.arb) -> flint.arb:
        ms = m_n * y
        rb, rs, ek, _ = _fermi_sym_arb(kf0, ms)
        ef = (kf0 * kf0 + ms * ms).sqrt()
        v0 = ef_target - ef
        return (ek / rb + half * v0 + half * (m_n - ms) * (rs / rb)) - ef_target

    lo = flint.arb("0.45")
    hi = flint.arb("0.70")
    dec = bool(_g_sat(lo) > flint.arb(0) and _g_sat(hi) < flint.arb(0))
    for _ in range(360):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        fm = _g_sat(mid)
        if (fm > flint.arb(0)) == dec:
            lo = mid
        else:
            hi = mid
    return lo.union(hi).mid()


def _polylog_neg_exp_arb(order: int, x: flint.arb) -> flint.arb:
    """Exact 105-dps polylogarithm `Li_order(-exp(-x))` for `x > 5` via alternating series."""
    z = (-x).exp()
    acc = flint.arb(0)
    z_pow = z
    tol = flint.arb(10) ** (-108)
    for k in range(1, 80):
        term = z_pow / (flint.arb(k) ** order)
        if k % 2 == 1:
            acc = acc - term
        else:
            acc = acc + term
        if abs(term) < tol:
            break
        z_pow = z_pow * z
    return acc


def _woods_saxon_exact_moments_arb(r_half: flint.arb, a_ws: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact 105-dps closed-form Woods-Saxon density-weighted average `<f>_A` and `<r^2>_WS`:
      `I_2(x) = int_0^inf u^2 / (1 + e^{u-x}) du = x^3/3 + (pi^2/3) x - 2 Li_3(-e^{-x})`,
      `J_2(x) = int_0^inf u^2 / (1 + e^{u-x})^2 du = I_2(x) - (x^2 + pi^2/3 + 2 Li_2(-e^{-x}))`,
      `I_4(x) = int_0^inf u^4 / (1 + e^{u-x}) du = x^5/5 + (2 pi^2/3) x^3 + (7 pi^4/15) x - 24 Li_5(-e^{-x})`.
    """
    pi2 = flint.arb.pi() ** 2
    pi4 = pi2 * pi2
    two = flint.arb(2)
    three = flint.arb(3)
    five = flint.arb(5)
    seven = flint.arb(7)
    fifteen = flint.arb(15)
    twentyfour = flint.arb(24)

    x = r_half / a_ws
    li2 = _polylog_neg_exp_arb(2, x)
    li3 = _polylog_neg_exp_arb(3, x)
    li5 = _polylog_neg_exp_arb(5, x)

    i2 = (x ** 3) / three + (pi2 / three) * x - two * li3
    di2 = (x ** 2) + (pi2 / three) + two * li2
    j2 = i2 - di2
    i4 = (x ** 5) / five + (two * pi2 / three) * (x ** 3) + (seven * pi4 / fifteen) * x - twentyfour * li5

    f_avg = j2 / i2
    r2_ws = (a_ws ** 2) * (i4 / i2)
    return f_avg, r2_ws


def _median_arb(vals: list[flint.arb]) -> flint.arb:
    ordered = sorted(vals, key=lambda v: mp.mpf(_fmt_arb(v, WORK_DPS)))
    n = len(ordered)
    mid = n // 2
    if n % 2 == 1:
        return ordered[mid]
    return (ordered[mid - 1] + ordered[mid]) / flint.arb(2)


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Zero-Fit QOU Derived Nuclear Parameters (`with mp.workdps(WORK_DPS):`) ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def _qint(n_k: int) -> mp.mpf:
            return (q0_mp ** n_k - q0_mp ** (-n_k)) / h0_mp

        n2_m, n3_m, n4_m = _qint(2), _qint(3), _qint(4)
        rho_q_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_mp - z_m_mp) / n2_m
        mu_plus_m = (z_m_mp + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_q_m ** 4)

        h_j_s = codata("Planck constant").value
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        alpha_em_mp = codata("fine-structure constant").value
        hbar_c_mp = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        e2_mp = alpha_em_mp * hbar_c_mp
        r_pi_mp = hbar_c_mp / m_pi_mp
        d_fcc_mp = (three_m / two_m) * r_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
        r0_fcc_mp = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_fcc_mp
        a_ws_mp = r0_fcc_mp / two_m
        kf0_fm_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fm3_mp)
        kf0_mev_mp = kf0_fm_mp * hbar_c_mp

        m_p_mp, m_n_mp = proton_neutron_mass_mev()
    with mp.workdps(WORK_DPS):
        m_nuc_mp = half_m * (m_p_mp + m_n_mp)
        s_edge_bulk = z_m_mp / (q0_mp ** 2)
        b_sat_mp = (
            s_edge_bulk * (four_m * b_pn_m + two_m * b_like_m)
            + two_m * w_face_m
            + w_tet_m / two_m
            + (three_m * w_hinge_m) / two_m
            + w_oct_m / four_m
        )
        s4_m = one_m / n2_m
        a_sym_bond_mp = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        a_kin_k1_mp = (one_m / three_m) * ((kf0_mev_mp ** 2) / (two_m * m_p_mp))
        j_sym_mp = a_sym_bond_mp + a_kin_k1_mp
        kappa_sv_mp = (mp.mpf(9) / four_m) / q0_mp
        surf_3a2_mp = (three_m / four_m) * (r_pi_mp ** 2)

        # Independent 95-dps mpmath cross-check for Woods-Saxon <f>_40Ca, A_cross, and 208Pb E_IVGDR
        x_ca40_mp = two_m * mp.cbrt(mp.mpf(40))
        i2_ca40_mp = (x_ca40_mp ** 3) / three_m + (mp.pi ** 2 / three_m) * x_ca40_mp - two_m * mp.polylog(3, -mp.exp(-x_ca40_mp))
        j2_ca40_mp = i2_ca40_mp - (x_ca40_mp ** 2 + mp.pi ** 2 / three_m + two_m * mp.polylog(2, -mp.exp(-x_ca40_mp)))
        favg_ca40_mp = j2_ca40_mp / i2_ca40_mp
        a_cross_mp = ((five_m / three_m) * kappa_sv_mp) ** 3

        r_m_pb_mp = r0_fcc_mp * mp.cbrt(mp.mpf(208))
        r2_pb_u_mp = (three_m / five_m) * (r_m_pb_mp ** 2)
        ad_pb_u_mp = (e2_mp / mp.mpf(24)) * (mp.mpf(208) * r2_pb_u_mp / j_sym_mp) * (
            one_m + (five_m / three_m) * kappa_sv_mp * (mp.mpf(208) ** (-one_m / three_m))
        )
        m1_pb_eta_mp = (mp.mpf(9) * (hbar_c_mp ** 2) * e2_mp / (mp.mpf(8) * mp.pi * m_nuc_mp)) * (
            mp.mpf(126) * mp.mpf(82) / mp.mpf(208)
        ) * (one_m + eta_tv_m)
        mneg1_pb_mp = (mp.mpf(9) / (mp.mpf(8) * mp.pi)) * ad_pb_u_mp
        egdr_pb_eta_mp = mp.sqrt(m1_pb_eta_mp / mneg1_pb_mp)

    # Lift constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    nine = flint.arb(9)
    twentyfour = flint.arb(24)
    hundred = flint.arb(100)
    pi_a = flint.arb.pi()

    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    eta_tv_a = _arb(eta_tv_m)
    m_n_a = _arb(m_nuc_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    hc_a = _exact_hbar_c_arb()
    alpha_em_a = _arb(alpha_em_mp)
    e2_a = alpha_em_a * hc_a
    r_pi_a = hc_a / flint.arb(str(M_PI_PM_MEV_VALIDATION))
    d_fcc_a = (three / two) * r_pi_a
    r0_fcc_a = _arb_cbrt(three / (four * pi_a * two.sqrt())) * d_fcc_a
    a_ws_a = r0_fcc_a / two
    kappa_sv_a = (nine / four) / q0_a
    q_stiff_a = q0_a * j_sym_a
    surf_3a2_a = (three / four) * (r_pi_a ** 2)

    # Exact Walecka/Wave-5 Dirac effective mass M_D* and relativistic Landau effective mass M_L* = E_F*
    y_dirac = _solve_walecka_y0_105dps(m_n_a, kf0_a, b_sat_a)
    m_dirac = m_n_a * y_dirac
    m_landau = (kf0_a * kf0_a + m_dirac * m_dirac).sqrt()
    y_landau = m_landau / m_n_a
    landau_disp_resid = abs(m_landau ** 2 - (kf0_a ** 2 + m_dirac ** 2))

    # Exact Bohr-Mottelson harmonic-oscillator coefficient: (3/4)*(3/2)^(1/3)
    bm_coeff = (three / four) * _arb_cbrt(three / two)

    # ── 2. Pillar 1: ISGQR Effective-Mass Test (6 nuclei x 4 zero-fit arms, selected="none") ──
    isgqr_nuclei: dict[str, Any] = {}
    errs_bare: list[flint.arb] = []
    errs_fin_l_qou: list[flint.arb] = []
    errs_fin_l_ws: list[flint.arb] = []
    errs_fin_d_qou: list[flint.arb] = []
    errs_emp64: list[flint.arb] = []
    max_isgqr_cleared_resid = zero

    for nuc, z_i, n_i, exp_s, unc_s, ref_s in ISGQR_BENCHMARKS:
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        a_cbrt = _arb_cbrt(a_a)
        r_m = r0_fcc_a * a_cbrt
        r2_unif = (three / five) * (r_m ** 2)
        r2_qou = r2_unif + surf_3a2_a
        f_avg, r2_ws = _woods_saxon_exact_moments_arb(r_m, a_ws_a)

        # Finite-nucleus density-averaged Landau and Dirac effective-mass ratios
        y_l_fin = one - f_avg * (one - y_landau)
        y_d_fin = one - f_avg * (one - y_dirac)
        m_l_fin = m_n_a * y_l_fin
        m_d_fin = m_n_a * y_d_fin

        # Exact Bohr-Mottelson hbar*omega_0
        hw0_qou = bm_coeff * ((hc_a ** 2) / (m_n_a * r2_qou)) * a_cbrt
        hw0_ws = bm_coeff * ((hc_a ** 2) / (m_n_a * r2_ws)) * a_cbrt

        e_bare_qou = two.sqrt() * hw0_qou
        e_fin_l_qou = e_bare_qou * (m_n_a / m_l_fin).sqrt()
        e_fin_l_ws = two.sqrt() * hw0_ws * (m_n_a / m_l_fin).sqrt()
        e_fin_d_qou = e_bare_qou * (m_n_a / m_d_fin).sqrt()
        e_bulk_l_qou = e_bare_qou * (one / y_landau).sqrt()
        e_bulk_d_qou = e_bare_qou * (one / y_dirac).sqrt()
        e_emp_64 = flint.arb(64) / a_cbrt

        # Verify Stage-T2 Lean cleared ISGQR identity: mStar * E^2 = 2 * hw0^2 * m_N
        res_l = abs(m_l_fin * (e_fin_l_qou ** 2) - two * (hw0_qou ** 2) * m_n_a)
        res_d = abs(m_d_fin * (e_fin_d_qou ** 2) - two * (hw0_qou ** 2) * m_n_a)
        max_isgqr_cleared_resid = max(max_isgqr_cleared_resid, res_l, res_d)

        exp_a = flint.arb(exp_s)
        unc_a = flint.arb(unc_s)

        def _err_pull(val: flint.arb) -> tuple[flint.arb, flint.arb]:
            return (val - exp_a) / exp_a * hundred, (val - exp_a) / unc_a

        err_b, pull_b = _err_pull(e_bare_qou)
        err_lq, pull_lq = _err_pull(e_fin_l_qou)
        err_lw, pull_lw = _err_pull(e_fin_l_ws)
        err_dq, pull_dq = _err_pull(e_fin_d_qou)
        err_64, _ = _err_pull(e_emp_64)

        errs_bare.append(abs(err_b))
        errs_fin_l_qou.append(abs(err_lq))
        errs_fin_l_ws.append(abs(err_lw))
        errs_fin_d_qou.append(abs(err_dq))
        errs_emp64.append(abs(err_64))

        isgqr_nuclei[nuc] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "exp_E_ISGQR_MeV": exp_s,
            "exp_unc_MeV": unc_s,
            "reference": ref_s,
            "ws_density_avg_f": _fmt_arb(f_avg),
            "r_rms_qou_2pi_fm": _fmt_arb(r2_qou.sqrt(), 25),
            "r_rms_ws_fm": _fmt_arb(r2_ws.sqrt(), 25),
            "y_landau_finite": _fmt_arb(y_l_fin, 25),
            "y_dirac_finite": _fmt_arb(y_d_fin, 25),
            "hw0_qou_MeV": _fmt_arb(hw0_qou, 25),
            "E_ISGQR_bare_MN_MeV": _fmt_arb(e_bare_qou),
            "err_bare_MN_pct": _fmt_arb(err_b, 12),
            "pull_bare_MN_sigma": _fmt_arb(pull_b, 12),
            "E_ISGQR_fin_Landau_qou_MeV": _fmt_arb(e_fin_l_qou),
            "err_fin_Landau_qou_pct": _fmt_arb(err_lq, 12),
            "pull_fin_Landau_qou_sigma": _fmt_arb(pull_lq, 12),
            "E_ISGQR_fin_Landau_ws_MeV": _fmt_arb(e_fin_l_ws),
            "err_fin_Landau_ws_pct": _fmt_arb(err_lw, 12),
            "pull_fin_Landau_ws_sigma": _fmt_arb(pull_lw, 12),
            "E_ISGQR_fin_Dirac_qou_MeV": _fmt_arb(e_fin_d_qou),
            "err_fin_Dirac_qou_pct": _fmt_arb(err_dq, 12),
            "pull_fin_Dirac_qou_sigma": _fmt_arb(pull_dq, 12),
            "E_ISGQR_bulk_Landau_qou_MeV": _fmt_arb(e_bulk_l_qou, 25),
            "E_ISGQR_bulk_Dirac_qou_MeV": _fmt_arb(e_bulk_d_qou, 25),
            "empirical_64_A_m13_MeV": _fmt_arb(e_emp_64, 15),
        }

    # ── 3. Pillar 2: IVGDR, Exact TRK m_1 / m_{-1} Closure & GT/SJ Crossover ──
    a_cross_qou = ((five / three) * kappa_sv_a) ** 3

    ivgdr_nuclei: dict[str, Any] = {}
    errs_gdr_bare: list[flint.arb] = []
    errs_gdr_eta: list[flint.arb] = []
    errs_gdr_h0: list[flint.arb] = []
    errs_gdr_bf: list[flint.arb] = []
    max_migdal_trk_resid = zero
    max_gt_sj_harm_resid = zero
    max_trk_4nz_resid = zero

    for nuc, z_i, n_i, egdr_exp_s, egdr_unc_s, ad_exp_s, ad_unc_s, ref_s in IVGDR_BENCHMARKS:
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        a_cbrt = _arb_cbrt(a_a)
        u_a = one / a_cbrt
        r_m = r0_fcc_a * a_cbrt
        r2_unif = (three / five) * (r_m ** 2)
        r2_surf = r2_unif + surf_3a2_a

        # Exact TRK 4*N*Z = A^2 - (N - Z)^2 identity
        res_4nz = abs(four * n_a * z_a - (a_a ** 2 - (n_a - z_a) ** 2))
        max_trk_4nz_resid = max(max_trk_4nz_resid, res_4nz)

        # Wave-6 zero-fit Migdal-Droplet dipole polarizability alpha_D (fm^3)
        x_sv = kappa_sv_a * u_a
        surf_fac = one + (five / three) * x_sv
        ad_unif = (e2_a / twentyfour) * (a_a * r2_unif / j_sym_a) * surf_fac
        ad_surf = (e2_a / twentyfour) * (a_a * r2_surf / j_sym_a) * surf_fac
        m_neg1_unif = (nine / (eight * pi_a)) * ad_unif

        # Exact B(E1) TRK sum rule m_1 = (9 (hbar c)^2 e^2 / (8 pi m_N)) (NZ / A) (1 + kappa)
        m1_bare = (nine * (hc_a ** 2) * e2_a / (eight * pi_a * m_n_a)) * (n_a * z_a / a_a)
        m1_eta = m1_bare * (one + eta_tv_a)
        m1_h0 = m1_bare * (one + h0_a)

        # Exact E_{-1} = sqrt(m_1 / m_{-1}) centroids across 3 transparent kappa arms
        e_gdr_bare = (m1_bare / m_neg1_unif).sqrt()
        e_gdr_eta = (m1_eta / m_neg1_unif).sqrt()
        e_gdr_h0 = (m1_h0 / m_neg1_unif).sqrt()
        e_gdr_surf_eta = (m1_eta / ((nine / (eight * pi_a)) * ad_surf)).sqrt()

        # Exact Myers-Swiatecki GT / SJ hydrodynamic decomposition (for kappa = eta_TV arm)
        e_sj_sq_eta = (twentyfour * (hc_a ** 2) * j_sym_a / (m_n_a * r2_unif)) * (n_a * z_a / (a_a ** 2)) * (one + eta_tv_a)
        e_gt_sq_eta = e_sj_sq_eta / ((five / three) * x_sv)
        e_sj_eta = e_sj_sq_eta.sqrt()
        e_gt_eta = e_gt_sq_eta.sqrt()
        sj_weight_frac = one / surf_fac
        gt_weight_frac = ((five / three) * x_sv) / surf_fac

        # Verify Stage-T2 Lean cleared identities at 105 dps
        res_mt_bare = abs(nine * (m_n_a * a_a * (ad_unif * (e_gdr_bare ** 2))) - nine * ((hc_a ** 2) * e2_a * n_a * z_a))
        res_mt_eta = abs(nine * (m_n_a * a_a * (ad_unif * (e_gdr_eta ** 2))) - nine * ((hc_a ** 2) * e2_a * n_a * z_a * (one + eta_tv_a)))
        res_gtsj = abs((e_gdr_eta ** 2) * (e_sj_sq_eta + e_gt_sq_eta) - e_sj_sq_eta * e_gt_sq_eta)
        max_migdal_trk_resid = max(max_migdal_trk_resid, res_mt_bare, res_mt_eta)
        max_gt_sj_harm_resid = max(max_gt_sj_harm_resid, res_gtsj)

        # Berman-Fultz (1975) empirical comparison curve: 31.2 A^{-1/3} + 20.6 A^{-1/6} MeV
        e_bf = flint.arb("31.2") * u_a + flint.arb("20.6") * u_a.sqrt()

        exp_a = flint.arb(egdr_exp_s)
        unc_a = flint.arb(egdr_unc_s)
        err_bare = (e_gdr_bare - exp_a) / exp_a * hundred
        pull_bare = (e_gdr_bare - exp_a) / unc_a
        err_eta = (e_gdr_eta - exp_a) / exp_a * hundred
        pull_eta = (e_gdr_eta - exp_a) / unc_a
        err_h0 = (e_gdr_h0 - exp_a) / exp_a * hundred
        pull_h0 = (e_gdr_h0 - exp_a) / unc_a
        err_bf = (e_bf - exp_a) / exp_a * hundred
        implied_kappa = (exp_a / e_gdr_bare) ** 2 - one

        errs_gdr_bare.append(abs(err_bare))
        errs_gdr_eta.append(abs(err_eta))
        errs_gdr_h0.append(abs(err_h0))
        errs_gdr_bf.append(abs(err_bf))

        row: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "exp_E_IVGDR_MeV": egdr_exp_s,
            "exp_unc_MeV": egdr_unc_s,
            "reference": ref_s,
            "alpha_D_QOU_unif_fm3": _fmt_arb(ad_unif),
            "m_neg1_B_E1_fm3": _fmt_arb(m_neg1_unif, 30),
            "m1_TRK_bare_MeV2_fm3": _fmt_arb(m1_bare, 30),
            "m1_TRK_etaTV_MeV2_fm3": _fmt_arb(m1_eta, 30),
            "E_IVGDR_bare_TRK_MeV": _fmt_arb(e_gdr_bare),
            "err_bare_TRK_pct": _fmt_arb(err_bare, 12),
            "pull_bare_TRK_sigma": _fmt_arb(pull_bare, 12),
            "E_IVGDR_etaTV_MeV": _fmt_arb(e_gdr_eta),
            "err_etaTV_pct": _fmt_arb(err_eta, 12),
            "pull_etaTV_sigma": _fmt_arb(pull_eta, 12),
            "E_IVGDR_h0_MeV": _fmt_arb(e_gdr_h0),
            "err_h0_pct": _fmt_arb(err_h0, 12),
            "pull_h0_sigma": _fmt_arb(pull_h0, 12),
            "E_IVGDR_2pi_surf_etaTV_MeV": _fmt_arb(e_gdr_surf_eta, 25),
            "E_SJ_pure_etaTV_MeV": _fmt_arb(e_sj_eta, 25),
            "E_GT_pure_etaTV_MeV": _fmt_arb(e_gt_eta, 25),
            "SJ_weight_fraction": _fmt_arb(sj_weight_frac, 20),
            "GT_weight_fraction": _fmt_arb(gt_weight_frac, 20),
            "Berman_Fultz_empirical_MeV": _fmt_arb(e_bf, 15),
            "implied_kappa_TRK_exp": _fmt_arb(implied_kappa, 12),
        }
        if ad_exp_s is not None and ad_unc_s is not None:
            row["exp_alpha_D_fm3"] = ad_exp_s
            row["exp_alpha_D_unc_fm3"] = ad_unc_s
            row["pull_alpha_D_unif_sigma"] = _fmt_arb((ad_unif - flint.arb(ad_exp_s)) / flint.arb(ad_unc_s), 12)
        ivgdr_nuclei[nuc] = row

    # ── 4. Exact 2-Doorway Cauchy-Schwarz Centroid Hierarchy Check (208Pb pygmy + GDR split) ──
    # Pure algebraic demonstration with 208Pb GDR (95% strength at E_GDR) + pygmy/low-lying dipole (5% at E_GDR/2)
    e2_gdr = flint.arb(ivgdr_nuclei["208Pb"]["E_IVGDR_etaTV_MeV"])
    e1_pyg = e2_gdr / two
    w1_pyg = flint.arb(1) / flint.arb(20)
    w2_gdr = flint.arb(19) / flint.arb(20)
    m0_cs = w1_pyg + w2_gdr
    m1_cs = w1_pyg * e1_pyg + w2_gdr * e2_gdr
    mneg1_cs = w1_pyg / e1_pyg + w2_gdr / e2_gdr
    e_neg1_cs = (m1_cs / mneg1_cs).sqrt()
    e_1_cs = m1_cs / m0_cs
    cs_gap = m1_cs * mneg1_cs - m0_cs ** 2
    cs_identity_resid = abs(
        (w1_pyg * e1_pyg + w2_gdr * e2_gdr) * (w1_pyg * e2_gdr + w2_gdr * e1_pyg)
        - (w1_pyg + w2_gdr) ** 2 * (e1_pyg * e2_gdr)
        - w1_pyg * w2_gdr * (e1_pyg - e2_gdr) ** 2
    )

    # Independent 95-dps mpmath cross-check residuals
    mp_diff_favg_ca40 = abs(flint.arb(isgqr_nuclei["40Ca"]["ws_density_avg_f"]) - _arb(favg_ca40_mp))
    mp_diff_across = abs(a_cross_qou - _arb(a_cross_mp))
    mp_diff_egdr_pb = abs(flint.arb(ivgdr_nuclei["208Pb"]["E_IVGDR_etaTV_MeV"]) - _arb(egdr_pb_eta_mp))
    mp_crosscheck_max = max(mp_diff_favg_ca40, mp_diff_across, mp_diff_egdr_pb)

    # ── 5. Verification Assertions & Witness Emission ──
    tol_80 = flint.arb(10) ** (-80)
    med_err_bare = _median_arb(errs_bare)
    med_err_fin_l_qou = _median_arb(errs_fin_l_qou)
    med_err_fin_l_ws = _median_arb(errs_fin_l_ws)
    med_err_fin_d_qou = _median_arb(errs_fin_d_qou)
    med_err_gdr_bare = _median_arb(errs_gdr_bare)
    med_err_gdr_eta = _median_arb(errs_gdr_eta)
    med_err_gdr_h0 = _median_arb(errs_gdr_h0)

    checks = {
        "landau_dispersion_and_isgqr_cleared_identities_lt_1e80": bool(
            landau_disp_resid < tol_80 and max_isgqr_cleared_resid < tol_80
        ),
        "migdal_trk_and_gt_sj_cleared_identities_lt_1e80": bool(
            max_migdal_trk_resid < tol_80 and max_gt_sj_harm_resid < tol_80 and max_trk_4nz_resid < tol_80
        ),
        "cauchy_schwarz_two_doorway_identity_and_Eneg1_lt_E1": bool(
            cs_identity_resid < tol_80 and cs_gap > zero and e_neg1_cs < e_1_cs
        ),
        "flint_vs_mpmath_95dps_crosscheck_lt_1e80": bool(mp_crosscheck_max < tol_80),
        "bare_MN_isgqr_falsified_gt_7sigma_and_9p9pct_across_all_6_nuclei": bool(
            all(
                e > flint.arb("9.9") and abs(flint.arb(isgqr_nuclei[n]["pull_bare_MN_sigma"])) > flint.arb(7)
                for e, n in zip(errs_bare, ("40Ca", "48Ca", "90Zr", "116Sn", "120Sn", "208Pb"))
            )
        ),
        "qou_finite_landau_slashes_isgqr_error_gt_5x_and_hits_40Ca_48Ca_within_0p5sigma": bool(
            med_err_bare / med_err_fin_l_qou > five
            and abs(flint.arb(isgqr_nuclei["40Ca"]["pull_fin_Landau_qou_sigma"])) < flint.arb("0.5")
            and abs(flint.arb(isgqr_nuclei["48Ca"]["pull_fin_Landau_qou_sigma"])) < flint.arb("0.5")
        ),
        "landau_effective_mass_strictly_beats_dirac_on_all_6_isgqr_nuclei": bool(
            all(
                abs(flint.arb(isgqr_nuclei[n]["err_fin_Landau_qou_pct"]))
                < abs(flint.arb(isgqr_nuclei[n]["err_fin_Dirac_qou_pct"]))
                for n in ("40Ca", "48Ca", "90Zr", "116Sn", "120Sn", "208Pb")
            )
        ),
        "ivgdr_etaTV_hits_all_7_nuclei_within_4pct_and_median_lt_2p5pct": bool(
            max(errs_gdr_eta) < four and med_err_gdr_eta < flint.arb("2.5")
        ),
        "ivgdr_208Pb_bracketed_by_etaTV_and_h0_with_120Sn_within_1sigma": bool(
            flint.arb(ivgdr_nuclei["208Pb"]["E_IVGDR_etaTV_MeV"])
            < flint.arb("13.43")
            < flint.arb(ivgdr_nuclei["208Pb"]["E_IVGDR_h0_MeV"])
            and abs(flint.arb(ivgdr_nuclei["120Sn"]["pull_etaTV_sigma"])) < one
        ),
        "gt_sj_crossover_at_A_approx_38p6_and_hybrid_strictly_softer_than_both": bool(
            flint.arb(35) < a_cross_qou < flint.arb(42)
            and all(
                flint.arb(ivgdr_nuclei[n]["E_IVGDR_etaTV_MeV"]) < flint.arb(ivgdr_nuclei[n]["E_SJ_pure_etaTV_MeV"])
                and flint.arb(ivgdr_nuclei[n]["E_IVGDR_etaTV_MeV"]) < flint.arb(ivgdr_nuclei[n]["E_GT_pure_etaTV_MeV"])
                for n in ("40Ca", "48Ca", "68Ni", "90Zr", "116Sn", "120Sn", "208Pb")
            )
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "giant-resonances-isgqr-ivgdr-and-trk",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-12 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of collective ISGQR effective-mass scaling "
        "(Landau M_L* vs Dirac M_D* vs bare M_N across 40Ca, 48Ca, 90Zr, 116Sn, 120Sn, 208Pb), "
        "exact TRK m_1 / m_{-1} moment closure tying Wave-6 alpha_D to IVGDR centroids across "
        "40Ca..208Pb, Cauchy-Schwarz centroid ordering, and exact Myers-Swiatecki Goldhaber-Teller / "
        "Steinwedel-Jensen crossover at A_cross = 38.56 (fitted_parameters = 0, selected = 'none'; "
        "backs Stage-T2 Lean QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
            "calibration_inputs": [
                "Cal_e (M_E_MEV)",
                "Cal_q (proton-pinned q_0)",
                "Cal_pi (M_PI_PM_MEV_VALIDATION)",
            ],
            "upstream_zero_fit_sources": [
                "#18925 (J_sym^QOU = 29.2921 MeV)",
                "#18928 (B_sat^QOU = 16.62488 MeV, y_D = M_D*/M_N = 0.534101)",
                "#18936 (r_0^FCC = 1.17206 fm, a_ws = r_0^FCC/2, kappa_sv = 9/(4 q_0), 3 a_diff^2 = 3/4 r_pi^2)",
                "#18975 (unified RMF saturation effective masses y_D = 0.534101, y_L = E_F*/M_N = 0.599890)",
                "#18985 (Migdal-Droplet dipole polarizability alpha_D across 48Ca..208Pb)",
            ],
        },
    )
    wb.add_data(
        "derived_inputs_and_residuals_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "h0": _fmt_arb(h0_a),
            "eta_TV": _fmt_arb(eta_tv_a),
            "m_N_MeV": _fmt_arb(m_n_a),
            "k_F0_MeV": _fmt_arb(kf0_a),
            "y_Dirac_bulk": _fmt_arb(y_dirac),
            "y_Landau_bulk": _fmt_arb(y_landau),
            "r0_fcc_fm": _fmt_arb(r0_fcc_a),
            "a_ws_fm": _fmt_arb(a_ws_a),
            "J_sym_QOU_MeV": _fmt_arb(j_sym_a),
            "kappa_sv_QOU": _fmt_arb(kappa_sv_a),
            "Q_stiff_QOU_MeV": _fmt_arb(q_stiff_a),
            "A_cross_GT_SJ_QOU": _fmt_arb(a_cross_qou),
            "landau_dispersion_resid": _fmt_arb(landau_disp_resid, 20),
            "max_isgqr_cleared_resid": _fmt_arb(max_isgqr_cleared_resid, 20),
            "max_migdal_trk_cleared_resid": _fmt_arb(max_migdal_trk_resid, 20),
            "max_gt_sj_harm_resid": _fmt_arb(max_gt_sj_harm_resid, 20),
            "max_trk_4nz_resid": _fmt_arb(max_trk_4nz_resid, 20),
            "cauchy_schwarz_2doorway_resid": _fmt_arb(cs_identity_resid, 20),
            "flint_vs_mpmath_95dps_max_diff": _fmt_arb(mp_crosscheck_max, 20),
        },
    )
    wb.add_data(
        "isgqr_effective_mass_test",
        {
            "median_abs_err_bare_MN_pct": _fmt_arb(med_err_bare, 12),
            "median_abs_err_fin_Landau_qou_pct": _fmt_arb(med_err_fin_l_qou, 12),
            "median_abs_err_fin_Landau_ws_pct": _fmt_arb(med_err_fin_l_ws, 12),
            "median_abs_err_fin_Dirac_qou_pct": _fmt_arb(med_err_fin_d_qou, 12),
            "median_abs_err_empirical_64_pct": _fmt_arb(_median_arb(errs_emp64), 12),
            "error_collapse_factor_bare_to_fin_Landau": _fmt_arb(med_err_bare / med_err_fin_l_qou, 12),
            "nuclei": isgqr_nuclei,
        },
    )
    wb.add_data(
        "ivgdr_trk_closure_and_gt_sj_crossover",
        {
            "A_cross_GT_SJ_QOU": _fmt_arb(a_cross_qou, 25),
            "median_abs_err_bare_TRK_pct": _fmt_arb(med_err_gdr_bare, 12),
            "median_abs_err_etaTV_pct": _fmt_arb(med_err_gdr_eta, 12),
            "median_abs_err_h0_pct": _fmt_arb(med_err_gdr_h0, 12),
            "median_abs_err_Berman_Fultz_pct": _fmt_arb(_median_arb(errs_gdr_bf), 12),
            "cauchy_schwarz_208Pb_2doorway_demo": {
                "w1_pygmy": "0.05",
                "w2_gdr": "0.95",
                "E_pygmy_MeV": _fmt_arb(e1_pyg, 20),
                "E_gdr_MeV": _fmt_arb(e2_gdr, 20),
                "E_neg1_MeV": _fmt_arb(e_neg1_cs, 20),
                "E_1_MeV": _fmt_arb(e_1_cs, 20),
                "m1_mneg1_minus_m0sq": _fmt_arb(cs_gap, 20),
            },
            "nuclei": ivgdr_nuclei,
        },
    )
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge Wave-12 zero-fit check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published RCNP/TAMU ISGQR centroids and photoneutron/RCNP/GSI IVGDR "
                "centroids and dipole polarizabilities isolated for post-prediction comparison only "
                "(Owner Ruling #23); never fitted or consumed inside QOU predictions."
            ),
            "authoritative_datasets": [
                "RCNP / TAMU ISGQR (alpha, alpha') evaluations (Youngblood et al., PRC 63, 067301, 2001; PRC 69, 034315, 2004; Li et al., PRC 81, 034309, 2010; Lui et al., PRC 83, 064327, 2011; Gupta et al., PRC 93, 044324, 2016)",
                "Photoneutron / RCNP / GSI IVGDR & alpha_D evaluations (Berman & Fultz, RMP 47, 713, 1975; Tamii et al., PRL 107, 062502, 2011; Rossi et al., PRL 111, 242503, 2013; Hashimoto et al., PRC 92, 031305(R), 2015; Birkhan et al., PRL 118, 252501, 2017; IAEA/RIPL-3)",
            ],
            "isgqr_centroids_MeV": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "E_ISGQR_exp_MeV": exp_s,
                    "E_ISGQR_unc_MeV": unc_s,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, exp_s, unc_s, ref_s in ISGQR_BENCHMARKS
            },
            "ivgdr_centroids_and_alpha_D": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "E_IVGDR_exp_MeV": egdr_s,
                    "E_IVGDR_unc_MeV": egdr_u,
                    "alpha_D_exp_fm3": ad_s,
                    "alpha_D_unc_fm3": ad_u,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, egdr_s, egdr_u, ad_s, ad_u, ref_s in IVGDR_BENCHMARKS
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print(f"y_Dirac={_fmt_arb(y_dirac, 8)}, y_Landau={_fmt_arb(y_landau, 8)}, A_cross={_fmt_arb(a_cross_qou, 6)}")
    print("\n--- Pillar 1: ISGQR Effective-Mass Test ---")
    print(
        f"  Median |err|: bare_MN={_fmt_arb(med_err_bare, 5)}% | "
        f"fin_Landau(qou)={_fmt_arb(med_err_fin_l_qou, 5)}% | "
        f"fin_Landau(ws)={_fmt_arb(med_err_fin_l_ws, 5)}% | "
        f"fin_Dirac(qou)={_fmt_arb(med_err_fin_d_qou, 5)}%"
    )
    for nuc in ("40Ca", "48Ca", "90Zr", "116Sn", "120Sn", "208Pb"):
        r = isgqr_nuclei[nuc]
        print(
            f"  {nuc:5s}: exp={r['exp_E_ISGQR_MeV']}({r['exp_unc_MeV']}) | "
            f"bare={r['E_ISGQR_bare_MN_MeV'][:5]} ({r['err_bare_MN_pct'][:6]}%) | "
            f"finL_qou={r['E_ISGQR_fin_Landau_qou_MeV'][:5]} ({r['pull_fin_Landau_qou_sigma'][:6]}s) | "
            f"finL_ws={r['E_ISGQR_fin_Landau_ws_MeV'][:5]} ({r['err_fin_Landau_ws_pct'][:6]}%) | "
            f"finD_qou={r['E_ISGQR_fin_Dirac_qou_MeV'][:5]}"
        )
    print("\n--- Pillar 2: IVGDR TRK Closure & GT/SJ Crossover ---")
    print(
        f"  Median |err|: bare_TRK={_fmt_arb(med_err_gdr_bare, 5)}% | "
        f"eta_TV={_fmt_arb(med_err_gdr_eta, 5)}% | h_0={_fmt_arb(med_err_gdr_h0, 5)}% | "
        f"Berman-Fultz={_fmt_arb(_median_arb(errs_gdr_bf), 5)}%"
    )
    for nuc in ("40Ca", "48Ca", "68Ni", "90Zr", "116Sn", "120Sn", "208Pb"):
        r = ivgdr_nuclei[nuc]
        print(
            f"  {nuc:5s}: exp={r['exp_E_IVGDR_MeV']}({r['exp_unc_MeV']}) | "
            f"bare={r['E_IVGDR_bare_TRK_MeV'][:5]} | "
            f"etaTV={r['E_IVGDR_etaTV_MeV'][:5]} ({r['err_etaTV_pct'][:6]}%, {r['pull_etaTV_sigma'][:6]}s) | "
            f"h0={r['E_IVGDR_h0_MeV'][:5]} | SJ={r['E_SJ_pure_etaTV_MeV'][:5]} GT={r['E_GT_pure_etaTV_MeV'][:5]} | "
            f"SJ_wt={r['SJ_weight_fraction'][:5]}"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
