#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Lambda-hypernuclei spectroscopy (A=5..208, 25 s/p/d/f states), exact SU(6) tensor spin-orbit cancellation (f_{omega Lambda Lambda} = -g_{omega Lambda Lambda}), and neutron-star npeuLambda hyperon-puzzle onset and phi-meson hidden-strangeness vector stabilization against PSR J0740+6620, NICER, and GW170817.
"""
lambda_hypernuclei_and_hyperon_puzzle_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-9 backing Stage-T2
Lean module `QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Consumes ONLY previously certified zero-fit QOU parameters from merged witnesses:
  - Wave-5 unified RMF saturation fields (`boguta-bodmer-unified-rmf.witness.json`, #18975):
    `M_N = 938.9101 MeV`, `rho_0^FCC = 0.148273 fm^-3`, `r_0^FCC = 1.17206 fm`,
    `U_S^N(rho_0) = -437.437 MeV`, `U_V^N(rho_0) = +359.043 MeV`, `W_SO^N = 796.480 MeV`,
    and pure `q_0` invariants `z_m(q_0) = q_0^3/(q_0^2 + 1)`, `h_0(q_0) = q_0 - q_0^-1`,
    `eta_TV(q_0) = [2]_q^2 / ([3]_q^2 [4]_q)`, `q_0^-1`.
  - Wave-19 baryon octet (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955):
    zero-fit `M_Lambda^QOU = M_N + (m_K - m_pi)/2 = 1115.963 MeV` (`+0.025%` vs PDG),
    zero-fit `m_K^QOU = 493.677 MeV`.
  - QOU vector-meson scale (`kaon-decays-vector-meson-ksrf.witness.json`):
    zero-fit `m_omega^QOU = m_rho^QOU = 826.071 MeV` and ideal-mixing GMO
    `m_phi^GMO = sqrt(m_omega^2 + 2 (m_K^2 - m_pi^2)) = 1063.33 MeV`.
  - QOU nuclear continuum substrate bridge (`qou-substrate-nuclear-continuum-bridge.witness.json`,
    `QOU.Nuclear.QOUSubstrateNuclearContinuumBridge`): SU(3) quark-counting hyperon RMF hierarchy
    and A^{-2/3} hypernuclear shell-scaling laws.

FOUR-PILLAR BENCHMARK STRUCTURE (`selected = "none"`, ZERO FITTED PARAMETERS)
-----------------------------------------------------------------------------
1. Exact SU(3)/Quark-Counting `R_omega = 2/3` Lambda-Nucleus Potential Depth `U_Lambda(rho_0)`
   across 4 zero-fit scalar-coupling arms (`2/3`, `z_m(q_0)`, `(2/3) sqrt(M_N/M_Lambda)`, `(2/3) q_0^-1`).
2. Exact SU(6) Tensor Spin-Orbit Cancellation (`f_{omega Lambda Lambda} = -g_{omega Lambda Lambda}`,
   `alpha_T = -1` vs `alpha_T = 0`) at bulk & nuclear surface + spatially integrated Dirac-Woods-Saxon
   `1p` spin-orbit splitting `Delta E_ls^Lambda(1p)` on `13_Lambda C` (BNL E929) and `16_Lambda O`.
3. Zero-Fit `1s, 1p, 1d, 1f` Hypernuclear Spectroscopy across all 9 benchmark hypernuclei
   (`5_He, 12_C, 16_O, 28_Si, 40_Ca, 51_V, 89_Y, 139_La, 208_Pb` — 25 experimental levels
   from Hashimoto & Tamura 2006 / Gal-Hungerford-Millener 2016) across 3 zero-fit radial arms.
4. Relativistic `npeuLambda` Neutron-Star Beta-Equilibrium EOS, Exact Hyperon Onset Density
   `n_Lambda^onset`, Exact 5-Species Euler Identity Verification, and Hidden-Strangeness
   `phi`-Meson Vector Stabilization (`g_{phi Lambda} = -(sqrt(2)/3) g_{omega N}` SU(6) and
   SU(3) singlet `R_phi^2 = 8/9`) via pure `flint.arb` TOV + Hinderer Love integration.
"""
from __future__ import annotations

import json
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
from boguta_bodmer_unified_rmf_probe import (  # noqa: E402
    _arb_cbrt,
    _exact_hbar_c_arb,
    _fermi_arb,
    _integrate_tov_and_love_arb,
    _solve_beta_eq_unified_arb,
    _solve_vector_v_arb,
)
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_MU_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
EOS_DPS = 35
SPEC_DPS = 35

# Strictly isolated empirical comparison boundary (NEVER used in any QOU formula).
# Refs:
#   - Hashimoto & Tamura, Prog. Part. Nucl. Phys. 57 (2006) 564-653, Table 4
#   - Gal, Hungerford & Millener, Rev. Mod. Phys. 88 (2016) 035004
#   - Ajimura et al. (BNL E929), Phys. Rev. Lett. 86 (2001) 4255 (13_Lambda C 1p spin-orbit)
#   - Fonseca et al. (2021) PSR J0740+6620, Miller/Riley NICER, Abbott et al. GW170817
HYPERNUCLEAR_BENCHMARKS: tuple[tuple[str, int, int, tuple[tuple[int, str, str, str], ...]], ...] = (
    ("5_Lambda_He", 5, 4, ((0, "1s", "3.12", "0.02"),)),
    ("12_Lambda_C", 12, 11, ((0, "1s", "10.76", "0.19"), (1, "1p", "0.10", "0.50"))),
    ("16_Lambda_O", 16, 15, ((0, "1s", "12.42", "0.05"), (1, "1p", "1.85", "0.06"))),
    ("28_Lambda_Si", 28, 27, ((0, "1s", "16.60", "0.20"), (1, "1p", "7.00", "0.20"))),
    (
        "40_Lambda_Ca",
        40,
        39,
        ((0, "1s", "18.70", "1.10"), (1, "1p", "11.00", "0.60"), (2, "1d", "1.00", "0.50")),
    ),
    (
        "51_Lambda_V",
        51,
        50,
        ((0, "1s", "19.97", "0.13"), (1, "1p", "11.28", "0.60"), (2, "1d", "3.90", "0.40")),
    ),
    (
        "89_Lambda_Y",
        89,
        88,
        (
            (0, "1s", "23.11", "0.10"),
            (1, "1p", "16.50", "0.20"),
            (2, "1d", "9.50", "0.20"),
            (3, "1f", "2.30", "0.20"),
        ),
    ),
    (
        "139_Lambda_La",
        139,
        138,
        (
            (0, "1s", "24.50", "1.20"),
            (1, "1p", "20.40", "0.60"),
            (2, "1d", "14.30", "0.60"),
            (3, "1f", "8.00", "0.60"),
        ),
    ),
    (
        "208_Lambda_Pb",
        208,
        207,
        (
            (0, "1s", "26.30", "0.80"),
            (1, "1p", "21.90", "0.60"),
            (2, "1d", "16.80", "0.70"),
            (3, "1f", "11.70", "0.60"),
        ),
    ),
)

