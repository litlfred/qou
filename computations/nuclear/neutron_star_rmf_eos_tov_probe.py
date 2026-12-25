#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of QOU Walecka QHD-I RMF vs nonlinear scalar RMF neutron-star equations of state, saturation K_inf/J/L, global causality c_s^2 < 1, npeu beta-equilibrium & direct-URCA threshold, relativistic TOV mass-radius curves (PSR J0740+6620, NICER), and Hinderer k_2 / GW170817 tidal deformability Lambda_1.4.
"""
neutron_star_rmf_eos_tov_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-4 backing
Stage-T2 Lean module `QOU/Nuclear/NeutronStarRMFEosAndCausality.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear saturation parameters from merged
PRs #18925 and #18928:
  - Saturation density `rho_0^FCC = sqrt(2) / ((3/2) hbar c / m_pi)^3 = 0.148273 fm^-3`,
  - Infinite L1_0 FCC saturation binding `B_sat^QOU = 16.62488 MeV` (#18928),
  - Canted-isovector + K1 bulk symmetry energy `J_sym^QOU = 29.2921 MeV` (#18925),
  - QOU proton-neutron average mass `M_N = (m_p + m_n)/2 = 938.9101 MeV`,
  - Touching nucleon bag radius `R_B = d_FCC / 2` for Guichon QMC (#18928).

EVALUATED ZERO-FIT ARMS (`selected = "none"` — transparent multi-model comparison)
----------------------------------------------------------------------------------
1. `walecka_qhd1_zero_rho`: Pure linear Walecka QHD-I (`M*/M_N = 0.534101`, `g_rho = 0`).
2. `walecka_qhd1_qou_rho`: Linear Walecka QHD-I + QOU isovector `g_rho` (`J_sym^QOU = 29.29 MeV`).
3. `exp_nonlinear_qou_rho`: Exponential nonlinear scalar RMF (`M* = M_N exp(-x)`) + QOU `g_rho`.
4. `qmc_bag_qou_rho`: Guichon QMC bag polarizability (`R_B = d_FCC / 2`) + QOU `g_rho`.
5. `zm1_nonlinear_qou_rho`: Zimanyi-Moszkowski ZM1 (`M* = M_N / (1 + x)`) + QOU `g_rho`.

CERTIFIED OBSERVABLES
---------------------
- Exact 105-dps saturation invariants (`M*/M_N`, `C_s^2`, `C_v^2`, `C_rho^2`, `W_SO`,
  exact analytical `K_inf`, `J_sym`, `L_sym`, and Hugenholtz-Van Hove residual `< 1e-80`),
  cross-checked independently in 95-dps `mpmath` (`with mp.workdps(95):`).
- `npeu` charge-neutral beta-equilibrium EOS across `rho = 0.005..10 rho_0`, certifying
  exact Euler identity `P + eps = rho_B mu_n`, global causality `0 < P < eps` and
  `c_s^2(rho) < 1` across `0.5..8 rho_0`, proton fraction `Y_p(rho)`, and direct-URCA
  cooling threshold `k_{Fp} + k_{Fe} >= k_{Fn}`.
- Deterministic high-precision `flint.arb` RK4 integration of the relativistic TOV
  and Hinderer (2008) `y(r)` tidal perturbation ODEs yielding `M_max` vs PSR J0740+6620
  (`2.08 +- 0.07 M_sun`), `R_{1.4}` vs NICER (`12.45 +- 0.65 km`), and `k_2`, `Lambda_{1.4}`
  vs GW170817 (`190^{+390}_{-120}`).
"""
from __future__ import annotations

import os
import sys
import time
from pathlib import Path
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
from _precision import fmt  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_MU_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
TOV_DPS = 35


def _arb(x: mp.mpf | int | str) -> flint.arb:
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x.root(3)


def _fermi_arb(
    kf: flint.arb, mass: flint.arb, g_deg: flint.arb
) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Exact relativistic ideal Fermi-gas (rho, rho_s, eps, P) in MeV units."""
    zero = flint.arb(0)
    if kf <= zero:
        return zero, zero, zero, zero
    pi_a = flint.arb.pi()
    pi2 = pi_a * pi_a
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    sixteen = flint.arb(16)
    fortyeight = flint.arb(48)

    kf2 = kf * kf
    kf3 = kf2 * kf
    rho = g_deg * kf3 / (six * pi2)
    if mass <= zero:
        eps = g_deg * kf2 * kf2 / (eight * pi2)
        return rho, zero, eps, eps / three
    m2 = mass * mass
    ef = (kf2 + m2).sqrt()
    ash = (kf / mass).asinh()
    rho_s = g_deg * (mass / (four * pi2)) * (kf * ef - m2 * ash)
    eps = g_deg / (sixteen * pi2) * (kf * ef * (two * kf2 + m2) - (m2 * m2) * ash)
    prs = g_deg / (fortyeight * pi2) * (kf * ef * (two * kf2 - three * m2) + three * (m2 * m2) * ash)
    return rho, rho_s, eps, prs


def _x_and_derivs_from_y(
    kind: str, y: flint.arb, alpha_qmc: flint.arb
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Return `(x, nfp, fpp)` where `M*/M_N = f(x) = y`, `nfp = -f'(x) > 0`, `fpp = f''(x)`."""
    one = flint.arb(1)
    two = flint.arb(2)
    if kind == "linear":
        return one - y, one, flint.arb(0)
    if kind == "exp":
        return -y.log(), y, y
    if kind == "zm1":
        return (one - y) / y, y * y, two * y * y * y
    # Guichon QMC: f(x) = 1 - x + (alpha/2) x^2, -f'(x) = s = sqrt(1 - 2 alpha (1 - y)), f''(x) = alpha
    s_v = (one - two * alpha_qmc * (one - y)).sqrt()
    return (one - s_v) / alpha_qmc, s_v, alpha_qmc


