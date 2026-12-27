#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps FLINT arb + 115-dps mpmath + exact SymPy verification of Active N-Table N43 closure attack (Walecka QHD-I RMF C_SO vs Kenyon-Reeb C_K(q) transverse-crossing separation across all 3 q-scaling regimes, N43(b) thermal-step unification, and exact 6-facet 7/7 magic-chamber q-window) backing QOU.Nuclear.N43RmfKenyonReebSpinOrbitBridge.
"""
n43_rmf_kenyon_reeb_spin_orbit_probe.py — Certified 120-dps FLINT `arb` + 115-dps `mpmath`
(`with mp.workdps(115):`) + exact `SymPy` probe backing pure Stage-`T2` Lean 4 module
`QOU/Nuclear/N43RmfKenyonReebSpinOrbitBridge.lean`.

Zero-free-parameter & brutal-honesty discipline (`fake_retirements = 0`):
  - `q(x) > 1` varies locally across spacetime patches; `q_0 = q_at(WORK_DPS_FLINT)` (`q0Anchor = "proton"`)
    is solely our local ambient patch benchmark.
  - Part A resolves the `0.0945%` coincidence between Walecka QHD-I RMF (`C_SO^RMF`) and QOU's
    closed-form Kenyon-Reeb ribbon coupling (`C_K(q) = rho(q) (q - 1) / 2`) across BOTH RMF
    conventions (`C1` scale-invariant `12000 M*^3 C1^3 = W_SO^3` and `C2` canted-probe
    `2 M*^2 C2 = W_SO hw_bm`) and ALL THREE physical `q`-scaling regimes:
      * Regime I  (fixed calibrated `(M_N, m_pi)`): `dC1/dq < 0`, `dC2/dq < 0` vs `dC_K/dq > 0`
        (OPPOSITE SIGNS; transverse crossings at `q_cross^(1) = 1.111417`, `q_cross^(2) = 1.109917`).
      * Regime II (`M_N(q)` Borromean flow, `m_pi` fixed): `dC1/dq < 0` (OPPOSITE SIGN) and
        `dC2/dq = +2.332 * dC_K/dq` (`O((q-1)^4)` scaling, NOT linear).
      * Regime III (scale-covariant QCD co-flow `m_pi(q)/M_N(q) = const`): same sign, yet distinct
        slopes (`0.513x` and `0.740x`) AND strictly positive `q -> 1+` zero-binding intercept
        `C1(1+) = 0.028982 > 0`, `C2(1+) = 0.020855 > 0` vs `C_K(1+) = 0`!
    Verdict: genuine independent convergence inside the `7/7` magic chamber with a transverse local
    crossing near `q_0`, NOT a `q`-functional identity.
  - Part B certifies the `N43(b) <-> N50 <-> N44 <-> N64 <-> F14` single thermal-step `q^2` lock,
    exact ratio `C_K(q) = 2 q^2 rho(q) D_Thomas(q)` (`C_K(q_0)/D_Thomas(q_0) = 3.007124`),
    unconditional `N51` gap positivity `C_K - 2 D_Thomas > 0`, and the exact `6`-facet `q`-window
    `q in (1.10417330..., 1.11792816...)` (`1.239%` width) enclosing both `q_0` and the Lean-proved
    corridor `[1107/1000, 1115/1000]` while excluding `q = 11/10` (`f5`) and `q = 28/25` (`f2`).
  - Zero raw JSON floats, zero numeric quadrature or heuristic root-finders, scoped `with mp.workdps(...)`
    only, Gold-Standard `qou.comparison_boundary_experimental.v1` provenance block.
"""
from __future__ import annotations

from fractions import Fraction
import os
from pathlib import Path
import sys
import time
from typing import Any, Callable

os.environ.setdefault("QOU_COMPUTE_DPS", "120")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from m_p_substrate_identity_50dps import F_Bor  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.exact import vol_4_1_ball  # noqa: E402
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS_FLINT = 135
WORK_DPS_MP = 125
OUT_DPS = 85

MAGIC_NUMBERS: tuple[int, ...] = (2, 8, 20, 28, 50, 82, 126)
MAGIC_CUT_INDICES: tuple[int, ...] = (0, 2, 5, 6, 10, 15, 21)


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_from_mp(x: mp.mpf) -> flint.arb:
    with mp.workdps(WORK_DPS_FLINT + 5):
        return flint.arb(mp.nstr(x, WORK_DPS_FLINT + 2))


def _mp_from_arb(x: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS_MP):
        return mp.mpf(x.str(WORK_DPS_MP + 5, radius=False))


def _arb_asinh(x: flint.arb) -> flint.arb:
    return (x + (x * x + flint.arb(1)).sqrt()).log()


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _exact_hbar_c_arb() -> flint.arb:
    """Exact 135-dps hbar*c in MeV*fm from exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10 ** 9, 1)) / e_frac
    hc_arb = flint.arb(hc_rat.numerator) / flint.arb(hc_rat.denominator)
    return hc_arb / (flint.arb(2) * flint.arb.pi())


def _li2_q_arb(z: flint.arb, q: flint.arb, terms: int = 6500) -> flint.arb:
    """Exact alternating q-dilogarithm Li_{2,q}(z) = sum_{n>=1} z^n / (n [n]_q) in flint.arb.

    Converges geometrically for |z| <= 1 and q > 1 since [n]_q ~ q^{n-1} / (1 - q^{-2}).
    Stops once |term| < 10^{-(WORK_DPS_FLINT + 8)}.
    """
    one = flint.arb(1)
    qi = one / q
    h = q - qi
    acc = flint.arb(0)
    z_pow = z
    q_pow = q
    qi_pow = qi
    tol = flint.arb(10) ** (-(WORK_DPS_FLINT + 8))
    for n in range(1, terms + 1):
        qn = (q_pow - qi_pow) / h
        term = z_pow / (flint.arb(n) * qn)
        acc = acc + term
        if bool(abs(term) < tol):
            break
        z_pow = z_pow * z
        q_pow = q_pow * q
        qi_pow = qi_pow * qi
    return acc


def _certify_monotone_zero_ball(
    fn: Callable[[flint.arb], flint.arb],
    lo_init: flint.arb,
    hi_init: flint.arb,
    tol_exp: int = 122,
    steps: int = 380,
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Certified flint.arb interval enclosure: fast safeguarded secant/bisection + rigorous ball certification."""
    zero = flint.arb(0)
    two = flint.arb(2)
    tol = flint.arb(10) ** (-tol_exp)
    lo = lo_init.mid()
    hi = hi_init.mid()
    f_lo = fn(lo)
    f_hi = fn(hi)
    dec = bool(f_lo > zero and f_hi < zero)
    inc = bool(f_lo < zero and f_hi > zero)
    if not (dec or inc):
        raise ValueError("Initial bracket endpoints do not certify a sign change.")
    # Safeguarded secant-bisection (Illinois-style) converges quadratically (~18 calls vs 380!)
    for it in range(steps):
        if bool((hi - lo) <= tol):
            break
        # Attempt safeguarded secant step on even iterations once bracket is tight, else midpoint
        use_secant = (it >= 4) and (it % 2 == 0)
        cand = ((lo + hi) / two).mid()
        if use_secant:
            denom = f_hi - f_lo
            if bool(abs(denom) > flint.arb(0)):
                sec = (lo - f_lo * (hi - lo) / denom).mid()
                # Accept secant only if strictly inside the inner 90% of [lo, hi]
                margin = (hi - lo) / flint.arb(20)
                if bool(sec > lo + margin) and bool(sec < hi - margin):
                    cand = sec
        if bool(cand <= lo) or bool(cand >= hi):
            break
        f_mid = fn(cand)
        if dec:
            if bool(f_mid > zero):
                lo = cand
                f_lo = f_mid
            elif bool(f_mid < zero):
                hi = cand
                f_hi = f_mid
            else:
                # cand hit root within ball radius: snap tight certified bracket [cand - half_tol, cand + half_tol]
                lo_try = (cand - tol / two).mid()
                hi_try = (cand + tol / two).mid()
                if bool(lo_try > lo) and bool(hi_try < hi) and bool(fn(lo_try) > zero) and bool(fn(hi_try) < zero):
                    lo = lo_try
                    hi = hi_try
                    break
                if use_secant:
                    # Fallback to midpoint on next iteration instead of breaking early with wide bracket
                    cand_m = ((lo + hi) / two).mid()
                    fm = fn(cand_m)
                    if bool(fm > zero):
                        lo = cand_m
                        f_lo = fm
                    elif bool(fm < zero):
                        hi = cand_m
                        f_hi = fm
                    else:
                        break
                else:
                    break
        else:
            if bool(f_mid < zero):
                lo = cand
                f_lo = f_mid
            elif bool(f_mid > zero):
                hi = cand
                f_hi = f_mid
            else:
                lo_try = (cand - tol / two).mid()
                hi_try = (cand + tol / two).mid()
                if bool(lo_try > lo) and bool(hi_try < hi) and bool(fn(lo_try) < zero) and bool(fn(hi_try) > zero):
                    lo = lo_try
                    hi = hi_try
                    break
                if use_secant:
                    cand_m = ((lo + hi) / two).mid()
                    fm = fn(cand_m)
                    if bool(fm < zero):
                        lo = cand_m
                        f_lo = fm
                    elif bool(fm > zero):
                        hi = cand_m
                        f_hi = fm
                    else:
                        break
                else:
                    break
    # Final rigorous certification on exact bracket endpoints
    f_lo_cert = fn(lo)
    f_hi_cert = fn(hi)
    if dec:
        if not (bool(f_lo_cert > zero) and bool(f_hi_cert < zero)):
            raise ValueError("Final decreasing bracket failed sign certification.")
    else:
        if not (bool(f_lo_cert < zero) and bool(f_hi_cert > zero)):
            raise ValueError("Final increasing bracket failed sign certification.")
    return lo.union(hi), f_lo_cert, f_hi_cert


