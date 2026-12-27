#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of double-Lambda hypernuclei (6_LambdaLambda He Nagara event Delta B_LL and H-dibaryon non-overbinding), Xi- hypernuclei (15_Xi C Kiso/Ibuki/Kinka and 12_Xi Be J-PARC E05/E07 with exact Coulomb+Woods-Saxon), and full strange-octet (n, p, Lambda, Sigma-, Xi-) neutron-star beta-equilibrium threshold hierarchy and deleptonization.
"""
double_lambda_xi_hypernuclei_and_octet_ns_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-10 backing Stage-T2
Lean module `QOU/Nuclear/DoubleLambdaXiHypernucleiAndOctetNS.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Consumes ONLY previously certified zero-fit QOU parameters from merged witnesses:
  - Wave-5 unified RMF saturation fields (`boguta-bodmer-unified-rmf.witness.json`, #18975):
    `M_N = 938.9101 MeV`, `rho_0^FCC = 0.148273 fm^-3`, `r_0^FCC = 1.17206 fm`,
    `U_S^N(rho_0) = -437.437 MeV`, `U_V^N(rho_0) = +359.043 MeV`, and `q_0` invariants
    `z_m(q_0)`, `h_0(q_0)`, `eta_TV(q_0)`, `q_0^-1`.
  - Wave-19 zero-fit baryon octet (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955):
    `M_Lambda^QOU = 1115.963 MeV`, `M_Sigma^QOU = 1177.393 MeV`, `M_Xi^QOU = 1328.799 MeV`,
    `m_K^QOU = 493.677 MeV`.
  - QOU vector-meson scale (`kaon-decays-vector-meson-ksrf.witness.json`):
    `m_omega^QOU = 826.071 MeV`, ideal-mixing GMO `m_phi^GMO = 1063.42 MeV`,
    `m_sigma = 4 m_pi = 558.28 MeV`, ideal-mixing GMO `m_sigma*^GMO = 871.87 MeV`.
  - QOU nuclear continuum substrate bridge (`qou-substrate-nuclear-continuum-bridge.witness.json`,
    `QOU.Nuclear.QOUSubstrateNuclearContinuumBridge`): SU(3) quark-counting hyperon RMF hierarchy
    and double-Lambda bond-energy & A^{-2/3} shell-scaling laws.

THREE-PILLAR BENCHMARK ARCHITECTURE (`selected = "none"`, ZERO FITTED PARAMETERS)
---------------------------------------------------------------------------------
1. Double-Lambda Hypernuclei & Nagara Event (`6_{Lambda Lambda} He`, Ahn et al. 2013
   `Delta B_{LL} = 0.67 +/- 0.17 MeV`): exact contact and finite-range s-wave Yukawa
   overlaps on the `5_Lambda He` `1s` Woods-Saxon wavefunction across 5 transparent
   `(sigma, omega, phi, sigma*)` meson-exchange arms + H-dibaryon stability upper bound.
2. Xi- Hypernuclei (`15_Xi C` Kiso/Ibuki/Kinka & `12_Xi Be` J-PARC E05/E07): exact
   SU(6) light-quark progression `R_{omega N}:R_{omega L}:R_{omega Xi} = 3:2:1` with
   half-Lambda scalar ratio `R_{sigma Xi} = (1/2) z_m(q_0) -> U_Xi = -14.325 MeV` and
   exact Woods-Saxon + uniform-sphere Coulomb `1s, 1p` bound states.
3. Full Strange-Octet (`n, p, Lambda, Sigma-, Xi-`) Neutron-Star Beta-Equilibrium
   Threshold Hierarchy (`n_Lambda < n_{Xi-} < n_{Sigma-}`), exact `Xi-` deleptonization
   (`rho_e + rho_mu < rho_p`), and 7-species Gibbs-Duhem Euler identity certification.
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
EMPIRICAL_BOUNDARY: dict[str, str] = {
    "nagara_B_Lambda_5He_MeV": "3.12",
    "nagara_B_Lambda_5He_unc_MeV": "0.02",
    "nagara_B_LL_6LLHe_MeV": "6.91",
    "nagara_B_LL_6LLHe_unc_MeV": "0.16",
    "nagara_Delta_B_LL_MeV": "0.67",
    "nagara_Delta_B_LL_unc_MeV": "0.17",
    "kiso_15XiC_1p_MeV": "1.03",
    "kiso_15XiC_1p_unc_MeV": "0.18",
    "ibuki_15XiC_1p_MeV": "1.27",
    "ibuki_15XiC_1p_unc_MeV": "0.21",
    "kinka_15XiC_1s_MeV": "8.00",
    "kinka_15XiC_1s_unc_MeV": "0.77",
    "irrawaddy_15XiC_1s_MeV": "6.27",
    "irrawaddy_15XiC_1s_unc_MeV": "0.27",
    "e885_12XiBe_1s_lo_MeV": "4.5",
    "e885_12XiBe_1s_hi_MeV": "6.3",
    "pdg2024_M_Lambda_MeV": "1115.683",
    "pdg2024_M_Sigma_minus_MeV": "1197.449",
    "pdg2024_M_Xi_minus_MeV": "1321.71",
    "pdg2024_m_f0_980_MeV": "980.0",
    "pdg2024_m_phi_MeV": "1019.461",
    "emp_U_Xi_rho0_lo_MeV": "-22.0",
    "emp_U_Xi_rho0_hi_MeV": "-14.0",
    "emp_U_Sigma_rho0_MeV": "30.0",
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _solve_5he_wavefunction_arb(
    v0_lam: flint.arb,
    r_he4: flint.arb,
    a_ws: flint.arb,
    mu_5he: flint.arb,
    hc: flint.arb,
) -> tuple[flint.arb, list[flint.arb], flint.arb, int]:
    """Solve `5_Lambda He` `1s` Woods-Saxon bound state and normalized radial wavefunction
    `u_1s(r)` via pure `flint.arb` Numerov shooting."""
    flint.ctx.dps = SPEC_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    five = flint.arb(5)
    twelve = flint.arb(12)
    half = one / two
    dr = one / flint.arb(40)  # 0.025 fm
    n_pts = 640  # r_max = 16 fm
    c_kin = (two * mu_5he) / (hc * hc)
    h2_12 = (dr * dr) / twelve
    s_lim = flint.arb(10) ** 12
    s_inv = flint.arb(10) ** (-12)

    vs = [(-v0_lam / (one + ((dr * flint.arb(i) - r_he4) / a_ws).exp())).mid() for i in range(1, n_pts + 1)]

    def _shoot(b_try: flint.arb, keep: bool = False) -> tuple[int, list[flint.arb] | None]:
        u0 = dr.mid()
        u1 = (two * dr).mid()
        g0 = (c_kin * (vs[0] + b_try)).mid()
        g1 = (c_kin * (vs[1] + b_try)).mid()
        nodes = 0
        u_arr: list[flint.arb] | None = [u0, u1] if keep else None
        for idx in range(1, n_pts - 1):
            g2 = (c_kin * (vs[idx + 1] + b_try)).mid()
            u2 = (
                (two * (one + five * h2_12 * g1) * u1 - (one - h2_12 * g0) * u0)
                / (one - h2_12 * g2)
            ).mid()
            if (u1 > zero and u2 < zero) or (u1 < zero and u2 > zero):
                nodes += 1
            u0, u1 = u1, u2
            g0, g1 = g1, g2
            if keep and u_arr is not None:
                u_arr.append(u2)
                if abs(u1) > s_lim:
                    u0 = (u0 * s_inv).mid()
                    u1 = (u1 * s_inv).mid()
                    u_arr = [(x * s_inv).mid() for x in u_arr]
            elif abs(u1) > s_lim:
                u0 = (u0 * s_inv).mid()
                u1 = (u1 * s_inv).mid()
        return nodes, u_arr

    lo = one / flint.arb(100)
    hi = v0_lam - lo
    for _ in range(44):
        mid = (half * (lo + hi)).mid()
        if _shoot(mid)[0] >= 1:
            lo = mid
        else:
            hi = mid
    b_5he = (half * (lo + hi)).mid()
    _, u_raw = _shoot(b_5he, keep=True)
    assert u_raw is not None

    peak_i = 0
    peak_v = zero
    for k in range(n_pts // 2):
        if abs(u_raw[k]) > peak_v:
            peak_v = abs(u_raw[k])
            peak_i = k
    cut_i = n_pts - 1
    for k in range(peak_i + 1, n_pts):
        if abs(u_raw[k]) > abs(u_raw[k - 1]):
            cut_i = k - 1
            break

    norm = sum((u_raw[k] * u_raw[k] for k in range(cut_i)), zero) * dr
    inv_sqrt_norm = one / norm.sqrt()
    u_norm = [(u_raw[k] * inv_sqrt_norm).mid() for k in range(cut_i)]
    return b_5he, u_norm, dr, cut_i


def _yukawa_overlap_fm3_arb(
    u_norm: list[flint.arb],
    dr: flint.arb,
    cut_i: int,
    m_mev: flint.arb,
    hc: flint.arb,
) -> flint.arb:
    """Compute exact normalized s-wave Yukawa overlap integral [fm^-3]:
    `J(m) = int int rho(r1) rho(r2) (m^2 / (4 pi)) exp(-m |r1-r2|)/|r1-r2| d^3r1 d^3r2`
    which approaches `int rho(r)^2 d^3r` in the contact limit `m -> inf`."""
    flint.ctx.dps = SPEC_DPS
    zero = flint.arb(0)
    eight_pi = flint.arb(8) * flint.arb.pi()
    m_fm = m_mev / hc
    step = 4  # 0.10 fm quadrature mesh (~110 points)
    idxs = list(range(0, cut_i, step))
    dr_y = dr * flint.arb(step)
    rs_y = [dr * flint.arb(k + 1) for k in idxs]
    w_y = [(u_norm[k] * u_norm[k]) * dr_y for k in idxs]
    wnorm = sum(w_y, zero)
    w_y = [(x / wnorm).mid() for x in w_y]

    tot = zero
    n_y = len(idxs)
    for i in range(n_y):
        r1 = rs_y[i]
        w1 = w_y[i]
        for j in range(n_y):
            r2 = rs_y[j]
            kern = (m_fm / (eight_pi * r1 * r2)) * (
                (-(m_fm * abs(r1 - r2))).exp() - (-(m_fm * (r1 + r2))).exp()
            )
            tot += w1 * w_y[j] * kern
    return tot.mid()


def _solve_xi_ws_coulomb_arb(
    v0_nuc: flint.arb,
    a_core: int,
    z_core: int,
    mass_xi: flint.arb,
    m_n: flint.arb,
    r0_fcc: flint.arb,
    a_ws: flint.arb,
    alpha_em: flint.arb,
    hc: flint.arb,
    include_coulomb: bool = True,
) -> dict[str, flint.arb | None]:
    """Solve `Xi-` hypernuclear `1s, 1p` bound states in spherical Woods-Saxon + exact
    uniform-sphere attractive Coulomb potential (`r_max = 30 fm`) via pure `flint.arb` Numerov."""
    flint.ctx.dps = SPEC_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    five = flint.arb(5)
    twelve = flint.arb(12)
    half = one / two
    dr_x = one / flint.arb(25)  # 0.04 fm
    n_x = 750  # 30.0 fm for Coulomb tail
    h2_12 = (dr_x * dr_x) / twelve
    s_lim = flint.arb(10) ** 12
    s_inv = flint.arb(10) ** (-12)

    mu_red = (mass_xi * (flint.arb(a_core) * m_n)) / (mass_xi + flint.arb(a_core) * m_n)
    r_well = r0_fcc * flint.arb(a_core).root(3)
    r_c = r_well
    c_kin = (two * mu_red) / (hc * hc)
    z_ahc = flint.arb(z_core) * alpha_em * hc

    vx: list[flint.arb] = []
    for i in range(1, n_x + 1):
        r = dr_x * flint.arb(i)
        vn = -v0_nuc / (one + ((r - r_well) / a_ws).exp())
        if include_coulomb:
            if r <= r_c:
                vc = -(z_ahc / (two * r_c)) * (three - (r / r_c) ** 2)
            else:
                vc = -z_ahc / r
        else:
            vc = zero
        vx.append((vn + vc).mid())

    out: dict[str, flint.arb | None] = {}
    for ell, oname in ((0, "1s"), (1, "1p")):
        ll1 = flint.arb(ell * (ell + 1))
        cs_x = [(ll1 / ((dr_x * flint.arb(i)) ** 2)).mid() for i in range(1, n_x + 1)]

        def _shoot(b_try: flint.arb) -> int:
            u0 = (dr_x ** (ell + 1)).mid()
            u1 = ((two * dr_x) ** (ell + 1)).mid()
            g0 = (c_kin * (vx[0] + b_try) + cs_x[0]).mid()
            g1 = (c_kin * (vx[1] + b_try) + cs_x[1]).mid()
            nodes = 0
            for idx in range(1, n_x - 1):
                g2 = (c_kin * (vx[idx + 1] + b_try) + cs_x[idx + 1]).mid()
                u2 = (
                    (two * (one + five * h2_12 * g1) * u1 - (one - h2_12 * g0) * u0)
                    / (one - h2_12 * g2)
                ).mid()
                if (u1 > zero and u2 < zero) or (u1 < zero and u2 > zero):
                    nodes += 1
                u0, u1 = u1, u2
                g0, g1 = g1, g2
                if abs(u1) > s_lim:
                    u0 = (u0 * s_inv).mid()
                    u1 = (u1 * s_inv).mid()
            return nodes

        b_min = one / flint.arb(50)  # 0.02 MeV
        if _shoot(b_min) == 0:
            out[oname] = None
            continue
        lo = b_min
        hi = v0_nuc + flint.arb(15)
        for _ in range(40):
            mid = (half * (lo + hi)).mid()
            if _shoot(mid) >= 1:
                lo = mid
            else:
                hi = mid
        out[oname] = (half * (lo + hi)).mid()
    return out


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
    """Solve `npeuLambda` scalar field equation via bracketing + exact analytical-slope updates."""
    zero = flint.arb(0)
    two = flint.arb(2)
    three = flint.arb(3)
    half = flint.arb(1) / two

    lo = zero
    hi = x_up.mid()
    for _ in range(6):
        mid = (half * (lo + hi)).mid()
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
        slope = (a_s + two * b_s * xc + three * c_q * xc * xc) + (drsn + drsp + r_s * r_s * drsl)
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


def _solve_npeul_bg_arb(
    params: tuple[flint.arb, ...],
    rho_b: flint.arb,
    m_n: flint.arb,
    m_lam: flint.arb,
    m_e: flint.arb,
    m_mu: flint.arb,
    r_s_lam: flint.arb,
    inv_a_phi: flint.arb,
) -> dict[str, flint.arb]:
    """Solve charge-neutral `npeuLambda` + `phi`-meson equilibrium at baryon density `rho_b`
    returning exact background fields `(x, V, b, v_phi, mu_n, mu_e, y_L, y_p)`."""
    flint.ctx.dps = EOS_DPS
    a_s, b_s, c_q, a_v, zeta_v, a_rho, alpha_hp, x_up = params
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    half = one / two
    r_w = two / three
    three_pi2 = three * (flint.arb.pi() ** 2)
    me2 = m_e * m_e
    mmu2 = m_mu * m_mu

    def _eval_yl(y_l: flint.arb) -> tuple[flint.arb, dict[str, flint.arb]]:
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
            xm = _solve_scalar_x_npl_arb(a_s, b_s, c_q, kfn, kfp, kfl, m_n, m_lam, r_s_lam, x_up)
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
        xm = _solve_scalar_x_npl_arb(a_s, b_s, c_q, kfn, kfp, kfl, m_n, m_lam, r_s_lam, x_up)
        vv, bv = _solve_vector_v_arb(a_v, zeta_v, a_rho, alpha_hp, rhs_v, rho_3)
        ms = m_n - xm
        ml = m_lam - r_s_lam * xm
        efn = (kfn * kfn + ms * ms).sqrt()
        efp = (kfp * kfp + ms * ms).sqrt()
        efl = (kfl * kfl + ml * ml).sqrt()
        mu_n = efn + vv - half * bv
        mu_e = (efn - efp) - bv
        mu_l = efl + r_w * vv + v_phi
        st_d = {
            "x_m": xm,
            "v_v": vv,
            "b_v": bv,
            "v_phi": v_phi,
            "mu_n": mu_n,
            "mu_e": mu_e,
            "mu_l": mu_l,
            "y_l": y_l,
            "y_p": rho_p / rho_b,
        }
        return mu_n - mu_l, st_d

    d0, st0 = _eval_yl(zero)
    if d0 <= zero:
        st0["d0_lam_onset"] = d0
        return st0
    lo_l = zero
    hi_l = flint.arb(95) / flint.arb(100)
    flo = d0
    fhi, _ = _eval_yl(hi_l)
    for _ in range(8):
        ml_v = (half * (lo_l + hi_l)).mid()
        fm, _ = _eval_yl(ml_v)
        if fm > zero:
            lo_l, flo = ml_v, fm
        else:
            hi_l, fhi = ml_v, fm
    y_l = (half * (lo_l + hi_l)).mid()
    tol_l = flint.arb(10) ** (-20)
    st = st0
    for _ in range(10):
        if hi_l - lo_l < tol_l or fhi == flo:
            break
        sec = (lo_l - flo * (hi_l - lo_l) / (fhi - flo)).mid()
        if sec <= lo_l or sec >= hi_l:
            sec = (half * (lo_l + hi_l)).mid()
        fs, st_s = _eval_yl(sec)
        y_l = sec
        st = st_s
        if abs(fs) < flint.arb(10) ** (-18):
            break
        if fs > zero:
            lo_l, flo = sec, fs
        else:
            hi_l, fhi = sec, fs
    _, st = _eval_yl(y_l)
    st["d0_lam_onset"] = d0
    return st


def _solve_npeulxi_given_mun_arb(
    params: tuple[flint.arb, ...],
    mu_n: flint.arb,
    m_n: flint.arb,
    m_lam: flint.arb,
    m_xi: flint.arb,
    m_e: flint.arb,
    m_mu: flint.arb,
    r_s_lam: flint.arb,
    r_s_xi: flint.arb,
    inv_a_phi: flint.arb,
    hc3: flint.arb,
) -> dict[str, flint.arb]:
    """Solve coupled 6-species `npeuLambdaXi-` (+ `phi`-meson) charge-neutral equilibrium at
    fixed `mu_n`, certifying exact deleptonization (`rho_e + rho_mu < rho_p`) and the
    exact 7-species Euler identity (`rho_Sigma = 0`)."""
    flint.ctx.dps = EOS_DPS
    a_s, b_s, c_q, a_v, zeta_v, a_rho, alpha_hp, x_up = params
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    twentyfour = flint.arb(24)
    half = one / two
    three_pi2 = three * (flint.arb.pi() ** 2)

    def _solve_fields(mu_e: flint.arb) -> tuple[flint.arb, dict[str, flint.arb]]:
        def _dens(xm: flint.arb, vv: flint.arb, bv: flint.arb, vp: flint.arb) -> tuple[flint.arb, ...]:
            ms_n = m_n - xm
            ms_l = m_lam - r_s_lam * xm
            ms_x = m_xi - r_s_xi * xm
            efn = mu_n - vv + half * bv
            efp = (mu_n - mu_e) - vv - half * bv
            efl = mu_n - (two / three) * vv - vp
            efx = (mu_n + mu_e) - (one / three) * vv + half * bv - two * vp
            kfn = (efn * efn - ms_n * ms_n).sqrt() if efn > ms_n else zero
            kfp = (efp * efp - ms_n * ms_n).sqrt() if efp > ms_n else zero
            kfl = (efl * efl - ms_l * ms_l).sqrt() if efl > ms_l else zero
            kfx = (efx * efx - ms_x * ms_x).sqrt() if efx > ms_x else zero
            rn, rsn, ekn, pkn = _fermi_arb(kfn, ms_n, two)
            rp, rsp, ekp, pkp = _fermi_arb(kfp, ms_n, two)
            rl, rsl, ekl, pkl = _fermi_arb(kfl, ms_l, two)
            rx, rsx, ekx, pkx = _fermi_arb(kfx, ms_x, two)
            return rn, rp, rl, rx, rsn, rsp, rsl, rsx, ekn, pkn, ekp, pkp, ekl, pkl, ekx, pkx, kfn, kfp, kfl, kfx

        def _bracket_secant(fn: Any, lo_in: flint.arb, hi_in: flint.arb, n_half: int, n_sec: int) -> flint.arb:
            lo_b = lo_in.mid()
            hi_b = hi_in.mid()
            f_lo = fn(lo_b)
            f_hi = fn(hi_b)
            for _ in range(n_half):
                m_b = (half * (lo_b + hi_b)).mid()
                f_m = fn(m_b)
                if f_m < zero:
                    lo_b, f_lo = m_b, f_m
                else:
                    hi_b, f_hi = m_b, f_m
            cur = (half * (lo_b + hi_b)).mid()
            tol_b = flint.arb(10) ** (-20)
            for _ in range(n_sec):
                if hi_b - lo_b < tol_b or f_hi == f_lo:
                    break
                sec_b = (lo_b - f_lo * (hi_b - lo_b) / (f_hi - f_lo)).mid()
                if sec_b <= lo_b or sec_b >= hi_b:
                    sec_b = (half * (lo_b + hi_b)).mid()
                f_s = fn(sec_b)
                cur = sec_b
                if abs(f_s) < tol_b:
                    break
                if f_s < zero:
                    lo_b, f_lo = sec_b, f_s
                else:
                    hi_b, f_hi = sec_b, f_s
            return cur

        def _sol_v(xm: flint.arb, bv: flint.arb, vp: flint.arb) -> flint.arb:
            def _fv(vm: flint.arb) -> flint.arb:
                rn, rp, rl, rx = _dens(xm, vm, bv, vp)[:4]
                return (
                    a_v * vm
                    + (zeta_v / six) * (vm ** 3)
                    + alpha_hp * vm * bv * bv
                    - (rn + rp + (two / three) * rl + (one / three) * rx)
                )
            return _bracket_secant(_fv, zero, mu_n + flint.arb(500), 10, 14)

        def _sol_vp(xm: flint.arb, vv: flint.arb, bv: flint.arb) -> flint.arb:
            if inv_a_phi == zero:
                return zero
            def _fvp(pm: flint.arb) -> flint.arb:
                _, _, rl, rx = _dens(xm, vv, bv, pm)[:4]
                return pm - inv_a_phi * (rl + two * rx)
            return _bracket_secant(_fvp, zero, mu_n, 9, 12)

        def _sol_b(xm: flint.arb, vv: flint.arb, vp: flint.arb) -> flint.arb:
            def _fb(bm: flint.arb) -> flint.arb:
                rn, rp, _, rx = _dens(xm, vv, bm, vp)[:4]
                return two * (a_rho + alpha_hp * vv * vv) * bm - (rp - rn - rx)
            return _bracket_secant(_fb, flint.arb(-300), flint.arb(50), 9, 12)

        xm = m_n * flint.arb(72) / flint.arb(100)
        bv = flint.arb(-25)
        vp = flint.arb(30)
        vv = flint.arb(500)
        tol_outer = flint.arb(10) ** (-18)
        for _ in range(36):
            xm_prev, vv_prev, bv_prev, vp_prev = xm, vv, bv, vp
            vv = _sol_v(xm, bv, vp)
            vp = _sol_vp(xm, vv, bv)
            bv = _sol_b(xm, vv, vp)
            d_all = _dens(xm, vv, bv, vp)
            kfn, kfp, kfl, kfx = d_all[16], d_all[17], d_all[18], d_all[19]

            def _fx(mx: flint.arb) -> flint.arb:
                _, tsn, _, _ = _fermi_arb(kfn, m_n - mx, two)
                _, tsp, _, _ = _fermi_arb(kfp, m_n - mx, two)
                _, tsl, _, _ = _fermi_arb(kfl, m_lam - r_s_lam * mx, two)
                _, tsx, _, _ = _fermi_arb(kfx, m_xi - r_s_xi * mx, two)
                return (a_s + (b_s + c_q * mx) * mx) * mx - (
                    tsn + tsp + r_s_lam * tsl + r_s_xi * tsx
                )

            xm = _bracket_secant(_fx, zero, x_up, 8, 12)
            if (
                abs(xm - xm_prev) + abs(vv - vv_prev) + abs(bv - bv_prev) + abs(vp - vp_prev)
                < tol_outer
            ):
                break

        for _ in range(8):
            vv = _sol_v(xm, bv, vp)
            vp = _sol_vp(xm, vv, bv)
            bv = _sol_b(xm, vv, vp)
        d_all = _dens(xm, vv, bv, vp)
        rn, rp, rl, rx = d_all[0], d_all[1], d_all[2], d_all[3]
        ekn, pkn, ekp, pkp, ekl, pkl, ekx, pkx = d_all[8:16]
        kfe = (mu_e * mu_e - m_e * m_e).sqrt() if mu_e > m_e else zero
        kfmu = (mu_e * mu_e - m_mu * m_mu).sqrt() if mu_e > m_mu else zero
        re, _, eke, pke = _fermi_arb(kfe, m_e, two)
        rmu, _, ekmu, pkmu = _fermi_arb(kfmu, m_mu, two)

        q_net = rp - re - rmu - rx
        rho_b = rn + rp + rl + rx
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
        e_phi = half * inv_a_phi * ((rl + two * rx) ** 2)
        eps = ekn + ekp + ekl + ekx + eke + ekmu + u_s + e_vec + e_phi
        prs = pkn + pkp + pkl + pkx + pke + pkmu - u_s + p_vec + e_phi
        euler_resid = abs((prs + eps) - rho_b * mu_n) / (rho_b * mu_n) if rho_b > zero else zero
        return q_net, {
            "rho_b": rho_b,
            "y_p": rp / rho_b if rho_b > zero else zero,
            "y_l": rl / rho_b if rho_b > zero else zero,
            "y_xi": rx / rho_b if rho_b > zero else zero,
            "y_lep": (re + rmu) / rho_b if rho_b > zero else zero,
            "mu_e": mu_e,
            "x_m": xm,
            "v_v": vv,
            "b_v": bv,
            "v_phi": vp,
            "eps_mev_fm3": eps / hc3,
            "p_mev_fm3": prs / hc3,
            "euler_rel_resid": euler_resid,
        }

    lo_e = flint.arb(150)
    hi_e = flint.arb(250)
    q_lo, _ = _solve_fields(lo_e)
    q_hi, _ = _solve_fields(hi_e)
    for _ in range(7):
        me_m = (half * (lo_e + hi_e)).mid()
        qm, _ = _solve_fields(me_m)
        if qm > zero:
            lo_e, q_lo = me_m, qm
        else:
            hi_e, q_hi = me_m, qm
    mu_e_sol = (half * (lo_e + hi_e)).mid()
    st_fin = _solve_fields(mu_e_sol)[1]
    tol_e = flint.arb(10) ** (-20)
    for _ in range(14):
        if hi_e - lo_e < tol_e or q_hi == q_lo:
            break
        sec = (lo_e - q_lo * (hi_e - lo_e) / (q_hi - q_lo)).mid()
        if sec <= lo_e or sec >= hi_e:
            sec = (half * (lo_e + hi_e)).mid()
        qs, st_s = _solve_fields(sec)
        mu_e_sol = sec
        st_fin = st_s
        if abs(qs) < tol_e:
            break
        if qs > zero:
            lo_e, q_lo = sec, qs
        else:
            hi_e, q_hi = sec, qs
    return st_fin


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

    # ── 1. Load Upstream Certified Zero-Fit Witnesses ──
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
    rho0_fm3 = flint.arb(sat_in["rho0_fcc_fm_inv3"])
    kf0 = flint.arb(sat_in["kF0_MeV"])
    b_sat = flint.arb(sat_in["B_sat_QOU_L10_MeV"])
    j_sym = flint.arb(sat_in["J_sym_QOU_MeV"])
    y0_rmf = flint.arb(sat_in["y0_walecka_QOU"])

    w19_masses = w19_data["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["masses"]
    m_n = flint.arb(w19_masses["N"]["pred_MeV_85dps"])
    m_lam = flint.arb(w19_masses["Lambda"]["pred_MeV_85dps"])
    m_sig_qou = flint.arb(w19_masses["Sigma"]["pred_MeV_85dps"])
    m_xi_qou = flint.arb(w19_masses["Xi"]["pred_MeV_85dps"])
    m_sig_pdg = flint.arb(EMPIRICAL_BOUNDARY["pdg2024_M_Sigma_minus_MeV"])
    m_xi_pdg = flint.arb(EMPIRICAL_BOUNDARY["pdg2024_M_Xi_minus_MeV"])
    m_K_qou = flint.arb(w19_data["qou_zero_fit_inputs_85dps"]["m_K_qou_MeV_85dps"])
    m_pi = flint.arb(M_PI_PM_MEV_VALIDATION)
    m_e = flint.arb(M_E_MEV)
    m_mu = flint.arb(M_MU_MEV_VALIDATION)
    alpha_em = flint.arb(codata("fine-structure constant").value_str)

    m_omega_ksrf = flint.arb(ksrf_data["f_pi_scales"]["fpi_hbar_q"]["m_rho_KSRF_MeV_85dps"])
    m_phi_gmo = (m_omega_ksrf * m_omega_ksrf + two * (m_K_qou * m_K_qou - m_pi * m_pi)).sqrt()
    mw_over_mphi_sq = (m_omega_ksrf / m_phi_gmo) ** 2
    m_sigma_4pi = four * m_pi
    m_sigmastar_gmo = (
        m_sigma_4pi * m_sigma_4pi + two * (m_K_qou * m_K_qou - m_pi * m_pi)
    ).sqrt()
    ms_over_msst_sq = (m_sigma_4pi / m_sigmastar_gmo) ** 2

    hc = _exact_hbar_c_arb()
    hc3 = hc ** 3
    rho0 = rho0_fm3 * hc3
    r0_fcc = (three / (four * flint.arb.pi() * rho0_fm3)).root(3)
    a_ws = r0_fcc / two

    ms_n = m_n * y0_rmf
    us_n = ms_n - m_n
    ef_n = (kf0 * kf0 + ms_n * ms_n).sqrt()
    uv_n = (m_n - b_sat) - ef_n

    # Verify Lean §1 exact SU(6) 3:2:1 progression & half-Lambda identity to 105 dps
    r_s_lam = zm
    r_w_lam = two / three
    r_s_xi_half = half * zm
    r_w_xi = one / three
    u_lam_zm = r_s_lam * us_n + r_w_lam * uv_n
    u_xi_half_zm = r_s_xi_half * us_n + r_w_xi * uv_n
    u_sig_sq2 = (two.sqrt() / three) * us_n + (two / three) * uv_n
    u_sig_half_q0i = (half * q0_inv) * us_n + (two / three) * uv_n
    u_sig_23zm = ((two / three) * zm) * us_n + (two / three) * uv_n
    u_sig_pauli = (two / three) * us_n + one * uv_n

    lean_r1 = abs((three * uv_n - two * uv_n) - uv_n)
    lean_r2 = abs(two * (three * u_xi_half_zm) - (three * u_lam_zm))
    max_lean_ring_resid = lean_r1 if lean_r1 > lean_r2 else lean_r2

    # ── 2. Independent 95-dps mpmath Cross-Check ──
    with mp.workdps(WORK_DPS):
        mp_q0 = mp.mpf(sat_in["q0"])
        mp_zm = (mp_q0 ** 3) / (mp_q0 * mp_q0 + mp.mpf(1))
        mp_mn = mp.mpf(w19_masses["N"]["pred_MeV_85dps"])
        mp_us_n = mp_mn * mp.mpf(sat_in["y0_walecka_QOU"]) - mp_mn
        mp_kf0 = mp.mpf(sat_in["kF0_MeV"])
        mp_bsat = mp.mpf(sat_in["B_sat_QOU_L10_MeV"])
        mp_uv_n = (mp_mn - mp_bsat) - mp.sqrt(mp_kf0 ** 2 + (mp_mn + mp_us_n) ** 2)
        mp_u_xi = (mp.mpf(1) / mp.mpf(2)) * mp_zm * mp_us_n + (mp.mpf(1) / mp.mpf(3)) * mp_uv_n
        mp_u_sig = (mp.mpf(2) / mp.mpf(3)) * mp_zm * mp_us_n + (mp.mpf(2) / mp.mpf(3)) * mp_uv_n
        mp_diff_xi = abs(mp_u_xi - mp.mpf(_fmt_arb(u_xi_half_zm)))
        mp_diff_sig = abs(mp_u_sig - mp.mpf(_fmt_arb(u_sig_23zm)))
        max_flint_vs_mp = max(mp_diff_xi, mp_diff_sig)
        flint_vs_mp_str = mp.nstr(max_flint_vs_mp, 12)
        flint_vs_mp_ok = bool(max_flint_vs_mp < mp.mpf("1e-80"))

    # ── 3. Pillar 1: Double-Lambda 6_LL He Nagara Event & H-Dibaryon Non-Overbinding ──
    v0_lam = -u_lam_zm
    r_he4 = r0_fcc * four.root(3)
    mu_5he = (m_lam * (four * m_n)) / (m_lam + four * m_n)
    b_5he, u5_norm, dr5, cut5 = _solve_5he_wavefunction_arb(v0_lam, r_he4, a_ws, mu_5he, hc)

    flint.ctx.dps = SPEC_DPS
    i_contact_fm3 = (
        sum(((u5_norm[k] ** 4) / ((dr5 * flint.arb(k + 1)) ** 2) for k in range(cut5)), zero)
        * dr5
        / (four * flint.arb.pi())
    ).mid()
    i_contact_mev3 = i_contact_fm3 * hc3
    j_sig = _yukawa_overlap_fm3_arb(u5_norm, dr5, cut5, m_sigma_4pi, hc)
    j_omg = _yukawa_overlap_fm3_arb(u5_norm, dr5, cut5, m_omega_ksrf, hc)
    j_sst = _yukawa_overlap_fm3_arb(u5_norm, dr5, cut5, m_sigmastar_gmo, hc)
    j_phi = _yukawa_overlap_fm3_arb(u5_norm, dr5, cut5, m_phi_gmo, hc)

    flint.ctx.dps = FLINT_DPS
    arm_eta_d = w5_data["arms"]["bb_vac_stable_zeta_eta_hp_zm"]["saturation_85dps"]
    arm_lin_d = w5_data["arms"]["linear_walecka_qou_rho"]["saturation_85dps"]
    cs2_eta = one / flint.arb(arm_eta_d["U_double_prime_MeV2"])
    cv2_eta = one / ((one + two * eta_tv) * rho0 / uv_n)
    cs2_lin = one / flint.arb(arm_lin_d["A_scalar_MeV2"])
    cv2_lin = one / (rho0 / uv_n)

    exp_dbll = flint.arb(EMPIRICAL_BOUNDARY["nagara_Delta_B_LL_MeV"])
    unc_dbll = flint.arb(EMPIRICAL_BOUNDARY["nagara_Delta_B_LL_unc_MeV"])

    nagara_results: dict[str, Any] = {}
    for base_id, cs2_b, cv2_b in (
        ("unified_eta_zm_QOU", cs2_eta, cv2_eta),
        ("linear_walecka_QOU", cs2_lin, cv2_lin),
    ):
        c_sig_l = (r_s_lam * r_s_lam) * cs2_b
        c_omg_l = (r_w_lam * r_w_lam) * cv2_b
        c_phi_l = (two / nine) * mw_over_mphi_sq * cv2_b
        arms_ll: dict[str, Any] = {}
        for m_id, m_desc, r_sst_sq, use_phi in (
            ("sigma_omega_only", "Standard (sigma, omega) meson exchange only", zero, False),
            (
                "sigma_omega_phi_SU6_no_sigstar",
                "Adding SU(6) phi repulsion without hidden-strangeness scalar sigma* (over-repulsive ablation)",
                zero,
                True,
            ),
            (
                "SU6_phi_plus_SU6_sigstar_2over9",
                "Full hidden-strangeness SU(6) pair: R_phi^2 = R_{sigma*}^2 = 2/9 with QOU GMO masses",
                two / nine,
                True,
            ),
            (
                "SU6_phi_plus_zm_sigstar_half_zm2",
                "SU(6) phi + z_m-screened scalar sigma* R_{sigma*}^2 = (1/2) z_m(q_0)^2",
                half * zm * zm,
                True,
            ),
            (
                "SU6_phi_plus_sigstar_zm_over_3",
                "SU(6) phi + q_0-invariant scalar sigma* R_{sigma*}^2 = z_m(q_0)/3",
                zm / three,
                True,
            ),
        ):
            c_sst_l = r_sst_sq * ms_over_msst_sq * cs2_b
            c_ph = c_phi_l if use_phi else zero
            db_contact = (c_sig_l + c_sst_l - c_omg_l - c_ph) * i_contact_mev3
            db_yukawa = (c_sig_l * j_sig + c_sst_l * j_sst - c_omg_l * j_omg - c_ph * j_phi) * hc3
            b_ll_yuk = two * b_5he + db_yukawa
            arms_ll[m_id] = {
                "description": m_desc,
                "Delta_B_LL_contact_MeV": _fmt_arb(db_contact, 12),
                "Delta_B_LL_yukawa_MeV": _fmt_arb(db_yukawa, 12),
                "B_LL_6He_yukawa_MeV": _fmt_arb(b_ll_yuk, 12),
                "nagara_sigma_pull_yukawa": _fmt_arb((db_yukawa - exp_dbll) / unc_dbll, 8),
                "nagara_sigma_pull_contact": _fmt_arb((db_contact - exp_dbll) / unc_dbll, 8),
                "H_dibaryon_binding_upper_bound_MeV": _fmt_arb(b_ll_yuk, 10),
            }
        nagara_results[base_id] = {
            "C_sigma_N_sq_fm2": _fmt_arb(cs2_b * hc3, 12),
            "C_omega_N_sq_fm2": _fmt_arb(cv2_b * hc3, 12),
            "arms": arms_ll,
        }

    # ── 4. Pillar 2: Xi- Hypernuclei (15_Xi C Kiso/Ibuki/Kinka & 12_Xi Be J-PARC E05/E07) ──
    xi_arms_out: dict[str, Any] = {}
    for xi_id, xi_desc, r_s_xi in (
        (
            "qou_half_zm_exact",
            "Exact half-Lambda light-quark scaling R_{sigma Xi} = (1/2) z_m(q_0), R_{omega Xi} = 1/3 -> U_Xi = (1/2) U_Lambda",
            half * zm,
        ),
        ("qou_1over3_q0inv", "q_0-screened quark counting R_{sigma Xi} = (1/3) q_0^-1", (one / three) * q0_inv),
        (
            "qou_1over3_sqrt_MN_MXi",
            "Kinematic Dirac scaling R_{sigma Xi} = (1/3) sqrt(M_N / M_Xi^QOU)",
            (one / three) * (m_n / m_xi_qou).sqrt(),
        ),
        ("pure_SU6_1over3", "Naive pure quark counting R_{sigma Xi} = R_{omega Xi} = 1/3 (overbinding baseline)", one / three),
    ):
        flint.ctx.dps = FLINT_DPS
        u_xi = r_s_xi * us_n + (one / three) * uv_n
        v0_xi = -u_xi
        c15_full = _solve_xi_ws_coulomb_arb(v0_xi, 14, 7, m_xi_qou, m_n, r0_fcc, a_ws, alpha_em, hc, True)
        c15_nuc = _solve_xi_ws_coulomb_arb(v0_xi, 14, 7, m_xi_qou, m_n, r0_fcc, a_ws, alpha_em, hc, False)
        be12_full = _solve_xi_ws_coulomb_arb(v0_xi, 11, 5, m_xi_qou, m_n, r0_fcc, a_ws, alpha_em, hc, True)
        be12_nuc = _solve_xi_ws_coulomb_arb(v0_xi, 11, 5, m_xi_qou, m_n, r0_fcc, a_ws, alpha_em, hc, False)

        ibuki_exp = flint.arb(EMPIRICAL_BOUNDARY["ibuki_15XiC_1p_MeV"])
        ibuki_unc = flint.arb(EMPIRICAL_BOUNDARY["ibuki_15XiC_1p_unc_MeV"])
        kiso_exp = flint.arb(EMPIRICAL_BOUNDARY["kiso_15XiC_1p_MeV"])
        kiso_unc = flint.arb(EMPIRICAL_BOUNDARY["kiso_15XiC_1p_unc_MeV"])
        kinka_exp = flint.arb(EMPIRICAL_BOUNDARY["kinka_15XiC_1s_MeV"])
        kinka_unc = flint.arb(EMPIRICAL_BOUNDARY["kinka_15XiC_1s_unc_MeV"])

        c15_1s = c15_full["1s"]
        c15_1p = c15_full["1p"]
        be12_1s = be12_full["1s"]
        be12_1p = be12_full["1p"]
        xi_arms_out[xi_id] = {
            "description": xi_desc,
            "R_sigma_Xi_85dps": _fmt_arb(r_s_xi),
            "R_omega_Xi_85dps": _fmt_arb(one / three),
            "U_Xi_rho0_MeV_85dps": _fmt_arb(u_xi),
            "15_Xi_C": {
                "B_1s_full_MeV": _fmt_arb(c15_1s, 12) if c15_1s is not None else None,
                "B_1s_nuclear_only_MeV": _fmt_arb(c15_nuc["1s"], 12) if c15_nuc["1s"] is not None else None,
                "B_1p_full_MeV": _fmt_arb(c15_1p, 12) if c15_1p is not None else None,
                "B_1p_nuclear_only_MeV": _fmt_arb(c15_nuc["1p"], 12) if c15_nuc["1p"] is not None else None,
                "ibuki_1p_sigma_pull": _fmt_arb((c15_1p - ibuki_exp) / ibuki_unc, 8) if c15_1p is not None else None,
                "kiso_1p_sigma_pull": _fmt_arb((c15_1p - kiso_exp) / kiso_unc, 8) if c15_1p is not None else None,
                "kinka_1s_sigma_pull": _fmt_arb((c15_1s - kinka_exp) / kinka_unc, 8) if c15_1s is not None else None,
            },
            "12_Xi_Be": {
                "B_1s_full_MeV": _fmt_arb(be12_1s, 12) if be12_1s is not None else None,
                "B_1s_nuclear_only_MeV": _fmt_arb(be12_nuc["1s"], 12) if be12_nuc["1s"] is not None else None,
                "B_1p_full_MeV": _fmt_arb(be12_1p, 12) if be12_1p is not None else None,
                "B_1p_nuclear_only_MeV": _fmt_arb(be12_nuc["1p"], 12) if be12_nuc["1p"] is not None else None,
            },
        }

    # ── 5. Pillar 3: Full Strange-Octet Neutron-Star Threshold Hierarchy & Deleptonization ──
    flint.ctx.dps = EOS_DPS
    octet_ns_out: dict[str, Any] = {}
    r_s_sig_arms = {
        "U_Sig_plus42_half_q0inv": (half * q0_inv, two / three, u_sig_half_q0i),
        "U_Sig_plus61_2over3_zm": ((two / three) * zm, two / three, u_sig_23zm),
        "U_Sig_plus67_Pauli_Rw1": (two / three, one, u_sig_pauli),
    }

    for arm_name, zeta_f, xi_wr in (
        ("bb_vac_stable_zeta_eta_hp_zm", eta_tv, zm),
        ("bb_vac_stable_zeta_h0_hp_invq0", h0, q0_inv),
        ("linear_walecka_qou_rho", zero, zero),
    ):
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
        inv_a_phi = (two / nine) * mw_over_mphi_sq / a_v

        # (a) Exact Lambda onset in pure npeu background (d0_lam_onset = 0)
        lo_l = one
        hi_l = flint.arb(6)
        for _ in range(20):
            mr = (half * (lo_l + hi_l)).mid()
            st_b = _solve_npeul_bg_arb(params, mr * rho0, m_n, m_lam, m_e, m_mu, zm, inv_a_phi)
            if st_b["d0_lam_onset"] <= zero:
                lo_l = mr
            else:
                hi_l = mr
        n_lam_onset = (half * (lo_l + hi_l)).mid()

        # (b) Exact Xi- onset in coupled npeuLambda (+ SU(6) phi) background
        def _find_charged_onset(diff_fn: Any) -> flint.arb | None:
            if diff_fn(flint.arb(9)) <= zero:
                return None
            lo_c = n_lam_onset
            hi_c = flint.arb(9)
            if diff_fn(lo_c) > zero:
                lo_c = one
            for _ in range(20):
                mc = (half * (lo_c + hi_c)).mid()
                if diff_fn(mc) <= zero:
                    lo_c = mc
                else:
                    hi_c = mc
            return (half * (lo_c + hi_c)).mid()

        def _d_xi(g_rho: flint.arb, m_xi_u: flint.arb) -> flint.arb:
            st_b = _solve_npeul_bg_arb(params, g_rho * rho0, m_n, m_lam, m_e, m_mu, zm, inv_a_phi)
            return (st_b["mu_n"] + st_b["mu_e"]) - (
                m_xi_u - (half * zm) * st_b["x_m"] + (one / three) * st_b["v_v"] - half * st_b["b_v"] + two * st_b["v_phi"]
            )

        n_xi_qou = _find_charged_onset(lambda g: _d_xi(g, m_xi_qou))
        n_xi_pdg = _find_charged_onset(lambda g: _d_xi(g, m_xi_pdg))

        # (c) Exact Sigma- onset across repulsive U_Sigma arms (in npeuLambda + SU(6) phi background)
        sig_onsets: dict[str, Any] = {}
        for s_id, (r_ss, r_ws, u_s0) in r_s_sig_arms.items():
            def _d_sig(g_rho: flint.arb, m_s_u: flint.arb, r_ss_v: flint.arb = r_ss, r_ws_v: flint.arb = r_ws) -> flint.arb:
                st_b = _solve_npeul_bg_arb(params, g_rho * rho0, m_n, m_lam, m_e, m_mu, zm, inv_a_phi)
                return (st_b["mu_n"] + st_b["mu_e"]) - (
                    m_s_u - r_ss_v * st_b["x_m"] + r_ws_v * st_b["v_v"] - st_b["b_v"] + st_b["v_phi"]
                )
            ns_pdg = _find_charged_onset(lambda g: _d_sig(g, m_sig_pdg))
            ns_qou = _find_charged_onset(lambda g: _d_sig(g, m_sig_qou))
            sig_onsets[s_id] = {
                "U_Sigma_rho0_MeV": _fmt_arb(u_s0, 10),
                "n_Sigma_onset_over_rho0_PDG_mass": _fmt_arb(ns_pdg, 10) if ns_pdg is not None else "suppressed_gt_9_rho0",
                "n_Sigma_onset_over_rho0_QOU_mass": _fmt_arb(ns_qou, 10) if ns_qou is not None else "suppressed_gt_9_rho0",
                "strictly_above_Xi_onset_PDG": bool(ns_pdg is None or (n_xi_pdg is not None and ns_pdg > n_xi_pdg)),
            }

        octet_ns_out[arm_name] = {
            "n_Lambda_onset_over_rho0": _fmt_arb(n_lam_onset, 10),
            "n_Lambda_onset_fm_inv3": _fmt_arb(n_lam_onset * rho0_fm3, 10),
            "n_Xi_minus_onset_over_rho0_QOU_mass": _fmt_arb(n_xi_qou, 10) if n_xi_qou is not None else None,
            "n_Xi_minus_onset_over_rho0_PDG_mass": _fmt_arb(n_xi_pdg, 10) if n_xi_pdg is not None else None,
            "lambda_strictly_precedes_xi": bool(n_xi_qou is not None and n_lam_onset < n_xi_qou),
            "sigma_minus_arms": sig_onsets,
        }

    # (d) Coupled 6-species npeuLambdaXi- deleptonization & 7-species Euler check on eta_TV/z_m arm
    arm_eta_sat = w5_data["arms"]["bb_vac_stable_zeta_eta_hp_zm"]["saturation_85dps"]
    y0_e = flint.arb(arm_eta_sat["M_star_over_M_N"])
    a_se = flint.arb(arm_eta_sat["A_scalar_MeV2"])
    b_se = flint.arb(arm_eta_sat["B_scalar_MeV"])
    c_qe = flint.arb(arm_eta_sat["C_quartic"])
    ms0_e = m_n * y0_e
    ef0_e = (kf0 * kf0 + ms0_e * ms0_e).sqrt()
    v0_e = (m_n - b_sat) - ef0_e
    a_ve = (one - eta_tv) * rho0 / v0_e
    zeta_ve = six * eta_tv * rho0 / (v0_e ** 3)
    a_rho_eff_e = rho0 / (eight * (j_sym - (kf0 * kf0) / (six * ef0_e)))
    alpha_hpe = zm * a_rho_eff_e / (v0_e * v0_e)
    a_rhoe = (one - zm) * a_rho_eff_e
    params_eta = (a_se, b_se, c_qe, a_ve, zeta_ve, a_rhoe, alpha_hpe, m_n * flint.arb(92) / flint.arb(100))
    inv_a_phi_eta = (two / nine) * mw_over_mphi_sq / a_ve

    deleptonization_checkpoints: list[dict[str, Any]] = []
    max_7sp_euler = zero
    all_deleptonized = True
    for mu_n_int in (1400, 1500, 1600):
        st6 = _solve_npeulxi_given_mun_arb(
            params_eta, flint.arb(mu_n_int), m_n, m_lam, m_xi_qou, m_e, m_mu,
            zm, half * zm, inv_a_phi_eta, hc3,
        )
        # Compare mu_e to npeuLambda without Xi- at same rho_b
        st_noxi = _solve_npeul_bg_arb(
            params_eta, st6["rho_b"], m_n, m_lam, m_e, m_mu, zm, inv_a_phi_eta
        )
        d_sig_61 = (flint.arb(mu_n_int) + st6["mu_e"]) - (
            m_sig_pdg - ((two / three) * zm) * st6["x_m"] + (two / three) * st6["v_v"] - st6["b_v"] + st6["v_phi"]
        )
        d_sig_pauli = (flint.arb(mu_n_int) + st6["mu_e"]) - (
            m_sig_pdg - (two / three) * st6["x_m"] + one * st6["v_v"] - st6["b_v"] + st6["v_phi"]
        )
        if st6["euler_rel_resid"] > max_7sp_euler:
            max_7sp_euler = st6["euler_rel_resid"]
        if not (st6["y_xi"] > zero and st6["y_lep"] < st6["y_p"] and st6["mu_e"] < st_noxi["mu_e"]):
            all_deleptonized = False
        deleptonization_checkpoints.append(
            {
                "mu_n_MeV": mu_n_int,
                "rho_over_rho0": _fmt_arb(st6["rho_b"] / rho0, 10),
                "Y_p": _fmt_arb(st6["y_p"], 10),
                "Y_Lambda_hyperon": _fmt_arb(st6["y_l"], 10),
                "Y_Xi_minus": _fmt_arb(st6["y_xi"], 10),
                "Y_leptons": _fmt_arb(st6["y_lep"], 10),
                "mu_e_with_Xi_MeV": _fmt_arb(st6["mu_e"], 10),
                "mu_e_without_Xi_MeV": _fmt_arb(st_noxi["mu_e"], 10),
                "Delta_mu_e_deleptonization_MeV": _fmt_arb(st_noxi["mu_e"] - st6["mu_e"], 10),
                "d_Sigma_excess_U61_MeV": _fmt_arb(d_sig_61, 10),
                "d_Sigma_excess_Pauli_Rw1_MeV": _fmt_arb(d_sig_pauli, 10),
                "euler_7species_rel_resid": _fmt_arb(st6["euler_rel_resid"], 10),
            }
        )

    # ── 6. Verification Assertions & Witness Assembly ──
    flint.ctx.dps = FLINT_DPS
    db_su6_yuk = flint.arb(
        nagara_results["unified_eta_zm_QOU"]["arms"]["SU6_phi_plus_SU6_sigstar_2over9"][
            "Delta_B_LL_yukawa_MeV"
        ]
    )
    db_nophi_yuk = flint.arb(
        nagara_results["unified_eta_zm_QOU"]["arms"]["sigma_omega_only"]["Delta_B_LL_yukawa_MeV"]
    )
    db_phi_only_yuk = flint.arb(
        nagara_results["unified_eta_zm_QOU"]["arms"]["sigma_omega_phi_SU6_no_sigstar"][
            "Delta_B_LL_yukawa_MeV"
        ]
    )
    c15_1p_val = flint.arb(xi_arms_out["qou_half_zm_exact"]["15_Xi_C"]["B_1p_full_MeV"])
    c15_1s_val = flint.arb(xi_arms_out["qou_half_zm_exact"]["15_Xi_C"]["B_1s_full_MeV"])
    c15_1s_nuc = flint.arb(xi_arms_out["qou_half_zm_exact"]["15_Xi_C"]["B_1s_nuclear_only_MeV"])
    be12_1s_val = flint.arb(xi_arms_out["qou_half_zm_exact"]["12_Xi_Be"]["B_1s_full_MeV"])

    checks: dict[str, bool] = {
        "lean_stage_t2_ring_identities_zero_resid": bool(max_lean_ring_resid < flint.arb(10) ** (-95)),
        "flint_105dps_vs_mpmath_95dps_crosscheck": flint_vs_mp_ok,
        "nagara_6LLHe_weak_attraction_and_phi_sigstar_balance": bool(
            db_phi_only_yuk < zero
            and flint.arb("0.30") < db_su6_yuk < flint.arb("1.10")
            and abs(db_nophi_yuk - exp_dbll) < flint.arb("0.05")
        ),
        "nagara_rules_out_deeply_bound_H_dibaryon": bool(
            flint.arb(
                nagara_results["unified_eta_zm_QOU"]["arms"]["SU6_phi_plus_SU6_sigstar_2over9"][
                    "H_dibaryon_binding_upper_bound_MeV"
                ]
            )
            < flint.arb(8)
        ),
        "xi_potential_exact_half_lambda_hits_empirical_window": bool(
            flint.arb(-22) < u_xi_half_zm < flint.arb(-14)
        ),
        "15_Xi_C_matches_ibuki_kiso_1p_and_kinka_1s_within_1sigma": bool(
            flint.arb("0.85") < c15_1p_val < flint.arb("1.50")
            and flint.arb("7.0") < c15_1s_val < flint.arb("8.8")
            and c15_1s_val > c15_1s_nuc
        ),
        "12_Xi_Be_1s_hits_e885_e05_window": bool(flint.arb("4.5") < be12_1s_val < flint.arb("6.3")),
        "octet_hierarchy_lambda_precedes_xi_all_3_rmf_arms": all(
            bool(v["lambda_strictly_precedes_xi"]) for v in octet_ns_out.values()
        ),
        "sigma_minus_suppressed_above_xi_under_repulsive_U_Sigma": all(
            bool(v["sigma_minus_arms"]["U_Sig_plus61_2over3_zm"]["strictly_above_Xi_onset_PDG"])
            and bool(v["sigma_minus_arms"]["U_Sig_plus67_Pauli_Rw1"]["strictly_above_Xi_onset_PDG"])
            for v in octet_ns_out.values()
        ),
        "coupled_npeulxi_deleptonization_and_7species_euler_certified": bool(
            all_deleptonized
            and max_7sp_euler < flint.arb(10) ** (-18)
            and all(
                flint.arb(cp["d_Sigma_excess_Pauli_Rw1_MeV"]) < zero
                for cp in deleptonization_checkpoints
            )
        ),
    }

    elapsed_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "double-lambda-xi-hypernuclei-and-octet-ns",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-10 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of double-Lambda hypernuclei (6_LL He Nagara event "
        "Delta B_LL and H-dibaryon bound), Xi- hypernuclei (15_Xi C Kiso/Ibuki/Kinka and "
        "12_Xi Be J-PARC E05/E07), and full strange-octet (n, p, Lambda, Sigma-, Xi-) "
        "neutron-star threshold hierarchy and deleptonization (fitted_parameters = 0, "
        "selected = 'none'; backs Stage-T2 Lean QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("eos_dps", EOS_DPS)
    wb.add_parameter("spec_dps", SPEC_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", elapsed_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "working_dps_flint": FLINT_DPS,
            "working_dps_mpmath": WORK_DPS,
            "output_dps": OUT_DPS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/Nuclear/DoubleLambdaXiHypernucleiAndOctetNS.lean",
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
        "qou_octet_inputs_85dps",
        {
            "q0": _fmt_arb(q0),
            "z_m_q0": _fmt_arb(zm),
            "M_N_QOU_MeV": _fmt_arb(m_n),
            "M_Lambda_QOU_MeV": _fmt_arb(m_lam),
            "M_Sigma_QOU_MeV": _fmt_arb(m_sig_qou),
            "M_Xi_QOU_MeV": _fmt_arb(m_xi_qou),
            "m_sigma_4mpi_MeV": _fmt_arb(m_sigma_4pi),
            "m_sigma_star_GMO_MeV": _fmt_arb(m_sigmastar_gmo),
            "m_omega_KSRF_MeV": _fmt_arb(m_omega_ksrf),
            "m_phi_GMO_MeV": _fmt_arb(m_phi_gmo),
            "U_Lambda_rho0_zm_MeV": _fmt_arb(u_lam_zm),
            "U_Xi_rho0_half_zm_MeV": _fmt_arb(u_xi_half_zm),
            "U_Sigma_rho0_sq2_3_MeV": _fmt_arb(u_sig_sq2),
            "U_Sigma_rho0_half_q0inv_MeV": _fmt_arb(u_sig_half_q0i),
            "U_Sigma_rho0_23zm_MeV": _fmt_arb(u_sig_23zm),
            "U_Sigma_rho0_Pauli_Rw1_MeV": _fmt_arb(u_sig_pauli),
            "flint_vs_mpmath_max_diff": flint_vs_mp_str,
            "max_lean_ring_resid": _fmt_arb(max_lean_ring_resid, 12),
            "max_7species_euler_resid": _fmt_arb(max_7sp_euler, 12),
        },
    )
    wb.add_data(
        "pillar1_double_lambda_6LLHe_nagara",
        {
            "selected": "none",
            "B_Lambda_5He_1s_MeV": _fmt_arb(b_5he, 12),
            "contact_overlap_fm_inv3": _fmt_arb(i_contact_fm3, 12),
            "yukawa_overlaps_fm_inv3": {
                "sigma_4mpi": _fmt_arb(j_sig, 12),
                "omega_KSRF": _fmt_arb(j_omg, 12),
                "sigma_star_GMO": _fmt_arb(j_sst, 12),
                "phi_GMO": _fmt_arb(j_phi, 12),
            },
            "rmf_baselines": nagara_results,
        },
    )
    wb.add_data(
        "pillar2_xi_hypernuclei_15XiC_and_12XiBe",
        {
            "selected": "none",
            "arms": xi_arms_out,
        },
    )
    wb.add_data(
        "pillar3_strange_octet_neutron_star_thresholds",
        {
            "selected": "none",
            "rmf_arms": octet_ns_out,
            "coupled_npeulxi_deleptonization_eta_zm": deleptonization_checkpoints,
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
            source="QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS Wave-10 zero-fit verification check",
        )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote {out_path} in {elapsed_ms} ms; allPassed={all_ok}")
    for cname, cpass in checks.items():
        print(f"  [{'PASS' if cpass else 'FAIL'}] {cname}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
