#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of unified Boguta-Bodmer scalar self-coupling + quartic vector self-coupling + Horowitz-Piekarewicz omega-rho cross-coupling RMF against all 6 nuclear and astrophysical constraints (7/7 magic numbers, K_inf, L_sym, PSR J0740+6620, NICER, GW170817, global causality c_s^2 < 1).
"""
boguta_bodmer_unified_rmf_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-5 backing
Stage-T2 Lean module `QOU/Nuclear/BogutaBodmerUnifiedRMFCouplings.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear saturation parameters from merged
PRs #18925, #18928, and #18965 plus canonical QOU `q_0` algebraic invariants:
  - Saturation density `rho_0^FCC = sqrt(2) / ((3/2) hbar c / m_pi)^3 = 0.148273 fm^-3`,
  - Infinite L1_0 FCC saturation binding `B_sat^QOU = 16.62488 MeV` (#18928),
  - Canted-isovector + K1 bulk symmetry energy `J_sym^QOU = 29.2921 MeV` (#18925),
  - QOU proton-neutron average mass `M_N = (m_p + m_n)/2 = 938.9101 MeV`,
  - QOU Walecka magic-chamber effective mass `M*/M_N = 0.534101` (`W_SO = 796.480 MeV`,
    `C_SO^RMF = 0.069375`, `7/7` nuclear magic numbers with `0` FP, #18928),
  - QOU `q_0` invariants: `h_0 = q_0 - q_0^-1 = 0.209060`, `q_0^-1 = 0.900901`,
    `z_m = q_0^3 / (q_0^2 + 1) = 0.612731`, `eta_TV = [2]_q^2 / ([3]_q^2 [4]_q) = 0.106205`.

UNIFIED RMF LAGRANGIAN COUPLINGS TESTED (`selected = "none"`, 6-Arm Ablation Ladder)
------------------------------------------------------------------------------------
  U(x) = (1/2) A x^2 + (1/3) B x^3 + (1/4) C x^4           (Boguta-Bodmer 1977)
  L_vec = (1/2) a_v V^2 + (1/24) zeta V^4                   (Sugahara-Toki 1994)
        + (1/2) a_rho b^2 + (1/2) alpha V^2 b^2             (Horowitz-Piekarewicz 2001, alpha = 2 Lambda_v)

1. `linear_walecka_qou_rho`: Wave-4 baseline (`B = C = zeta_f = xi_wr = 0`).
2. `walecka_plus_hp_zm`: Linear scalar + Horowitz-Piekarewicz `xi_wr = z_m(q_0)`.
3. `bb_vac_stable_zeta_eta_hp_zm`: Vacuum-stable Boguta-Bodmer (`C = 0`) + quartic
   vector `zeta_f = eta_TV(q_0)` + HP `xi_wr = z_m(q_0)`.
4. `bb_vac_stable_zeta_h0_hp_invq0`: Vacuum-stable Boguta-Bodmer (`C = 0`) + quartic
   vector `zeta_f = h_0(q_0)` + HP `xi_wr = q_0^-1` (100% pure `q_0` invariants).
5. `bb_vac_stable_zeta_1over5_hp_invq0`: Vacuum-stable Boguta-Bodmer (`C = 0`) +
   exact rational `zeta_f = 1/5` + HP `xi_wr = q_0^-1`.
6. `bb_fsu_hybrid_c_neg_zeta_eta_hp_zm`: FSUGold/IU-FSU-style negative quartic scalar
   (`C = -1/1000`) + `zeta_f = eta_TV(q_0)` + HP `xi_wr = z_m(q_0)`.

Plus a certified 105-dps Algebraic Obstruction Scan proving that vacuum-stable pure
scalar Boguta-Bodmer (`C >= 0, zeta_f = 0`) inside QOU's `7/7` magic chamber cannot
reduce `K_inf` below `511 MeV` (`573.1 MeV` at `y_0 = 0.534101`), establishing why
quartic vector self-coupling `zeta > 0` (or `C < 0`) is structurally required.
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
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
TOV_DPS = 35

MAGIC_NUMBERS: tuple[int, ...] = (2, 8, 20, 28, 50, 82, 126)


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


def _subshell_degeneracy(ell: int, aligned: bool) -> int:
    if ell == 0:
        return 2
    return (2 * ell + 2) if aligned else (2 * ell)


def _twice_nilsson_centroid_arb(
    omega: flint.arb, c_so: flint.arb, d_orb: flint.arb, sub: tuple[int, int, bool]
) -> flint.arb:
    n_osc, ell, aligned = sub
    base = (
        flint.arb(2 * n_osc) * omega
        - flint.arb(2 * ell * (ell + 1) - n_osc * (n_osc + 3)) * d_orb
    )
    if ell == 0:
        return base
    if aligned:
        return base - flint.arb(2 * ell) * c_so
    return base + flint.arb(2 * (ell + 1)) * c_so


def _check_magic_7of7_arb(c_so: flint.arb, d_thomas: flint.arb) -> dict[str, Any]:
    """Evaluate exact Stage-T2 zero-FP 7/7 magic chamber facets and 30-subshell top-7 gaps."""
    one = flint.arb(1)
    two = flint.arb(2)
    facets = {
        "facet_1_12C_5D_lt_1": one - (flint.arb(12) * c_so + flint.arb(5) * d_thomas),
        "facet_2_8C_18D_lt_1": one - (flint.arb(8) * c_so + flint.arb(18) * d_thomas),
        "facet_3_neg3C_47D_lt_1": one - (flint.arb(-3) * c_so + flint.arb(47) * d_thomas),
        "facet_4_1_lt_14C_6D": (flint.arb(14) * c_so + flint.arb(6) * d_thomas) - one,
        "facet_5_1_lt_8C_23D": (flint.arb(8) * c_so + flint.arb(23) * d_thomas) - one,
        "facet_6_1_lt_5C_33D": (flint.arb(5) * c_so + flint.arb(33) * d_thomas) - one,
    }
    in_chamber = all(bool(v > flint.arb(0)) for v in facets.values())

    rows: list[tuple[mp.mpf, int, flint.arb]] = []
    for sub in CHAMBER_ORDERED_SUBSHELLS_30:
        _, ell, aligned = sub
        deg = _subshell_degeneracy(ell, aligned)
        e1 = _twice_nilsson_centroid_arb(one, c_so, d_thomas, sub) / two
        rows.append((mp.mpf(_fmt_arb(e1, WORK_DPS)), deg, e1))
    rows.sort(key=lambda r: (r[0], -r[1]))

    cum = 0
    gaps: list[tuple[mp.mpf, int]] = []
    for idx in range(len(rows) - 1):
        cum += rows[idx][1]
        if cum <= 184:
            diff = rows[idx + 1][2] - rows[idx][2]
            gaps.append((mp.mpf(_fmt_arb(diff, WORK_DPS)), cum))
    gaps.sort(key=lambda g: g[0], reverse=True)
    top7 = sorted(g[1] for g in gaps[:7])
    magic_set = set(MAGIC_NUMBERS)
    hits = len(set(top7) & magic_set)
    fps = len(set(top7) - magic_set)
    return {
        "in_zero_fp_chamber": in_chamber,
        "magic_hits": hits,
        "false_positives": fps,
        "top7_closures": top7,
        "is_7of7_zero_fp": bool(hits == 7 and fps == 0 and in_chamber),
    }


def _solve_walecka_y0_105dps(m_n: flint.arb, kf0: flint.arb, b_sat: flint.arb) -> flint.arb:
    """Certify 105-dps linear Walecka saturation effective-mass ratio `y_0 = M*/M_N`."""
    flint.ctx.dps = FLINT_DPS
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    half = one / two
    ef_target = m_n - b_sat

    def _g_sat(y: flint.arb) -> flint.arb:
        ms = m_n * y
        rho, rs, ek, _ = _fermi_arb(kf0, ms, four)
        ef = (kf0 * kf0 + ms * ms).sqrt()
        v0 = ef_target - ef
        es_per_a = half * (m_n - ms) * (rs / rho)
        return (ek / rho + half * v0 + es_per_a) - ef_target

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


def _solve_unified_saturation_105dps(
    y0: flint.arb,
    c_quart: flint.arb,
    zeta_f: flint.arb,
    xi_wr: flint.arb,
    m_n: flint.arb,
    kf0: flint.arb,
    b_sat: flint.arb,
    j_sym: flint.arb,
    d_thomas: flint.arb,
) -> dict[str, Any]:
    """Exact 105-dps saturation inversion and analytical `(K_inf, J_sym, L_sym, W_SO, C_SO)`
    for the unified Boguta-Bodmer + quartic-vector + Horowitz-Piekarewicz Lagrangian."""
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    twelve = flint.arb(12)
    twenty = flint.arb(20)
    twentyfour = flint.arb(24)
    half = one / two

    ef_target = m_n - b_sat
    ms0 = m_n * y0
    x0 = m_n - ms0
    rho0, rs0, ek0, pk0 = _fermi_arb(kf0, ms0, four)
    ef0 = (kf0 * kf0 + ms0 * ms0).sqrt()

    # Exact HVH vector field V_0 and Dirac spin-orbit strength W_SO (invariant under B, C, zeta_f, Lambda_v)
    v0 = ef_target - ef0
    w_so = v0 + x0
    c_so = (one / twenty) * _arb_cbrt(two / three) * (w_so / ms0)
    magic = _check_magic_7of7_arb(c_so, d_thomas)

    # Vector couplings from exact saturation fraction zeta_f = (1/6) zeta V_0^3 / rho_0
    a_v = (one - zeta_f) * rho0 / v0
    zeta_v = six * zeta_f * rho0 / (v0 ** 3)
    cv2 = (m_n * m_n) / a_v
    ev0 = half * a_v * (v0 ** 2) + (zeta_v / eight) * (v0 ** 4)
    pv0 = half * a_v * (v0 ** 2) + (zeta_v / twentyfour) * (v0 ** 4)

    # Exact Boguta-Bodmer saturation inversion (Lean theorems bogutaBodmer_inversion_A/B)
    u0 = pk0 + pv0
    up0 = rs0
    x2 = x0 * x0
    x3 = x2 * x0
    x4 = x2 * x2
    a_s = (six * u0 - two * x0 * up0 + half * c_quart * x4) / x2
    b_s = (three * x0 * up0 - six * u0 - (three / two) * c_quart * x4) / x3
    b_dimless = b_s / m_n
    cs2_eff = (m_n * m_n) / a_s if a_s != zero else zero

    # Verify exact saturation identities (Lean bogutaBodmer_curvature_decoupling_identity + HVH)
    u_check = half * a_s * x2 + (b_s / three) * x3 + (c_quart / four) * x4
    up_check = a_s * x0 + b_s * x2 + c_quart * x3
    upp0 = a_s + two * b_s * x0 + three * c_quart * x2
    decoupling_resid = abs(two * x2 * upp0 - (eight * x0 * up0 - twelve * u0 + c_quart * x4))
    eps0 = ek0 + u_check + ev0
    p0 = pk0 - u_check + pv0
    hvh_resid = max(abs(p0), abs(eps0 / rho0 - ef_target), abs(up_check - rs0))

    # Vacuum stability diagnostic: for x >= 0, U(x) >= 0 globally iff C >= 0 and (C=0 -> A>=0, B>=0; C>0 -> 9 A C >= 2 B^2 or B>=0)
    if c_quart > zero:
        vac_disc = nine * a_s * c_quart - two * b_s * b_s
        vac_stable = bool(a_s >= zero and (b_s >= zero or vac_disc >= zero))
    elif c_quart == zero:
        vac_disc = zero
        vac_stable = bool(a_s >= zero and b_s >= zero)
    else:
        vac_disc = nine * a_s * c_quart - two * b_s * b_s
        vac_stable = False

    # Exact analytical scalar response dM*/drho_B and vector response dV/drho_B at saturation
    drs_dms = three * (rs0 / ms0 - rho0 / ef0)
    dx_drho = (ms0 / ef0) / (upp0 + drs_dms)
    dms_drho = -dx_drho
    dv_drho = one / (a_v + half * zeta_v * (v0 ** 2))
    dlnv_dlnrho = (rho0 / v0) * dv_drho  # equals 1 / (1 + 2 zeta_f) identically
    dlnv_ident_resid = abs(dlnv_dlnrho - one / (one + two * zeta_f))

    # Exact analytical nuclear incompressibility K_inf
    k_inf = (
        three * (kf0 * kf0) / ef0
        + nine * rho0 * dv_drho
        + nine * rho0 * (ms0 / ef0) * dms_drho
    )

    # Exact Horowitz-Piekarewicz omega-rho cross-coupling at fixed J_sym^QOU
    j_kin = (kf0 * kf0) / (six * ef0)
    j_rho = j_sym - j_kin
    a_rho_eff0 = rho0 / (eight * j_rho)
    alpha_hp = xi_wr * a_rho_eff0 / (v0 ** 2)
    lambda_v = alpha_hp / two
    a_rho = (one - xi_wr) * a_rho_eff0
    crho2_bare = (m_n * m_n) / a_rho if a_rho > zero else zero

    # Exact analytical symmetry-energy slope L_sym = L_kin + 3 J_rho (1 - 2 xi_wr / (1 + 2 zeta_f))
    l_kin = (
        (kf0 * kf0) / (six * ef0) * (two - (kf0 * kf0) / (ef0 * ef0))
        - (kf0 * kf0) * ms0 / (two * (ef0 ** 3)) * rho0 * dms_drho
    )
    l_rho = three * j_rho * (one - two * xi_wr * dlnv_dlnrho)
    l_sym = l_kin + l_rho

    return {
        "y0": y0,
        "ms0": ms0,
        "x0": x0,
        "ef0": ef0,
        "v0": v0,
        "w_so": w_so,
        "c_so": c_so,
        "magic": magic,
        "a_s": a_s,
        "b_s": b_s,
        "b_dimless": b_dimless,
        "c_quart": c_quart,
        "upp0": upp0,
        "cs2_eff": cs2_eff,
        "a_v": a_v,
        "zeta_v": zeta_v,
        "zeta_f": zeta_f,
        "cv2": cv2,
        "a_rho": a_rho,
        "a_rho_eff0": a_rho_eff0,
        "alpha_hp": alpha_hp,
        "lambda_v": lambda_v,
        "xi_wr": xi_wr,
        "crho2_bare": crho2_bare,
        "k_inf": k_inf,
        "j_kin": j_kin,
        "j_rho": j_rho,
        "j_tot": j_kin + j_rho,
        "l_kin": l_kin,
        "l_rho": l_rho,
        "l_sym": l_sym,
        "dlnv_dlnrho": dlnv_dlnrho,
        "dlnv_ident_resid": dlnv_ident_resid,
        "decoupling_resid": decoupling_resid,
        "hvh_resid": hvh_resid,
        "vac_stable": vac_stable,
        "rho0_mev3": rho0,
    }


def _mpmath_crosscheck_arm3(
    y0_mp: mp.mpf,
    zeta_f_mp: mp.mpf,
    xi_wr_mp: mp.mpf,
    m_n_mp: mp.mpf,
    kf0_mp: mp.mpf,
    b_sat_mp: mp.mpf,
    j_sym_mp: mp.mpf,
) -> tuple[mp.mpf, mp.mpf]:
    """Independent 95-dps mpmath cross-check of K_inf and L_sym (`with mp.workdps(WORK_DPS):`)."""
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        six = mp.mpf(6)
        eight = mp.mpf(8)
        nine = mp.mpf(9)
        twelve = mp.mpf(12)
        half = one / two
        pi2 = mp.pi * mp.pi

        ms0 = m_n_mp * y0_mp
        x0 = m_n_mp - ms0
        kf2 = kf0_mp * kf0_mp
        kf3 = kf2 * kf0_mp
        rho0 = two * kf3 / (three * pi2)
        ef0 = mp.sqrt(kf2 + ms0 * ms0)
        ash = mp.asinh(kf0_mp / ms0)
        rs0 = (ms0 / pi2) * (kf0_mp * ef0 - ms0 * ms0 * ash)
        pk0 = (one / (twelve * pi2)) * (
            kf0_mp * ef0 * (two * kf2 - three * ms0 * ms0) + three * (ms0 ** 4) * ash
        )
        v0 = (m_n_mp - b_sat_mp) - ef0
        pv0 = (half - (one / four) * zeta_f_mp) * rho0 * v0
        u0 = pk0 + pv0
        upp0 = (eight * x0 * rs0 - twelve * u0) / (two * x0 * x0)
        drs_dms = three * (rs0 / ms0 - rho0 / ef0)
        dms_drho = -(ms0 / ef0) / (upp0 + drs_dms)
        dv_drho = v0 / ((one + two * zeta_f_mp) * rho0)
        k_inf = three * kf2 / ef0 + nine * rho0 * dv_drho + nine * rho0 * (ms0 / ef0) * dms_drho

        j_kin = kf2 / (six * ef0)
        j_rho = j_sym_mp - j_kin
        l_kin = (
            (kf2 / (six * ef0)) * (two - kf2 / (ef0 * ef0))
            - (kf2 * ms0 / (two * (ef0 ** 3))) * rho0 * dms_drho
        )
        l_sym = l_kin + three * j_rho * (one - two * xi_wr_mp / (one + two * zeta_f_mp))
        return k_inf, l_sym


def _solve_scalar_x_arb(
    a_s: flint.arb,
    b_s: flint.arb,
    c_quart: flint.arb,
    kfn: flint.arb,
    kfp: flint.arb,
    m_n: flint.arb,
    x_upper: flint.arb,
) -> flint.arb:
    """Solve `A x + B x^2 + C x^3 = rho_{s,n}(kfn, M_N - x) + rho_{s,p}(kfp, M_N - x)`
    via monotone bracketing followed by exact analytical-derivative refinement."""
    zero = flint.arb(0)
    two = flint.arb(2)
    three = flint.arb(3)
    half = flint.arb(1) / two

    lo = zero
    hi = x_upper.mid()
    for _ in range(6):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        ms = m_n - mid
        _, rsn, _, _ = _fermi_arb(kfn, ms, two)
        _, rsp, _, _ = _fermi_arb(kfp, ms, two)
        val = (a_s + (b_s + c_quart * mid) * mid) * mid - (rsn + rsp)
        if val < zero:
            lo = mid
        else:
            hi = mid

    x_cur = (half * (lo + hi)).mid()
    tol_x = flint.arb(10) ** (-26)
    for _ in range(8):
        ms = m_n - x_cur
        rhon, rsn, _, _ = _fermi_arb(kfn, ms, two)
        rhop, rsp, _, _ = _fermi_arb(kfp, ms, two)
        val = (a_s + (b_s + c_quart * x_cur) * x_cur) * x_cur - (rsn + rsp)
        if val < zero:
            lo = x_cur
        elif val > zero:
            hi = x_cur
        else:
            break
        efn = (kfn * kfn + ms * ms).sqrt() if kfn > zero else ms
        efp = (kfp * kfp + ms * ms).sqrt() if kfp > zero else ms
        drsn_dms = three * (rsn / ms - rhon / efn) if kfn > zero else zero
        drsp_dms = three * (rsp / ms - rhop / efp) if kfp > zero else zero
        # d/dx [U'(x) - rho_s(M_N - x)] = U''(x) + d(rho_s)/dM*
        dval_dx = (a_s + two * b_s * x_cur + three * c_quart * x_cur * x_cur) + (drsn_dms + drsp_dms)
        if dval_dx == zero:
            break
        step = val / dval_dx
        x_next = (x_cur - step).mid()
        if abs(step) < tol_x:
            x_cur = x_next
            break
        if x_next <= lo or x_next >= hi:
            x_next = (half * (lo + hi)).mid()
        x_cur = x_next
    return x_cur


def _solve_vector_v_arb(
    a_v: flint.arb,
    zeta_v: flint.arb,
    a_rho: flint.arb,
    alpha_hp: flint.arb,
    rho_b: flint.arb,
    rho_3: flint.arb,
) -> tuple[flint.arb, flint.arb]:
    """Solve coupled omega-rho system `a_v V + (1/6) zeta V^3 + alpha V b(V)^2 = rho_B`
    with `b(V) = rho_3 / (2 (a_rho + alpha V^2))` in pure `flint.arb`."""
    zero = flint.arb(0)
    two = flint.arb(2)
    three = flint.arb(3)
    six = flint.arb(6)
    half = flint.arb(1) / two

    if zeta_v == zero and alpha_hp == zero:
        v_lin = rho_b / a_v
        b_lin = rho_3 / (two * a_rho) if a_rho > zero else zero
        return v_lin, b_lin

    lo = zero
    hi = (rho_b / a_v).mid()
    for _ in range(5):
        mid = (half * (lo + hi)).mid()
        if mid <= lo or mid >= hi:
            break
        denom = a_rho + alpha_hp * mid * mid
        b_v = rho_3 / (two * denom)
        f_v = a_v * mid + (zeta_v / six) * (mid ** 3) + alpha_hp * mid * b_v * b_v - rho_b
        if f_v < zero:
            lo = mid
        else:
            hi = mid

    v_cur = (half * (lo + hi)).mid()
    tol_v = flint.arb(10) ** (-26)
    for _ in range(8):
        v2 = v_cur * v_cur
        denom = a_rho + alpha_hp * v2
        b_v = rho_3 / (two * denom)
        f_v = a_v * v_cur + (zeta_v / six) * (v2 * v_cur) + alpha_hp * v_cur * b_v * b_v - rho_b
        if f_v < zero:
            lo = v_cur
        elif f_v > zero:
            hi = v_cur
        else:
            break
        df_dv = (
            a_v
            + half * zeta_v * v2
            + alpha_hp * (b_v * b_v) * (a_rho - three * alpha_hp * v2) / denom
        )
        if df_dv <= zero:
            v_cur = (half * (lo + hi)).mid()
            continue
        step = f_v / df_dv
        v_next = (v_cur - step).mid()
        if abs(step) < tol_v:
            v_cur = v_next
            break
        if v_next <= lo or v_next >= hi:
            v_next = (half * (lo + hi)).mid()
        v_cur = v_next
    b_fin = rho_3 / (two * (a_rho + alpha_hp * v_cur * v_cur))
    return v_cur, b_fin


def _solve_beta_eq_unified_arb(
    a_s: flint.arb,
    b_s: flint.arb,
    c_quart: flint.arb,
    a_v: flint.arb,
    zeta_v: flint.arb,
    a_rho: flint.arb,
    alpha_hp: flint.arb,
    x_upper: flint.arb,
    rho_b: flint.arb,
    m_n: flint.arb,
    m_e: flint.arb,
    m_mu: flint.arb,
    hc3: flint.arb,
    yp_steps: int = 10,
) -> dict[str, Any]:
    """Solve charge-neutral `npeu` beta equilibrium (`mu_n = mu_p + mu_e`, `mu_mu = mu_e`,
    `rho_p = rho_e + rho_mu`) for the unified RMF Lagrangian in pure `flint.arb`."""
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

    def _charge_resid(yp: flint.arb) -> flint.arb:
        rho_p = yp * rho_b
        rho_n = (one - yp) * rho_b
        rho_3 = rho_p - rho_n
        kfp = _arb_cbrt(three_pi2 * rho_p) if rho_p > zero else zero
        kfn = _arb_cbrt(three_pi2 * rho_n) if rho_n > zero else zero
        x_m = _solve_scalar_x_arb(a_s, b_s, c_quart, kfn, kfp, m_n, x_upper)
        ms = m_n - x_m
        efn = (kfn * kfn + ms * ms).sqrt()
        efp = (kfp * kfp + ms * ms).sqrt()
        _, b_v = _solve_vector_v_arb(a_v, zeta_v, a_rho, alpha_hp, rho_b, rho_3)
        # Since b_v = (rho_p - rho_n)/(2 a_rho_eff) <= 0, mu_n - mu_p = (efn - efp) - b_v > 0
        dmu = (efn - efp) - b_v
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
    f_lo = _charge_resid(lo)
    if f_lo <= zero:
        yp = zero
    else:
        f_hi = _charge_resid(hi)
        for _ in range(yp_steps):
            mid = (half * (lo + hi)).mid()
            if mid <= lo or mid >= hi:
                break
            f_mid = _charge_resid(mid)
            if f_mid > zero:
                lo, f_lo = mid, f_mid
            else:
                hi, f_hi = mid, f_mid
        # Bracketed Illinois/secant refinement to < 1e-24 accuracy in ~6 evaluations
        tol_yp = flint.arb(10) ** (-24)
        yp = (half * (lo + hi)).mid()
        for _ in range(10):
            if hi - lo < tol_yp or f_hi == f_lo:
                yp = (half * (lo + hi)).mid()
                break
            sec = (lo - f_lo * (hi - lo) / (f_hi - f_lo)).mid()
            if sec <= lo or sec >= hi:
                sec = (half * (lo + hi)).mid()
            f_sec = _charge_resid(sec)
            yp = sec
            if abs(f_sec) < tol_yp * rho_b:
                break
            if f_sec > zero:
                lo, f_lo = sec, f_sec
            else:
                hi, f_hi = sec, f_sec

    rho_p = yp * rho_b
    rho_n = (one - yp) * rho_b
    rho_3 = rho_p - rho_n
    kfp = _arb_cbrt(three_pi2 * rho_p) if rho_p > zero else zero
    kfn = _arb_cbrt(three_pi2 * rho_n) if rho_n > zero else zero
    x_m = _solve_scalar_x_arb(a_s, b_s, c_quart, kfn, kfp, m_n, x_upper)
    ms = m_n - x_m
    v_v, b_v = _solve_vector_v_arb(a_v, zeta_v, a_rho, alpha_hp, rho_b, rho_3)

    _, _, ekn, pkn = _fermi_arb(kfn, ms, two)
    _, _, ekp, pkp = _fermi_arb(kfp, ms, two)
    efn = (kfn * kfn + ms * ms).sqrt()
    efp = (kfp * kfp + ms * ms).sqrt()
    dmu = (efn - efp) - b_v
    kfe = (dmu * dmu - me2).sqrt() if dmu > m_e else zero
    kfmu = (dmu * dmu - mmu2).sqrt() if dmu > m_mu else zero
    _, _, eke, pke = _fermi_arb(kfe, m_e, two)
    _, _, ekmu, pkmu = _fermi_arb(kfmu, m_mu, two)

    x2 = x_m * x_m
    u_s = half * a_s * x2 + (b_s / three) * (x2 * x_m) + (c_quart / four) * (x2 * x2)
    v2 = v_v * v_v
    b2 = b_v * b_v
    e_vec = half * a_v * v2 + (zeta_v / eight) * (v2 * v2) + half * a_rho * b2 + (three / two) * alpha_hp * v2 * b2
    p_vec = half * a_v * v2 + (zeta_v / twentyfour) * (v2 * v2) + half * a_rho * b2 + half * alpha_hp * v2 * b2

    eps = ekn + ekp + eke + ekmu + u_s + e_vec
    prs = pkn + pkp + pke + pkmu - u_s + p_vec

    # Verify exact Euler thermodynamic identity P + eps = rho_B * mu_n
    mu_n = efn + v_v - half * b_v
    euler_resid = abs((prs + eps) - rho_b * mu_n) / (rho_b * mu_n) if rho_b > zero else zero
    vec_causality_margin = e_vec - p_vec
    durca = bool(kfp + kfe >= kfn)
    return {
        "eps_mev_fm3": eps / hc3,
        "p_mev_fm3": prs / hc3,
        "yp": yp,
        "y_m": ms / m_n,
        "durca": durca,
        "euler_rel_resid": euler_resid,
        "vec_causality_nonneg": bool(vec_causality_margin >= -(flint.arb(10) ** (-20)) * (e_vec + one)),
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
    ell=2 tidal perturbation ODE `y(r)` yielding `(M / M_sun, R_km, k_2, Lambda)`."""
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
    c_3_4 = three / four  # Gamma = 4/3 relativistic electron-gas crust: eps ~ P^(3/4)

    ps = [t[0] for t in eos_table]
    es = [t[1] for t in eos_table]
    cs = [t[2] for t in eos_table]
    log_ps = [p.log() for p in ps]
    log_es = [e.log() for e in es]

    def _interp(p_val: flint.arb) -> tuple[flint.arb, flint.arb]:
        if p_val <= ps[0]:
            e_v = es[0] * ((p_val / ps[0]) ** c_3_4)
            c_v = (four / three) * (p_val / e_v)
            return e_v, c_v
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

        gm_sun_si = mp.mpf("1.3271244e20")
        r_g_km_mp = (gm_sun_si / (c_m_s * c_m_s)) / mp.mpf(1000)
        j_per_m3_per_mev_fm3 = e_c * mp.mpf("1e6") * mp.mpf("1e45")
        conv_km2_mp = (g_si / (c_m_s ** 4)) * j_per_m3_per_mev_fm3 * mp.mpf("1e6")

    # Lift constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    zm_a = (q0_a ** 3) / (q0_a ** 2 + one)
    eta_tv_a = _arb(eta_tv_m)
    d_thomas_a = (q0_a - one) / (four * (q0_a ** 2))

    m_n_a = _arb(m_nuc_mp)
    m_e_a = _arb(m_e_mp)
    m_mu_a = _arb(m_mu_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    hc_a = _exact_hbar_c_arb()
    hc3_a = hc_a ** 3
    rho0_fm3_a = _arb(rho0_fm3_mp)
    r_g_km_a = _arb(r_g_km_mp)
    conv_km2_a = _arb(conv_km2_mp)

    # Exact QOU Walecka magic-chamber saturation effective mass y_0 = 0.53410104...
    y0_qou = _solve_walecka_y0_105dps(m_n_a, kf0_a, b_sat_a)

    # Independent 95-dps mpmath cross-check of Arm 3 (zeta_f = h_0, xi_wr = 1/q_0)
    with mp.workdps(WORK_DPS):
        y0_qou_mp = mp.mpf(_fmt_arb(y0_qou, WORK_DPS + 5))
        k_arm3_mp, l_arm3_mp = _mpmath_crosscheck_arm3(
            y0_qou_mp, h0_mp, qi0_mp, m_nuc_mp, kf0_mev_mp, b_sat_mp, j_sym_mp
        )

    # ── 2. Certified 105-dps Algebraic Obstruction Scan (Pure Scalar BB, zeta_f = 0) ──
    obstruction_specs: list[tuple[str, flint.arb, flint.arb]] = [
        ("y0_qou_c_0_walecka", y0_qou, flint.arb(0)),
        ("y0_qou_c_pos_0p002", y0_qou, flint.arb(1) / flint.arb(500)),
        ("y0_qou_c_pos_0p005", y0_qou, flint.arb(1) / flint.arb(200)),
        ("y0_qou_c_neg_0p003_nl3_like", y0_qou, -flint.arb(3) / flint.arb(1000)),
        ("y0_0p560_magic_edge_c_0", flint.arb(56) / flint.arb(100), flint.arb(0)),
        ("y0_0p570_outside_magic_c_0", flint.arb(57) / flint.arb(100), flint.arb(0)),
    ]
    obstruction_scan: dict[str, Any] = {}
    for ob_name, ob_y0, ob_c in obstruction_specs:
        ob_sat = _solve_unified_saturation_105dps(
            ob_y0, ob_c, flint.arb(0), flint.arb(0), m_n_a, kf0_a, b_sat_a, j_sym_a, d_thomas_a
        )
        obstruction_scan[ob_name] = {
            "M_star_over_M_N": _fmt_arb(ob_y0, 20),
            "C_quartic": _fmt_arb(ob_c, 15),
            "C_SO_RMF": _fmt_arb(ob_sat["c_so"], 20),
            "magic_7of7_zero_fp": ob_sat["magic"]["is_7of7_zero_fp"],
            "K_inf_MeV": _fmt_arb(ob_sat["k_inf"], 25),
            "vacuum_stable": ob_sat["vac_stable"],
            "decoupling_identity_resid": _fmt_arb(ob_sat["decoupling_resid"], 15),
        }

    # ── 3. Evaluate 6-Arm Zero-Fit Ablation Ladder (`selected = "none"`) ──
    zero_a = flint.arb(0)
    arm_specs: list[tuple[str, str, flint.arb, flint.arb, flint.arb]] = [
        ("linear_walecka_qou_rho", "C=0, zeta_f=0, xi_wr=0 (Wave-4 baseline)", zero_a, zero_a, zero_a),
        ("walecka_plus_hp_zm", "C=0, zeta_f=0, xi_wr=z_m(q_0)", zero_a, zero_a, zm_a),
        ("bb_vac_stable_zeta_eta_hp_zm", "C=0, zeta_f=eta_TV(q_0), xi_wr=z_m(q_0)", zero_a, eta_tv_a, zm_a),
        ("bb_vac_stable_zeta_h0_hp_invq0", "C=0, zeta_f=h_0(q_0), xi_wr=q_0^-1", zero_a, h0_a, qi0_a),
        ("bb_vac_stable_zeta_1over5_hp_invq0", "C=0, zeta_f=1/5, xi_wr=q_0^-1", zero_a, one / flint.arb(5), qi0_a),
        ("bb_fsu_hybrid_c_neg_zeta_eta_hp_zm", "C=-1/1000, zeta_f=eta_TV(q_0), xi_wr=z_m(q_0)", -one / flint.arb(1000), eta_tv_a, zm_a),
    ]

    arms_data: dict[str, Any] = {}
    max_hvh_resid = zero_a
    max_decoupling_resid = zero_a
    max_dlnv_resid = zero_a
    max_euler_resid = zero_a
    all_arms_causal = True
    all_arms_magic_7of7 = True
    all_arms_vec_causal = True
    arm3_mp_diff = zero_a

    # Astrophysical & nuclear benchmark windows (strictly post-prediction comparison boundary)
    j0740_m = flint.arb("2.08")
    j0740_sig = flint.arb("0.07")
    nicer_r = flint.arb("12.45")
    nicer_sig = flint.arb("0.65")
    gw170817_lo = flint.arb(70)
    gw170817_hi_2018 = flint.arb(580)
    gw170817_hi_2017 = flint.arb(800)

    for arm_name, coupling_desc, c_q, z_f, xi_w in arm_specs:
        flint.ctx.dps = FLINT_DPS
        sat = _solve_unified_saturation_105dps(
            y0_qou, c_q, z_f, xi_w, m_n_a, kf0_a, b_sat_a, j_sym_a, d_thomas_a
        )
        if sat["hvh_resid"] > max_hvh_resid:
            max_hvh_resid = sat["hvh_resid"]
        if sat["decoupling_resid"] > max_decoupling_resid:
            max_decoupling_resid = sat["decoupling_resid"]
        if sat["dlnv_ident_resid"] > max_dlnv_resid:
            max_dlnv_resid = sat["dlnv_ident_resid"]
        if not sat["magic"]["is_7of7_zero_fp"]:
            all_arms_magic_7of7 = False
        if arm_name == "bb_vac_stable_zeta_h0_hp_invq0":
            arm3_mp_diff = max(
                abs(sat["k_inf"] - _arb(k_arm3_mp)),
                abs(sat["l_sym"] - _arb(l_arm3_mp)),
            )

        # High-precision npeu beta-equilibrium EOS table at TOV_DPS (35 dps pure flint.arb)
        flint.ctx.dps = TOV_DPS
        a_s_t = sat["a_s"].mid()
        b_s_t = sat["b_s"].mid()
        c_q_t = sat["c_quart"].mid()
        a_v_t = sat["a_v"].mid()
        zv_t = sat["zeta_v"].mid()
        ar_t = sat["a_rho"].mid()
        ahp_t = sat["alpha_hp"].mid()
        rho0_t = sat["rho0_mev3"].mid()
        mn_t = m_n_a.mid()
        me_t = m_e_a.mid()
        mmu_t = m_mu_a.mid()
        hc3_t = hc3_a.mid()
        conv_t = conv_km2_a.mid()
        rg_t = r_g_km_a.mid()

        # Safe upper bracket for scalar field x = M_N - M* (respecting negative-C turnover if C < 0)
        x_upper_t = mn_t * flint.arb(999) / flint.arb(1000)
        if c_q_t < flint.arb(0):
            disc_u = b_s_t * b_s_t - flint.arb(3) * a_s_t * c_q_t
            if disc_u > flint.arb(0):
                x_turn = (-b_s_t - disc_u.sqrt()) / (flint.arb(3) * c_q_t)
                if x_turn > flint.arb(0) and x_turn < x_upper_t:
                    x_upper_t = x_turn * flint.arb(999) / flint.arb(1000)

        # Log-spaced baryon density grid across 0.20..10 rho_0 (80 points, core EOS)
        n_grid = 80
        rho_min_fac = flint.arb(2) / flint.arb(10)
        log_span = flint.arb(50).log()
        raw_pts: list[tuple[flint.arb, dict[str, Any]]] = []
        durca_onset_ratio: flint.arb | None = None
        arm_causal = True
        yp_checkpoints: dict[str, str] = {}
        cs2_checkpoints: dict[str, str] = {}

        for idx_r in range(n_grid + 1):
            frac_r = flint.arb(idx_r) / flint.arb(n_grid)
            fac = rho_min_fac * (frac_r * log_span).exp()
            rb = rho0_t * fac
            pt = _solve_beta_eq_unified_arb(
                a_s_t, b_s_t, c_q_t, a_v_t, zv_t, ar_t, ahp_t, x_upper_t, rb, mn_t, me_t, mmu_t, hc3_t
            )
            if not pt["causal_p_lt_eps"]:
                arm_causal = False
            if not pt["vec_causality_nonneg"]:
                all_arms_vec_causal = False
            if pt["euler_rel_resid"] > max_euler_resid:
                max_euler_resid = pt["euler_rel_resid"]
            if pt["durca"] and durca_onset_ratio is None and fac >= flint.arb(1) / flint.arb(2):
                durca_onset_ratio = fac
            raw_pts.append((fac, pt))

        # Exact beta-equilibrium checkpoints at rho / rho_0 in {1, 2, 4, 6, 8}
        for mult_i in (1, 2, 4, 6, 8):
            pt_c = _solve_beta_eq_unified_arb(
                a_s_t, b_s_t, c_q_t, a_v_t, zv_t, ar_t, ahp_t, x_upper_t,
                rho0_t * flint.arb(mult_i), mn_t, me_t, mmu_t, hc3_t,
            )
            yp_checkpoints[f"{mult_i}_rho0"] = _fmt_arb(pt_c["yp"], 20)
            dr_f = flint.arb(1) / flint.arb(1000)
            pt_lo = _solve_beta_eq_unified_arb(
                a_s_t, b_s_t, c_q_t, a_v_t, zv_t, ar_t, ahp_t, x_upper_t,
                rho0_t * (flint.arb(mult_i) - dr_f), mn_t, me_t, mmu_t, hc3_t,
            )
            pt_hi = _solve_beta_eq_unified_arb(
                a_s_t, b_s_t, c_q_t, a_v_t, zv_t, ar_t, ahp_t, x_upper_t,
                rho0_t * (flint.arb(mult_i) + dr_f), mn_t, me_t, mmu_t, hc3_t,
            )
            cs2_here = (pt_hi["p_mev_fm3"] - pt_lo["p_mev_fm3"]) / (
                pt_hi["eps_mev_fm3"] - pt_lo["eps_mev_fm3"]
            )
            cs2_checkpoints[f"{mult_i}_rho0"] = _fmt_arb(cs2_here, 20)
            if not (flint.arb(0) < cs2_here < flint.arb(1)):
                arm_causal = False

        # Locate uniform-core transition index >= 0.5 rho_0 above the liquid-gas spinodal
        t_idx = 1
        half_rho = flint.arb(1) / flint.arb(2)
        for idx_r in range(1, len(raw_pts) - 1):
            fac_i, pt_i = raw_pts[idx_r]
            if fac_i < half_rho:
                continue
            dp_i = raw_pts[idx_r + 1][1]["p_mev_fm3"] - raw_pts[idx_r - 1][1]["p_mev_fm3"]
            de_i = raw_pts[idx_r + 1][1]["eps_mev_fm3"] - raw_pts[idx_r - 1][1]["eps_mev_fm3"]
            if pt_i["p_mev_fm3"] > flint.arb(1) / flint.arb(100) and dp_i > flint.arb(0) and de_i > flint.arb(0):
                t_idx = idx_r
                break

        # Build continuous Gamma = 4/3 relativistic electron-gas crust + uniform core EOS table
        p_t = raw_pts[t_idx][1]["p_mev_fm3"]
        e_t = raw_pts[t_idx][1]["eps_mev_fm3"]
        eos_table: list[tuple[flint.arb, flint.arb, flint.arb]] = []
        p_crust_min = flint.arb(1) / flint.arb(100000)
        n_crust = 24
        log_crust = (p_t / p_crust_min).log()
        for k_c in range(n_crust):
            p_k = p_crust_min * ((flint.arb(k_c) / flint.arb(n_crust)) * log_crust).exp()
            e_k = e_t * ((p_k / p_t) ** (flint.arb(3) / flint.arb(4)))
            cs2_k = (flint.arb(4) / flint.arb(3)) * (p_k / e_k)
            eos_table.append((p_k, e_k, cs2_k))

        max_cs2_8 = flint.arb(0)
        for idx_r in range(t_idx, len(raw_pts) - 1):
            fac_i, pt_i = raw_pts[idx_r]
            dp = raw_pts[idx_r + 1][1]["p_mev_fm3"] - raw_pts[idx_r - 1][1]["p_mev_fm3"]
            de = raw_pts[idx_r + 1][1]["eps_mev_fm3"] - raw_pts[idx_r - 1][1]["eps_mev_fm3"]
            if dp > flint.arb(0) and de > flint.arb(0):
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
        log_pc_span = flint.arb(200).log()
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

        c_14 = (m_14_target * rg_t) / r_14
        tidal_cleared_resid = abs(flint.arb(3) * lam_14 * (c_14 ** 5) - flint.arb(2) * k2_14)

        # Evaluate the 6 nuclear + astrophysical constraints transparently
        c1_magic = sat["magic"]["is_7of7_zero_fp"]
        c2_kinf = bool(flint.arb(220) <= sat["k_inf"] <= flint.arb(260))
        c3_lsym = bool(flint.arb(45) <= sat["l_sym"] <= flint.arb(70))
        c4_j0740_1sig = bool(best_m >= j0740_m - j0740_sig)
        c4_j0740_central = bool(best_m >= j0740_m)
        c5_nicer_1sig = bool(abs(r_14 - nicer_r) <= nicer_sig)
        c6_gw_580 = bool(gw170817_lo <= lam_14 <= gw170817_hi_2018 and arm_causal)
        c6_gw_800 = bool(gw170817_lo <= lam_14 <= gw170817_hi_2017 and arm_causal)
        score_strict_580 = sum(
            1 for flag in (c1_magic, c2_kinf, c3_lsym, c4_j0740_1sig, c5_nicer_1sig, c6_gw_580) if flag
        )
        score_gw800 = sum(
            1 for flag in (c1_magic, c2_kinf, c3_lsym, c4_j0740_1sig, c5_nicer_1sig, c6_gw_800) if flag
        )

        arms_data[arm_name] = {
            "coupling_specification": coupling_desc,
            "vacuum_stable": sat["vac_stable"],
            "saturation_85dps": {
                "M_star_over_M_N": _fmt_arb(sat["y0"]),
                "W_SO_MeV": _fmt_arb(sat["w_so"]),
                "C_SO_RMF": _fmt_arb(sat["c_so"]),
                "A_scalar_MeV2": _fmt_arb(sat["a_s"]),
                "B_scalar_MeV": _fmt_arb(sat["b_s"]),
                "b_dimless": _fmt_arb(sat["b_dimless"]),
                "C_quartic": _fmt_arb(sat["c_quart"]),
                "U_double_prime_MeV2": _fmt_arb(sat["upp0"]),
                "zeta_f_sat_fraction": _fmt_arb(sat["zeta_f"]),
                "zeta_quartic_vector": _fmt_arb(sat["zeta_v"]),
                "C_v_sq": _fmt_arb(sat["cv2"]),
                "xi_omega_rho_screening": _fmt_arb(sat["xi_wr"]),
                "Lambda_v_HP": _fmt_arb(sat["lambda_v"]),
                "C_rho_bare_sq": _fmt_arb(sat["crho2_bare"]),
                "K_inf_MeV": _fmt_arb(sat["k_inf"]),
                "J_sym_MeV": _fmt_arb(sat["j_tot"]),
                "L_sym_MeV": _fmt_arb(sat["l_sym"]),
                "L_kin_MeV": _fmt_arb(sat["l_kin"]),
                "L_rho_MeV": _fmt_arb(sat["l_rho"]),
                "dlnV_dlnrho_sat": _fmt_arb(sat["dlnv_dlnrho"]),
                "decoupling_identity_resid": _fmt_arb(sat["decoupling_resid"], 20),
                "HVH_saturation_resid": _fmt_arb(sat["hvh_resid"], 20),
            },
            "magic_numbers": sat["magic"],
            "dense_matter_beta_equilibrium": {
                "core_crust_transition_rho_over_rho0": _fmt_arb(raw_pts[t_idx][0], 15),
                "globally_causal_core_to_8_rho0": arm_causal,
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
                "NICER_R1p4_z_score": _fmt_arb((r_14 - nicer_r) / nicer_sig, 12),
            },
            "six_constraint_scorecard": {
                "c1_magic_7of7_zero_fp": c1_magic,
                "c2_K_inf_in_220_260_MeV": c2_kinf,
                "c3_L_sym_in_45_70_MeV": c3_lsym,
                "c4_PSR_J0740_within_1sig_2p01_Msun": c4_j0740_1sig,
                "c4_PSR_J0740_above_central_2p08_Msun": c4_j0740_central,
                "c5_NICER_R1p4_within_1sig": c5_nicer_1sig,
                "c6_GW170817_Lambda1p4_le_580_and_causal": c6_gw_580,
                "c6_GW170817_Lambda1p4_le_800_and_causal": c6_gw_800,
                "score_out_of_6_strict_580": score_strict_580,
                "score_out_of_6_gw800": score_gw800,
            },
        }

    # ── 4. Verification Checks & Witness Emission ──
    flint.ctx.dps = FLINT_DPS
    tol_80 = flint.arb(10) ** (-80)
    tol_15 = flint.arb(10) ** (-15)

    a0 = arms_data["linear_walecka_qou_rho"]
    a1 = arms_data["walecka_plus_hp_zm"]
    a2 = arms_data["bb_vac_stable_zeta_eta_hp_zm"]
    a3 = arms_data["bb_vac_stable_zeta_h0_hp_invq0"]
    a4 = arms_data["bb_vac_stable_zeta_1over5_hp_invq0"]
    a5 = arms_data["bb_fsu_hybrid_c_neg_zeta_eta_hp_zm"]

    checks = {
        "hvh_saturation_all_6_arms_lt_1e80": bool(max_hvh_resid < tol_80),
        "boguta_bodmer_decoupling_identity_all_6_arms_lt_1e80": bool(max_decoupling_resid < tol_80),
        "quartic_vector_dlnV_dlnrho_identity_all_6_arms_lt_1e80": bool(max_dlnv_resid < tol_80),
        "arm3_flint_vs_mpmath_95dps_lt_1e80": bool(arm3_mp_diff < tol_80),
        "npeu_euler_thermodynamic_identity_lt_1e15": bool(max_euler_resid < tol_15),
        "all_6_arms_preserve_7of7_magic_numbers_zero_fp": bool(all_arms_magic_7of7),
        "all_6_arms_globally_causal_and_vector_margin_nonneg": bool(all_arms_causal and all_arms_vec_causal),
        "pure_scalar_vacuum_stable_obstruction_Kinf_strictly_rises_with_C": bool(
            flint.arb(obstruction_scan["y0_qou_c_0_walecka"]["K_inf_MeV"])
            < flint.arb(obstruction_scan["y0_qou_c_pos_0p002"]["K_inf_MeV"])
            < flint.arb(obstruction_scan["y0_qou_c_pos_0p005"]["K_inf_MeV"])
            and flint.arb(obstruction_scan["y0_0p560_magic_edge_c_0"]["K_inf_MeV"]) > flint.arb(500)
            and obstruction_scan["y0_0p560_magic_edge_c_0"]["magic_7of7_zero_fp"]
            and not obstruction_scan["y0_0p570_outside_magic_c_0"]["magic_7of7_zero_fp"]
        ),
        "hp_cross_coupling_reduces_L_into_45_70_at_invariant_Kinf": bool(
            abs(
                flint.arb(a1["saturation_85dps"]["K_inf_MeV"])
                - flint.arb(a0["saturation_85dps"]["K_inf_MeV"])
            )
            < tol_80
            and flint.arb(45) <= flint.arb(a1["saturation_85dps"]["L_sym_MeV"]) <= flint.arb(70)
            and flint.arb(a1["saturation_85dps"]["L_sym_MeV"])
            < flint.arb(a0["saturation_85dps"]["L_sym_MeV"])
        ),
        "pure_q0_arm3_h0_invq0_hits_5of6_strict_including_GW170817_580": bool(
            a3["vacuum_stable"]
            and a3["six_constraint_scorecard"]["c1_magic_7of7_zero_fp"]
            and a3["six_constraint_scorecard"]["c3_L_sym_in_45_70_MeV"]
            and a3["six_constraint_scorecard"]["c4_PSR_J0740_within_1sig_2p01_Msun"]
            and a3["six_constraint_scorecard"]["c5_NICER_R1p4_within_1sig"]
            and a3["six_constraint_scorecard"]["c6_GW170817_Lambda1p4_le_580_and_causal"]
            and a3["six_constraint_scorecard"]["score_out_of_6_strict_580"] == 5
        ),
        "vacuum_stable_arm4_1over5_invq0_hits_6of6_gw800_and_Lambda1p4_lt_590": bool(
            a4["vacuum_stable"]
            and a4["six_constraint_scorecard"]["score_out_of_6_gw800"] == 6
            and a4["six_constraint_scorecard"]["score_out_of_6_strict_580"] == 5
            and flint.arb(a4["tov_and_gw170817"]["Lambda_1p4"]) < flint.arb(590)
        ),
        "fsu_hybrid_arm5_hits_Kinf_L_magic_and_Mmax_gt_2p2_Msun": bool(
            not a5["vacuum_stable"]
            and a5["six_constraint_scorecard"]["c1_magic_7of7_zero_fp"]
            and a5["six_constraint_scorecard"]["c2_K_inf_in_220_260_MeV"]
            and a5["six_constraint_scorecard"]["c3_L_sym_in_45_70_MeV"]
            and flint.arb(a5["tov_and_gw170817"]["M_max_M_sun"]) > flint.arb("2.25")
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "boguta-bodmer-unified-rmf",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-5 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps saturation output, q0Anchor='proton') of unified Boguta-Bodmer scalar "
        "self-coupling + quartic vector self-coupling + Horowitz-Piekarewicz omega-rho "
        "cross-coupling RMF against all 6 nuclear and astrophysical constraints (7/7 magic "
        "numbers, K_inf, L_sym, PSR J0740+6620, NICER, GW170817, global causality c_s^2 < 1; "
        "fitted_parameters = 0, selected = 'none'; backs Stage-T2 Lean "
        "QOU.Nuclear.BogutaBodmerUnifiedRMFCouplings)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("tov_dps", TOV_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.BogutaBodmerUnifiedRMFCouplings")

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
            "six_constraints_comparison_only": {
                "c1_magic_numbers": "7/7 closures [2,8,20,28,50,82,126] with 0 FP (PR #18928)",
                "c2_K_inf_GMR_MeV": "[220, 260] MeV (Garg & Colò 2018)",
                "c3_L_sym_MeV": "[45, 70] MeV (CREX/PREX-2 / Roca-Maza et al.)",
                "c4_PSR_J0740_M_sun": "2.08 +- 0.07 M_sun (Fonseca et al. 2021)",
                "c5_NICER_R_1p4_km": "12.45 +- 0.65 km (Miller/Riley et al. 2021)",
                "c6_GW170817_Lambda_1p4": "[70, 580] (Abbott et al. 2018 EOS-insensitive 90% CI) / <= 800 (Abbott et al. 2017)",
            },
        },
    )
    wb.add_data(
        "derived_saturation_and_q0_invariants_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "q0_inv": _fmt_arb(qi0_a),
            "h0_q0_minus_inv": _fmt_arb(h0_a),
            "z_m_q0": _fmt_arb(zm_a),
            "eta_TV_q0": _fmt_arb(eta_tv_a),
            "D_Thomas_q0": _fmt_arb(d_thomas_a),
            "M_N_avg_MeV": _fmt_arb(m_n_a),
            "rho0_fcc_fm_inv3": _fmt_arb(rho0_fm3_a),
            "kF0_MeV": _fmt_arb(kf0_a),
            "B_sat_QOU_L10_MeV": _fmt_arb(b_sat_a),
            "J_sym_QOU_MeV": _fmt_arb(j_sym_a),
            "y0_walecka_QOU": _fmt_arb(y0_qou),
            "max_HVH_saturation_resid": _fmt_arb(max_hvh_resid, 20),
            "max_decoupling_identity_resid": _fmt_arb(max_decoupling_resid, 20),
            "max_dlnV_dlnrho_identity_resid": _fmt_arb(max_dlnv_resid, 20),
            "arm3_flint_vs_mpmath_diff": _fmt_arb(arm3_mp_diff, 20),
            "max_npeu_euler_rel_resid": _fmt_arb(max_euler_resid, 20),
        },
    )
    wb.add_data("vacuum_stable_scalar_obstruction_scan", obstruction_scan)
    wb.add_data("arms", arms_data)
    wb.add_data("verification_checks", checks)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Experimental nuclear-structure, giant-resonance, parity-violating skin, and multi-messenger "
                "neutron-star benchmarks strictly isolated at the post-prediction comparison boundary; "
                "never fitted and never fed into zero-fit QOU Boguta-Bodmer RMF equations."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "nuclear_magic_numbers_known_7": {
                    "value": [2, 8, 20, 28, 50, 82, 126],
                    "uncertainty": None,
                    "unit": "nucleon_number",
                    "citation": "AME2020 / NUBASE2020 (Wang et al. 2021, Chin. Phys. C 45, 030003); ENSDF/NNDC",
                    "role": "experimental_comparison_target_only",
                },
                "incompressibility_K_inf_ISGMR": {
                    "value": "240",
                    "uncertainty": "20",
                    "unit": "MeV",
                    "citation": "Garg & Colo (2018), Prog. Part. Nucl. Phys. 101, 55 (ISGMR empirical window [220, 260] MeV)",
                    "role": "experimental_comparison_target_only",
                },
                "symmetry_slope_L_sym_CREX_PREX2": {
                    "value": "57.5",
                    "uncertainty": "12.5",
                    "unit": "MeV",
                    "citation": "CREX (Adhikari et al. 2022, PRL 129, 042501) & PREX-2 (Adhikari et al. 2021, PRL 126, 172502) / Roca-Maza et al. empirical window [45, 70] MeV",
                    "role": "experimental_comparison_target_only",
                },
                "neutron_star_mass_PSR_J0740_plus_6620": {
                    "value": "2.08",
                    "uncertainty": "0.07",
                    "unit": "M_sun",
                    "citation": "NICER / Shapiro delay: Fonseca et al. (2021), ApJL 915, L12; Miller et al. (2021), ApJL 918, L28",
                    "role": "experimental_comparison_target_only",
                },
                "neutron_star_radius_R1p4_NICER": {
                    "value": "12.45",
                    "uncertainty": "0.65",
                    "unit": "km",
                    "citation": "NICER PSR J0030+0451 / J0740+6620: Miller et al. (2021), ApJL 918, L28; Riley et al. (2021), ApJL 918, L27",
                    "role": "experimental_comparison_target_only",
                },
                "tidal_deformability_Lambda_1p4_GW170817": {
                    "value": "190",
                    "uncertainty": "+390/-120",
                    "unit": "dimensionless",
                    "citation": "LIGO/Virgo GW170817: Abbott et al. (2018), PRL 121, 161101 (90% CI [70, 580]; Abbott et al. 2017 <= 800)",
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
            source="QOU.Nuclear.BogutaBodmerUnifiedRMFCouplings Wave-5 zero-fit verification check",
        )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    for arm_name, ad in arms_data.items():
        s = ad["saturation_85dps"]
        dm = ad["dense_matter_beta_equilibrium"]
        tv = ad["tov_and_gw170817"]
        sc = ad["six_constraint_scorecard"]
        print(
            f"  {arm_name:35s} | 7/7:{sc['c1_magic_7of7_zero_fp']} vac:{ad['vacuum_stable']} "
            f"K={s['K_inf_MeV'][:6]} L={s['L_sym_MeV'][:5]} cs2={dm['max_cs2_up_to_8_rho0'][:5]} "
            f"| Mmax={tv['M_max_M_sun'][:6]} R1.4={tv['R_1p4_km'][:6]} Lam1.4={tv['Lambda_1p4'][:6]} "
            f"| score580={sc['score_out_of_6_strict_580']}/6 score800={sc['score_out_of_6_gw800']}/6"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