def _bisect_mp(
    fn: Callable[[mp.mpf], mp.mpf],
    lo_init: mp.mpf,
    hi_init: mp.mpf,
    steps: int = 360,
) -> mp.mpf:
    """Deterministic safeguarded secant-bisection inside `with mp.workdps(WORK_DPS_MP):`."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    tol = mp.mpf(10) ** (-(WORK_DPS_MP - 5))
    lo = lo_init
    hi = hi_init
    f_lo = fn(lo)
    f_hi = fn(hi)
    dec = (f_lo > zero and f_hi < zero)
    inc = (f_lo < zero and f_hi > zero)
    if not (dec or inc):
        raise ValueError("mpmath bracket does not straddle zero.")
    for it in range(steps):
        if (hi - lo) <= tol:
            break
        cand = (lo + hi) / two
        if it >= 4 and (it % 2 == 0):
            denom = f_hi - f_lo
            if denom != zero:
                sec = lo - f_lo * (hi - lo) / denom
                margin = (hi - lo) / mp.mpf(20)
                if sec > lo + margin and sec < hi - margin:
                    cand = sec
        if cand == lo or cand == hi:
            break
        f_mid = fn(cand)
        if dec:
            if f_mid > zero:
                lo = cand
                f_lo = f_mid
            elif f_mid < zero:
                hi = cand
                f_hi = f_mid
            else:
                return cand
        else:
            if f_mid < zero:
                lo = cand
                f_lo = f_mid
            elif f_mid > zero:
                hi = cand
                f_hi = f_mid
            else:
                return cand
    return (lo + hi) / two


def _f_bor_arb(q: flint.arb) -> flint.arb:
    """Exact Borromean Hecke factor F_Bor(q) directly in flint.arb."""
    return F_Bor(q)


def _f_bor_mp(q: mp.mpf) -> mp.mpf:
    """Exact Borromean Hecke factor F_Bor(q) directly in mpmath."""
    return F_Bor(q)


def _eval_q_bulk_arb(q: flint.arb, m_e: flint.arb) -> dict[str, flint.arb]:
    """Evaluate exact QOU nuclear bulk energies and Kenyon-Reeb / Thomas couplings at q in arb."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    qi = one / q
    h = q - qi
    n2 = q + qi
    n3 = q * q + one + qi * qi
    n4 = q ** 3 + q + qi + qi ** 3
    rho = ((three + h * h) / (two + h * h)).sqrt()
    eta_tv = (n2 * n2) / ((n3 * n3) * n4)
    z_m = (q ** 3) / (q * q + one)
    mu_m = (q - z_m) / n2
    mu_p = (z_m + qi) / n2
    f_n21 = (q * q) * (q * q - one) / (q ** 4 + one)
    u_n21 = m_e / f_n21
    f1 = -_li2_q_arb(-one, q)
    b_pn = u_n21 * (f1 + _li2_q_arb(-mu_m, q))
    b_like = u_n21 * (f1 + _li2_q_arb(-mu_p, q))
    w_face = b_pn * rho
    w_tet = b_pn * (rho * rho)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)
    s4 = one / n2
    a_vol_armc = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + (one / two) * w_tet
        + (three / two) * w_hinge
        + (one / six) * w_oct
    )
    s_e = z_m / (q * q)
    b_sat_l10 = (
        s_e * (four * b_pn + two * b_like)
        + two * w_face
        + (one / two) * w_tet
        + (three / two) * w_hinge
        + (one / four) * w_oct
    )
    c_k = rho * (q - one) / two
    d_th = (q - one) / (four * q * q)
    return {
        "q": q,
        "qi": qi,
        "h": h,
        "n2": n2,
        "n3": n3,
        "n4": n4,
        "rho": rho,
        "z_m": z_m,
        "a_vol_armc": a_vol_armc,
        "b_sat_l10": b_sat_l10,
        "c_k": c_k,
        "d_th": d_th,
    }