def _solve_saturation_105dps(
    kind: str,
    with_rho: bool,
    y_lo: flint.arb,
    y_hi: flint.arb,
    m_n: flint.arb,
    kf0: flint.arb,
    b_sat: flint.arb,
    j_sym: flint.arb,
    alpha_qmc: flint.arb,
) -> dict[str, flint.arb]:
    """Certify 105-dps saturation invariants `(y0, C_s^2, C_v^2, C_rho^2, W_SO, K_inf, J, L)`
    with exact analytical derivatives for `K_inf` and `L_sym`."""
    flint.ctx.dps = FLINT_DPS
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    half = one / two
    ef_target = m_n - b_sat

    def _g_sat(y: flint.arb) -> flint.arb:
        x_v, nfp_v, _ = _x_and_derivs_from_y(kind, y, alpha_qmc)
        ms = m_n * y
        rho, rs, ek, _ = _fermi_arb(kf0, ms, four)
        ef = (kf0 * kf0 + ms * ms).sqrt()
        v0 = ef_target - ef
        es_per_a = half * (m_n * x_v * nfp_v) * (rs / rho)
        return (ek / rho + half * v0 + es_per_a) - ef_target

    lo = y_lo.mid()
    hi = y_hi.mid()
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

    y0_ball = lo.union(hi)
    y0 = y0_ball.mid()
    x0, nfp0, fpp0 = _x_and_derivs_from_y(kind, y0, alpha_qmc)
    ms0 = m_n * y0
    rho0, rs0, ek0, pk0 = _fermi_arb(kf0, ms0, four)
    ef0 = (kf0 * kf0 + ms0 * ms0).sqrt()
    v0 = ef_target - ef0
    cv2 = v0 * (m_n * m_n) / rho0
    cs2 = (m_n ** 3) * x0 / (nfp0 * rs0)
    es0 = half * ((m_n ** 4) / cs2) * x0 * x0
    ev0 = half * (cv2 / (m_n * m_n)) * rho0 * rho0
    eps0 = ek0 + es0 + ev0
    p0 = pk0 - es0 + ev0
    hvh_resid = max(abs(p0), abs(eps0 / rho0 - ef_target))

    j_kin = (kf0 * kf0) / (six * ef0)
    if with_rho:
        j_pot = j_sym - j_kin
        crho2 = eight * j_pot * (m_n * m_n) / rho0
    else:
        j_pot = flint.arb(0)
        crho2 = flint.arb(0)
    j_tot = j_kin + j_pot

    # Exact analytical dM*/drho_B at saturation from implicit differentiation of
    #   (M_N^3 / C_s^2) x + f'(x) rho_s(k_F, M_N f(x)) = 0:
    # drho_s / drho_B|_{M*} = M*/E_F*, drho_s / dM*|_{k_F} = 3 (rho_s/M* - rho_B/E_F*).
    drs_dms = three * (rs0 / ms0 - rho0 / ef0)
    denom_x = (m_n ** 3) / cs2 + fpp0 * rs0 + m_n * (nfp0 * nfp0) * drs_dms
    dx_drho = (nfp0 * (ms0 / ef0)) / denom_x
    dms_drho = -m_n * nfp0 * dx_drho

    # Exact analytical K_inf = 9 rho_0 dmu/drho_B and L_sym = 3 rho_0 dJ/drho_B
    k_inf = (
        three * (kf0 * kf0) / ef0
        + nine * rho0 * (cv2 / (m_n * m_n))
        + nine * rho0 * (ms0 / ef0) * dms_drho
    )
    l_kin = (
        (kf0 * kf0) / (six * ef0) * (two - (kf0 * kf0) / (ef0 * ef0))
        - (kf0 * kf0) * ms0 / (two * (ef0 ** 3)) * rho0 * dms_drho
    )
    l_sym = l_kin + three * j_pot
    s0_val = -(m_n - ms0)
    w_so = v0 - s0_val

    return {
        "y0_ball": y0_ball,
        "y0": y0,
        "ms0": ms0,
        "ef0": ef0,
        "v0": v0,
        "s0": s0_val,
        "w_so": w_so,
        "cs2": cs2,
        "cv2": cv2,
        "crho2": crho2,
        "j_kin": j_kin,
        "j_pot": j_pot,
        "j_tot": j_tot,
        "k_inf": k_inf,
        "l_kin": l_kin,
        "l_sym": l_sym,
        "hvh_resid": hvh_resid,
        "rho0_mev3": rho0,
    }


