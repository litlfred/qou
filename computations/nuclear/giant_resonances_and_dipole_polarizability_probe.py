#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of finite-nucleus collective giant resonances (ISGMR breathing mode across 90Zr, 116Sn, 120Sn, 208Pb; falsification of linear QHD-I vs unified Wave-5 q_0-invariant RMF) and Migdal-Droplet electric dipole polarizability alpha_D, Roca-Maza alpha_D*J_sym neutron-skin correlation, TRK sum rule, and IVGDR centroids across 48Ca, 68Ni, 90Zr, 120Sn, 208Pb.
"""
giant_resonances_and_dipole_polarizability_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-6 backing Stage-T2 Lean
module `QOU/Nuclear/GiantResonancesAndDipolePolarizability.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, and Wave-5 PR #18975:
  - FCC saturation density `rho_0^FCC = 0.148273 fm^-3`, radius `r_0^FCC = 1.17206 fm`,
  - Infinite L1_0 FCC binding `B_sat^QOU = 16.62488 MeV` (#18928),
  - Bulk symmetry energy `J_sym^QOU = 29.2921 MeV` (#18925),
  - Surface-to-volume symmetry ratio `kappa_sv = 9 / (4 q_0) = 2.02707` (`Q_stiff = q_0 J_sym = 32.514 MeV`, #18936),
  - 2-pion surface diffuseness `3 a_diff^2 = (3/4) r_pi^2` (#18936),
  - Unified RMF EOS arms from Wave-5 (#18975):
      * `linear_walecka_qhd1` (`zeta_f = 0, xi_wr = 0`, `K_inf = 573.09 MeV`),
      * `wave5_unified_h0_invq0` (`zeta_f = h_0, xi_wr = q_0^-1`, `K_inf = 218.47 MeV`, `L = 54.67 MeV`),
      * `wave5_unified_1over5_invq0` (`zeta_f = 1/5, xi_wr = q_0^-1`, `K_inf = 227.02 MeV`, `L = 54.42 MeV`).

All empirical TAMU/RCNP ISGMR, RCNP/GSI dipole polarizability, and photoneutron IVGDR
centroids are strictly isolated post-prediction comparison benchmarks (never fitted).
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
# ISGMR centroids: TAMU/RCNP (Youngblood et al. 1999/2004, Li et al. 2007/2010, Garg & Colo 2018)
ISGMR_BENCHMARKS: tuple[tuple[str, int, int, str, str, str], ...] = (
    ("90Zr", 40, 50, "17.81", "0.30", "Youngblood et al. PRC 69 (2004) 034315 / Gupta et al. PRC 93 (2016)"),
    ("116Sn", 50, 66, "15.85", "0.20", "Li et al. PRL 99 (2007) 162503 / PRC 81 (2010) 034309"),
    ("120Sn", 50, 70, "15.40", "0.20", "Li et al. PRL 99 (2007) 162503 / PRC 81 (2010) 034309"),
    ("208Pb", 82, 126, "14.17", "0.28", "Youngblood et al. PRL 82 (1999) 691 / Patel et al. PLB 735 (2014)"),
)

# Electric dipole polarizability alpha_D (fm^3) & IVGDR centroid E_IVGDR (MeV) benchmarks
DIPOLE_BENCHMARKS: tuple[tuple[str, int, int, str | None, str | None, str, str], ...] = (
    ("48Ca", 20, 28, "2.07", "0.22", "18.90", "Birkhan et al. PRL 118 (2017) 252501"),
    ("68Ni", 28, 40, "3.88", "0.31", "17.10", "Rossi et al. PRL 111 (2013) 242503"),
    ("90Zr", 40, 50, None, None, "16.85", "Berman & Fultz RMP 47 (1975) 713"),
    ("120Sn", 50, 70, "8.93", "0.36", "15.40", "Hashimoto et al. PRC 92 (2015) 031305(R)"),
    ("208Pb", 82, 126, "19.60", "0.60", "13.43", "Tamii et al. PRL 107 (2011) 062502"),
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
    """Certify 105-dps linear Walecka saturation effective-mass ratio `y_0 = M*/M_N`."""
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


def _compute_eos_saturation_and_skewness_105dps(
    y0: flint.arb,
    zeta_f: flint.arb,
    xi_wr: flint.arb,
    m_n: flint.arb,
    kf0: flint.arb,
    b_sat: flint.arb,
    j_sym: flint.arb,
    e2: flint.arb,
    r0_fcc: flint.arb,
) -> dict[str, flint.arb]:
    """Compute 105-dps saturation invariants `(K_inf, Q_0, J_sym, L_sym, K_sym, K_tau, K_coul)`
    for a vacuum-stable (`C = 0`) unified RMF arm, verifying exact analytical `K_inf`/`L_sym`
    against 105-dps 5-point stencil derivatives."""
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    twelve = flint.arb(12)
    sixteen = flint.arb(16)
    twentyseven = flint.arb(27)
    thirty = flint.arb(30)
    half = one / two

    ef_target = m_n - b_sat
    ms0 = m_n * y0
    x0 = m_n - ms0
    rho0, rs0, _, pk0 = _fermi_sym_arb(kf0, ms0)
    ef0 = (kf0 * kf0 + ms0 * ms0).sqrt()
    v0 = ef_target - ef0

    a_v = (one - zeta_f) * rho0 / v0
    zeta_v = six * zeta_f * rho0 / (v0 ** 3)
    pv0 = (half - zeta_f / four) * rho0 * v0
    u0 = pk0 + pv0
    x2 = x0 * x0
    a_s = (six * u0 - two * x0 * rs0) / x2
    b_s = (three * x0 * rs0 - six * u0) / (x2 * x0)
    upp0 = a_s + two * b_s * x0

    drs_dms = three * (rs0 / ms0 - rho0 / ef0)
    dms_drho = -(ms0 / ef0) / (upp0 + drs_dms)
    dv_drho = one / (a_v + half * zeta_v * (v0 ** 2))
    k_inf_exact = (
        three * (kf0 * kf0) / ef0
        + nine * rho0 * dv_drho
        + nine * rho0 * (ms0 / ef0) * dms_drho
    )

    j_kin0 = (kf0 * kf0) / (six * ef0)
    j_rho0 = j_sym - j_kin0
    a_rho_eff0 = rho0 / (eight * j_rho0)
    a_rho = (one - xi_wr) * a_rho_eff0
    alpha_hp = xi_wr * a_rho_eff0 / (v0 ** 2)
    l_kin0 = (
        (kf0 * kf0) / (six * ef0) * (two - (kf0 * kf0) / (ef0 * ef0))
        - (kf0 * kf0) * ms0 / (two * (ef0 ** 3)) * rho0 * dms_drho
    )
    l_sym_exact = l_kin0 + three * j_rho0 * (one - two * xi_wr / (one + two * zeta_f))

    # High-precision symmetric-matter E/A(rho) and J(rho) evaluator for exact Q_0 and K_sym
    pi2 = flint.arb.pi() ** 2

    def _eval_ea_and_j(fac: flint.arb) -> tuple[flint.arb, flint.arb]:
        rb = rho0 * fac
        kf = _arb_cbrt((three / two) * pi2 * rb)
        # Solve A x + B x^2 = rho_s(kf, M_N - x) via bracketed analytical-derivative refinement
        lo_x = zero
        hi_x = (m_n * flint.arb(99) / flint.arb(100)).mid()
        x_cur = x0.mid()
        tol_x = flint.arb(10) ** (-95)
        for _ in range(14):
            ms = m_n - x_cur
            rb_k, rs_k, _, _ = _fermi_sym_arb(kf, ms)
            val = (a_s + b_s * x_cur) * x_cur - rs_k
            if val < zero:
                lo_x = x_cur
            elif val > zero:
                hi_x = x_cur
            else:
                break
            ef_k = (kf * kf + ms * ms).sqrt()
            drs_k = three * (rs_k / ms - rb_k / ef_k)
            dval = (a_s + two * b_s * x_cur) + drs_k
            step = val / dval
            x_next = (x_cur - step).mid()
            if abs(step) < tol_x:
                x_cur = x_next
                break
            if x_next <= lo_x or x_next >= hi_x:
                x_next = (half * (lo_x + hi_x)).mid()
            x_cur = x_next
        ms = m_n - x_cur
        _, _, ek, _ = _fermi_sym_arb(kf, ms)

        # Solve a_v V + (zeta_v / 6) V^3 = rb
        if zeta_v == zero:
            vv = rb / a_v
        else:
            lo_v = zero
            hi_v = (rb / a_v).mid()
            v_cur = v0.mid()
            for _ in range(14):
                fv = a_v * v_cur + (zeta_v / six) * (v_cur ** 3) - rb
                if fv < zero:
                    lo_v = v_cur
                elif fv > zero:
                    hi_v = v_cur
                else:
                    break
                dfv = a_v + half * zeta_v * (v_cur ** 2)
                step_v = fv / dfv
                v_next = (v_cur - step_v).mid()
                if abs(step_v) < tol_x:
                    v_cur = v_next
                    break
                if v_next <= lo_v or v_next >= hi_v:
                    v_next = (half * (lo_v + hi_v)).mid()
                v_cur = v_next
            vv = v_cur

        u_s = half * a_s * (x_cur ** 2) + (b_s / three) * (x_cur ** 3)
        e_v = half * a_v * (vv ** 2) + (zeta_v / eight) * (vv ** 4)
        ea = (ek + u_s + e_v) / rb - m_n
        ef_k = (kf * kf + ms * ms).sqrt()
        j_val = (kf * kf) / (six * ef_k) + rb / (eight * (a_rho + alpha_hp * vv * vv))
        return ea, j_val

    # 5-point stencil at h = 1e-18 (truncation O(h^4) ~ 1e-72, roundoff ~ 1e-51 at 105 dps)
    h_st = flint.arb(10) ** (-18)
    ea_m2, j_m2 = _eval_ea_and_j(one - two * h_st)
    ea_m1, j_m1 = _eval_ea_and_j(one - h_st)
    ea_0, j_0 = _eval_ea_and_j(one)
    ea_p1, j_p1 = _eval_ea_and_j(one + h_st)
    ea_p2, j_p2 = _eval_ea_and_j(one + two * h_st)

    k_inf_stencil = nine * (-ea_p2 + sixteen * ea_p1 - thirty * ea_0 + sixteen * ea_m1 - ea_m2) / (twelve * (h_st ** 2))
    q_0 = twentyseven * (ea_p2 - two * ea_p1 + two * ea_m1 - ea_m2) / (two * (h_st ** 3))
    l_sym_stencil = three * (-j_p2 + eight * j_p1 - eight * j_m1 + j_m2) / (twelve * h_st)
    k_sym = nine * (-j_p2 + sixteen * j_p1 - thirty * j_0 + sixteen * j_m1 - j_m2) / (twelve * (h_st ** 2))

    # Exact Blaizot (1980) / Sagawa (2007) skewness identities
    k_tau = k_sym - six * l_sym_exact - (q_0 / k_inf_exact) * l_sym_exact
    a_c = (three / flint.arb(5)) * e2 / r0_fcc
    k_coul = -a_c * (eight + q_0 / k_inf_exact)

    # Cleared Lean identity residuals
    ktau_cleared_resid = abs(k_inf_exact * k_tau - (k_inf_exact * (k_sym - six * l_sym_exact) - q_0 * l_sym_exact))
    kcoul_cleared_resid = abs(k_inf_exact * k_coul + a_c * (eight * k_inf_exact + q_0))

    return {
        "k_inf": k_inf_exact,
        "k_inf_stencil_diff": abs(k_inf_exact - k_inf_stencil),
        "q_0": q_0,
        "j_sym": j_sym,
        "l_sym": l_sym_exact,
        "l_sym_stencil_diff": abs(l_sym_exact - l_sym_stencil),
        "k_sym": k_sym,
        "k_tau": k_tau,
        "k_coul": k_coul,
        "a_c_mev": a_c,
        "ktau_cleared_resid": ktau_cleared_resid,
        "kcoul_cleared_resid": kcoul_cleared_resid,
    }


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
        q_stiff_mp = q0_mp * j_sym_mp
        surf_3a2_mp = (three_m / four_m) * (r_pi_mp ** 2)

        # Independent 95-dps mpmath cross-check for 208Pb and 48Ca electric dipole polarizability
        r_m_pb_mp = r0_fcc_mp * mp.cbrt(mp.mpf(208))
        r2_pb_u_mp = (three_m / mp.mpf(5)) * (r_m_pb_mp ** 2)
        ad_pb_u_mp = (e2_mp / mp.mpf(24)) * (mp.mpf(208) * r2_pb_u_mp / j_sym_mp) * (
            one_m + (mp.mpf(5) / three_m) * kappa_sv_mp * (mp.mpf(208) ** (-one_m / three_m))
        )
        r_m_ca_mp = r0_fcc_mp * mp.cbrt(mp.mpf(48))
        r2_ca_u_mp = (three_m / mp.mpf(5)) * (r_m_ca_mp ** 2)
        ad_ca_u_mp = (e2_mp / mp.mpf(24)) * (mp.mpf(48) * r2_ca_u_mp / j_sym_mp) * (
            one_m + (mp.mpf(5) / three_m) * kappa_sv_mp * (mp.mpf(48) ** (-one_m / three_m))
        )

    # Lift constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    twentyfour = flint.arb(24)
    seventytwo = flint.arb(72)
    hundred = flint.arb(100)

    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    m_n_a = _arb(m_nuc_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    hc_a = _exact_hbar_c_arb()
    alpha_em_a = _arb(alpha_em_mp)
    e2_a = alpha_em_a * hc_a
    r_pi_a = hc_a / flint.arb(str(M_PI_PM_MEV_VALIDATION))
    d_fcc_a = (three / two) * r_pi_a
    r0_fcc_a = _arb_cbrt(three / (four * flint.arb.pi() * two.sqrt())) * d_fcc_a
    kappa_sv_a = (flint.arb(9) / four) / q0_a
    q_stiff_a = q0_a * j_sym_a
    surf_3a2_a = (three / four) * (r_pi_a ** 2)

    y0_qou = _solve_walecka_y0_105dps(m_n_a, kf0_a, b_sat_a)

    # ── 2. Part A: ISGMR Breathing Mode Across 3 Zero-Fit RMF Arms (`selected = "none"`) ──
    isgmr_arm_specs: list[tuple[str, str, flint.arb, flint.arb]] = [
        ("linear_walecka_qhd1", "Linear Walecka QHD-I baseline (zeta_f = 0, xi_wr = 0)", flint.arb(0), flint.arb(0)),
        ("wave5_unified_h0_invq0", "Wave-5 pure q_0 unified RMF (zeta_f = h_0, xi_wr = q_0^-1)", h0_a, qi0_a),
        ("wave5_unified_1over5_invq0", "Wave-5 vacuum-stable unified RMF (zeta_f = 1/5, xi_wr = q_0^-1)", one / five, qi0_a),
    ]

    isgmr_arms: dict[str, Any] = {}
    max_stencil_diff = flint.arb(0)
    max_blaizot_resid = flint.arb(0)

    for arm_name, desc, zf_a, xi_a in isgmr_arm_specs:
        eos = _compute_eos_saturation_and_skewness_105dps(
            y0_qou, zf_a, xi_a, m_n_a, kf0_a, b_sat_a, j_sym_a, e2_a, r0_fcc_a
        )
        max_stencil_diff = max(max_stencil_diff, eos["k_inf_stencil_diff"], eos["l_sym_stencil_diff"])
        max_blaizot_resid = max(max_blaizot_resid, eos["ktau_cleared_resid"], eos["kcoul_cleared_resid"])

        nuc_rows: dict[str, Any] = {}
        abs_errs_surf: list[flint.arb] = []
        abs_errs_unif: list[flint.arb] = []
        for nuc, z_i, n_i, exp_s, unc_s, ref_s in ISGMR_BENCHMARKS:
            a_i = z_i + n_i
            z_a = flint.arb(z_i)
            n_a = flint.arb(n_i)
            a_a = flint.arb(a_i)
            u_a = one / _arb_cbrt(a_a)
            iso_a = (n_a - z_a) / a_a
            r_m = r0_fcc_a * _arb_cbrt(a_a)
            r2_unif = (three / five) * (r_m ** 2)
            r2_surf = r2_unif + surf_3a2_a

            # Blaizot leptodermous K_A with exact scaling K_surf = -K_inf
            k_a = (
                eos["k_inf"] * (one - u_a)
                + eos["k_tau"] * (iso_a ** 2)
                + eos["k_coul"] * (z_a ** 2) * (u_a ** 4)
            )
            e_surf = hc_a * (k_a / (m_n_a * r2_surf)).sqrt()
            e_unif = hc_a * (k_a / (m_n_a * r2_unif)).sqrt()
            exp_a = flint.arb(exp_s)
            unc_a = flint.arb(unc_s)
            err_surf_pct = (e_surf - exp_a) / exp_a * hundred
            err_unif_pct = (e_unif - exp_a) / exp_a * hundred
            pull_surf = (e_surf - exp_a) / unc_a
            pull_unif = (e_unif - exp_a) / unc_a
            abs_errs_surf.append(abs(err_surf_pct))
            abs_errs_unif.append(abs(err_unif_pct))

            nuc_rows[nuc] = {
                "Z": z_i,
                "N": n_i,
                "A": a_i,
                "exp_E_ISGMR_MeV": exp_s,
                "exp_unc_MeV": unc_s,
                "reference": ref_s,
                "K_A_MeV": _fmt_arb(k_a),
                "r_rms_unif_fm": _fmt_arb(r2_unif.sqrt(), 25),
                "r_rms_2pi_surf_fm": _fmt_arb(r2_surf.sqrt(), 25),
                "E_ISGMR_2pi_surf_MeV": _fmt_arb(e_surf),
                "err_2pi_surf_pct": _fmt_arb(err_surf_pct, 12),
                "pull_2pi_surf_sigma": _fmt_arb(pull_surf, 12),
                "E_ISGMR_unif_MeV": _fmt_arb(e_unif),
                "err_unif_pct": _fmt_arb(err_unif_pct, 12),
                "pull_unif_sigma": _fmt_arb(pull_unif, 12),
            }

        isgmr_arms[arm_name] = {
            "description": desc,
            "eos_parameters_85dps": {
                "K_inf_MeV": _fmt_arb(eos["k_inf"]),
                "Q_0_MeV": _fmt_arb(eos["q_0"], 50),
                "J_sym_MeV": _fmt_arb(eos["j_sym"]),
                "L_sym_MeV": _fmt_arb(eos["l_sym"]),
                "K_sym_MeV": _fmt_arb(eos["k_sym"], 50),
                "K_tau_MeV": _fmt_arb(eos["k_tau"], 50),
                "K_coul_MeV": _fmt_arb(eos["k_coul"], 50),
            },
            "median_abs_err_2pi_surf_pct": _fmt_arb(_median_arb(abs_errs_surf), 12),
            "median_abs_err_unif_pct": _fmt_arb(_median_arb(abs_errs_unif), 12),
            "nuclei": nuc_rows,
        }

    # ── 3. Part B: Electric Dipole Polarizability alpha_D, Roca-Maza Bridge & TRK IVGDR ──
    dipole_rows: dict[str, Any] = {}
    ad_abs_errs_unif: list[flint.arb] = []
    ad_abs_errs_surf: list[flint.arb] = []
    ad_pulls_unif: list[flint.arb] = []
    ad_pulls_surf: list[flint.arb] = []
    max_roca_maza_resid = flint.arb(0)
    max_e2_cancel_resid = flint.arb(0)
    max_trk_resid = flint.arb(0)

    for nuc, z_i, n_i, ad_exp_s, ad_unc_s, egdr_exp_s, ref_s in DIPOLE_BENCHMARKS:
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        u_a = one / _arb_cbrt(a_a)
        iso_a = (n_a - z_a) / a_a
        r_m = r0_fcc_a * _arb_cbrt(a_a)
        r2_unif = (three / five) * (r_m ** 2)
        r2_surf = r2_unif + surf_3a2_a

        # Exact Wave-2 Myers-Swiatecki neutron-skin fraction & thickness
        x_sv = kappa_sv_a * u_a
        f_skin = x_sv / (one + x_sv)
        delta_r_np = (three / five).sqrt() * (two / three) * r_m * f_skin * iso_a

        # Migdal (1944) bulk vs Meyer-Quentin-Jennings (1982) / Roca-Maza (2013) Droplet Model
        surf_factor = one + (five / three) * x_sv
        ad_bulk_unif = (e2_a / twentyfour) * (a_a * r2_unif / j_sym_a)
        ad_drop_unif = ad_bulk_unif * surf_factor
        ad_drop_surf = (e2_a / twentyfour) * (a_a * r2_surf / j_sym_a) * surf_factor

        # Exact TRK energy-weighted sum rule m_1^TRK = (hbar^2 e^2 / (2 M_N)) * (N Z / A) [MeV^2 fm^3]
        m1_trk = ((hc_a ** 2) * e2_a / (two * m_n_a)) * (n_a * z_a / a_a)
        e_ivgdr_trk_unif = (two * m1_trk / ad_drop_unif).sqrt()
        e_ivgdr_trk_surf = (two * m1_trk / ad_drop_surf).sqrt()
        egdr_exp_a = flint.arb(egdr_exp_s)
        kappa_trk_implied_unif = (egdr_exp_a / e_ivgdr_trk_unif) ** 2 - one
        kappa_trk_implied_surf = (egdr_exp_a / e_ivgdr_trk_surf) ** 2 - one

        # Verify Stage-T2 cleared Lean identities identically at 105 dps
        rm_resid = abs(
            seventytwo * (one - f_skin) * (ad_drop_unif * j_sym_a)
            - e2_a * a_a * r2_unif * (three + two * f_skin)
        )
        e2_cancel_resid = abs(
            m_n_a * (a_a ** 2) * r2_unif * (three + five * x_sv) * (e_ivgdr_trk_unif ** 2)
            - seventytwo * (hc_a ** 2) * j_sym_a * n_a * z_a
        )
        trk_resid = abs(
            flint.arb(8) * m_n_a * a_a * m1_trk - (hc_a ** 2) * e2_a * (a_a ** 2 - (n_a - z_a) ** 2)
        )
        max_roca_maza_resid = max(max_roca_maza_resid, rm_resid)
        max_e2_cancel_resid = max(max_e2_cancel_resid, e2_cancel_resid)
        max_trk_resid = max(max_trk_resid, trk_resid)

        row: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "reference": ref_s,
            "f_skin": _fmt_arb(f_skin, 30),
            "Delta_r_np_QOU_fm": _fmt_arb(delta_r_np, 25),
            "alpha_D_Migdal_bulk_fm3": _fmt_arb(ad_bulk_unif),
            "alpha_D_Droplet_unif_fm3": _fmt_arb(ad_drop_unif),
            "alpha_D_Droplet_2pi_surf_fm3": _fmt_arb(ad_drop_surf),
            "alpha_D_times_J_unif_MeV_fm3": _fmt_arb(ad_drop_unif * j_sym_a, 30),
            "m1_TRK_MeV2_fm3": _fmt_arb(m1_trk, 30),
            "E_IVGDR_bare_TRK_unif_MeV": _fmt_arb(e_ivgdr_trk_unif, 25),
            "E_IVGDR_bare_TRK_2pi_surf_MeV": _fmt_arb(e_ivgdr_trk_surf, 25),
            "exp_E_IVGDR_MeV": egdr_exp_s,
            "implied_kappa_TRK_unif": _fmt_arb(kappa_trk_implied_unif, 12),
            "implied_kappa_TRK_2pi_surf": _fmt_arb(kappa_trk_implied_surf, 12),
        }
        if ad_exp_s is not None and ad_unc_s is not None:
            ad_exp_a = flint.arb(ad_exp_s)
            ad_unc_a = flint.arb(ad_unc_s)
            err_u = (ad_drop_unif - ad_exp_a) / ad_exp_a * hundred
            err_s = (ad_drop_surf - ad_exp_a) / ad_exp_a * hundred
            pull_u = (ad_drop_unif - ad_exp_a) / ad_unc_a
            pull_s = (ad_drop_surf - ad_exp_a) / ad_unc_a
            ad_abs_errs_unif.append(abs(err_u))
            ad_abs_errs_surf.append(abs(err_s))
            ad_pulls_unif.append(abs(pull_u))
            ad_pulls_surf.append(abs(pull_s))
            row["exp_alpha_D_fm3"] = ad_exp_s
            row["exp_alpha_D_unc_fm3"] = ad_unc_s
            row["err_alpha_D_unif_pct"] = _fmt_arb(err_u, 12)
            row["pull_alpha_D_unif_sigma"] = _fmt_arb(pull_u, 12)
            row["err_alpha_D_2pi_surf_pct"] = _fmt_arb(err_s, 12)
            row["pull_alpha_D_2pi_surf_sigma"] = _fmt_arb(pull_s, 12)

        dipole_rows[nuc] = row

    # Independent 95-dps mpmath cross-check residual on 208Pb & 48Ca alpha_D
    mp_crosscheck_diff = max(
        abs(flint.arb(dipole_rows["208Pb"]["alpha_D_Droplet_unif_fm3"]) - _arb(ad_pb_u_mp)),
        abs(flint.arb(dipole_rows["48Ca"]["alpha_D_Droplet_unif_fm3"]) - _arb(ad_ca_u_mp)),
    )

    # ── 4. Verification Checks & Witness Emission ──
    tol_80 = flint.arb(10) ** (-80)
    tol_55 = flint.arb(10) ** (-55)
    g_wal = isgmr_arms["linear_walecka_qhd1"]
    g_h0 = isgmr_arms["wave5_unified_h0_invq0"]
    g_15 = isgmr_arms["wave5_unified_1over5_invq0"]

    checks = {
        "eos_5pt_stencil_matches_exact_Kinf_Lsym_lt_1e55": bool(max_stencil_diff < tol_55),
        "blaizot_Ktau_and_Kcoul_cleared_identities_lt_1e80": bool(max_blaizot_resid < tol_80),
        "roca_maza_polarizability_skin_bridge_lt_1e80": bool(max_roca_maza_resid < tol_80),
        "ivgdr_e2_cancelled_dispersion_law_lt_1e80": bool(max_e2_cancel_resid < tol_80),
        "trk_isospin_asymmetry_identity_lt_1e80": bool(max_trk_resid < tol_80),
        "flint_vs_mpmath_95dps_alpha_D_lt_1e80": bool(mp_crosscheck_diff < tol_80),
        "linear_walecka_qhd1_decisively_falsified_by_ISGMR_gt_30sigma": bool(
            all(
                flint.arb(g_wal["nuclei"][n]["pull_2pi_surf_sigma"]) > flint.arb(30)
                for n in ("90Zr", "116Sn", "120Sn", "208Pb")
            )
        ),
        "wave5_unified_h0_slashes_ISGMR_error_below_4pct_median_and_hits_90Zr_1sigma": bool(
            flint.arb(g_h0["median_abs_err_2pi_surf_pct"]) < flint.arb(4)
            and abs(flint.arb(g_h0["nuclei"]["90Zr"]["pull_2pi_surf_sigma"])) < one
        ),
        "wave5_unified_1over5_hits_208Pb_ISGMR_within_5pct_and_90Zr_2pct": bool(
            abs(flint.arb(g_15["nuclei"]["208Pb"]["err_2pi_surf_pct"])) < five
            and abs(flint.arb(g_15["nuclei"]["90Zr"]["err_2pi_surf_pct"])) < two
        ),
        "zero_fit_alpha_D_hits_208Pb_and_48Ca_within_1p3sigma_on_both_radius_arms": bool(
            abs(flint.arb(dipole_rows["208Pb"]["pull_alpha_D_unif_sigma"])) < one
            and abs(flint.arb(dipole_rows["48Ca"]["pull_alpha_D_unif_sigma"])) < one
            and abs(flint.arb(dipole_rows["208Pb"]["pull_alpha_D_2pi_surf_sigma"])) < flint.arb("1.3")
            and abs(flint.arb(dipole_rows["48Ca"]["pull_alpha_D_2pi_surf_sigma"])) < flint.arb("1.3")
        ),
        "zero_fit_alpha_D_hits_all_4_measured_nuclei_within_1p8sigma_and_2pi_surf_within_1p3sigma": bool(
            max(ad_pulls_unif) < flint.arb("1.8")
            and max(ad_pulls_surf) < flint.arb("1.3")
        ),
        "bare_TRK_IVGDR_strictly_below_experimental_peak_implying_positive_kappa_TRK": bool(
            all(
                flint.arb(0) < flint.arb(dipole_rows[n]["implied_kappa_TRK_unif"]) < flint.arb("0.25")
                for n in ("48Ca", "68Ni", "90Zr", "120Sn", "208Pb")
            )
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "giant-resonances-and-dipole-polarizability",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-6 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of finite-nucleus collective ISGMR breathing modes "
        "(90Zr, 116Sn, 120Sn, 208Pb; falsifying linear QHD-I vs validating Wave-5 unified q_0-invariant "
        "K_inf = 218.5/227.0 MeV) and Migdal-Droplet electric dipole polarizability alpha_D, "
        "Roca-Maza alpha_D*J_sym neutron-skin correlation, and TRK IVGDR centroids across "
        "48Ca, 68Ni, 90Zr, 120Sn, 208Pb (fitted_parameters = 0, selected = 'none'; backs Stage-T2 "
        "Lean QOU.Nuclear.GiantResonancesAndDipolePolarizability)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.GiantResonancesAndDipolePolarizability")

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
                "#18928 (B_sat^QOU = 16.62488 MeV, y_0 = 0.534101)",
                "#18936 (r_0^FCC = 1.17206 fm, kappa_sv = 9/(4 q_0), 3 a_diff^2 = 3/4 r_pi^2)",
                "#18975 (unified RMF K_inf = 218.47 / 227.02 MeV, L_sym = 54.67 / 54.42 MeV)",
            ],
        },
    )
    wb.add_data(
        "derived_inputs_and_residuals_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "r0_fcc_fm": _fmt_arb(r0_fcc_a),
            "J_sym_QOU_MeV": _fmt_arb(j_sym_a),
            "kappa_sv_QOU": _fmt_arb(kappa_sv_a),
            "Q_stiff_QOU_MeV": _fmt_arb(q_stiff_a),
            "e2_MeV_fm": _fmt_arb(e2_a),
            "surf_3a_diff_sq_fm2": _fmt_arb(surf_3a2_a),
            "max_eos_stencil_diff": _fmt_arb(max_stencil_diff, 20),
            "max_blaizot_cleared_resid": _fmt_arb(max_blaizot_resid, 20),
            "max_roca_maza_cleared_resid": _fmt_arb(max_roca_maza_resid, 20),
            "max_ivgdr_e2_cancel_resid": _fmt_arb(max_e2_cancel_resid, 20),
            "max_trk_isospin_resid": _fmt_arb(max_trk_resid, 20),
            "flint_vs_mpmath_95dps_alpha_D_diff": _fmt_arb(mp_crosscheck_diff, 20),
        },
    )
    wb.add_data("isgmr_breathing_mode_arms", isgmr_arms)
    wb.add_data(
        "dipole_polarizability_and_ivgdr",
        {
            "median_abs_err_alpha_D_unif_pct": _fmt_arb(_median_arb(ad_abs_errs_unif), 12),
            "median_abs_err_alpha_D_2pi_surf_pct": _fmt_arb(_median_arb(ad_abs_errs_surf), 12),
            "max_pull_alpha_D_unif_sigma": _fmt_arb(max(ad_pulls_unif), 12),
            "max_pull_alpha_D_2pi_surf_sigma": _fmt_arb(max(ad_pulls_surf), 12),
            "nuclei": dipole_rows,
        },
    )
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.GiantResonancesAndDipolePolarizability Wave-6 zero-fit check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published TAMU/RCNP ISGMR breathing-mode centroids, RCNP/GSI electric "
                "dipole polarizabilities alpha_D, and photoneutron IVGDR centroids isolated for "
                "post-prediction comparison only (Owner Ruling #23); never fitted or consumed inside QOU predictions."
            ),
            "authoritative_datasets": [
                "RCNP / TAMU ISGMR compilation (Youngblood et al., PRL 82, 691, 1999; PRC 69, 034315, 2004; Li et al., PRL 99, 162503, 2007; PRC 81, 034309, 2010; Patel et al., PLB 735, 387, 2014; Garg & Colo, PPNP 101, 55, 2018)",
                "RCNP / GSI electric dipole polarizability (Tamii et al., PRL 107, 062502, 2011; Rossi et al., PRL 111, 242503, 2013; Hashimoto et al., PRC 92, 031305(R), 2015; Birkhan et al., PRL 118, 252501, 2017)",
                "Photoneutron IVGDR compilation (Berman & Fultz, RMP 47, 713, 1975; IAEA/RIPL-3)",
            ],
            "isgmr_centroids_MeV": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "E_ISGMR_exp_MeV": exp_s,
                    "E_ISGMR_unc_MeV": unc_s,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, exp_s, unc_s, ref_s in ISGMR_BENCHMARKS
            },
            "dipole_polarizability_and_ivgdr": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "alpha_D_exp_fm3": ad_s,
                    "alpha_D_unc_fm3": ad_u,
                    "E_IVGDR_exp_MeV": egdr_s,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, ad_s, ad_u, egdr_s, ref_s in DIPOLE_BENCHMARKS
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print("\n--- ISGMR Breathing Mode Summary ---")
    for aname, ad in isgmr_arms.items():
        ep = ad["eos_parameters_85dps"]
        print(
            f"  {aname:28s} | K_inf={ep['K_inf_MeV'][:6]} Q_0={ep['Q_0_MeV'][:7]} K_tau={ep['K_tau_MeV'][:7]} "
            f"| med_err(surf)={ad['median_abs_err_2pi_surf_pct'][:5]}% med_err(unif)={ad['median_abs_err_unif_pct'][:5]}%"
        )
        for nuc in ("90Zr", "116Sn", "120Sn", "208Pb"):
            r = ad["nuclei"][nuc]
            print(
                f"    {nuc:5s}: E_surf={r['E_ISGMR_2pi_surf_MeV'][:6]} ({r['err_2pi_surf_pct'][:6]}%, {r['pull_2pi_surf_sigma'][:6]}s) "
                f"E_unif={r['E_ISGMR_unif_MeV'][:6]} ({r['err_unif_pct'][:6]}%) vs exp={r['exp_E_ISGMR_MeV']}({r['exp_unc_MeV']})"
            )
    print("\n--- Electric Dipole Polarizability & IVGDR Summary ---")
    for nuc in ("48Ca", "68Ni", "90Zr", "120Sn", "208Pb"):
        r = dipole_rows[nuc]
        exp_str = f"{r['exp_alpha_D_fm3']}({r['exp_alpha_D_unc_fm3']}) pull_u={r['pull_alpha_D_unif_sigma'][:6]}s pull_s={r['pull_alpha_D_2pi_surf_sigma'][:6]}s" if "exp_alpha_D_fm3" in r else "no exp"
        print(
            f"  {nuc:5s}: aD_unif={r['alpha_D_Droplet_unif_fm3'][:6]} aD_surf={r['alpha_D_Droplet_2pi_surf_fm3'][:6]} [{exp_str}] "
            f"| E_TRK_u={r['E_IVGDR_bare_TRK_unif_MeV'][:5]} vs exp={r['exp_E_IVGDR_MeV']} (kappa_TRK={r['implied_kappa_TRK_unif'][:5]})"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