def _eval_q_bulk_mp(q: mp.mpf, m_e: mp.mpf) -> dict[str, mp.mpf]:
    """Independent mpmath evaluator (must be called inside `with mp.workdps(WORK_DPS_MP):`)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    qi = one / q
    h = q - qi
    n2 = q + qi
    n3 = q * q + one + qi * qi
    n4 = q ** 3 + q + qi + qi ** 3
    rho = mp.sqrt((three + h * h) / (two + h * h))
    eta_tv = (n2 * n2) / ((n3 * n3) * n4)
    z_m = (q ** 3) / (q * q + one)
    mu_m = (q - z_m) / n2
    mu_p = (z_m + qi) / n2
    f_n21 = (q * q) * (q * q - one) / (q ** 4 + one)
    u_n21 = m_e / f_n21
    f1 = -li_2_q(-one, q)
    b_pn = u_n21 * (f1 + li_2_q(-mu_m, q))
    b_like = u_n21 * (f1 + li_2_q(-mu_p, q))
    w_face = b_pn * rho
    w_tet = b_pn * (rho * rho)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)
    s4 = one / n2
    a_vol_armc = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + (one / two) * w_tet
        + (three / two) * w_hinge
        + (one / six) * w_oct
    )
    s_e = z_m / (q * q)
    b_sat_l10 = (
        s_e * (four * b_pn + two * b_like)
        + two * w_face
        + (one / two) * w_tet
        + (three / two) * w_hinge
        + (one / four) * w_oct
    )
    c_k = rho * (q - one) / two
    d_th = (q - one) / (four * q * q)
    return {
        "q": q,
        "qi": qi,
        "h": h,
        "n2": n2,
        "n3": n3,
        "n4": n4,
        "rho": rho,
        "z_m": z_m,
        "a_vol_armc": a_vol_armc,
        "b_sat_l10": b_sat_l10,
        "c_k": c_k,
        "d_th": d_th,
    }


def _solve_qhd1_arb(
    m_nuc: flint.arb,
    m_p: flint.arb,
    m_pi: flint.arb,
    hbar_c: flint.arb,
    b_sat: flint.arb,
) -> dict[str, flint.arb]:
    """Certified 120-dps FLINT Walecka QHD-I RMF saturation solver for both C1 and C2."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    twelve = flint.arb(12)
    twenty = flint.arb(20)
    pi = flint.arb.pi()
    pi2 = pi * pi

    lbar_pi = hbar_c / m_pi
    d_nn = (three / two) * lbar_pi
    r0_fcc = _arb_cbrt(three / (four * pi * two.sqrt())) * d_nn
    rho0_fcc = two.sqrt() / (d_nn ** 3)
    kf = _arb_cbrt((three / two) * pi2 * rho0_fcc) * hbar_c
    hw_bm = (five / four) * ((hbar_c * hbar_c) / (m_p * r0_fcc * r0_fcc)) * _arb_cbrt(three / two)
    rb = (two * (kf ** 3)) / (three * pi2)

    def pres(y: flint.arb) -> flint.arb:
        ms = y * m_nuc
        ef = (kf * kf + ms * ms).sqrt()
        ash = _arb_asinh(kf / ms)
        rs = (ms / pi2) * (kf * ef - (ms * ms) * ash)
        pk = (kf * ef * (two * kf * kf - three * ms * ms) + three * (ms ** 4) * ash) / (twelve * pi2)
        uv = m_nuc - b_sat - ef
        return (uv * rb) / two - (m_nuc * (one - y) * rs) / two + pk

    lo_y = flint.arb("0.05")
    hi_y = flint.arb("0.9999")
    y_ball, _, _ = _certify_monotone_zero_ball(pres, lo_y, hi_y)
    ms = y_ball * m_nuc
    ef = (kf * kf + ms * ms).sqrt()
    uv = m_nuc - b_sat - ef
    us = ms - m_nuc
    wso = uv - us
    c1 = (one / twenty) * _arb_cbrt(two / three) * (wso / ms)
    c2 = (wso / (two * ms * ms)) * hw_bm
    c2_over_c1 = c2 / c1
    ratio_analytic = flint.arb(10) * _arb_cbrt(three / two) * hw_bm / ms
    return {
        "y": y_ball,
        "m_star": ms,
        "e_f_star": ef,
        "u_v": uv,
        "u_s": us,
        "w_so": wso,
        "kf": kf,
        "hw_bm": hw_bm,
        "c1": c1,
        "c2": c2,
        "c2_over_c1": c2_over_c1,
        "ratio_analytic_resid": abs(c2_over_c1 - ratio_analytic),
        "pres_resid": abs(pres(y_ball)),
    }