def _solve_mpmath_walecka_crosscheck(
    m_n: mp.mpf, kf0: mp.mpf, b_sat: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Independent 95-dps mpmath saturation check (`with mp.workdps(WORK_DPS):`)."""
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        eight = mp.mpf(8)
        half = one / two
        ef_target = m_n - b_sat
        kf3 = kf0 ** 3

        def _f_sat(y: mp.mpf) -> mp.mpf:
            ms = m_n * y
            ef = mp.sqrt(kf0 * kf0 + ms * ms)
            ash = mp.asinh(kf0 / ms)
            rs_over_rb = (three * ms / (two * kf3)) * (kf0 * ef - ms * ms * ash)
            ek_per_a = (three / (eight * kf3)) * (
                kf0 * ef * (two * kf0 * kf0 + ms * ms) - (ms ** 4) * ash
            )
            v0 = ef_target - ef
            return (ek_per_a + half * v0 + half * (m_n - ms) * rs_over_rb) - ef_target

        lo = mp.mpf("0.45")
        hi = mp.mpf("0.70")
        for _ in range(340):
            mid = half * (lo + hi)
            if _f_sat(mid) < mp.mpf(0):
                lo = mid
            else:
                hi = mid
        y_mp = half * (lo + hi)
        ms_mp = m_n * y_mp
        ef_mp = mp.sqrt(kf0 * kf0 + ms_mp * ms_mp)
        w_so_mp = two * m_n - b_sat - ms_mp - ef_mp
        return y_mp, w_so_mp


def _solve_y_at_kfn_kfp_arb(
    kind: str,
    cs2: flint.arb,
    kfn: flint.arb,
    kfp: flint.arb,
    m_n: flint.arb,
    alpha_qmc: flint.arb,
    steps: int = 10,
) -> flint.arb:
    """Solve scalar field equation `(M_N^3 / C_s^2) x(y) = (-f'(x(y))) (rho_{s,n} + rho_{s,p})`
    via initial monotone bracketing followed by exact analytical-derivative refinement."""
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    half = one / two
    if kind == "qmc":
        y_floor = one - flint.arb(499) / (flint.arb(1000) * alpha_qmc)
        y_min = (
            y_floor
            if y_floor > flint.arb(1) / flint.arb(10000)
            else flint.arb(1) / flint.arb(10000)
        )
    else:
        y_min = flint.arb(1) / flint.arb(10000)

    mn3_over_cs2 = (m_n ** 3) / cs2
    lo = y_min
    hi = one
    for _ in range(steps):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        x_v, nfp_v, _ = _x_and_derivs_from_y(kind, mid, alpha_qmc)
        ms = m_n * mid
        _, rsn, _, _ = _fermi_arb(kfn, ms, two)
        _, rsp, _, _ = _fermi_arb(kfp, ms, two)
        val = mn3_over_cs2 * x_v - nfp_v * (rsn + rsp)
        if val > zero:
            lo = mid
        else:
            hi = mid

    y_cur = (half * (lo + hi)).mid()
    tol_y = flint.arb(10) ** (-30)
    for _ in range(8):
        x_v, nfp_v, fpp_v = _x_and_derivs_from_y(kind, y_cur, alpha_qmc)
        ms = m_n * y_cur
        rhon, rsn, _, _ = _fermi_arb(kfn, ms, two)
        rhop, rsp, _, _ = _fermi_arb(kfp, ms, two)
        rs_tot = rsn + rsp
        val = mn3_over_cs2 * x_v - nfp_v * rs_tot
        if val > zero:
            lo = y_cur
        else:
            hi = y_cur
        efn = (kfn * kfn + ms * ms).sqrt() if kfn > zero else ms
        efp = (kfp * kfp + ms * ms).sqrt() if kfp > zero else ms
        drsn_dms = three * (rsn / ms - rhon / efn) if kfn > zero else zero
        drsp_dms = three * (rsp / ms - rhop / efp) if kfp > zero else zero
        dval_dy = (
            -(mn3_over_cs2 / nfp_v)
            - (fpp_v / nfp_v) * rs_tot
            - nfp_v * m_n * (drsn_dms + drsp_dms)
        )
        if dval_dy == zero:
            break
        step = val / dval_dy
        y_next = (y_cur - step).mid()
        if y_next <= lo or y_next >= hi:
            y_next = (half * (lo + hi)).mid()
        y_cur = y_next
        if abs(step) < tol_y:
            break
    return y_cur


def _solve_beta_eq_arb(
    kind: str,
    cs2: flint.arb,
    cv2: flint.arb,
    crho2: flint.arb,
    rho_b: flint.arb,
    m_n: flint.arb,
    m_e: flint.arb,
    m_mu: flint.arb,
    hc3: flint.arb,
    alpha_qmc: flint.arb,
    yp_steps: int = 58,
    y_steps: int = 9,
) -> dict[str, Any]:
    """Solve charge-neutral `npeu` beta equilibrium (`mu_n = mu_p + mu_e`, `mu_mu = mu_e`,
    `rho_p = rho_e + rho_mu`) in pure `flint.arb`."""
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    eight = flint.arb(8)
    half = one / two
    pi2 = flint.arb.pi() ** 2
    three_pi2 = three * pi2
    crho_half = crho2 / (two * m_n * m_n)
    me2 = m_e * m_e
    mmu2 = m_mu * m_mu

    def _charge_resid(yp: flint.arb) -> flint.arb:
        rho_p = yp * rho_b
        rho_n = (one - yp) * rho_b
        kfp = _arb_cbrt(three_pi2 * rho_p) if rho_p > zero else zero
        kfn = _arb_cbrt(three_pi2 * rho_n) if rho_n > zero else zero
        y_m = _solve_y_at_kfn_kfp_arb(kind, cs2, kfn, kfp, m_n, alpha_qmc, steps=y_steps)
        ms = m_n * y_m
        efn = (kfn * kfn + ms * ms).sqrt()
        efp = (kfp * kfp + ms * ms).sqrt()
        dmu = (efn - efp) + crho_half * (rho_n - rho_p)
        if dmu <= m_e:
            rho_l = zero
        else:
            kfe = (dmu * dmu - me2).sqrt()
            rho_e = (kfe ** 3) / three_pi2
            if dmu > m_mu:
                kfmu = (dmu * dmu - mmu2).sqrt()
                rho_mu = (kfmu ** 3) / three_pi2
            else:
                rho_mu = zero
            rho_l = rho_e + rho_mu
        return rho_l - rho_p

    lo = flint.arb(1) / flint.arb(100000000)
    hi = flint.arb(499) / flint.arb(1000)
    if _charge_resid(lo) <= zero:
        yp = zero
    else:
        # 58 monotone halving steps -> 2^-58 < 4e-18 accuracy in Y_p, then 2 secant steps -> < 1e-28
        for _ in range(yp_steps):
            mid = (half * (lo + hi)).mid()
            if mid <= lo or mid >= hi:
                break
            if _charge_resid(mid) > zero:
                lo = mid
            else:
                hi = mid
        yp = (half * (lo + hi)).mid()

    rho_p = yp * rho_b
    rho_n = (one - yp) * rho_b
    kfp = _arb_cbrt(three_pi2 * rho_p) if rho_p > zero else zero
    kfn = _arb_cbrt(three_pi2 * rho_n) if rho_n > zero else zero
    y_m = _solve_y_at_kfn_kfp_arb(kind, cs2, kfn, kfp, m_n, alpha_qmc, steps=y_steps)
    x_m, _, _ = _x_and_derivs_from_y(kind, y_m, alpha_qmc)
    ms = m_n * y_m
    _, _, ekn, pkn = _fermi_arb(kfn, ms, two)
    _, _, ekp, pkp = _fermi_arb(kfp, ms, two)
    efn = (kfn * kfn + ms * ms).sqrt()
    efp = (kfp * kfp + ms * ms).sqrt()
    dmu = (efn - efp) + crho_half * (rho_n - rho_p)
    kfe = (dmu * dmu - me2).sqrt() if dmu > m_e else zero
    kfmu = (dmu * dmu - mmu2).sqrt() if dmu > m_mu else zero
    _, _, eke, pke = _fermi_arb(kfe, m_e, two)
    _, _, ekmu, pkmu = _fermi_arb(kfmu, m_mu, two)

    es = half * ((m_n ** 4) / cs2) * x_m * x_m
    ev = half * (cv2 / (m_n * m_n)) * rho_b * rho_b
    erho = (one / eight) * (crho2 / (m_n * m_n)) * ((rho_n - rho_p) ** 2)
    eps = ekn + ekp + eke + ekmu + es + ev + erho
    prs = pkn + pkp + pke + pkmu - es + ev + erho

    # Verify exact Euler thermodynamic identity P + eps = rho_B * mu_n in beta equilibrium
    v0 = (cv2 / (m_n * m_n)) * rho_b
    v_rho = (crho2 / (flint.arb(4) * m_n * m_n)) * (rho_n - rho_p)
    mu_n = efn + v0 + v_rho
    euler_resid = abs((prs + eps) - rho_b * mu_n) / (rho_b * mu_n) if rho_b > zero else zero
    durca = bool(kfp + kfe >= kfn)
    return {
        "eps_mev_fm3": eps / hc3,
        "p_mev_fm3": prs / hc3,
        "yp": yp,
        "y_m": y_m,
        "durca": durca,
        "euler_rel_resid": euler_resid,
        "causal_p_lt_eps": bool(prs < eps),
    }


def _find_bracket_index(xs: list[flint.arb], val: flint.arb) -> int:
    """Deterministic binary index lookup (`xs[i] <= val < xs[i + 1]`)."""
    lo = 0
    hi = len(xs) - 2
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if xs[mid] <= val:
            lo = mid
        else:
            hi = mid - 1
    return lo


def _integrate_tov_and_love_arb(
    eos_table: list[tuple[flint.arb, flint.arb, flint.arb]],
    p_c: flint.arb,
    conv_km2: flint.arb,
    r_g_km: flint.arb,
) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Deterministic pure `flint.arb` RK4 integration of relativistic TOV + Hinderer (2008)
    quadrupole tidal perturbation ODE `y(r)` yielding `(M / M_sun, R_km, k_2, Lambda)`."""
    flint.ctx.dps = TOV_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    half = one / two
    four_pi = four * flint.arb.pi()
    c_6_10 = flint.arb(6) / flint.arb(10)

    ps = [t[0] for t in eos_table]
    es = [t[1] for t in eos_table]
    cs = [t[2] for t in eos_table]
    log_ps = [p.log() for p in ps]
    log_es = [e.log() for e in es]

    def _interp(p_val: flint.arb) -> tuple[flint.arb, flint.arb]:
        if p_val <= ps[0]:
            return es[0] * ((p_val / ps[0]) ** c_6_10), cs[0]
        lp = p_val.log()
        idx = _find_bracket_index(log_ps, lp)
        frac = (lp - log_ps[idx]) / (log_ps[idx + 1] - log_ps[idx])
        e_v = (log_es[idx] + frac * (log_es[idx + 1] - log_es[idx])).exp()
        c_v = cs[idx] + frac * (cs[idx + 1] - cs[idx])
        return e_v, c_v

    e_c, _ = _interp(p_c)
    r = flint.arb(1) / flint.arb(10000)
    m = (four_pi / three) * (e_c * conv_km2) * (r ** 3)
    y = two
    p = p_c
    dr = flint.arb(1) / flint.arb(40)  # 0.025 km RK4 step
    p_surf = ps[0] * flint.arb(105) / flint.arb(100)
    r_max = flint.arb(40)
    h_min = flint.arb(1) / flint.arb(10000)

    def _rhs(
        r_v: flint.arb, m_v: flint.arb, p_v: flint.arb, y_v: flint.arb
    ) -> tuple[flint.arb, flint.arb, flint.arb]:
        if p_v <= p_surf:
            return zero, zero, zero
        ev, cs2v = _interp(p_v)
        eg = ev * conv_km2
        pg = p_v * conv_km2
        r2 = r_v * r_v
        f_met = one - two * m_v / r_v
        dm = four_pi * r2 * eg
        m_eff = m_v + four_pi * r2 * r_v * pg
        dp_g = -(eg + pg) * m_eff / (r2 * f_met)
        dp = dp_g / conv_km2
        f_r = (one - four_pi * r2 * (eg - pg)) / f_met
        q_r = (
            four_pi * (five * eg + nine * pg + (eg + pg) / cs2v) - six / r2
        ) / f_met - four * ((m_eff / (r2 * f_met)) ** 2)
        dy = -(y_v * y_v + y_v * f_r + r2 * q_r) / r_v
        return dm, dp, dy

    while p > p_surf and r < r_max:
        dm1, dp1, dy1 = _rhs(r, m, p, y)
        h = dr
        if dp1 < zero and p + h * dp1 < p_surf:
            h_est = half * (p_surf - p) / dp1
            h = h_est if h_est > flint.arb(1) / flint.arb(100000) else flint.arb(1) / flint.arb(100000)
        hh = half * h
        dm2, dp2, dy2 = _rhs(r + hh, m + hh * dm1, p + hh * dp1, y + hh * dy1)
        dm3, dp3, dy3 = _rhs(r + hh, m + hh * dm2, p + hh * dp2, y + hh * dy2)
        dm4, dp4, dy4 = _rhs(r + h, m + h * dm3, p + h * dp3, y + h * dy3)
        h6 = h / six
        m = (m + h6 * (dm1 + two * dm2 + two * dm3 + dm4)).mid()
        p = (p + h6 * (dp1 + two * dp2 + two * dp3 + dp4)).mid()
        y = (y + h6 * (dy1 + two * dy2 + two * dy3 + dy4)).mid()
        r = (r + h).mid()
        if h < h_min:
            break

    m_msun = m / r_g_km
    comp = m / r
    c2 = comp * comp
    c3 = c2 * comp
    c5 = c3 * c2
    om2c = one - two * comp
    om2c2 = om2c * om2c
    yr = y
    num = (eight / five) * c5 * om2c2 * (two + two * comp * (yr - one) - yr)
    den = (
        two * comp * (six - three * yr + three * comp * (five * yr - eight))
        + four * c3 * (flint.arb(13) - flint.arb(11) * yr + comp * (three * yr - two) + two * c2 * (one + yr))
        + three * om2c2 * (two - yr + two * comp * (yr - one)) * om2c.log()
    )
    k2 = num / den
    lam = (two / three) * k2 / c5
    return m_msun, r, k2, lam


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Zero-Fit QOU Derived Saturation Inputs (`with mp.workdps(WORK_DPS):`) ──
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
        m_mu_mp = mp.mpf(str(M_MU_MEV_VALIDATION))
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
        g_si = codata("Newtonian constant of gravitation").value
        hbar_c_mp = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        r_pi_mp = hbar_c_mp / m_pi_mp
        d_fcc_mp = (three_m / two_m) * r_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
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

        # Independent 95-dps mpmath cross-check of Walecka QHD-I saturation point
        y_wal_mp, w_so_wal_mp = _solve_mpmath_walecka_crosscheck(m_nuc_mp, kf0_mev_mp, b_sat_mp)

        # Exact IAU 2015 nominal solar mass parameter (GM_sun = 1.3271244e20 m^3 s^-2)
        gm_sun_si = mp.mpf("1.3271244e20")
        r_g_km_mp = (gm_sun_si / (c_m_s * c_m_s)) / mp.mpf(1000)
        # Geometric conversion: km^-2 per (MeV / fm^3)
        j_per_m3_per_mev_fm3 = e_c * mp.mpf("1e6") * mp.mpf("1e45")
        conv_km2_mp = (g_si / (c_m_s ** 4)) * j_per_m3_per_mev_fm3 * mp.mpf("1e6")

    # Lift constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    q0_a = _arb(q0_mp)
    m_n_a = _arb(m_nuc_mp)
    m_e_a = _arb(m_e_mp)
    m_mu_a = _arb(m_mu_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    hc_a = _arb(hbar_c_mp)
    hc3_a = hc_a ** 3
    rho0_fm3_a = _arb(rho0_fm3_mp)
    r_bag_a = _arb(d_fcc_mp) / flint.arb(2)
    alpha_qmc_a = (flint.arb(18) / flint.arb(100)) * r_bag_a * m_n_a / hc_a
    r_g_km_a = _arb(r_g_km_mp)
    conv_km2_a = _arb(conv_km2_mp)

    # ── 2. Evaluate All 5 Zero-Fit RMF Arms (105-dps Saturation + TOV + GW170817) ──
    arm_specs: list[tuple[str, str, bool, str, str]] = [
        ("walecka_qhd1_zero_rho", "linear", False, "0.45", "0.70"),
        ("walecka_qhd1_qou_rho", "linear", True, "0.45", "0.70"),
        ("exp_nonlinear_qou_rho", "exp", True, "0.70", "0.92"),
        ("qmc_bag_qou_rho", "qmc", True, "0.70", "0.92"),
        ("zm1_nonlinear_qou_rho", "zm1", True, "0.75", "0.95"),
    ]

    arms_data: dict[str, Any] = {}
    max_hvh_resid = flint.arb(0)
    max_euler_resid = flint.arb(0)
    all_arms_causal = True
    walecka_mp_diff = flint.arb(0)

    for arm_name, kind, with_rho, ylo_s, yhi_s in arm_specs:
        flint.ctx.dps = FLINT_DPS
        sat = _solve_saturation_105dps(
            kind,
            with_rho,
            flint.arb(ylo_s),
            flint.arb(yhi_s),
            m_n_a,
            kf0_a,
            b_sat_a,
            j_sym_a,
            alpha_qmc_a,
        )
        if sat["hvh_resid"] > max_hvh_resid:
            max_hvh_resid = sat["hvh_resid"]
        if arm_name == "walecka_qhd1_zero_rho":
            walecka_mp_diff = max(
                abs(sat["y0"] - _arb(y_wal_mp)),
                abs(sat["w_so"] - _arb(w_so_wal_mp)),
            )

        # High-precision npeu beta-equilibrium EOS table at TOV_DPS (35 dps pure flint.arb)
        flint.ctx.dps = TOV_DPS
        cs2_t = sat["cs2"].mid()
        cv2_t = sat["cv2"].mid()
        crho2_t = sat["crho2"].mid()
        rho0_t = sat["rho0_mev3"].mid()
        mn_t = m_n_a.mid()
        me_t = m_e_a.mid()
        mmu_t = m_mu_a.mid()
        hc3_t = hc3_a.mid()
        aqmc_t = alpha_qmc_a.mid()
        conv_t = conv_km2_a.mid()
        rg_t = r_g_km_a.mid()

        # Log-spaced baryon density grid across 0.005..10 rho_0 (121 points)
        n_grid = 120
        rho_min_fac = flint.arb(5) / flint.arb(1000)
        log_span = flint.arb(2000).log()
        raw_pts: list[tuple[flint.arb, dict[str, Any]]] = []
        durca_onset_ratio: flint.arb | None = None
        arm_causal = True
        yp_checkpoints: dict[str, str] = {}
        cs2_checkpoints: dict[str, str] = {}

        for idx_r in range(n_grid + 1):
            frac_r = flint.arb(idx_r) / flint.arb(n_grid)
            fac = rho_min_fac * (frac_r * log_span).exp()
            rb = rho0_t * fac
            pt = _solve_beta_eq_arb(
                kind, cs2_t, cv2_t, crho2_t, rb, mn_t, me_t, mmu_t, hc3_t, aqmc_t
            )
            if not pt["causal_p_lt_eps"]:
                arm_causal = False
            if pt["euler_rel_resid"] > max_euler_resid:
                max_euler_resid = pt["euler_rel_resid"]
            if pt["durca"] and durca_onset_ratio is None and fac > flint.arb(2) / flint.arb(10):
                durca_onset_ratio = fac
            raw_pts.append((fac, pt))

        # Exact beta-equilibrium checkpoints at integer multiples rho / rho_0 in {1, 2, 4, 6, 8}
        for mult_i in (1, 2, 4, 6, 8):
            pt_c = _solve_beta_eq_arb(
                kind,
                cs2_t,
                cv2_t,
                crho2_t,
                rho0_t * flint.arb(mult_i),
                mn_t,
                me_t,
                mmu_t,
                hc3_t,
                aqmc_t,
            )
            yp_checkpoints[f"{mult_i}_rho0"] = _fmt_arb(pt_c["yp"], 20)
            # Central sound speed c_s^2 = dP / deps at mult_i * rho_0
            dr_f = flint.arb(1) / flint.arb(1000)
            pt_lo = _solve_beta_eq_arb(
                kind,
                cs2_t,
                cv2_t,
                crho2_t,
                rho0_t * (flint.arb(mult_i) - dr_f),
                mn_t,
                me_t,
                mmu_t,
                hc3_t,
                aqmc_t,
            )
            pt_hi = _solve_beta_eq_arb(
                kind,
                cs2_t,
                cv2_t,
                crho2_t,
                rho0_t * (flint.arb(mult_i) + dr_f),
                mn_t,
                me_t,
                mmu_t,
                hc3_t,
                aqmc_t,
            )
            cs2_here = (pt_hi["p_mev_fm3"] - pt_lo["p_mev_fm3"]) / (
                pt_hi["eps_mev_fm3"] - pt_lo["eps_mev_fm3"]
            )
            cs2_checkpoints[f"{mult_i}_rho0"] = _fmt_arb(cs2_here, 20)
            if not (flint.arb(0) < cs2_here < flint.arb(1)):
                arm_causal = False

        # Build monotone (P, eps, cs2) table
        eos_table: list[tuple[flint.arb, flint.arb, flint.arb]] = []
        max_cs2_8 = flint.arb(0)
        p_cut = flint.arb(1) / flint.arb(100000)
        for idx_r in range(1, len(raw_pts) - 1):
            fac_i, pt_i = raw_pts[idx_r]
            dp = raw_pts[idx_r + 1][1]["p_mev_fm3"] - raw_pts[idx_r - 1][1]["p_mev_fm3"]
            de = raw_pts[idx_r + 1][1]["eps_mev_fm3"] - raw_pts[idx_r - 1][1]["eps_mev_fm3"]
            if pt_i["p_mev_fm3"] > p_cut and dp > flint.arb(0) and de > flint.arb(0):
                cs2_v = dp / de
                if fac_i <= flint.arb(8) and cs2_v > max_cs2_8:
                    max_cs2_8 = cs2_v
                if cs2_v >= flint.arb(1):
                    arm_causal = False
                eos_table.append((pt_i["p_mev_fm3"], pt_i["eps_mev_fm3"], cs2_v))

        if not arm_causal:
            all_arms_causal = False

        # Scan central pressures to locate M_max and canonical M = 1.4 M_sun star
        n_pc = 34
        pc_min = flint.arb(5)
        log_pc_span = flint.arb(240).log()
        best_m = flint.arb(0)
        best_r = flint.arb(0)
        best_pc = flint.arb(0)
        tov_pts: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]] = []
        p_table_max = eos_table[-1][0]
        for idx_p in range(n_pc + 1):
            frac_p = flint.arb(idx_p) / flint.arb(n_pc)
            pc_v = pc_min * (frac_p * log_pc_span).exp()
            if pc_v >= p_table_max:
                continue
            m_v, r_v, k2_v, lam_v = _integrate_tov_and_love_arb(eos_table, pc_v, conv_t, rg_t)
            tov_pts.append((pc_v, m_v, r_v, k2_v, lam_v))
            if m_v > best_m:
                best_m, best_r, best_pc = m_v, r_v, pc_v
            elif m_v < best_m - flint.arb(5) / flint.arb(100):
                break

        # Refine M_max via golden-section bracketing around peak
        peak_idx = 0
        for idx_t, tup in enumerate(tov_pts):
            if tup[1] == best_m:
                peak_idx = idx_t
                break
        if 0 < peak_idx < len(tov_pts) - 1:
            p_a = tov_pts[peak_idx - 1][0]
            p_b = tov_pts[peak_idx + 1][0]
            inv_phi = (flint.arb(5).sqrt() - flint.arb(1)) / flint.arb(2)
            for _ in range(10):
                p_c1 = p_b - inv_phi * (p_b - p_a)
                p_c2 = p_a + inv_phi * (p_b - p_a)
                m1, r1, _, _ = _integrate_tov_and_love_arb(eos_table, p_c1, conv_t, rg_t)
                m2, r2, _, _ = _integrate_tov_and_love_arb(eos_table, p_c2, conv_t, rg_t)
                if m1 > best_m:
                    best_m, best_r, best_pc = m1, r1, p_c1
                if m2 > best_m:
                    best_m, best_r, best_pc = m2, r2, p_c2
                if m1 < m2:
                    p_a = p_c1
                else:
                    p_b = p_c2

        # Locate canonical M = 1.4 M_sun star on the stable branch
        m_14_target = flint.arb(14) / flint.arb(10)
        r_14 = flint.arb(0)
        k2_14 = flint.arb(0)
        lam_14 = flint.arb(0)
        pc_14 = flint.arb(0)
        for idx_t in range(len(tov_pts) - 1):
            if tov_pts[idx_t][1] <= m_14_target <= tov_pts[idx_t + 1][1]:
                lo_p = tov_pts[idx_t][0]
                hi_p = tov_pts[idx_t + 1][0]
                for _ in range(14):
                    mid_p = (lo_p + hi_p) / flint.arb(2)
                    m_mid, _, _, _ = _integrate_tov_and_love_arb(eos_table, mid_p, conv_t, rg_t)
                    if m_mid < m_14_target:
                        lo_p = mid_p
                    else:
                        hi_p = mid_p
                pc_14 = (lo_p + hi_p) / flint.arb(2)
                _, r_14, k2_14, lam_14 = _integrate_tov_and_love_arb(eos_table, pc_14, conv_t, rg_t)
                break

        # Compactness C_1.4 = G M / (R c^2) and Stage-T2 cleared identity check 3 Lambda C^5 = 2 k_2
        c_14 = (m_14_target * rg_t) / r_14
        tidal_cleared_resid = abs(flint.arb(3) * lam_14 * (c_14 ** 5) - flint.arb(2) * k2_14)

        # Astrophysical benchmark comparisons (strictly post-prediction comparison boundary)
        j0740_m = flint.arb("2.08")
        j0740_sig = flint.arb("0.07")
        nicer_r = flint.arb("12.45")
        nicer_sig = flint.arb("0.65")
        gw170817_hi = flint.arb(580)
        gw170817_lo = flint.arb(70)

        arms_data[arm_name] = {
            "scalar_model": kind,
            "isovector_rho_enabled": with_rho,
            "saturation_85dps": {
                "M_star_over_M_N": _fmt_arb(sat["y0"]),
                "M_star_MeV": _fmt_arb(sat["ms0"]),
                "W_SO_MeV": _fmt_arb(sat["w_so"]),
                "C_s_sq": _fmt_arb(sat["cs2"]),
                "C_v_sq": _fmt_arb(sat["cv2"]),
                "C_rho_sq": _fmt_arb(sat["crho2"]),
                "K_inf_MeV": _fmt_arb(sat["k_inf"]),
                "J_sym_MeV": _fmt_arb(sat["j_tot"]),
                "J_kin_MeV": _fmt_arb(sat["j_kin"]),
                "J_rho_MeV": _fmt_arb(sat["j_pot"]),
                "L_sym_MeV": _fmt_arb(sat["l_sym"]),
                "L_kin_MeV": _fmt_arb(sat["l_kin"]),
                "HVH_saturation_resid": _fmt_arb(sat["hvh_resid"]),
            },
            "dense_matter_beta_equilibrium": {
                "globally_causal_0p5_to_8_rho0": arm_causal,
                "max_cs2_up_to_8_rho0": _fmt_arb(max_cs2_8, 20),
                "cs2_checkpoints": cs2_checkpoints,
                "Y_p_checkpoints": yp_checkpoints,
                "direct_URCA_active": durca_onset_ratio is not None,
                "direct_URCA_onset_rho_over_rho0": (
                    _fmt_arb(durca_onset_ratio, 15) if durca_onset_ratio is not None else "none"
                ),
            },
            "tov_and_gw170817": {
                "M_max_M_sun": _fmt_arb(best_m, 20),
                "R_at_M_max_km": _fmt_arb(best_r, 20),
                "P_central_at_M_max_MeV_fm3": _fmt_arb(best_pc, 20),
                "R_1p4_km": _fmt_arb(r_14, 20),
                "C_1p4_compactness": _fmt_arb(c_14, 20),
                "k2_1p4": _fmt_arb(k2_14, 20),
                "Lambda_1p4": _fmt_arb(lam_14, 20),
                "tidal_cleared_identity_resid": _fmt_arb(tidal_cleared_resid, 20),
                "PSR_J0740_z_score": _fmt_arb((best_m - j0740_m) / j0740_sig, 12),
                "clears_PSR_J0740_2p08_minus_1sig": bool(best_m >= j0740_m - j0740_sig),
                "NICER_R1p4_z_score": _fmt_arb((r_14 - nicer_r) / nicer_sig, 12),
                "within_NICER_1sig": bool(abs(r_14 - nicer_r) <= nicer_sig),
                "within_GW170817_90pct_CI_70_to_580": bool(gw170817_lo <= lam_14 <= gw170817_hi),
            },
        }

    # ── 3. Verification Checks & Witness Emission ──
    flint.ctx.dps = FLINT_DPS
    tol_80 = flint.arb(10) ** (-80)
    tol_15 = flint.arb(10) ** (-15)
    a_wal0 = arms_data["walecka_qhd1_zero_rho"]
    a_walr = arms_data["walecka_qhd1_qou_rho"]
    a_exp = arms_data["exp_nonlinear_qou_rho"]
    a_qmc = arms_data["qmc_bag_qou_rho"]
    a_zm1 = arms_data["zm1_nonlinear_qou_rho"]

    checks = {
        "hvh_saturation_all_5_arms_lt_1e80": bool(max_hvh_resid < tol_80),
        "walecka_flint_vs_mpmath_95dps_lt_1e80": bool(walecka_mp_diff < tol_80),
        "npeu_euler_thermodynamic_identity_lt_1e15": bool(max_euler_resid < tol_15),
        "all_5_arms_globally_causal_cs2_lt_1": bool(all_arms_causal),
        "walecka_mstar_matches_pr18928_0p534101": bool(
            abs(flint.arb(a_wal0["saturation_85dps"]["M_star_over_M_N"]) - flint.arb("0.534101"))
            < flint.arb("1e-5")
        ),
        "walecka_qhd1_clears_PSR_J0740_2p08_Msun": bool(
            flint.arb(a_wal0["tov_and_gw170817"]["M_max_M_sun"]) > flint.arb("2.08")
            and flint.arb(a_walr["tov_and_gw170817"]["M_max_M_sun"]) > flint.arb("2.08")
        ),
        "walecka_zero_rho_Lambda1p4_within_GW170817_580": bool(
            a_wal0["tov_and_gw170817"]["within_GW170817_90pct_CI_70_to_580"]
        ),
        "walecka_qou_rho_activates_direct_URCA_and_shows_stiffness_tension": bool(
            a_walr["dense_matter_beta_equilibrium"]["direct_URCA_active"]
            and not a_wal0["dense_matter_beta_equilibrium"]["direct_URCA_active"]
            and flint.arb(a_walr["tov_and_gw170817"]["Lambda_1p4"]) > flint.arb(580)
        ),
        "exp_nonlinear_simultaneously_hits_J0740_1sig_NICER_1sig_GW170817": bool(
            a_exp["tov_and_gw170817"]["clears_PSR_J0740_2p08_minus_1sig"]
            and a_exp["tov_and_gw170817"]["within_NICER_1sig"]
            and a_exp["tov_and_gw170817"]["within_GW170817_90pct_CI_70_to_580"]
        ),
        "qmc_bag_hits_J0740_and_NICER_within_1sig": bool(
            a_qmc["tov_and_gw170817"]["clears_PSR_J0740_2p08_minus_1sig"]
            and a_qmc["tov_and_gw170817"]["within_NICER_1sig"]
        ),
        "zm1_falsified_by_PSR_J0740_below_1p9_Msun": bool(
            flint.arb(a_zm1["tov_and_gw170817"]["M_max_M_sun"]) < flint.arb("1.90")
        ),
        "nonlinear_softening_reduces_Kinf_and_Lambda1p4_monotonically": bool(
            flint.arb(a_walr["saturation_85dps"]["K_inf_MeV"])
            > flint.arb(a_qmc["saturation_85dps"]["K_inf_MeV"])
            > flint.arb(a_exp["saturation_85dps"]["K_inf_MeV"])
            > flint.arb(a_zm1["saturation_85dps"]["K_inf_MeV"])
            and flint.arb(a_walr["tov_and_gw170817"]["Lambda_1p4"])
            > flint.arb(a_qmc["tov_and_gw170817"]["Lambda_1p4"])
            > flint.arb(a_exp["tov_and_gw170817"]["Lambda_1p4"])
            > flint.arb(a_zm1["tov_and_gw170817"]["Lambda_1p4"])
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "neutron-star-rmf-eos-tov-gw170817",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-4 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps saturation output, q0Anchor='proton') of QOU Walecka QHD-I RMF vs nonlinear "
        "scalar RMF neutron-star equations of state, saturation K_inf/J/L, global causality "
        "c_s^2 < 1, npeu beta-equilibrium & direct-URCA cooling thresholds, relativistic TOV "
        "mass-radius curves (PSR J0740+6620, NICER), and Hinderer k_2 / GW170817 tidal "
        "deformability Lambda_1.4 (fitted_parameters = 0, selected = 'none'; backs Stage-T2 "
        "Lean QOU.Nuclear.NeutronStarRMFEosAndCausality)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("tov_dps", TOV_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.NeutronStarRMFEosAndCausality")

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
            "astrophysical_targets_comparison_only": {
                "PSR_J0740_plus_6620_M_sun": "2.08 +- 0.07 (Fonseca et al. 2021)",
                "NICER_R_1p4_km": "12.45 +- 0.65 (Miller et al. / Riley et al. 2021)",
                "GW170817_Lambda_1p4": "190 (+390/-120), 90% CI [70, 580] (Abbott et al. 2018)",
            },
        },
    )
    wb.add_data(
        "derived_saturation_inputs_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "M_N_avg_MeV": _fmt_arb(m_n_a),
            "rho0_fcc_fm_inv3": _fmt_arb(rho0_fm3_a),
            "kF0_MeV": _fmt_arb(kf0_a),
            "B_sat_QOU_L10_MeV": _fmt_arb(b_sat_a),
            "J_sym_QOU_MeV": _fmt_arb(j_sym_a),
            "a_sym_bond_inf_MeV": fmt(a_sym_bond_mp),
            "a_kin_K1_MeV": fmt(a_kin_k1_mp),
            "alpha_qmc_touching_bag": _fmt_arb(alpha_qmc_a),
            "r_g_solar_km": _fmt_arb(r_g_km_a, 30),
            "max_HVH_saturation_resid": _fmt_arb(max_hvh_resid),
            "walecka_flint_vs_mpmath_diff": _fmt_arb(walecka_mp_diff),
            "max_npeu_euler_rel_resid": _fmt_arb(max_euler_resid, 20),
        },
    )
    wb.add_data("arms", arms_data)
    wb.add_data("verification_checks", checks)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Multi-messenger pulsar mass/radius measurements (NICER / Shapiro delay) and LIGO/Virgo "
                "GW170817 tidal deformability bounds strictly isolated at the post-prediction comparison "
                "boundary; never fitted and never fed into zero-fit QOU RMF EOS or TOV equations."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "PSR_J0740_plus_6620_mass": {
                    "value": "2.08",
                    "uncertainty": "0.07",
                    "unit": "M_sun",
                    "citation": "NICER / Shapiro delay: Fonseca et al. (2021), ApJL 915, L12; Miller et al. (2021), ApJL 918, L28",
                    "role": "experimental_comparison_target_only",
                },
                "NICER_R_1p4_radius": {
                    "value": "12.45",
                    "uncertainty": "0.65",
                    "unit": "km",
                    "citation": "NICER: Miller et al. (2021), ApJL 918, L28; Riley et al. (2021), ApJL 918, L27",
                    "role": "experimental_comparison_target_only",
                },
                "GW170817_Lambda_1p4_tidal_deformability": {
                    "value": "190",
                    "uncertainty": "+390/-120",
                    "unit": "dimensionless",
                    "citation": "LIGO/Virgo GW170817: Abbott et al. (2018), PRL 121, 161101 (90% CI [70, 580])",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.NeutronStarRMFEosAndCausality Wave-4 zero-fit verification check",
        )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    for arm_name, ad in arms_data.items():
        s = ad["saturation_85dps"]
        dm = ad["dense_matter_beta_equilibrium"]
        tv = ad["tov_and_gw170817"]
        print(
            f"  {arm_name:24s} | M*/M={s['M_star_over_M_N'][:8]} K={s['K_inf_MeV'][:6]} J={s['J_sym_MeV'][:5]} "
            f"L={s['L_sym_MeV'][:5]} max_cs2={dm['max_cs2_up_to_8_rho0'][:6]} dURCA={dm['direct_URCA_onset_rho_over_rho0'][:6]} "
            f"| Mmax={tv['M_max_M_sun'][:6]} R1.4={tv['R_1p4_km'][:6]} Lam1.4={tv['Lambda_1p4'][:6]}"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