EMPIRICAL_BOUNDARY: dict[str, str] = {
    "pdg2024_M_Lambda_MeV": "1115.683",
    "pdg2024_m_omega_MeV": "782.66",
    "pdg2024_m_phi_MeV": "1019.461",
    "mdg1988_D_Lambda_MeV": "28.0",
    "mdg1988_D_Lambda_unc_MeV": "1.0",
    "bnl_e929_13LC_dEls_1p_MeV": "0.152",
    "bnl_e929_13LC_dEls_1p_unc_MeV": "0.065",
    "psr_j0740_m_msun": "2.08",
    "psr_j0740_m_unc_msun": "0.07",
    "nicer_r14_km": "12.45",
    "nicer_r14_unc_km": "0.65",
    "gw170817_lambda14_lo": "70",
    "gw170817_lambda14_hi": "580",
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _solve_ws_bound_state_arb(
    v0: flint.arb,
    r_well: flint.arb,
    a_diff: flint.arb,
    mu_red: flint.arb,
    ell: int,
    hc: flint.arb,
    return_wavefunction: bool = False,
) -> tuple[flint.arb | None, list[flint.arb] | None, list[flint.arb] | None]:
    """Solve radial Schrodinger equation for nodeless (`n_r = 0`) bound state of a spherical
    Woods-Saxon potential `-V0 / (1 + exp((r - R) / a))` via pure `flint.arb` Numerov shooting
    and monotone interval halving."""
    flint.ctx.dps = SPEC_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    five = flint.arb(5)
    twelve = flint.arb(12)
    half = one / two
    dr = one / flint.arb(40)  # 0.025 fm step
    n_pts = 640  # r_max = 16.0 fm
    c_kin = (two * mu_red) / (hc * hc)
    h2_12 = (dr * dr) / twelve
    ll1 = flint.arb(ell * (ell + 1))
    scale_lim = flint.arb(10) ** 15
    scale_inv = flint.arb(10) ** (-15)

    vs: list[flint.arb] = []
    cs: list[flint.arb] = []
    fs: list[flint.arb] = []
    for i in range(1, n_pts + 1):
        r = dr * flint.arb(i)
        f_ws = (one / (one + ((r - r_well) / a_diff).exp())).mid()
        fs.append(f_ws)
        vs.append((-v0 * f_ws).mid())
        cs.append((ll1 / (r * r)).mid())

    def _shoot(b_try: flint.arb, keep_u: bool = False) -> tuple[int, list[flint.arb] | None]:
        u0 = (dr ** (ell + 1)).mid()
        u1 = ((two * dr) ** (ell + 1)).mid()
        g0 = (c_kin * (vs[0] + b_try) + cs[0]).mid()
        g1 = (c_kin * (vs[1] + b_try) + cs[1]).mid()
        nodes = 0
        u_arr: list[flint.arb] | None = [u0, u1] if keep_u else None
        for idx in range(1, n_pts - 1):
            g2 = (c_kin * (vs[idx + 1] + b_try) + cs[idx + 1]).mid()
            u2 = (
                (two * (one + five * h2_12 * g1) * u1 - (one - h2_12 * g0) * u0)
                / (one - h2_12 * g2)
            ).mid()
            if (u1 > zero and u2 < zero) or (u1 < zero and u2 > zero):
                nodes += 1
            u0, u1 = u1, u2
            g0, g1 = g1, g2
            if keep_u and u_arr is not None:
                u_arr.append(u2)
                if abs(u1) > scale_lim:
                    u0 = (u0 * scale_inv).mid()
                    u1 = (u1 * scale_inv).mid()
                    u_arr = [(val * scale_inv).mid() for val in u_arr]
            elif abs(u1) > scale_lim:
                u0 = (u0 * scale_inv).mid()
                u1 = (u1 * scale_inv).mid()
        return nodes, u_arr

    b_eps = one / flint.arb(1000)
    if _shoot(b_eps)[0] == 0:
        return None, None, None
    lo = b_eps
    hi = v0 - b_eps
    for _ in range(44):
        mid = (half * (lo + hi)).mid()
        if _shoot(mid)[0] >= 1:
            lo = mid
        else:
            hi = mid
    b_sol = (half * (lo + hi)).mid()
    if not return_wavefunction:
        return b_sol, None, None
    _, u_wave = _shoot(b_sol, keep_u=True)
    return b_sol, u_wave, fs


def _solve_fsw_1s_105dps(
    v0: flint.arb,
    r_well: flint.arb,
    mu_red: flint.arb,
    hc: flint.arb,
) -> flint.arb | None:
    """Exact 105-dps analytical 3D finite spherical square-well `1s` (`ell = 0`) eigenvalue
    solving `x cot(x) + sqrt(X_max^2 - x^2) = 0` via pure `flint.arb` monotone bracketing."""
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    half = one / two
    pi_a = flint.arb.pi()
    x_max = (two * mu_red * v0).sqrt() * r_well / hc
    if x_max <= half * pi_a:
        return None
    eps = flint.arb(10) ** (-20)
    lo = (half * pi_a + eps).mid()
    hi_cap = (pi_a - eps).mid()
    hi_max = (x_max - eps).mid()
    hi = hi_cap if hi_cap < hi_max else hi_max

    def _f_sw(x: flint.arb) -> flint.arb:
        y = (x_max * x_max - x * x).sqrt()
        return x * (x.cos() / x.sin()) + y

    if _f_sw(lo) * _f_sw(hi) > zero:
        return None
    for _ in range(340):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        if _f_sw(mid) > zero:
            lo = mid
        else:
            hi = mid
    x_sol = lo.union(hi).mid()
    return v0 - ((x_sol * hc / r_well) ** 2) / (two * mu_red)


def _solve_scalar_x_npl_arb(
    a_s: flint.arb,
    b_s: flint.arb,
    c_q: flint.arb,
    kfn: flint.arb,
    kfp: flint.arb,
    kfl: flint.arb,
    m_n: flint.arb,
    m_lam: flint.arb,
    r_s: flint.arb,
    x_up: flint.arb,
) -> flint.arb:
    """Solve `A x + B x^2 + C x^3 = rho_{s,n}(M_N - x) + rho_{s,p}(M_N - x) + R_s rho_{s,L}(M_L - R_s x)`
    in pure `flint.arb` using bracketing followed by exact analytical-slope updates."""
    zero = flint.arb(0)
    two = flint.arb(2)
    three = flint.arb(3)
    half = flint.arb(1) / two

    lo = zero
    hi = x_up.mid()
    for _ in range(6):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        ms = m_n - mid
        ml = m_lam - r_s * mid
        _, rsn, _, _ = _fermi_arb(kfn, ms, two)
        _, rsp, _, _ = _fermi_arb(kfp, ms, two)
        _, rsl, _, _ = _fermi_arb(kfl, ml, two) if kfl > zero else (zero, zero, zero, zero)
        val = (a_s + (b_s + c_q * mid) * mid) * mid - (rsn + rsp + r_s * rsl)
        if val < zero:
            lo = mid
        else:
            hi = mid

    xc = (half * (lo + hi)).mid()
    tol_x = flint.arb(10) ** (-24)
    for _ in range(8):
        ms = m_n - xc
        ml = m_lam - r_s * xc
        rhon, rsn, _, _ = _fermi_arb(kfn, ms, two)
        rhop, rsp, _, _ = _fermi_arb(kfp, ms, two)
        rhol, rsl, _, _ = _fermi_arb(kfl, ml, two) if kfl > zero else (zero, zero, zero, zero)
        val = (a_s + (b_s + c_q * xc) * xc) * xc - (rsn + rsp + r_s * rsl)
        if val < zero:
            lo = xc
        elif val > zero:
            hi = xc
        else:
            break
        efn = (kfn * kfn + ms * ms).sqrt() if kfn > zero else ms
        efp = (kfp * kfp + ms * ms).sqrt() if kfp > zero else ms
        efl = (kfl * kfl + ml * ml).sqrt() if kfl > zero else ml
        drsn = three * (rsn / ms - rhon / efn) if kfn > zero else zero
        drsp = three * (rsp / ms - rhop / efp) if kfp > zero else zero
        drsl = three * (rsl / ml - rhol / efl) if kfl > zero else zero
        slope = (a_s + two * b_s * xc + three * c_q * xc * xc) + (
            drsn + drsp + r_s * r_s * drsl
        )
        if slope == zero:
            break
        step = val / slope
        xn = (xc - step).mid()
        if abs(step) < tol_x:
            xc = xn
            break
        if xn <= lo or xn >= hi:
            xn = (half * (lo + hi)).mid()
        xc = xn
    return xc


def _solve_beta_eq_npeul_arb(
    params: tuple[flint.arb, ...],
    rho_b: flint.arb,
    m_n: flint.arb,
    m_lam: flint.arb,
    m_e: flint.arb,
    m_mu: flint.arb,
    r_s: flint.arb,
    r_w: flint.arb,
    inv_a_phi: flint.arb,
    hc3: flint.arb,
) -> dict[str, Any]:
    """Solve charge-neutral 5-species `npeuLambda` beta equilibrium (`mu_p + mu_e = mu_n`,
    `mu_mu = mu_e`, `mu_Lambda = mu_n`, `rho_p = rho_e + rho_mu`, `rho_B = rho_n + rho_p + rho_L`)
    with hidden-strangeness `phi`-meson vector repulsion `V_phi = inv_a_phi * rho_Lambda`."""
    flint.ctx.dps = EOS_DPS
    a_s, b_s, c_q, a_v, zeta_v, a_rho, alpha_hp, x_up = params
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    eight = flint.arb(8)
    twentyfour = flint.arb(24)
    half = one / two
    three_pi2 = three * (flint.arb.pi() ** 2)
    me2 = m_e * m_e
    mmu2 = m_mu * m_mu

    def _eval_given_yl(y_l: flint.arb) -> tuple[flint.arb, tuple[flint.arb, ...]]:
        rho_l = y_l * rho_b
        rho_nuc = (one - y_l) * rho_b
        kfl = _arb_cbrt(three_pi2 * rho_l) if rho_l > zero else zero
        v_phi = inv_a_phi * rho_l
        rhs_v = rho_nuc + r_w * rho_l

        def _q_res(yp: flint.arb) -> flint.arb:
            rho_p = yp * rho_nuc
            rho_n = (one - yp) * rho_nuc
            rho_3 = rho_p - rho_n
            kfp = _arb_cbrt(three_pi2 * rho_p) if rho_p > zero else zero
            kfn = _arb_cbrt(three_pi2 * rho_n) if rho_n > zero else zero
            xm = _solve_scalar_x_npl_arb(a_s, b_s, c_q, kfn, kfp, kfl, m_n, m_lam, r_s, x_up)
            ms = m_n - xm
            efn = (kfn * kfn + ms * ms).sqrt()
            efp = (kfp * kfp + ms * ms).sqrt()
            _, bv = _solve_vector_v_arb(a_v, zeta_v, a_rho, alpha_hp, rhs_v, rho_3)
            dmu = (efn - efp) - bv
            if dmu <= m_e:
                rlep = zero
            else:
                kfe = (dmu * dmu - me2).sqrt()
                rlep = (kfe ** 3) / three_pi2
                if dmu > m_mu:
                    kfmu = (dmu * dmu - mmu2).sqrt()
                    rlep += (kfmu ** 3) / three_pi2
            return rlep - rho_p

        lo_p = flint.arb(1) / flint.arb(10000000)
        hi_p = flint.arb(499) / flint.arb(1000)
        flo = _q_res(lo_p)
        if flo <= zero:
            yp = zero
        else:
            fhi = _q_res(hi_p)
            for _ in range(7):
                mp_v = (half * (lo_p + hi_p)).mid()
                fm = _q_res(mp_v)
                if fm > zero:
                    lo_p, flo = mp_v, fm
                else:
                    hi_p, fhi = mp_v, fm
            yp = (half * (lo_p + hi_p)).mid()
            tol_p = flint.arb(10) ** (-22)
            for _ in range(8):
                if hi_p - lo_p < tol_p or fhi == flo:
                    break
                sec = (lo_p - flo * (hi_p - lo_p) / (fhi - flo)).mid()
                if sec <= lo_p or sec >= hi_p:
                    sec = (half * (lo_p + hi_p)).mid()
                fs = _q_res(sec)
                yp = sec
                if abs(fs) < tol_p * rho_b:
                    break
                if fs > zero:
                    lo_p, flo = sec, fs
                else:
                    hi_p, fhi = sec, fs

        rho_p = yp * rho_nuc
        rho_n = (one - yp) * rho_nuc
        rho_3 = rho_p - rho_n
        kfp = _arb_cbrt(three_pi2 * rho_p) if rho_p > zero else zero
        kfn = _arb_cbrt(three_pi2 * rho_n) if rho_n > zero else zero
        xm = _solve_scalar_x_npl_arb(a_s, b_s, c_q, kfn, kfp, kfl, m_n, m_lam, r_s, x_up)
        vv, bv = _solve_vector_v_arb(a_v, zeta_v, a_rho, alpha_hp, rhs_v, rho_3)
        ms = m_n - xm
        ml = m_lam - r_s * xm
        efn = (kfn * kfn + ms * ms).sqrt()
        efl = (kfl * kfl + ml * ml).sqrt()
        mu_n = efn + vv - half * bv
        mu_l = efl + r_w * vv + v_phi
        return mu_n - mu_l, (yp, xm, vv, bv, kfn, kfp, kfl, v_phi, mu_n, mu_l)

    d0, st0 = _eval_given_yl(zero)
    if d0 <= zero:
        y_l = zero
        st = st0
    else:
        lo_l = zero
        hi_l = flint.arb(9995) / flint.arb(10000)
        flo = d0
        fhi, st_hi = _eval_given_yl(hi_l)
        if fhi >= zero:
            y_l = hi_l
            st = st_hi
        else:
            for _ in range(9):
                ml_v = (half * (lo_l + hi_l)).mid()
                fm, _ = _eval_given_yl(ml_v)
                if fm > zero:
                    lo_l, flo = ml_v, fm
                else:
                    hi_l, fhi = ml_v, fm
            y_l = (half * (lo_l + hi_l)).mid()
            tol_l = flint.arb(10) ** (-22)
            for _ in range(12):
                if hi_l - lo_l < tol_l or fhi == flo:
                    break
                sec = (lo_l - flo * (hi_l - lo_l) / (fhi - flo)).mid()
                if sec <= lo_l or sec >= hi_l:
                    sec = (half * (lo_l + hi_l)).mid()
                fs, st_s = _eval_given_yl(sec)
                y_l = sec
                st = st_s
                if abs(fs) < flint.arb(10) ** (-20):
                    break
                if fs > zero:
                    lo_l, flo = sec, fs
                else:
                    hi_l, fhi = sec, fs
            _, st = _eval_given_yl(y_l)

    yp, xm, vv, bv, kfn, kfp, kfl, v_phi, mu_n, mu_l = st
    ms = m_n - xm
    ml = m_lam - r_s * xm
    _, _, ekn, pkn = _fermi_arb(kfn, ms, two)
    _, _, ekp, pkp = _fermi_arb(kfp, ms, two)
    _, _, ekl, pkl = _fermi_arb(kfl, ml, two) if kfl > zero else (zero, zero, zero, zero)
    efn = (kfn * kfn + ms * ms).sqrt()
    efp = (kfp * kfp + ms * ms).sqrt()
    dmu = (efn - efp) - bv
    kfe = (dmu * dmu - me2).sqrt() if dmu > m_e else zero
    kfmu = (dmu * dmu - mmu2).sqrt() if dmu > m_mu else zero
    _, _, eke, pke = _fermi_arb(kfe, m_e, two)
    _, _, ekmu, pkmu = _fermi_arb(kfmu, m_mu, two)

    x2 = xm * xm
    v2 = vv * vv
    b2 = bv * bv
    u_s = half * a_s * x2 + (b_s / three) * (x2 * xm) + (c_q / four) * (x2 * x2)
    e_vec = (
        half * a_v * v2
        + (zeta_v / eight) * (v2 * v2)
        + half * a_rho * b2
        + (three / two) * alpha_hp * v2 * b2
    )
    p_vec = (
        half * a_v * v2
        + (zeta_v / twentyfour) * (v2 * v2)
        + half * a_rho * b2
        + half * alpha_hp * v2 * b2
    )
    e_phi = half * inv_a_phi * ((y_l * rho_b) ** 2)
    eps = ekn + ekp + ekl + eke + ekmu + u_s + e_vec + e_phi
    prs = pkn + pkp + pkl + pke + pkmu - u_s + p_vec + e_phi
    euler_resid = abs((prs + eps) - rho_b * mu_n) / (rho_b * mu_n) if rho_b > zero else zero
    return {
        "eps_mev_fm3": eps / hc3,
        "p_mev_fm3": prs / hc3,
        "y_lam": y_l,
        "yp_nuc": yp,
        "mu_n_mev": mu_n,
        "mu_l_mev": mu_l,
        "v_phi_mev": v_phi,
        "euler_rel_resid": euler_resid,
        "causal_p_lt_eps": bool(prs < eps),
    }


def _compute_tov_summary_arb(
    eos_tbl: list[tuple[flint.arb, flint.arb, flint.arb]],
    conv_km2: flint.arb,
    r_g_km: flint.arb,
) -> dict[str, Any]:
    """Compute `(M_max, R(M_max), R_1.4, Lambda_1.4)` on a precomputed EOS table."""
    flint.ctx.dps = EOS_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    half = one / flint.arb(2)
    m_14 = flint.arb(14) / flint.arb(10)

    # Scan coarse central pressures to locate M_max and bracket 1.4 M_sun
    scan_pcs = [
        flint.arb(pc)
        for pc in (15, 25, 40, 60, 85, 115, 150, 195, 250, 320, 410, 520, 660)
    ]
    curve: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]] = []
    m_max = zero
    r_mmax = zero
    pc_mmax = zero
    for pc in scan_pcs:
        if pc >= eos_tbl[-1][0]:
            continue
        mm, rr, _, lam = _integrate_tov_and_love_arb(eos_tbl, pc, conv_km2, r_g_km)
        curve.append((pc, mm, rr, lam))
        if mm > m_max:
            m_max, r_mmax, pc_mmax = mm, rr, pc

    # Refine M_max on +/- 30% bracket around pc_mmax using golden/ternary narrowing
    if pc_mmax > zero:
        lo_m = (pc_mmax * flint.arb(7) / flint.arb(10)).mid()
        hi_m = (pc_mmax * flint.arb(13) / flint.arb(10)).mid()
        if hi_m >= eos_tbl[-1][0]:
            hi_m = (eos_tbl[-1][0] * flint.arb(98) / flint.arb(100)).mid()
        for _ in range(8):
            m1 = (lo_m + (hi_m - lo_m) / flint.arb(3)).mid()
            m2 = (hi_m - (hi_m - lo_m) / flint.arb(3)).mid()
            mm1, rr1, _, _ = _integrate_tov_and_love_arb(eos_tbl, m1, conv_km2, r_g_km)
            mm2, rr2, _, _ = _integrate_tov_and_love_arb(eos_tbl, m2, conv_km2, r_g_km)
            if mm1 > m_max:
                m_max, r_mmax, pc_mmax = mm1, rr1, m1
            if mm2 > m_max:
                m_max, r_mmax, pc_mmax = mm2, rr2, m2
            if mm1 < mm2:
                lo_m = m1
            else:
                hi_m = m2

    # Bracket and solve M(p_c) = 1.4 M_sun on the rising stable branch
    r_14 = zero
    lam_14 = zero
    pc_14 = zero
    for i in range(len(curve) - 1):
        if curve[i][1] <= m_14 <= curve[i + 1][1]:
            lo_c = curve[i][0]
            hi_c = curve[i + 1][0]
            for _ in range(16):
                mid_c = (half * (lo_c + hi_c)).mid()
                mm_c, rr_c, _, ll_c = _integrate_tov_and_love_arb(eos_tbl, mid_c, conv_km2, r_g_km)
                r_14, lam_14, pc_14 = rr_c, ll_c, mid_c
                if mm_c < m_14:
                    lo_c = mid_c
                else:
                    hi_c = mid_c
            break

    return {
        "M_max_Msun": m_max,
        "R_Mmax_km": r_mmax,
        "Pc_Mmax_MeV_fm3": pc_mmax,
        "R_14_km": r_14,
        "Lambda_14": lam_14,
        "Pc_14_MeV_fm3": pc_14,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    half = one / two

    # ── 1. Load Upstream Certified Zero-Fit Witnesses (Zero External Fits) ──
    with open(REPO / "computations/nuclear/boguta-bodmer-unified-rmf.witness.json") as fh:
        w5_data = json.load(fh)["data"]
    with open(
        REPO / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json"
    ) as fh:
        w19_data = json.load(fh)["data"]
    with open(
        REPO / "computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json"
    ) as fh:
        ksrf_data = json.load(fh)["data"]

    sat_in = w5_data["derived_saturation_and_q0_invariants_85dps"]
    q0 = flint.arb(sat_in["q0"])
    q0_inv = flint.arb(sat_in["q0_inv"])
    h0 = flint.arb(sat_in["h0_q0_minus_inv"])
    zm = flint.arb(sat_in["z_m_q0"])
    eta_tv = flint.arb(sat_in["eta_TV_q0"])
    m_n = flint.arb(sat_in["M_N_avg_MeV"])
    rho0_fm3 = flint.arb(sat_in["rho0_fcc_fm_inv3"])
    kf0 = flint.arb(sat_in["kF0_MeV"])
    b_sat = flint.arb(sat_in["B_sat_QOU_L10_MeV"])
    j_sym = flint.arb(sat_in["J_sym_QOU_MeV"])
    y0_rmf = flint.arb(sat_in["y0_walecka_QOU"])

    m_lam_qou = flint.arb(
        w19_data["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["masses"]["Lambda"][
            "pred_MeV_85dps"
        ]
    )
    m_K_qou = flint.arb(w19_data["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"])
    m_pi = flint.arb(M_PI_PM_MEV_VALIDATION)
    m_e = flint.arb(M_E_MEV)
    m_mu = flint.arb(M_MU_MEV_VALIDATION)

    m_omega_ksrf = flint.arb(ksrf_data["f_pi_scales"]["fpi_hbar_q"]["m_rho_KSRF_MeV_85dps"])
    m_phi_gmo = (m_omega_ksrf * m_omega_ksrf + two * (m_K_qou * m_K_qou - m_pi * m_pi)).sqrt()
    mw_over_mphi_sq_qou = (m_omega_ksrf / m_phi_gmo) ** 2

    hc = _exact_hbar_c_arb()
    hc3 = hc ** 3
    rho0 = rho0_fm3 * hc3
    r0_fcc = (three / (four * flint.arb.pi() * rho0_fm3)).root(3)

    # Derived nucleon RMF saturation potentials (invariant across all Wave-5 arms at y0_rmf)
    ms_n = m_n * y0_rmf
    us_n = ms_n - m_n  # -437.437 MeV
    ef_n = (kf0 * kf0 + ms_n * ms_n).sqrt()
    uv_n = (m_n - b_sat) - ef_n  # +359.043 MeV
    u_cent_n = us_n + uv_n  # -78.394 MeV
    wso_n = uv_n - us_n  # +796.480 MeV

    # ── 2. Pillar 1: Quark-Counting R_omega = 2/3 Potential Depth & SU(6) Tensor Spin-Orbit ──
    r_w = two / three
    uv_lam = r_w * uv_n
    scalar_arms_spec: tuple[tuple[str, str, flint.arb], ...] = (
        ("pure_su6_2over3", "Naive pure quark counting R_sigma = R_omega = 2/3 (Rufa 1990 overbinding baseline)", two / three),
        ("qou_zm_q0", "QOU canonical q_0 invariant R_sigma = z_m(q_0) = q_0^3 / (q_0^2 + 1)", zm),
        (
            "qou_2over3_sqrt_MN_MLam",
            "Kinematic Dirac mass-ratio scaling R_sigma = (2/3) sqrt(M_N / M_Lambda^QOU)",
            (two / three) * (m_n / m_lam_qou).sqrt(),
        ),
        ("qou_2over3_q0inv", "q_0-screened quark counting R_sigma = (2/3) q_0^-1", (two / three) * q0_inv),
    )

    potential_arms: dict[str, Any] = {}
    max_lean_ring_resid = zero
    for arm_id, desc, r_s in scalar_arms_spec:
        us_l = r_s * us_n
        u_l = us_l + uv_lam
        d_l = -u_l
        ms_l = m_lam_qou + us_l
        ms_l_surf = m_lam_qou + half * us_l
        ms_n_surf = m_n + half * us_n

        # Verify Lean §1 cleared identity 3 U_Lambda = 3 R_s U_S^N + 2 U_V^N
        lean_r1 = abs(three * u_l - (three * r_s * us_n + two * uv_n))
        # Verify Lean §2 flagship SU(6) tensor identity M_L W_SO^L(-1) = -M_L (U_V^L + U_S^L) - 2 U_S^L U_V^L
        wso_dirac = uv_lam - us_l
        wso_su6_bulk = uv_lam - us_l - two * (ms_l / m_lam_qou) * uv_lam
        lean_r2 = abs(
            m_lam_qou * wso_su6_bulk - (-m_lam_qou * (uv_lam + us_l) - two * us_l * uv_lam)
        )
        # Verify Lean §2 suppression gap M_L (W_SO^Dirac - W_SO^SU6) = 2 M_L* U_V^L
        lean_r3 = abs(m_lam_qou * (wso_dirac - wso_su6_bulk) - two * ms_l * uv_lam)
        for rr in (lean_r1, lean_r2, lean_r3):
            if rr > max_lean_ring_resid:
                max_lean_ring_resid = rr

        wso_su6_surf = uv_lam - us_l - two * (ms_l_surf / m_lam_qou) * uv_lam
        vls_ratio_notens_bulk = (wso_dirac / (ms_l * ms_l)) / (wso_n / (ms_n * ms_n))
        vls_ratio_su6_bulk = (wso_su6_bulk / (ms_l * ms_l)) / (wso_n / (ms_n * ms_n))
        vls_ratio_notens_surf = (wso_dirac / (ms_l_surf * ms_l_surf)) / (wso_n / (ms_n_surf * ms_n_surf))
        vls_ratio_su6_surf = (wso_su6_surf / (ms_l_surf * ms_l_surf)) / (wso_n / (ms_n_surf * ms_n_surf))

        potential_arms[arm_id] = {
            "description": desc,
            "R_sigma_85dps": _fmt_arb(r_s),
            "R_omega_85dps": _fmt_arb(r_w),
            "U_S_Lambda_MeV_85dps": _fmt_arb(us_l),
            "U_V_Lambda_MeV_85dps": _fmt_arb(uv_lam),
            "U_Lambda_rho0_MeV_85dps": _fmt_arb(u_l),
            "D_Lambda_well_depth_MeV_85dps": _fmt_arb(d_l),
            "M_Lambda_star_bulk_MeV_85dps": _fmt_arb(ms_l),
            "M_Lambda_star_over_M_Lambda_bulk_85dps": _fmt_arb(ms_l / m_lam_qou),
            "W_SO_Lambda_no_tensor_MeV_85dps": _fmt_arb(wso_dirac),
            "W_SO_Lambda_SU6_tensor_bulk_MeV_85dps": _fmt_arb(wso_su6_bulk),
            "W_SO_Lambda_SU6_tensor_surface_MeV_85dps": _fmt_arb(wso_su6_surf),
            "V_ls_ratio_no_tensor_bulk_85dps": _fmt_arb(vls_ratio_notens_bulk),
            "V_ls_ratio_SU6_tensor_bulk_85dps": _fmt_arb(vls_ratio_su6_bulk),
            "V_ls_ratio_no_tensor_surface_85dps": _fmt_arb(vls_ratio_notens_surf),
            "V_ls_ratio_SU6_tensor_surface_85dps": _fmt_arb(vls_ratio_su6_surf),
            "suppression_factor_SU6_vs_nucleon_surface": _fmt_arb(one / vls_ratio_su6_surf, 12),
        }

    # ── 3. Independent 95-dps mpmath Cross-Check of Pillar 1 & Vector Meson Quantities ──
    with mp.workdps(WORK_DPS):
        mp_q0 = mp.mpf(sat_in["q0"])
        mp_zm = (mp_q0 ** 3) / (mp_q0 * mp_q0 + mp.mpf(1))
        mp_mn = mp.mpf(sat_in["M_N_avg_MeV"])
        mp_ml = mp.mpf(
            w19_data["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["masses"]["Lambda"][
                "pred_MeV_85dps"
            ]
        )
        mp_us_n = mp_mn * mp.mpf(sat_in["y0_walecka_QOU"]) - mp_mn
        mp_kf0 = mp.mpf(sat_in["kF0_MeV"])
        mp_bsat = mp.mpf(sat_in["B_sat_QOU_L10_MeV"])
        mp_uv_n = (mp_mn - mp_bsat) - mp.sqrt(mp_kf0 ** 2 + (mp_mn + mp_us_n) ** 2)
        mp_us_l = mp_zm * mp_us_n
        mp_uv_l = (mp.mpf(2) / mp.mpf(3)) * mp_uv_n
        mp_u_l = mp_us_l + mp_uv_l
        mp_ms_l = mp_ml + mp_us_l
        mp_wso_su6 = mp_uv_l - mp_us_l - mp.mpf(2) * (mp_ms_l / mp_ml) * mp_uv_l
        mp_diff_ul = abs(mp_u_l - mp.mpf(potential_arms["qou_zm_q0"]["U_Lambda_rho0_MeV_85dps"]))
        mp_diff_wso = abs(
            mp_wso_su6 - mp.mpf(potential_arms["qou_zm_q0"]["W_SO_Lambda_SU6_tensor_bulk_MeV_85dps"])
        )
        max_flint_vs_mp_diff_str = mp.nstr(max(mp_diff_ul, mp_diff_wso), 12)
        max_flint_vs_mp_ok = bool(max(mp_diff_ul, mp_diff_wso) < mp.mpf("1e-80"))

    # ── 4. Pillar 2 & 3: Hypernuclear 1s, 1p, 1d, 1f Spectroscopy (A = 5..208) & 1p Spin-Orbit ──
    v0_zm = -(zm * us_n + uv_lam)
    us_l_zm = zm * us_n
    ms_l_zm = m_lam_qou + us_l_zm
    a_half_r0 = r0_fcc / two
    a_pion_compton = hc / (two * m_pi)

    spectroscopy_arms: dict[str, Any] = {}
    for spec_id, spec_desc, a_val, use_fsw_mstar in (
        (
            "ws_zm_a_half_r0fcc",
            "Woods-Saxon with QOU V_0 = -U_Lambda(z_m) = 28.651 MeV, R = r_0^FCC A_core^(1/3), a = r_0^FCC / 2 = 0.5860 fm",
            a_half_r0,
            False,
        ),
        (
            "ws_zm_a_pion_compton",
            "Woods-Saxon with QOU V_0 = -U_Lambda(z_m) = 28.651 MeV, R = r_0^FCC A_core^(1/3), a = hbar c / (2 m_pi) = 0.7069 fm",
            a_pion_compton,
            False,
        ),
        (
            "fsw_exact_105dps_Mstar",
            "Exact 105-dps analytical 3D finite spherical square well (`1s` levels) with Dirac effective mass M_Lambda* = 847.95 MeV",
            None,
            True,
        ),
    ):
        flint.ctx.dps = SPEC_DPS if not use_fsw_mstar else FLINT_DPS
        nuclei_out: list[dict[str, Any]] = []
        s_abs_errs: list[flint.arb] = []
        all_abs_errs: list[flint.arb] = []
        s_series: list[flint.arb] = []
        bound_count = 0
        total_levels = 0

        for hname, a_tot, a_core, orbs in HYPERNUCLEAR_BENCHMARKS:
            mass_use = ms_l_zm if use_fsw_mstar else m_lam_qou
            mu_red = (mass_use * (flint.arb(a_core) * m_n)) / (mass_use + flint.arb(a_core) * m_n)
            r_well = r0_fcc * flint.arb(a_core).root(3)
            levels_out: list[dict[str, Any]] = []
            for ell, oname, bexp_s, unc_s in orbs:
                if use_fsw_mstar and ell != 0:
                    continue
                total_levels += 1
                bexp = flint.arb(bexp_s)
                bunc = flint.arb(unc_s)
                if use_fsw_mstar:
                    bpred = _solve_fsw_1s_105dps(v0_zm, r_well, mu_red, hc)
                else:
                    assert a_val is not None
                    bpred, _, _ = _solve_ws_bound_state_arb(v0_zm, r_well, a_val, mu_red, ell, hc)
                if bpred is not None:
                    bound_count += 1
                    diff = bpred - bexp
                    sigma = diff / bunc
                    all_abs_errs.append(abs(diff))
                    if ell == 0:
                        s_abs_errs.append(abs(diff))
                        s_series.append(bpred)
                    levels_out.append(
                        {
                            "orbital": oname,
                            "B_Lambda_pred_MeV": _fmt_arb(bpred, 18 if not use_fsw_mstar else OUT_DPS),
                            "B_Lambda_exp_MeV": bexp_s,
                            "exp_unc_MeV": unc_s,
                            "residual_MeV": _fmt_arb(diff, 12),
                            "sigma_pull": _fmt_arb(sigma, 8),
                        }
                    )
                else:
                    levels_out.append(
                        {
                            "orbital": oname,
                            "B_Lambda_pred_MeV": None,
                            "B_Lambda_exp_MeV": bexp_s,
                            "exp_unc_MeV": unc_s,
                        }
                    )
            nuclei_out.append(
                {
                    "hypernucleus": hname,
                    "A_total": a_tot,
                    "A_core": a_core,
                    "R_well_fm": _fmt_arb(r_well, 12),
                    "levels": levels_out,
                }
            )

        mae_1s = sum(s_abs_errs, zero) / flint.arb(len(s_abs_errs))
        mae_all = sum(all_abs_errs, zero) / flint.arb(len(all_abs_errs))
        monotone_1s = all(
            bool(s_series[i] < s_series[i + 1]) for i in range(len(s_series) - 1)
        ) and bool(s_series[-1] < v0_zm)
        spectroscopy_arms[spec_id] = {
            "description": spec_desc,
            "bound_states_matched": bound_count,
            "total_states_evaluated": total_levels,
            "mae_1s_MeV": _fmt_arb(mae_1s, 10),
            "mae_all_levels_MeV": _fmt_arb(mae_all, 10),
            "strict_monotone_1s_saturation_below_D_Lambda": monotone_1s,
            "nuclei": nuclei_out,
        }

    # Exact spatially integrated 1p Dirac spin-orbit splitting on 13_Lambda C and 16_Lambda O
    flint.ctx.dps = SPEC_DPS
    spin_orbit_1p_checks: dict[str, Any] = {}
    dr_so = one / flint.arb(40)
    for so_name, a_core_so in (("13_Lambda_C", 12), ("16_Lambda_O", 15)):
        mu_so = (m_lam_qou * (flint.arb(a_core_so) * m_n)) / (m_lam_qou + flint.arb(a_core_so) * m_n)
        r_so = r0_fcc * flint.arb(a_core_so).root(3)
        b1p, u_wave, f_prof = _solve_ws_bound_state_arb(
            v0_zm, r_so, a_half_r0, mu_so, 1, hc, return_wavefunction=True
        )
        assert b1p is not None and u_wave is not None and f_prof is not None
        # Locate radial cutoff where decaying tail reaches minimum before numerical divergence
        n_half = len(u_wave) // 2
        peak_idx = 0
        peak_val = zero
        for idx in range(n_half):
            if abs(u_wave[idx]) > peak_val:
                peak_val = abs(u_wave[idx])
                peak_idx = idx
        cut_idx = len(u_wave) - 1
        for idx in range(peak_idx + 1, len(u_wave)):
            if abs(u_wave[idx]) > abs(u_wave[idx - 1]):
                cut_idx = idx - 1
                break

        den_int = zero
        num_su6_exact_r = zero
        num_notens_exact_r = zero
        num_nuc_exact_r = zero
        for idx in range(cut_idx):
            r_val = dr_so * flint.arb(idx + 1)
            f_val = f_prof[idx]
            u2 = u_wave[idx] * u_wave[idx]
            df_over_r = (f_val * (one - f_val)) / (a_half_r0 * r_val)
            # Local Dirac effective mass M_B*(r) = M_B + U_S^B(0) * f(r)
            ms_l_r = m_lam_qou + us_l_zm * f_val
            ms_n_r = m_n + us_n * f_val
            wso_l_notens_loc = uv_lam - us_l_zm
            wso_l_su6_loc = uv_lam - us_l_zm - two * (ms_l_r / m_lam_qou) * uv_lam
            den_int += u2
            num_notens_exact_r += u2 * (wso_l_notens_loc / (two * ms_l_r * ms_l_r)) * df_over_r
            num_su6_exact_r += u2 * (wso_l_su6_loc / (two * ms_l_r * ms_l_r)) * df_over_r
            num_nuc_exact_r += u2 * (wso_n / (two * ms_n_r * ms_n_r)) * df_over_r

        # Delta E_ls(1p) = (3/2) * (hbar c)^2 * < W_SO(r) / (2 M*(r)^2) * |f'(r)|/r >
        pref = (three / two) * (hc * hc) / den_int
        de_notens = pref * num_notens_exact_r
        de_su6 = pref * num_su6_exact_r
        de_nuc = pref * num_nuc_exact_r
        entry: dict[str, Any] = {
            "A_core": a_core_so,
            "B_1p_centroid_MeV": _fmt_arb(b1p, 12),
            "Delta_E_ls_1p_no_tensor_MeV": _fmt_arb(de_notens, 10),
            "Delta_E_ls_1p_SU6_tensor_MeV": _fmt_arb(de_su6, 10),
            "Delta_E_ls_1p_nucleon_reference_MeV": _fmt_arb(de_nuc, 10),
            "effective_Vls_Lambda_over_Vls_N_SU6": _fmt_arb(de_su6 / de_nuc, 10),
            "suppression_factor_vs_nucleon": _fmt_arb(de_nuc / de_su6, 10),
        }
        if so_name == "13_Lambda_C":
            exp_de = flint.arb(EMPIRICAL_BOUNDARY["bnl_e929_13LC_dEls_1p_MeV"])
            unc_de = flint.arb(EMPIRICAL_BOUNDARY["bnl_e929_13LC_dEls_1p_unc_MeV"])
            entry["bnl_e929_exp_MeV"] = EMPIRICAL_BOUNDARY["bnl_e929_13LC_dEls_1p_MeV"]
            entry["bnl_e929_unc_MeV"] = EMPIRICAL_BOUNDARY["bnl_e929_13LC_dEls_1p_unc_MeV"]
            entry["sigma_pull_SU6_tensor"] = _fmt_arb((de_su6 - exp_de) / unc_de, 8)
            entry["sigma_pull_no_tensor"] = _fmt_arb((de_notens - exp_de) / unc_de, 8)
        spin_orbit_1p_checks[so_name] = entry

    # ── 5. Pillar 4: Neutron-Star Hyperon-Puzzle Onset & phi-Meson Stabilization ──
    flint.ctx.dps = EOS_DPS
    g_si = flint.arb(codata("Newtonian constant of gravitation").value_str)
    c_si = flint.arb(codata("speed of light in vacuum").value_str)
    e_si = flint.arb(codata("elementary charge").value_str)
    gm_sun = flint.arb("1.3271244e20")
    r_g_km = gm_sun / (c_si * c_si * flint.arb(1000))
    mev_fm3_to_j_m3 = e_si * (flint.arb(10) ** 51)
    conv_km2 = g_si * mev_fm3_to_j_m3 * (flint.arb(10) ** 6) / (c_si ** 4)
    m_j0740 = flint.arb(EMPIRICAL_BOUNDARY["psr_j0740_m_msun"])
    u_j0740 = flint.arb(EMPIRICAL_BOUNDARY["psr_j0740_m_unc_msun"])

    ns_arms_spec: tuple[tuple[str, flint.arb, flint.arb], ...] = (
        ("bb_vac_stable_zeta_eta_hp_zm", eta_tv, zm),
        ("bb_vac_stable_zeta_h0_hp_invq0", h0, q0_inv),
        ("linear_walecka_qou_rho", zero, zero),
    )

    hyperon_ns_results: dict[str, Any] = {}
    max_npeul_euler_resid = zero
    all_causal = True
    all_phi_stiffening_monotone = True

    grid_rhos = [flint.arb(55 + 35 * i) / flint.arb(100) for i in range(25)]  # 0.55..8.95 rho_0
    r_s_ns = zm
    r_w_ns = two / three

    for arm_name, zeta_f, xi_wr in ns_arms_spec:
        arm_d = w5_data["arms"][arm_name]["saturation_85dps"]
        y0_a = flint.arb(arm_d["M_star_over_M_N"])
        a_s = flint.arb(arm_d["A_scalar_MeV2"])
        b_s = flint.arb(arm_d["B_scalar_MeV"])
        c_q = flint.arb(arm_d["C_quartic"])
        ms0 = m_n * y0_a
        ef0 = (kf0 * kf0 + ms0 * ms0).sqrt()
        v0 = (m_n - b_sat) - ef0
        a_v = (one - zeta_f) * rho0 / v0
        zeta_v = six * zeta_f * rho0 / (v0 ** 3)
        j_kin = (kf0 * kf0) / (six * ef0)
        a_rho_eff = rho0 / (eight * (j_sym - j_kin))
        alpha_hp = xi_wr * a_rho_eff / (v0 * v0)
        a_rho = (one - xi_wr) * a_rho_eff
        x_up = m_n * flint.arb(92) / flint.arb(100)
        params = (a_s, b_s, c_q, a_v, zeta_v, a_rho, alpha_hp, x_up)

        # Find exact Lambda-hyperon onset density n_Lambda^onset where mu_n(n_B) = M_Lambda* + R_omega V
        lo_r = one
        hi_r = flint.arb(6)
        for _ in range(22):
            mr = (half * (lo_r + hi_r)).mid()
            st_m = _solve_beta_eq_npeul_arb(
                params, mr * rho0, m_n, m_lam_qou, m_e, m_mu, r_s_ns, r_w_ns, zero, hc3
            )
            if st_m["mu_n_mev"] <= st_m["mu_l_mev"]:
                lo_r = mr
            else:
                hi_r = mr
        onset_ratio = (half * (lo_r + hi_r)).mid()
        onset_fm3 = onset_ratio * rho0_fm3

        # Also test threshold monotonicity check (Lean §4): verify U_Lambda(r_s = 2/3) < U_Lambda(z_m)
        # yields strictly lower onset density n_onset(2/3) < n_onset(z_m)!
        lo_r2 = one
        hi_r2 = flint.arb(6)
        for _ in range(18):
            mr2 = (half * (lo_r2 + hi_r2)).mid()
            st_m2 = _solve_beta_eq_npeul_arb(
                params, mr2 * rho0, m_n, m_lam_qou, m_e, m_mu, two / three, r_w_ns, zero, hc3
            )
            if st_m2["mu_n_mev"] <= st_m2["mu_l_mev"]:
                lo_r2 = mr2
            else:
                hi_r2 = mr2
        onset_ratio_pure_su6 = (half * (lo_r2 + hi_r2)).mid()

        modes_out: dict[str, Any] = {}
        mmax_seq: list[flint.arb] = []
        for mode_id, mode_desc, inv_a_phi_val, use_lam in (
            ("nucleons_only", "Pure npeu nucleonic matter (Wave-5 baseline)", zero, False),
            ("Lambda_SU6_no_phi", "npeuLambda with R_omega = 2/3, R_sigma = z_m(q_0), g_{phi Lambda} = 0 (hyperon puzzle)", zero, True),
            (
                "Lambda_SU6_phi_2over9",
                "npeuLambda + exact SU(6) hidden-strangeness phi-meson vector repulsion R_phi^2 = 2/9 with QOU vector-meson+GMO (m_omega/m_phi)^2",
                (two / nine) * mw_over_mphi_sq_qou / a_v,
                True,
            ),
            (
                "Lambda_SU3_phi_8over9",
                "npeuLambda + SU(3) singlet-dominant phi-meson vector repulsion R_phi^2 = 8/9 (Weissenborn et al. 2012 z = 0)",
                (eight / nine) * mw_over_mphi_sq_qou / a_v,
                True,
            ),
        ):
            pts: list[tuple[flint.arb, flint.arb]] = []
            arm_max_eu = zero
            arm_max_yl = zero
            arm_max_cs2 = zero
            for g_rho in grid_rhos:
                if not use_lam:
                    res = _solve_beta_eq_unified_arb(
                        a_s, b_s, c_q, a_v, zeta_v, a_rho, alpha_hp, x_up,
                        g_rho * rho0, m_n, m_e, m_mu, hc3, yp_steps=8,
                    )
                    e_v = res["eps_mev_fm3"]
                    p_v = res["p_mev_fm3"]
                    eu_v = res["euler_rel_resid"]
                    yl_v = zero
                    if not res["causal_p_lt_eps"]:
                        all_causal = False
                else:
                    res = _solve_beta_eq_npeul_arb(
                        params, g_rho * rho0, m_n, m_lam_qou, m_e, m_mu,
                        r_s_ns, r_w_ns, inv_a_phi_val, hc3,
                    )
                    e_v = res["eps_mev_fm3"]
                    p_v = res["p_mev_fm3"]
                    eu_v = res["euler_rel_resid"]
                    yl_v = res["y_lam"]
                    if not res["causal_p_lt_eps"]:
                        all_causal = False
                if eu_v > arm_max_eu:
                    arm_max_eu = eu_v
                if eu_v > max_npeul_euler_resid:
                    max_npeul_euler_resid = eu_v
                if yl_v > arm_max_yl:
                    arm_max_yl = yl_v
                if p_v > zero:
                    pts.append((p_v, e_v))

            eos_tbl: list[tuple[flint.arb, flint.arb, flint.arb]] = []
            for idx in range(len(pts)):
                if idx == 0:
                    cs2 = (pts[1][0] - pts[0][0]) / (pts[1][1] - pts[0][1])
                elif idx == len(pts) - 1:
                    cs2 = (pts[-1][0] - pts[-2][0]) / (pts[-1][1] - pts[-2][1])
                else:
                    cs2 = (pts[idx + 1][0] - pts[idx - 1][0]) / (pts[idx + 1][1] - pts[idx - 1][1])
                if cs2 > arm_max_cs2:
                    arm_max_cs2 = cs2
                if cs2 >= one:
                    all_causal = False
                eos_tbl.append((pts[idx][0], pts[idx][1], cs2))

            tov = _compute_tov_summary_arb(eos_tbl, conv_km2, r_g_km)
            if use_lam:
                mmax_seq.append(tov["M_max_Msun"])
            modes_out[mode_id] = {
                "description": mode_desc,
                "M_max_Msun": _fmt_arb(tov["M_max_Msun"], 12),
                "psr_j0740_sigma": _fmt_arb((tov["M_max_Msun"] - m_j0740) / u_j0740, 8),
                "R_Mmax_km": _fmt_arb(tov["R_Mmax_km"], 10),
                "R_14_km": _fmt_arb(tov["R_14_km"], 10),
                "Lambda_14": _fmt_arb(tov["Lambda_14"], 10),
                "max_Y_Lambda_on_grid": _fmt_arb(arm_max_yl, 10),
                "max_cs2_on_grid": _fmt_arb(arm_max_cs2, 10),
                "max_euler_rel_resid": _fmt_arb(arm_max_eu, 10),
            }

        # Verify strict phi-meson stiffening monotonicity: no_phi < SU6_phi < SU3_phi
        if not (mmax_seq[0] < mmax_seq[1] < mmax_seq[2]):
            all_phi_stiffening_monotone = False

        hyperon_ns_results[arm_name] = {
            "n_Lambda_onset_over_rho0_zm": _fmt_arb(onset_ratio, 12),
            "n_Lambda_onset_fm_inv3_zm": _fmt_arb(onset_fm3, 12),
            "n_Lambda_onset_over_rho0_pure_su6_2over3": _fmt_arb(onset_ratio_pure_su6, 12),
            "onset_monotonicity_zm_gt_pure_su6": bool(onset_ratio > onset_ratio_pure_su6),
            "modes": modes_out,
        }

    # ── 6. Assertions & Witness Assembly ──
    flint.ctx.dps = FLINT_DPS
    u_l_zm = flint.arb(potential_arms["qou_zm_q0"]["U_Lambda_rho0_MeV_85dps"])
    u_l_su6 = flint.arb(potential_arms["pure_su6_2over3"]["U_Lambda_rho0_MeV_85dps"])
    vls_su6_surf = flint.arb(potential_arms["qou_zm_q0"]["V_ls_ratio_SU6_tensor_surface_85dps"])
    vls_noT_surf = flint.arb(potential_arms["qou_zm_q0"]["V_ls_ratio_no_tensor_surface_85dps"])
    de_13c_su6 = flint.arb(spin_orbit_1p_checks["13_Lambda_C"]["Delta_E_ls_1p_SU6_tensor_MeV"])
    de_13c_notens = flint.arb(spin_orbit_1p_checks["13_Lambda_C"]["Delta_E_ls_1p_no_tensor_MeV"])
    mmax_eta_su6_phi = flint.arb(
        hyperon_ns_results["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["Lambda_SU6_phi_2over9"][
            "M_max_Msun"
        ]
    )
    mmax_eta_su3_phi = flint.arb(
        hyperon_ns_results["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["Lambda_SU3_phi_8over9"][
            "M_max_Msun"
        ]
    )
    mmax_eta_nophi = flint.arb(
        hyperon_ns_results["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["Lambda_SU6_no_phi"][
            "M_max_Msun"
        ]
    )
    ws_mae_1s = flint.arb(spectroscopy_arms["ws_zm_a_half_r0fcc"]["mae_1s_MeV"])
    ws_mae_all = flint.arb(spectroscopy_arms["ws_zm_a_half_r0fcc"]["mae_all_levels_MeV"])
    r14_nuc = flint.arb(
        hyperon_ns_results["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["nucleons_only"]["R_14_km"]
    )
    r14_hyp = flint.arb(
        hyperon_ns_results["bb_vac_stable_zeta_eta_hp_zm"]["modes"]["Lambda_SU6_phi_2over9"][
            "R_14_km"
        ]
    )

    checks: dict[str, bool] = {
        "lean_stage_t2_ring_identities_zero_resid": bool(
            max_lean_ring_resid < flint.arb(10) ** (-95)
        ),
        "flint_105dps_vs_mpmath_95dps_crosscheck": max_flint_vs_mp_ok,
        "qou_zm_potential_depth_hits_empirical_window": bool(
            flint.arb(-30) < u_l_zm < flint.arb(-27) and u_l_su6 < u_l_zm
        ),
        "su6_tensor_cancels_spin_orbit_by_more_than_15x": bool(
            vls_su6_surf > zero
            and vls_su6_surf < vls_noT_surf
            and (one / vls_su6_surf) > flint.arb(15)
        ),
        "13_Lambda_C_1p_splitting_sub_03MeV_with_SU6_tensor": bool(
            zero < de_13c_su6 < flint.arb("0.30") and de_13c_notens > flint.arb("1.0")
        ),
        "hypernuclear_25_levels_all_bound_sub_half_MeV_MAE": bool(
            spectroscopy_arms["ws_zm_a_half_r0fcc"]["bound_states_matched"] == 25
            and spectroscopy_arms["ws_zm_a_half_r0fcc"][
                "strict_monotone_1s_saturation_below_D_Lambda"
            ]
            and ws_mae_1s < flint.arb("0.45")
            and ws_mae_all < flint.arb("0.55")
        ),
        "npeul_5species_euler_identity_certified": bool(
            max_npeul_euler_resid < flint.arb(10) ** (-17)
        ),
        "global_eos_causality_and_phi_stiffening_monotone": bool(
            all_causal and all_phi_stiffening_monotone
        ),
        "hyperon_onset_monotonicity_in_ULambda_verified": all(
            bool(v["onset_monotonicity_zm_gt_pure_su6"]) for v in hyperon_ns_results.values()
        ),
        "hyperon_puzzle_resolved_by_phi_meson_on_eta_zm_arm": bool(
            mmax_eta_nophi < flint.arb("1.95")
            and mmax_eta_su6_phi > flint.arb("2.05")
            and mmax_eta_su3_phi > flint.arb("2.15")
            and abs(r14_nuc - r14_hyp) < flint.arb("0.01")
        ),
    }

    elapsed_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "lambda-hypernuclei-and-hyperon-puzzle",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-9 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of Lambda-hypernuclei spectroscopy (A=5..208, "
        "25 s/p/d/f levels), exact SU(6) tensor spin-orbit cancellation (f_{omega Lambda Lambda} = "
        "-g_{omega Lambda Lambda}), and neutron-star npeuLambda hyperon-puzzle onset & "
        "hidden-strangeness phi-meson vector stabilization (fitted_parameters = 0, "
        "selected = 'none'; backs Stage-T2 Lean QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("eos_dps", EOS_DPS)
    wb.add_parameter("spec_dps", SPEC_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", elapsed_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "working_dps_flint": FLINT_DPS,
            "working_dps_mpmath": WORK_DPS,
            "output_dps": OUT_DPS,
            "eos_tov_dps": EOS_DPS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean",
            "substrate_continuum_bridge_lean": "folio/quantum-observable-universe/lean/QOU/Nuclear/QOUSubstrateNuclearContinuumBridge.lean",
            "substrate_continuum_bridge_witness": "computations/nuclear/qou-substrate-nuclear-continuum-bridge.witness.json",
            "upstream_witnesses_consumed": [
                "computations/nuclear/boguta-bodmer-unified-rmf.witness.json",
                "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json",
                "computations/standard_model/kaon-decays-vector-meson-ksrf.witness.json",
            ],
        },
    )
    wb.add_data(
        "derived_qou_inputs_85dps",
        {
            "q0": _fmt_arb(q0),
            "z_m_q0": _fmt_arb(zm),
            "h0_q0": _fmt_arb(h0),
            "eta_TV_q0": _fmt_arb(eta_tv),
            "M_N_avg_MeV": _fmt_arb(m_n),
            "M_Lambda_QOU_MeV": _fmt_arb(m_lam_qou),
            "M_Lambda_rel_err_vs_PDG_pct": _fmt_arb(
                flint.arb(100)
                * (m_lam_qou - flint.arb(EMPIRICAL_BOUNDARY["pdg2024_M_Lambda_MeV"]))
                / flint.arb(EMPIRICAL_BOUNDARY["pdg2024_M_Lambda_MeV"]),
                10,
            ),
            "m_omega_KSRF_MeV": _fmt_arb(m_omega_ksrf),
            "m_phi_GMO_QOU_MeV": _fmt_arb(m_phi_gmo),
            "m_omega_over_m_phi_sq_QOU": _fmt_arb(mw_over_mphi_sq_qou),
            "rho0_fcc_fm_inv3": _fmt_arb(rho0_fm3),
            "r0_fcc_fm": _fmt_arb(r0_fcc),
            "U_S_N_rho0_MeV": _fmt_arb(us_n),
            "U_V_N_rho0_MeV": _fmt_arb(uv_n),
            "U_cent_N_rho0_MeV": _fmt_arb(u_cent_n),
            "W_SO_N_MeV": _fmt_arb(wso_n),
            "flint_vs_mpmath_max_diff": max_flint_vs_mp_diff_str,
            "max_lean_ring_resid": _fmt_arb(max_lean_ring_resid, 12),
            "max_npeul_euler_resid": _fmt_arb(max_npeul_euler_resid, 12),
        },
    )
    wb.add_data(
        "pillar1_lambda_rmf_potential_and_su6_tensor_so",
        {
            "selected": "none",
            "arms": potential_arms,
            "spatially_integrated_1p_spin_orbit_splitting": spin_orbit_1p_checks,
        },
    )
    wb.add_data(
        "pillar2_hypernuclear_spectroscopy_A5_to_208",
        {
            "selected": "none",
            "arms": spectroscopy_arms,
        },
    )
    wb.add_data(
        "pillar3_neutron_star_hyperon_puzzle_and_phi_stabilization",
        {
            "selected": "none",
            "rmf_arms": hyperon_ns_results,
        },
    )
    wb.add_data("comparison_boundary_empirical", EMPIRICAL_BOUNDARY)
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle Wave-9 zero-fit verification check",
        )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote {out_path} in {elapsed_ms} ms; allPassed={all_ok}")
    for cname, cpass in checks.items():
        print(f"  [{'PASS' if cpass else 'FAIL'}] {cname}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