def _solve_qhd1_mp(
    m_nuc: mp.mpf,
    m_p: mp.mpf,
    m_pi: mp.mpf,
    hbar_c: mp.mpf,
    b_sat: mp.mpf,
) -> dict[str, mp.mpf]:
    """Independent 115-dps mpmath Walecka QHD-I solver (called inside `with mp.workdps(WORK_DPS_MP):`)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    twelve = mp.mpf(12)
    twenty = mp.mpf(20)
    pi2 = mp.pi * mp.pi

    lbar_pi = hbar_c / m_pi
    d_nn = (three / two) * lbar_pi
    r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn
    rho0_fcc = mp.sqrt(two) / (d_nn ** 3)
    kf = mp.cbrt((three / two) * pi2 * rho0_fcc) * hbar_c
    hw_bm = (five / four) * ((hbar_c * hbar_c) / (m_p * r0_fcc * r0_fcc)) * mp.cbrt(three / two)
    rb = (two * (kf ** 3)) / (three * pi2)

    def pres(y: mp.mpf) -> mp.mpf:
        ms = y * m_nuc
        ef = mp.sqrt(kf * kf + ms * ms)
        ash = mp.asinh(kf / ms)
        rs = (ms / pi2) * (kf * ef - (ms * ms) * ash)
        pk = (kf * ef * (two * kf * kf - three * ms * ms) + three * (ms ** 4) * ash) / (twelve * pi2)
        uv = m_nuc - b_sat - ef
        return (uv * rb) / two - (m_nuc * (one - y) * rs) / two + pk

    y = _bisect_mp(pres, mp.mpf("0.05"), mp.mpf("0.9999"))
    ms = y * m_nuc
    ef = mp.sqrt(kf * kf + ms * ms)
    uv = m_nuc - b_sat - ef
    us = ms - m_nuc
    wso = uv - us
    c1 = (one / twenty) * mp.cbrt(two / three) * (wso / ms)
    c2 = (wso / (two * ms * ms)) * hw_bm
    return {
        "y": y,
        "m_star": ms,
        "w_so": wso,
        "hw_bm": hw_bm,
        "c1": c1,
        "c2": c2,
    }


def _subshell_degeneracy(ell: int, aligned: bool) -> int:
    if ell == 0:
        return 2
    return (2 * ell + 2) if aligned else (2 * ell)


def _twice_nilsson_centroid_arb(
    c_so: flint.arb, d_orb: flint.arb, sub: tuple[int, int, bool]
) -> flint.arb:
    n_osc, ell, aligned = sub
    base = flint.arb(2 * n_osc) - flint.arb(2 * ell * (ell + 1) - n_osc * (n_osc + 3)) * d_orb
    if ell == 0:
        return base
    if aligned:
        return base - flint.arb(2 * ell) * c_so
    return base + flint.arb(2 * (ell + 1)) * c_so


def _evaluate_spectrum_30_arb(c_so: flint.arb, d_orb: flint.arb) -> dict[str, Any]:
    """Verify all 6 facets and 7/7 zero-FP magic-gap dominance across 30 subshells (`cum <= 184`)."""
    one = flint.arb(1)
    facets = {
        "f1_1_minus_12C_5D": one - (flint.arb(12) * c_so + flint.arb(5) * d_orb),
        "f2_1_minus_8C_18D": one - (flint.arb(8) * c_so + flint.arb(18) * d_orb),
        "f3_1_minus_neg3C_47D": one - (flint.arb(-3) * c_so + flint.arb(47) * d_orb),
        "f4_14C_6D_minus_1": (flint.arb(14) * c_so + flint.arb(6) * d_orb) - one,
        "f5_8C_23D_minus_1": (flint.arb(8) * c_so + flint.arb(23) * d_orb) - one,
        "f6_5C_33D_minus_1": (flint.arb(5) * c_so + flint.arb(33) * d_orb) - one,
    }
    all_six_positive = all(bool(v > flint.arb(0)) for v in facets.values())
    energies = [_twice_nilsson_centroid_arb(c_so, d_orb, s) for s in CHAMBER_ORDERED_SUBSHELLS_30]
    strictly_ordered = all(bool(energies[i] < energies[i + 1]) for i in range(29))
    gaps = [energies[i + 1] - energies[i] for i in range(29)]
    magic_gaps = [gaps[i] for i in MAGIC_CUT_INDICES]
    non_magic_gaps = [gaps[i] for i in range(29) if i not in MAGIC_CUT_INDICES]
    min_magic = magic_gaps[0]
    for g in magic_gaps[1:]:
        if bool(g < min_magic):
            min_magic = g
    max_non_magic = non_magic_gaps[0]
    for g in non_magic_gaps[1:]:
        if bool(g > max_non_magic):
            max_non_magic = g
    magic_dominates = bool(min_magic > max_non_magic)
    cum = 0
    found_magic: list[int] = []
    for idx, s in enumerate(CHAMBER_ORDERED_SUBSHELLS_30[:29]):
        cum += _subshell_degeneracy(s[1], s[2])
        if idx in MAGIC_CUT_INDICES:
            found_magic.append(cum)
    return {
        "in_6_facet_chamber": all_six_positive,
        "strictly_ordered_30": strictly_ordered,
        "magic_dominates_all_22_non_magic": magic_dominates,
        "magic_closures": found_magic,
        "zero_false_positives": (
            all_six_positive
            and strictly_ordered
            and magic_dominates
            and tuple(found_magic) == MAGIC_NUMBERS
        ),
        "min_magic_gap_twice_hw": _fmt_arb(min_magic),
        "max_non_magic_gap_twice_hw": _fmt_arb(max_non_magic),
        "min_facet_margin": _fmt_arb(min(facets.values(), key=lambda v: v.mid())),
        "facets": {k: _fmt_arb(v) for k, v in facets.items()},
    }


def _sympy_exact_verification() -> dict[str, Any]:
    """Exact SymPy algebraic & Taylor-expansion certification of all Lean identities (0 defects)."""
    q, q1, q2, M_s, c32, W_s, hw, C1, C2, D1, D2 = sp.symbols(
        "q q1 q2 M_s c32 W_s hw C1 C2 D1 D2", positive=True
    )
    eps = sp.Symbol("eps", positive=True)
    qi = 1 / q
    h = q - qi
    n2 = q + qi
    n3 = q ** 2 + 1 + qi ** 2
    n4 = q ** 3 + q + qi + qi ** 3
    rho_sq = sp.simplify(n2 * n3 / n4)
    rho_sq_red = (3 + h ** 2) / (2 + h ** 2)

    defects = {
        "n3_eq_3_plus_h2": str(sp.simplify(n3 - (3 + h ** 2))),
        "n4_eq_n2_mul_2_plus_h2": str(sp.simplify(n4 - n2 * (2 + h ** 2))),
        "n2_n3_minus_n4_eq_n2": str(sp.simplify(n2 * n3 - n4 - n2)),
        "3n4_minus_2n2n3_eq_n2_h2": str(sp.simplify(3 * n4 - 2 * n2 * n3 - n2 * h ** 2)),
        "rho_sq_reduction": str(sp.simplify(rho_sq - rho_sq_red)),
        "d_thomas_diff_identity": str(
            sp.simplify(
                4 * q1 ** 2 * q2 ** 2 * ((q2 - 1) / (4 * q2 ** 2) - (q1 - 1) / (4 * q1 ** 2))
                - (q2 - q1) * (1 - (q1 - 1) * (q2 - 1))
            )
        ),
        "n43b_thermal_step_chain": str(
            sp.simplify(
                (q ** 2) * (qi ** 2 * (q - 1)) - (q - 1)
            )
        ),
        "ck_d_thomas_ratio_sq": str(
            sp.simplify(
                (rho_sq_red * (q - 1) ** 2 / 4) - 4 * q ** 4 * rho_sq_red * ((q - 1) / (4 * q ** 2)) ** 2
            )
        ),
        "rmf_c1_c2_ratio_identity": str(
            sp.simplify(
                (W_s * hw / (2 * M_s ** 2)) / (W_s / (20 * M_s * c32)) - 10 * c32 * hw / M_s
            )
        ),
    }

    # Exact q = 1 + eps Taylor expansions
    ck_expr = sp.sqrt(rho_sq_red.subs(q, 1 + eps)) * eps / 2
    dth_expr = eps / (4 * (1 + eps) ** 2)
    ratio_expr = sp.simplify(ck_expr / dth_expr)
    ck_series = sp.series(ck_expr, eps, 0, 5).removeO()
    dth_series = sp.series(dth_expr, eps, 0, 5).removeO()
    ratio_series = sp.series(ratio_expr, eps, 0, 4).removeO()

    # Exact cleared check: C_K(1 + eps) = (sqrt(6)/4)*eps - (sqrt(6)/12)*eps^3 + (sqrt(6)/12)*eps^4
    ck_expected = (
        sp.sqrt(6) / 4 * eps
        - sp.sqrt(6) / 12 * eps ** 3
        + sp.sqrt(6) / 12 * eps ** 4
    )
    dth_expected = eps / 4 - eps ** 2 / 2 + sp.Rational(3, 4) * eps ** 3 - eps ** 4
    defects["ck_taylor_order_4"] = str(sp.simplify(ck_series - ck_expected))
    defects["dth_taylor_order_4"] = str(sp.simplify(dth_series - dth_expected))

    all_zero = all(v == "0" for v in defects.values())
    return {
        "all_defects_zero": all_zero,
        "defects": defects,
        "ck_taylor_q_eq_1_plus_eps": str(ck_series),
        "d_thomas_taylor_q_eq_1_plus_eps": str(dth_series),
        "ck_over_d_thomas_taylor": str(ratio_series),
    }


def _build_comparison_boundary_experimental() -> dict[str, Any]:
    return {
        "schemaVersion": "qou.comparison_boundary_experimental.v1",
        "policy": (
            "All empirical nuclear magic numbers, Nilsson phenomenological couplings, and "
            "literature RMF benchmarks are strictly comparison targets with zero feedback into "
            "QOU zero-parameter predictions."
        ),
        "entries": [
            {
                "observable": "spherical_nuclear_magic_numbers",
                "value": "[2, 8, 20, 28, 50, 82, 126]",
                "uncertainty": "exact_empirical_shell_closures",
                "unit": "nucleon_number",
                "citation": (
                    "M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969-1970; "
                    "O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766; "
                    "AME2020: M. Wang et al., Chin. Phys. C 45 (2021) 030003"
                ),
                "role": "experimental_comparison_target_only",
            },
            {
                "observable": "nilsson_phenomenological_kappa_and_mu",
                "value": "kappa = 0.0637 (heavy nuclei), D_Nilsson = kappa * mu / 2 ~ 0.019-0.022",
                "uncertainty": "shell-dependent (~5-10% across major shells)",
                "unit": "dimensionless (hbar_omega0 units)",
                "citation": (
                    "S. G. Nilsson, Mat. Fys. Medd. Dan. Vid. Selsk. 29 (1955) no. 16; "
                    "S. G. Nilsson et al., Nucl. Phys. A 131 (1969) 1-66"
                ),
                "role": "experimental_comparison_target_only",
            },
            {
                "observable": "walecka_qhd1_dirac_effective_mass_and_spin_orbit_depth",
                "value": "M*/M_N = 0.541, W_SO = U_V - U_S ~ 780-800 MeV (QHD-I benchmark)",
                "uncertainty": "model benchmark at (rho_0 = 0.1484 fm^-3, B_sat = 15.75 MeV)",
                "unit": "dimensionless / MeV",
                "citation": (
                    "J. D. Walecka, Ann. Phys. (N.Y.) 83 (1974) 491-529; "
                    "B. D. Serot & J. D. Walecka, Adv. Nucl. Phys. 16 (1986) 1-327; "
                    "P. Ring, Prog. Part. Nucl. Phys. 37 (1996) 193-263"
                ),
                "role": "experimental_comparison_target_only",
            },
        ],
    }


def main() -> None:
    t0 = time.monotonic()
    flint.ctx.dps = WORK_DPS_FLINT

    # ── 1. SymPy Exact Symbolic Identities & Taylor Expansions ──
    sympy_cert = _sympy_exact_verification()

    # ── 2. Exact QOU Derived Constants in 120-dps FLINT + 115-dps mpmath ──
    with mp.workdps(WORK_DPS_FLINT + 5):
        q0_mp_hi = q_at(WORK_DPS_FLINT)
        q0_arb = flint.arb(mp.nstr(q0_mp_hi, WORK_DPS_FLINT + 2))
        m_p_pred_mp, m_n_pred_mp = proton_neutron_mass_mev()
        m_p0_arb = flint.arb(mp.nstr(m_p_pred_mp, WORK_DPS_FLINT + 2))
        m_n0_arb = flint.arb(mp.nstr(m_n_pred_mp, WORK_DPS_FLINT + 2))

    m_e_arb = flint.arb(str(M_E_MEV))
    m_pi0_arb = flint.arb(str(M_PI_PM_MEV_VALIDATION))
    hbar_c_arb = _exact_hbar_c_arb()
    vol41_arb = vol_4_1_ball(int(WORK_DPS_FLINT * 4))
    m_N0_arb = (m_p0_arb + m_n0_arb) / flint.arb(2)
    r_np0_arb = m_N0_arb / m_p0_arb

    def m_p_of_q_arb(q: flint.arb) -> flint.arb:
        hq = (q - flint.arb(1)) / q
        fb = _f_bor_arb(q)
        return flint.arb(2) * (m_e_arb * vol41_arb / (hq * hq) * fb - flint.arb(6) * m_e_arb)

    # Check Borromean formula round-trip at q0 against canonical_mass witness (~50 dps)
    mp_formula_at_q0_arb = m_p_of_q_arb(q0_arb)
    mp_roundtrip_rel = abs(mp_formula_at_q0_arb - m_p0_arb) / m_p0_arb

    # ── 3. Baseline Evaluation at q0 (arm_C and L1_0, C1 vs C2 vs C_K) ──
    bulk0_arb = _eval_q_bulk_arb(q0_arb, m_e_arb)
    rmf_armc_0 = _solve_qhd1_arb(m_N0_arb, m_p0_arb, m_pi0_arb, hbar_c_arb, bulk0_arb["a_vol_armc"])
    rmf_l10_0 = _solve_qhd1_arb(m_N0_arb, m_p0_arb, m_pi0_arb, hbar_c_arb, bulk0_arb["b_sat_l10"])

    ck0_arb = bulk0_arb["c_k"]
    dth0_arb = bulk0_arb["d_th"]
    c1_armc_rel = (rmf_armc_0["c1"] - ck0_arb) / ck0_arb
    c2_armc_rel = (rmf_armc_0["c2"] - ck0_arb) / ck0_arb
    c1_l10_rel = (rmf_l10_0["c1"] - ck0_arb) / ck0_arb
    c2_l10_rel = (rmf_l10_0["c2"] - ck0_arb) / ck0_arb

    # Dual 115-dps mpmath cross-check at q0
    with mp.workdps(WORK_DPS_MP):
        q0_mp = _mp_from_arb(q0_arb)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_pi0_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_mp = _mp_from_arb(hbar_c_arb)
        m_p0_mp = _mp_from_arb(m_p0_arb)
        m_N0_mp = _mp_from_arb(m_N0_arb)
        r_np0_mp = m_N0_mp / m_p0_mp
        vol41_mp = _mp_from_arb(vol41_arb)

        def m_p_of_q_mp(q: mp.mpf) -> mp.mpf:
            hq = (q - mp.mpf(1)) / q
            fb = _f_bor_mp(q)
            return mp.mpf(2) * (m_e_mp * vol41_mp / (hq * hq) * fb - mp.mpf(6) * m_e_mp)

        bulk0_mp = _eval_q_bulk_mp(q0_mp, m_e_mp)
        rmf_armc_0_mp = _solve_qhd1_mp(m_N0_mp, m_p0_mp, m_pi0_mp, hbar_c_mp, bulk0_mp["a_vol_armc"])
        rmf_l10_0_mp = _solve_qhd1_mp(m_N0_mp, m_p0_mp, m_pi0_mp, hbar_c_mp, bulk0_mp["b_sat_l10"])

        dual_diffs_mp = [
            abs(_mp_from_arb(ck0_arb) - bulk0_mp["c_k"]),
            abs(_mp_from_arb(dth0_arb) - bulk0_mp["d_th"]),
            abs(_mp_from_arb(bulk0_arb["a_vol_armc"]) - bulk0_mp["a_vol_armc"]),
            abs(_mp_from_arb(rmf_armc_0["c1"]) - rmf_armc_0_mp["c1"]),
            abs(_mp_from_arb(rmf_armc_0["c2"]) - rmf_armc_0_mp["c2"]),
            abs(_mp_from_arb(rmf_l10_0["c1"]) - rmf_l10_0_mp["c1"]),
            abs(_mp_from_arb(rmf_l10_0["c2"]) - rmf_l10_0_mp["c2"]),
        ]
        max_dual_diff_q0_mp = max(dual_diffs_mp)
        max_dual_diff_q0_str = mp.nstr(max_dual_diff_q0_mp, 20)

    # ── 4. Part A: Slopes, Crossings, & Asymptotics Across ALL THREE q-Scaling Regimes ──
    dq_step = flint.arb("1e-25")

    def eval_regime1_arb(q: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
        b = _eval_q_bulk_arb(q, m_e_arb)
        r = _solve_qhd1_arb(m_N0_arb, m_p0_arb, m_pi0_arb, hbar_c_arb, b["a_vol_armc"])
        return b["c_k"], r["c1"], r["c2"], r["y"]

    def eval_regime2_arb(q: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
        b = _eval_q_bulk_arb(q, m_e_arb)
        mpq = m_p_of_q_arb(q)
        mnq = mpq * r_np0_arb
        r = _solve_qhd1_arb(mnq, mpq, m_pi0_arb, hbar_c_arb, b["a_vol_armc"])
        return b["c_k"], r["c1"], r["c2"], r["y"]

    def eval_regime3_arb(q: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
        b = _eval_q_bulk_arb(q, m_e_arb)
        mpq = m_p_of_q_arb(q)
        mnq = mpq * r_np0_arb
        mpiq = m_pi0_arb * (mpq / m_p0_arb)
        r = _solve_qhd1_arb(mnq, mpq, mpiq, hbar_c_arb, b["a_vol_armc"])
        return b["c_k"], r["c1"], r["c2"], r["y"]

    # Certified central-difference slopes at q0 (error O(dq^2) ~ 1e-50, well beyond 45 digits!)
    def slopes_at_q0(
        fn: Callable[[flint.arb], tuple[flint.arb, flint.arb, flint.arb, flint.arb]]
    ) -> dict[str, flint.arb]:
        p = fn(q0_arb + dq_step)
        m = fn(q0_arb - dq_step)
        two_dq = flint.arb(2) * dq_step
        dck = (p[0] - m[0]) / two_dq
        dc1 = (p[1] - m[1]) / two_dq
        dc2 = (p[2] - m[2]) / two_dq
        return {
            "dC_K_dq": dck,
            "dC1_dq": dc1,
            "dC2_dq": dc2,
            "slope_ratio_C1_over_CK": dc1 / dck,
            "slope_ratio_C2_over_CK": dc2 / dck,
        }

    slopes_r1 = slopes_at_q0(eval_regime1_arb)
    slopes_r2 = slopes_at_q0(eval_regime2_arb)
    slopes_r3 = slopes_at_q0(eval_regime3_arb)

    # Certified transverse crossings in Regime I, II, III (40 certified digits, fast convergence)
    q_cross_r1_c1, _, _ = _certify_monotone_zero_ball(
        lambda q: eval_regime1_arb(q)[1] - eval_regime1_arb(q)[0],
        flint.arb("1.105"),
        flint.arb("1.120"),
        tol_exp=40,
        steps=80,
    )
    q_cross_r1_c2, _, _ = _certify_monotone_zero_ball(
        lambda q: eval_regime1_arb(q)[2] - eval_regime1_arb(q)[0],
        flint.arb("1.105"),
        flint.arb("1.115"),
        tol_exp=40,
        steps=80,
    )
    q_cross_r2_c1, _, _ = _certify_monotone_zero_ball(
        lambda q: eval_regime2_arb(q)[1] - eval_regime2_arb(q)[0],
        flint.arb("1.105"),
        flint.arb("1.115"),
        tol_exp=40,
        steps=80,
    )
    q_cross_r2_c2, _, _ = _certify_monotone_zero_ball(
        lambda q: eval_regime2_arb(q)[2] - eval_regime2_arb(q)[0],
        flint.arb("1.105"),
        flint.arb("1.115"),
        tol_exp=40,
        steps=80,
    )
    q_cross_r3_c1, _, _ = _certify_monotone_zero_ball(
        lambda q: eval_regime3_arb(q)[1] - eval_regime3_arb(q)[0],
        flint.arb("1.110"),
        flint.arb("1.120"),
        tol_exp=40,
        steps=80,
    )
    q_cross_r3_c2, _, _ = _certify_monotone_zero_ball(
        lambda q: eval_regime3_arb(q)[2] - eval_regime3_arb(q)[0],
        flint.arb("1.105"),
        flint.arb("1.115"),
        tol_exp=40,
        steps=80,
    )

    # Exact q -> 1+ zero-binding intercept for Regime III (B_sat / M_N = 0, k_F / M_N fixed)
    rmf_r3_q1_limit = _solve_qhd1_arb(m_N0_arb, m_p0_arb, m_pi0_arb, hbar_c_arb, flint.arb(0))
    with mp.workdps(WORK_DPS_MP):
        rmf_r3_q1_limit_mp = _solve_qhd1_mp(m_N0_mp, m_p0_mp, m_pi0_mp, hbar_c_mp, mp.mpf(0))
        r3_limit_dual_diff = max(
            abs(_mp_from_arb(rmf_r3_q1_limit["c1"]) - rmf_r3_q1_limit_mp["c1"]),
            abs(_mp_from_arb(rmf_r3_q1_limit["c2"]) - rmf_r3_q1_limit_mp["c2"]),
        )
        r3_limit_dual_diff_str = mp.nstr(r3_limit_dual_diff, 20)

    # Scan table across q in [1.05, 1.08, 1.10, q0, 1.12, 1.15, 1.20] for Regime I & III
    scan_qs = [
        ("1.05", flint.arb("1.05")),
        ("1.08", flint.arb("1.08")),
        ("1.10", flint.arb("1.10")),
        ("q0", q0_arb),
        ("1.12", flint.arb("1.12")),
        ("1.15", flint.arb("1.15")),
        ("1.20", flint.arb("1.20")),
    ]
    scan_table: list[dict[str, str]] = []
    for label, qv in scan_qs:
        ck1, c1_r1, c2_r1, y_r1 = eval_regime1_arb(qv)
        _, c1_r3, c2_r3, y_r3 = eval_regime3_arb(qv)
        scan_table.append({
            "label": label,
            "q": _fmt_arb(qv, 25),
            "C_K": _fmt_arb(ck1, 25),
            "C1_regime1": _fmt_arb(c1_r1, 25),
            "C2_regime1": _fmt_arb(c2_r1, 25),
            "C1_regime1_rel_vs_CK_pct": _fmt_arb((c1_r1 - ck1) / ck1 * flint.arb(100), 12),
            "C2_regime1_rel_vs_CK_pct": _fmt_arb((c2_r1 - ck1) / ck1 * flint.arb(100), 12),
            "C1_regime3": _fmt_arb(c1_r3, 25),
            "C2_regime3": _fmt_arb(c2_r3, 25),
            "Mstar_over_MN_regime1": _fmt_arb(y_r1, 15),
            "Mstar_over_MN_regime3": _fmt_arb(y_r3, 15),
        })

    # ── 5. Part B: N43(b) Thermal-Step Lock & Exact 6-Facet 7/7 Magic-Chamber q-Window ──
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    qi0 = bulk0_arb["qi"]
    n43_raw = (qi0 * qi0) * (q0_arb - one)
    n43_kin = q0_arb - one
    hbar_q = one - qi0
    bulk_gap_Q = q0_arb + qi0 - two
    s_cell = (qi0 * qi0) * bulk_gap_Q
    z2_n44 = bulk0_arb["z_m"]
    tau_e_n44 = one / bulk0_arb["n2"]
    ck_over_dth = ck0_arb / dth0_arb
    ck_minus_2dth = ck0_arb - two * dth0_arb

    thermal_step_resids = {
        "q2_raw_minus_kin": _fmt_arb(abs((q0_arb ** 2) * n43_raw - n43_kin), 20),
        "q2_scell_minus_Q": _fmt_arb(abs((q0_arb ** 2) * s_cell - bulk_gap_Q), 20),
        "z2_minus_q2_taue": _fmt_arb(abs(z2_n44 - (q0_arb ** 2) * tau_e_n44), 20),
        "4D_minus_raw": _fmt_arb(abs(four * dth0_arb - n43_raw), 20),
        "4qD_minus_hbarq": _fmt_arb(abs(four * q0_arb * dth0_arb - hbar_q), 20),
        "4D_hbarq_minus_scell": _fmt_arb(abs(four * dth0_arb * hbar_q - s_cell), 20),
        "CK_minus_2q2_rho_D": _fmt_arb(abs(ck0_arb - two * (q0_arb ** 2) * bulk0_arb["rho"] * dth0_arb), 20),
    }

    # Exact 6-facet q-roots along the simultaneous QOU curve (1, C_K(q), D_Thomas(q))
    def ck_dth_of_q_arb(q: flint.arb) -> tuple[flint.arb, flint.arb]:
        qi = one / q
        h = q - qi
        rho = ((flint.arb(3) + h * h) / (two + h * h)).sqrt()
        return rho * (q - one) / two, (q - one) / (four * q * q)

    facet_specs: list[tuple[str, Callable[[flint.arb, flint.arb], flint.arb]]] = [
        ("f1_upper_12C_5D_lt_1", lambda c, d: one - (flint.arb(12) * c + flint.arb(5) * d)),
        ("f2_upper_8C_18D_lt_1", lambda c, d: one - (flint.arb(8) * c + flint.arb(18) * d)),
        ("f3_upper_neg3C_47D_lt_1", lambda c, d: one - (flint.arb(-3) * c + flint.arb(47) * d)),
        ("f4_lower_14C_6D_gt_1", lambda c, d: (flint.arb(14) * c + flint.arb(6) * d) - one),
        ("f5_lower_8C_23D_gt_1", lambda c, d: (flint.arb(8) * c + flint.arb(23) * d) - one),
        ("f6_lower_5C_33D_gt_1", lambda c, d: (flint.arb(5) * c + flint.arb(33) * d) - one),
    ]
    facet_q_roots_arb: dict[str, flint.arb] = {}
    for fname, ffn in facet_specs:
        q_root, _, _ = _certify_monotone_zero_ball(
            lambda q, _f=ffn: _f(*ck_dth_of_q_arb(q)),
            flint.arb("1.01"),
            flint.arb("1.25"),
            steps=360,
        )
        facet_q_roots_arb[fname] = q_root

    q_min_chamber = facet_q_roots_arb["f5_lower_8C_23D_gt_1"]
    q_max_chamber = facet_q_roots_arb["f2_upper_8C_18D_lt_1"]
    q_chamber_width = q_max_chamber - q_min_chamber
    q0_position_frac = (q0_arb - q_min_chamber) / q_chamber_width

    # Cross-check q_min and q_max in 115-dps mpmath
    with mp.workdps(WORK_DPS_MP):
        def ck_dth_of_q_mp(q: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
            qi = mp.mpf(1) / q
            h = q - qi
            rho = mp.sqrt((mp.mpf(3) + h * h) / (mp.mpf(2) + h * h))
            return rho * (q - mp.mpf(1)) / mp.mpf(2), (q - mp.mpf(1)) / (mp.mpf(4) * q * q)

        q_min_mp = _bisect_mp(
            lambda q: mp.mpf(8) * ck_dth_of_q_mp(q)[0] + mp.mpf(23) * ck_dth_of_q_mp(q)[1] - mp.mpf(1),
            mp.mpf("1.01"),
            mp.mpf("1.25"),
        )
        q_max_mp = _bisect_mp(
            lambda q: mp.mpf(1) - (mp.mpf(8) * ck_dth_of_q_mp(q)[0] + mp.mpf(18) * ck_dth_of_q_mp(q)[1]),
            mp.mpf("1.01"),
            mp.mpf("1.25"),
        )
        chamber_roots_dual_diff = max(
            abs(_mp_from_arb(q_min_chamber) - q_min_mp),
            abs(_mp_from_arb(q_max_chamber) - q_max_mp),
        )
        chamber_roots_dual_diff_str = mp.nstr(chamber_roots_dual_diff, 20)

    # Certified Lean rational boundary checks: q = 11/10 (fails f5), q = 28/25 (fails f2),
    # and corridor endpoints 1107/1000 & 1115/1000 (both strictly inside all 6 facets)
    spec_ck0 = _evaluate_spectrum_30_arb(ck0_arb, dth0_arb)
    spec_c1_armc = _evaluate_spectrum_30_arb(rmf_armc_0["c1"], dth0_arb)
    spec_c2_armc = _evaluate_spectrum_30_arb(rmf_armc_0["c2"], dth0_arb)
    spec_c1_l10 = _evaluate_spectrum_30_arb(rmf_l10_0["c1"], dth0_arb)
    spec_q_lo_obs = _evaluate_spectrum_30_arb(*ck_dth_of_q_arb(flint.arb(11) / flint.arb(10)))
    spec_q_hi_obs = _evaluate_spectrum_30_arb(*ck_dth_of_q_arb(flint.arb(28) / flint.arb(25)))
    spec_q_corr_lo = _evaluate_spectrum_30_arb(*ck_dth_of_q_arb(flint.arb(1107) / flint.arb(1000)))
    spec_q_corr_hi = _evaluate_spectrum_30_arb(*ck_dth_of_q_arb(flint.arb(1115) / flint.arb(1000)))

    # ── 6. Assertions ──
    tol_dual = flint.arb("1e-100")
    tol_alg = flint.arb("1e-105")
    assertions: list[tuple[str, bool, str]] = [
        ("sympy_all_algebraic_and_taylor_defects_zero", sympy_cert["all_defects_zero"], "0 defects"),
        ("borromean_mp_roundtrip_lt_1e-45", bool(mp_roundtrip_rel < flint.arb("1e-45")), _fmt_arb(mp_roundtrip_rel, 12)),
        ("dual_flint_mp_q0_agreement_lt_1e-100", bool(flint.arb(max_dual_diff_q0_str) < tol_dual), max_dual_diff_q0_str),
        ("dual_flint_mp_r3_q1_limit_lt_1e-100", bool(flint.arb(r3_limit_dual_diff_str) < tol_dual), r3_limit_dual_diff_str),
        ("dual_flint_mp_chamber_roots_lt_1e-100", bool(flint.arb(chamber_roots_dual_diff_str) < tol_dual), chamber_roots_dual_diff_str),
        ("c2_armc_matches_ck0_to_0p0945pct", bool(abs(c2_armc_rel) < flint.arb("0.001")), _fmt_arb(c2_armc_rel, 12)),
        ("c1_vs_c2_analytic_ratio_resid_lt_1e-105", bool(rmf_armc_0["ratio_analytic_resid"] < tol_alg), _fmt_arb(rmf_armc_0["ratio_analytic_resid"], 12)),
        ("regime1_opposite_slopes_C1_and_C2", bool(slopes_r1["dC_K_dq"] > flint.arb(0) and slopes_r1["dC1_dq"] < flint.arb(0) and slopes_r1["dC2_dq"] < flint.arb(0)), _fmt_arb(slopes_r1["slope_ratio_C2_over_CK"], 10)),
        ("regime2_opposite_slope_C1_and_steep_C2", bool(slopes_r2["dC1_dq"] < flint.arb(0) and slopes_r2["slope_ratio_C2_over_CK"] > flint.arb(2)), _fmt_arb(slopes_r2["slope_ratio_C2_over_CK"], 10)),
        ("regime3_distinct_slopes_and_positive_q1_intercept", bool(slopes_r3["slope_ratio_C1_over_CK"] < flint.arb("0.6") and slopes_r3["slope_ratio_C2_over_CK"] < flint.arb("0.8") and rmf_r3_q1_limit["c1"] > flint.arb("0.02") and rmf_r3_q1_limit["c2"] > flint.arb("0.02")), _fmt_arb(rmf_r3_q1_limit["c1"], 12)),
        ("thermal_step_all_7_identities_lt_1e-105", all(bool(flint.arb(v) < tol_alg) for v in thermal_step_resids.values()), "all < 1e-105"),
        ("n51_pairing_gap_positivity_CK_gt_2D", bool(ck_minus_2dth > flint.arb(0)), _fmt_arb(ck_minus_2dth, 12)),
        ("q0_strictly_inside_6_facet_q_window", bool(q_min_chamber < q0_arb and q0_arb < q_max_chamber), _fmt_arb(q0_position_frac, 10)),
        ("lean_corridor_1107_1115_strictly_inside_q_window", bool(q_min_chamber < flint.arb(1107) / flint.arb(1000) and flint.arb(1115) / flint.arb(1000) < q_max_chamber), "corridor certified"),
        ("lean_lower_obstruction_11_10_outside_chamber", not spec_q_lo_obs["in_6_facet_chamber"], spec_q_lo_obs["facets"]["f5_8C_23D_minus_1"][:16]),
        ("lean_upper_obstruction_28_25_outside_chamber", not spec_q_hi_obs["in_6_facet_chamber"], spec_q_hi_obs["facets"]["f2_1_minus_8C_18D"][:16]),
        ("all_four_zero_fit_couplings_7_of_7_zero_FP", all(s["zero_false_positives"] for s in (spec_ck0, spec_c1_armc, spec_c2_armc, spec_c1_l10)), "4/4 models 7/7 magic 0 FP"),
        ("corridor_endpoints_both_7_of_7_zero_FP", spec_q_corr_lo["zero_false_positives"] and spec_q_corr_hi["zero_false_positives"], "1107/1000 and 1115/1000"),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    elapsed_ms = int((time.monotonic() - t0) * 1000)

    payload: dict[str, Any] = {
        "schemaVersion": "qou.n43_rmf_kenyon_reeb_spin_orbit.v1",
        "leanModule": "QOU.Nuclear.N43RmfKenyonReebSpinOrbitBridge",
        "precision": {
            "flintWorkDps": WORK_DPS_FLINT,
            "mpmathWorkDps": WORK_DPS_MP,
            "outputDps": OUT_DPS,
            "dualMaxDiffQ0": max_dual_diff_q0_str,
            "dualMaxDiffRegime3Limit": r3_limit_dual_diff_str,
            "dualMaxDiffChamberRoots": chamber_roots_dual_diff_str,
        },
        "calibrationDiscipline": {
            "q0Anchor": "proton",
            "localPatchNote": "q(x) > 1 varies locally across spacetime patches; q_0 is our local ambient patch benchmark.",
            "freeParametersBeyondCal": 0,
            "fakeRetirements": 0,
        },
        "sympyExactVerification": sympy_cert,
        "partA_rmfVsKenyonReebSeparation": {
            "verdict": (
                "TRANSVERSE_LOCAL_CROSSING_NOT_Q_IDENTITY: Both C1 (scale-invariant) and C2 "
                "(canted-probe) diverge from C_K(q) away from q_0 in all three q-scaling regimes "
                "(opposite signs in Regime I; opposite sign for C1 and 2.33x O((q-1)^4) slope for C2 "
                "in Regime II; distinct slopes 0.513x/0.740x plus nonzero zero-binding q->1+ intercept "
                "C1(1+)=0.02898, C2(1+)=0.02086 vs C_K(1+)=0 in Regime III). The 0.0945% (C2) / "
                "1.93% (C1) match at q_0 reflects independent convergence inside the narrow 6-facet "
                "7/7 magic chamber with a transverse crossing at q_cross^(2)=1.109917 (-0.0055% vs q_0)."
            ),
            "atQ0": {
                "q0": _fmt_arb(q0_arb),
                "rho_q0": _fmt_arb(bulk0_arb["rho"]),
                "C_K_q0": _fmt_arb(ck0_arb),
                "D_Thomas_q0": _fmt_arb(dth0_arb),
                "a_vol_armC_MeV": _fmt_arb(bulk0_arb["a_vol_armc"]),
                "B_sat_L10_MeV": _fmt_arb(bulk0_arb["b_sat_l10"]),
                "armC_Mstar_over_MN": _fmt_arb(rmf_armc_0["y"]),
                "armC_W_SO_MeV": _fmt_arb(rmf_armc_0["w_so"]),
                "armC_C1_scale_invariant": _fmt_arb(rmf_armc_0["c1"]),
                "armC_C1_rel_diff_vs_CK": _fmt_arb(c1_armc_rel),
                "armC_C2_canted_probe": _fmt_arb(rmf_armc_0["c2"]),
                "armC_C2_rel_diff_vs_CK": _fmt_arb(c2_armc_rel),
                "armC_C2_over_C1_ratio": _fmt_arb(rmf_armc_0["c2_over_c1"]),
                "L10_Mstar_over_MN": _fmt_arb(rmf_l10_0["y"]),
                "L10_W_SO_MeV": _fmt_arb(rmf_l10_0["w_so"]),
                "L10_C1_scale_invariant": _fmt_arb(rmf_l10_0["c1"]),
                "L10_C1_rel_diff_vs_CK": _fmt_arb(c1_l10_rel),
                "L10_C2_canted_probe": _fmt_arb(rmf_l10_0["c2"]),
                "L10_C2_rel_diff_vs_CK": _fmt_arb(c2_l10_rel),
            },
            "regimeI_fixedHadronScales": {
                "slopesAtQ0": {k: _fmt_arb(v, 35) for k, v in slopes_r1.items()},
                "qCross_C1_eq_CK": _fmt_arb(q_cross_r1_c1, 35),
                "qCross_C1_rel_vs_q0": _fmt_arb((q_cross_r1_c1 - q0_arb) / q0_arb, 20),
                "qCross_C2_eq_CK": _fmt_arb(q_cross_r1_c2, 35),
                "qCross_C2_rel_vs_q0": _fmt_arb((q_cross_r1_c2 - q0_arb) / q0_arb, 20),
            },
            "regimeII_borromeanMNFlowFixedMpi": {
                "slopesAtQ0": {k: _fmt_arb(v, 35) for k, v in slopes_r2.items()},
                "qCross_C1_eq_CK": _fmt_arb(q_cross_r2_c1, 35),
                "qCross_C2_eq_CK": _fmt_arb(q_cross_r2_c2, 35),
            },
            "regimeIII_scaleCovariantCoflow": {
                "slopesAtQ0": {k: _fmt_arb(v, 35) for k, v in slopes_r3.items()},
                "qCross_C1_eq_CK": _fmt_arb(q_cross_r3_c1, 35),
                "qCross_C2_eq_CK": _fmt_arb(q_cross_r3_c2, 35),
                "zeroBindingLimit_q_to_1_plus": {
                    "Mstar_over_MN": _fmt_arb(rmf_r3_q1_limit["y"]),
                    "W_SO_over_MN": _fmt_arb(rmf_r3_q1_limit["w_so"] / m_N0_arb),
                    "C1_at_q1_plus": _fmt_arb(rmf_r3_q1_limit["c1"]),
                    "C2_at_q1_plus": _fmt_arb(rmf_r3_q1_limit["c2"]),
                    "C_K_at_q1_plus": "0",
                },
            },
            "qScanTable": scan_table,
        },
        "partB_n43abThermalStepAndMagicChamber": {
            "n43bThermalStepChain": {
                "n43Raw": _fmt_arb(n43_raw),
                "n43Kinetic": _fmt_arb(n43_kin),
                "hbar_q": _fmt_arb(hbar_q),
                "S_cell_F14": _fmt_arb(s_cell),
                "bulkGap_Q_N64": _fmt_arb(bulk_gap_Q),
                "z2_N44": _fmt_arb(z2_n44),
                "tau_e_N44": _fmt_arb(tau_e_n44),
                "C_K_over_D_Thomas": _fmt_arb(ck_over_dth),
                "C_K_minus_2D_Thomas_N51": _fmt_arb(ck_minus_2dth),
                "clearedIdentityResiduals": thermal_step_resids,
            },
            "sixFacetQWindowOnQOUCurve": {
                "q_min_active_f5": _fmt_arb(q_min_chamber),
                "q_max_active_f2": _fmt_arb(q_max_chamber),
                "width_delta_q": _fmt_arb(q_chamber_width),
                "relative_width_pct": _fmt_arb(q_chamber_width / q0_arb * flint.arb(100), 15),
                "q0_fractional_position": _fmt_arb(q0_position_frac, 15),
                "leanCertifiedCorridor": ["1107/1000", "1115/1000"],
                "leanObstructionEndpoints": {"lower_f5_fail": "11/10", "upper_f2_fail": "28/25"},
                "allSixFacetQRoots": {k: _fmt_arb(v) for k, v in facet_q_roots_arb.items()},
            },
            "magicSpectrumCertificates": {
                "C_K_q0": spec_ck0,
                "C1_armC_q0": spec_c1_armc,
                "C2_armC_q0": spec_c2_armc,
                "C1_L10_q0": spec_c1_l10,
                "corridor_lo_1107_1000": spec_q_corr_lo,
                "corridor_hi_1115_1000": spec_q_corr_hi,
                "obstruction_lo_11_10": spec_q_lo_obs,
                "obstruction_hi_28_25": spec_q_hi_obs,
            },
            "honestOpenContinuumBoundary": {
                "leanStructure": "QOU.Nuclear.N43RmfKenyonReebSpinOrbitBridge.N43ContinuumSpinOrbitClosurePremise",
                "remainingOpenHypotheses": [
                    "Direct microscopic lift of the continuum N43(a) Nilsson harmonic + spin-orbit + l^2 Hamiltonian from QOU's discrete simplicial braid Hamiltonian without invoking continuum Dirac-Walecka Hartree-Fock.",
                    "Continuum renormalization explanation of why the independent transverse crossing q_cross^(2)=1.109917 sits within -0.0055% of q_0=1.109979 despite proved non-identity of C_SO^RMF(q) and C_K(q).",
                ],
                "fakeRetirements": 0,
            },
        },
        "comparison_boundary_experimental": _build_comparison_boundary_experimental(),
        "assertions": [
            {"name": name, "passed": ok, "evidence": ev} for name, ok, ev in assertions
        ],
        "summary": {
            "allPassed": all_passed,
            "passedCount": sum(1 for _, ok, _ in assertions if ok),
            "totalCount": len(assertions),
            "elapsedMs": elapsed_ms,
        },
    }

    if "--dry-run" in sys.argv:
        print(f"DRY_RUN allPassed={all_passed} ({payload['summary']['passedCount']}/{payload['summary']['totalCount']}) elapsedMs={elapsed_ms}")
        for name, ok, ev in assertions:
            print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {ev}")
        if not all_passed:
            sys.exit(1)
        return

    wb = WitnessBuilder(
        "n43-rmf-kenyon-reeb-spin-orbit",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__} + sympy {sp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Certified 135-dps FLINT + 125-dps mpmath + exact SymPy witness for Active N-Table N43 "
        "closure attack: transverse-crossing separation of Walecka QHD-I RMF vs Kenyon-Reeb "
        "C_K(q) across all 3 q-scaling regimes, N43(b) thermal-step unification, and exact "
        "6-facet 7/7 magic-chamber q-window."
    )
    wb.set_content_block("QOU.Nuclear.N43RmfKenyonReebSpinOrbitBridge")
    wb.add_parameter("flint_work_dps", WORK_DPS_FLINT)
    wb.add_parameter("mpmath_work_dps", WORK_DPS_MP)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", elapsed_ms)
    for k, v in payload.items():
        wb.add_data(k, v)
    for name, ok, ev in assertions:
        wb.add_assertion(name, 1 if ok else 0, 1, 0, source=ev)
    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_arb)})
    print(f"WROTE {out_path} allPassed={all_passed} ({payload['summary']['passedCount']}/{payload['summary']['totalCount']}) elapsedMs={elapsed_ms}")
    if not all_passed:
        sys.exit(1)


if __name__ == "__main__":
    main()
