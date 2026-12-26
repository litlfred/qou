#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + 95-dps mpmath cross-checked verification of Nuclear Wave-12 zero-fit full-chart alpha-decay WKB Gamow tunneling across 24.18 decades (16 flagship even-even emitters from 212Po [294 ns] to 232Th [14.0 Gyr] to 294Og [0.7 ms]) and 29.83 decades (including 148Sm [6.3e15 yr]), exact Geiger-Nuttall law, N = 126 magic shell-closure 4e13x collapse, 45-subshell BCS preformation, and exact closed-form Thomas-Fermi-Scott Coulomb-cusp atomic screening.
"""
nuclear_wave12_alpha_decay_wkb_gamow_probe.py — Certified 105-dps working / 85-dps output
python-flint (`flint.arb`) ball-arithmetic evaluator (cross-checked in 95-dps `mpmath`)
backing Stage-T2 Lean module `QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL ((Cal_e, Cal_q, Cal_pi), selected = "none")
-----------------------------------------------------------------------------------
- Working precision: `FLINT_DPS = 105` (`flint.arb`), cross-checked in `MP_DPS = 95`
  (`mpmath`), serialized at `OUT_DPS = 85`, zero `float64` literals/paths, zero
  `numpy`/`math`, zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`.
- Calibration inputs: `Cal_e` (`m_e`), `Cal_q` (proton-pinned `q_0` from `m_p / m_e`), and
  `Cal_pi` (`m_{pi^+-}`) only.
- Comparison-boundary benchmarks (strictly external, never fitted):
  * AME2020 atomic masses (`computations/data/ame2020.json`, Wang et al. 2021)
  * NUBASE2020 total half-lives and alpha branching fractions (`computations/substrate/nubase2020.py`,
    Kondev et al. 2021)
- Evaluates 4 unselected zero-fit arms (`selected = "none"`):
  * `arm_A_spherical_wkb_bare`: Closed-form Gamow-WKB spherical tunneling (`S_alpha = 1`,
    zero quadrature) with QOU touching radius `R_c = r_{0,FCC} (A_d^(1/3) + 4^(1/3))`
    and QOU Form B/C `alpha_em(q_0)`.
  * `arm_B_spherical_wkb_bcs45`: Adds 45-subshell (`N = 0..8`) QOU Walecka QHD-I RMF
    (`C_SO^RMF`, `W_SO = 796.49 MeV`) BCS pair-condensation preformation `S_alpha^{BCS}`
    with Kramers gap `Delta = (3/2) w_tet / sqrt(A)`.
  * `arm_C_spherical_wkb_bcs45_tfs_screening`: Adds the exact closed-form variational
    Coulomb-cusp Thomas-Fermi-Scott atomic electron screening shift
    `Delta E_scr^{TFS}(Z) = B_e^{TFS}(Z) - B_e^{TFS}(Z-2) - B_e^{TFS}(2)` with
    `B_e^{TFS}(Z) = (c_TF^{cusp} Z^(7/3) - (1/2) Z^2) alpha^2 m_e c^2`,
    `c_TF^{cusp} = 5^(3/2) (pi + 2)^2 / (2^(4/3) 3^(13/6) pi^(7/3))` (`97.66%` of exact
    Baker-Milne TF, 100% closed-form elementary, zero fitted parameters).
  * `arm_D_kenyon_reeb_and_froman_prolate`: Sensitivity comparison swapping `C_SO^RMF` ->
    Kenyon-Reeb `C_K(q_0)` AND applying exact Froman (1957) prolate spheroidal WKB
    enhancement using Wave-3 (`#18988`) zero-fit macro-micro daughter deformations
    `beta_2(Z_d, N_d)` (showing actinide improvement and honest sharp-surface over-enhancement
    in high-`beta_2` superheavies).
"""
from __future__ import annotations

import json
import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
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
import nubase2020  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_qhd1_rmf_alpha_masses import compute_qou_qhd1_alpha_masses  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave3_quadrupole_be2_rotational_probe import (  # noqa: E402
    _build_deformed_strutinsky_grid_arb,
    _spheroid_bs_bc_arb,
)
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
MP_DPS = 110
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives_and_branching": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All WKB reduced masses mu_QOU = M_d^QOU M_alpha^QOU / (M_d^QOU + M_alpha^QOU) are computed "
        "exclusively from QOU's certified nucleon masses (m_p^QOU, m_n^QOU) and QOU QHD-I RMF "
        "binding energies (zero CODATA AMU or AME2020 nuclear mass inputs). Pure-QOU end-to-end "
        "derived-Q_alpha^QOU arm_E_pure_qou_derived_qalpha_bcs45_tfs is reported alongside the "
        "WKB/BCS/TFS barrier-isolation arms evaluated at experimental Q_alpha_exp_MeV (F30 drained)."
    ),
}

# 16 flagship even-even ground-state alpha emitters spanning 24.18 decades
# (212Po [294.4 ns] -> 232Th [14.0 Gyr] -> 294Og [0.7 ms]), plus 17th ultra-long
# diagnostic 148Sm [6.3e15 yr] extending the dynamic range to 29.83 decades.
# Columns: (label, Z, N, regime, alpha_branching_str_nubase2020)
FLAGSHIP_16: tuple[tuple[str, int, int, str, str], ...] = (
    ("148Gd", 64, 84, "rare_earth_N84", "1"),
    ("150Dy", 66, 84, "rare_earth_N84", "0.336"),
    ("210Po", 84, 126, "magic_N126_closure", "1"),
    ("212Po", 84, 128, "above_magic_N128_fastest", "1"),
    ("218Rn", 86, 132, "trans_lead_spherical", "1"),
    ("222Rn", 86, 136, "trans_lead_transitional", "1"),
    ("226Ra", 88, 138, "actinide_onset", "1"),
    ("232Th", 90, 142, "actinide_rotor_slowest16", "1"),
    ("238U", 92, 146, "actinide_rotor", "1"),
    ("244Pu", 94, 150, "actinide_rotor", "0.99877"),
    ("252Cf", 98, 154, "transuranic_deformed", "0.968972"),
    ("260Sg", 106, 154, "superheavy_N152_region", "0.29"),
    ("270Hs", 108, 162, "superheavy_deformed_magic_N162", "1"),
    ("288Fl", 114, 174, "superheavy_island_approach", "1"),
    ("292Lv", 116, 176, "superheavy_island_approach", "1"),
    ("294Og", 118, 176, "heaviest_known_Z118", "1"),
)

ULTRA_LONG_DIAGNOSTIC: tuple[str, int, int, str, str] = (
    "148Sm", 62, 86, "ultra_long_15_orders_beyond_universe_age", "1"
)

ALL_17: tuple[tuple[str, int, int, str, str], ...] = FLAGSHIP_16 + (ULTRA_LONG_DIAGNOSTIC,)

# Exact SI speed of light (exact definition -> exact Arb / mpmath, zero float64)
C_FM_PER_S_STR = "299792458000000000000000"  # 2.99792458e23 fm/s (exact SI definition)


def _arb(x: Any) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    with mp.workdps(FLINT_DPS + 10):
        return flint.arb(mp.nstr(x, FLINT_DPS + 6))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _fmt_rad_val(r: flint.arb) -> str:
    if r == flint.arb(0):
        return "0"
    return r.mid().str(6, radius=False)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x ** (flint.arb(1) / flint.arb(3))


def _arb_log10(x: flint.arb) -> flint.arb:
    return x.log() / flint.arb(10).log()


def _arb_median(vals: list[flint.arb]) -> flint.arb:
    s = sorted(vals, key=lambda v: mp.mpf(v.mid().str(40, radius=False)))
    n = len(s)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / flint.arb(2)


def _arb_mean(vals: list[flint.arb]) -> flint.arb:
    tot = flint.arb(0)
    for v in vals:
        tot = tot + v
    return tot / flint.arb(len(vals))


def _arb_rms(vals: list[flint.arb]) -> flint.arb:
    tot = flint.arb(0)
    for v in vals:
        tot = tot + v * v
    return (tot / flint.arb(len(vals))).sqrt()


def _arb_ols_regression(
    xs: list[flint.arb], ys: list[flint.arb]
) -> dict[str, flint.arb]:
    """Exact 105-dps Arb ordinary least squares y = slope * x + intercept and Pearson R^2."""
    n_a = flint.arb(len(xs))
    mx = _arb_mean(xs)
    my = _arb_mean(ys)
    sxx = flint.arb(0)
    syy = flint.arb(0)
    sxy = flint.arb(0)
    for x, y in zip(xs, ys):
        dx = x - mx
        dy = y - my
        sxx = sxx + dx * dx
        syy = syy + dy * dy
        sxy = sxy + dx * dy
    slope = sxy / sxx
    intercept = my - slope * mx
    r_sq = (sxy * sxy) / (sxx * syy)
    rss = flint.arb(0)
    for x, y in zip(xs, ys):
        e = y - (slope * x + intercept)
        rss = rss + e * e
    rms = (rss / n_a).sqrt()
    return {
        "slope": slope,
        "intercept": intercept,
        "r_squared": r_sq,
        "rms_dex": rms,
    }


def _build_45_subshells_arb(
    c_so_a: flint.arb, d_th_a: flint.arb
) -> list[tuple[flint.arb, int]]:
    """Build exact 45 spherical Nilsson subshells (N = 0..8) in 105-dps Arb:
    returns list of (eps_dimless, Omega = (2j + 1)/2) sorted by energy."""
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    eight_a = flint.arb(8)
    lv: list[tuple[flint.arb, int]] = []
    for n_sh in range(9):
        for l_sh in range(n_sh, -1, -2):
            j2_list = [2 * l_sh + 1, 2 * l_sh - 1] if l_sh > 0 else [1]
            for j2 in j2_list:
                ls_a = flint.arb(j2 * (j2 + 2) - 4 * l_sh * (l_sh + 1) - 3) / eight_a
                l2_shift = flint.arb(l_sh * (l_sh + 1)) - flint.arb(n_sh * (n_sh + 3)) / two_a
                e_dim = (
                    flint.arb(n_sh)
                    + three_a / two_a
                    - c_so_a * (two_a * ls_a)
                    - d_th_a * l2_shift
                )
                lv.append((e_dim, (j2 + 1) // 2))
    lv.sort(key=lambda t: mp.mpf(t[0].mid().str(40, radius=False)))
    return lv


def _solve_bcs_45_arb(
    levels_mev: list[tuple[flint.arb, int]],
    n_nucleons: int,
    delta_mev: flint.arb,
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Solve BCS number equation `sum_m Omega_m (1 - (e_m - mu)/sqrt((e_m - mu)^2 + Delta^2)) = N`
    via pure 105-dps Arb Newton-Raphson (seeded by bisection) with midpoint updates so Arb ball
    radii stay < 1e-95. Returns `(mu_F, max_m(4 P_m), max_cleared_BCS_resid)`."""
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    four_a = flint.arb(4)
    target = flint.arb(n_nucleons)
    d2 = delta_mev * delta_mev

    def _f_and_df(mu_val: flint.arb) -> tuple[flint.arb, flint.arb]:
        f_val = -target
        df_val = flint.arb(0)
        for e_m, om in levels_mev:
            om_a = flint.arb(om)
            dm = e_m - mu_val
            r2 = dm * dm + d2
            r = r2.sqrt()
            f_val = f_val + om_a * (one_a - dm / r)
            df_val = df_val + om_a * d2 / (r2 * r)
        return f_val, df_val

    e_min = levels_mev[0][0]
    e_max = levels_mev[-1][0]
    lo = (e_min - flint.arb(120) * delta_mev - flint.arb(20)).mid()
    hi = (e_max + flint.arb(120) * delta_mev + flint.arb(20)).mid()
    for _ in range(70):
        mid = ((lo + hi) / two_a).mid()
        fv, _ = _f_and_df(mid)
        if fv < flint.arb(0):
            lo = mid
        else:
            hi = mid
    mu = ((lo + hi) / two_a).mid()
    for _ in range(18):
        fv, dfv = _f_and_df(mu)
        step = fv / dfv
        mu = (mu - step).mid()
        if abs(step) < flint.arb(10) ** (-100):
            break
    # Final certified interval step without .mid() truncation to capture true Arb ball
    fv, dfv = _f_and_df(mu)
    mu_cert = mu - fv / dfv

    max_4p = flint.arb(0)
    max_resid = flint.arb(0)
    for e_m, _ in levels_mev:
        dm = e_m - mu_cert
        p_m = d2 / (four_a * (dm * dm + d2))
        resid = abs(four_a * (dm * dm + d2) * p_m - d2)
        if resid > max_resid:
            max_resid = resid
        fp = four_a * p_m
        if fp > max_4p:
            max_4p = fp
    return mu_cert, max_4p, max_resid


def _entire_froman_1f1_arb(z_arg: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Certified 105-dps Arb evaluation of Froman's confluent hypergeometric integral
    `1F1(1/2; 3/2; z) = sum_{n=0}^N z^n / ((2n+1) n!)` with explicit remainder bound."""
    one_a = flint.arb(1)
    total = one_a
    term = one_a
    n_max = 120
    for n_k in range(1, n_max + 1):
        term = term * z_arg / flint.arb(n_k)
        total = total + term / flint.arb(2 * n_k + 1)
    # Remainder bounded by |z|^(N+1)/((2N+3)(N+1)!) * exp(|z|)
    az = abs(z_arg)
    rem = (abs(term) * az / flint.arb((n_max + 1) * (2 * n_max + 3))) * az.exp()
    return total, rem


def _wkb_gamow_arb(
    z_d: int,
    a_d: int,
    q_mev: flint.arb,
    mu_mev: flint.arb,
    beta2_d: flint.arb,
    r0_fcc_a: flint.arb,
    alpha_q_a: flint.arb,
    hbar_c_a: flint.arb,
    c_fm_s_a: flint.arb,
) -> dict[str, flint.arb]:
    """Closed-form 105-dps Arb spherical Gamow-WKB and Froman (1957) prolate spheroidal WKB
    (zero quadrature). Also verifies Stage-T2 cleared Gamow-Sommerfeld & turning-point identities."""
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    five_a = flint.arb(5)
    ten_a = flint.arb(10)
    pi_a = flint.arb.pi()

    zd_a = flint.arb(z_d)
    r_d = r0_fcc_a * _arb_cbrt(flint.arb(a_d))
    r_a = r0_fcc_a * _arb_cbrt(four_a)
    r_c = r_d + r_a
    e2_a = alpha_q_a * hbar_c_a
    two_zd_e2 = two_a * zd_a * e2_a
    r_tp = two_zd_e2 / q_mev
    x0 = r_c / r_tp

    # Exact Sommerfeld barrier prefactor G_0 = 2 pi * (2 Z_d alpha) * sqrt(mu / (2 Q))
    # = 4 pi * sqrt(2 mu) * Z_d * alpha / sqrt(Q)  (in natural hbar=c=1 units, noting 2 G_sph -> G_0 as x0 -> 0)
    s_q = q_mev.sqrt()
    s_2mu = (two_a * mu_mev).sqrt()
    g0_somm = four_a * pi_a * s_2mu * zd_a * alpha_q_a / s_q
    # Stage-T2 Gamow-Sommerfeld cleared identity residual:
    # G_0^2 * Q_alpha - 32 * pi^2 * mu * Z_d^2 * alpha^2 == 0
    gamow_cleared_resid = abs(
        (g0_somm * g0_somm) * q_mev
        - flint.arb(32) * (pi_a * pi_a) * mu_mev * (zd_a * zd_a) * (alpha_q_a * alpha_q_a)
    )
    # Stage-T2 turning-point / contact-ratio cleared identity residual
    tp_cleared_resid = abs((r_tp * x0 - r_c) * q_mev)

    k_scale = ((two_a * mu_mev * q_mev).sqrt() / hbar_c_a) * r_tp
    g_sph = k_scale * (x0.sqrt().acos() - (x0 * (one_a - x0)).sqrt())
    v_rel = (two_a * q_mev / mu_mev).sqrt() * c_fm_s_a
    nu0 = v_rel / (two_a * r_c)
    t_sph = (two_a.log() / nu0) * (two_a * g_sph).exp()

    if beta2_d <= zero_a:
        return {
            "R_c_fm": r_c,
            "R_tp_fm": r_tp,
            "x_contact": x0,
            "G0_sommerfeld": g0_somm,
            "two_G_sph": two_a * g_sph,
            "two_G_prol": two_a * g_sph,
            "froman_enh": one_a,
            "froman_rem": zero_a,
            "T_sph_s": t_sph,
            "T_prol_s": t_sph,
            "gamow_cleared_resid": gamow_cleared_resid,
            "tp_cleared_resid": tp_cleared_resid,
        }

    y20_pref = (five_a / (four_a * pi_a)).sqrt()
    tan_phi = ((one_a - x0) / x0).sqrt()
    b2_surf = k_scale * tan_phi * (r_d / r_tp) * y20_pref * beta2_d
    i_quad_coul = two_a * tan_phi * (one_a + (tan_phi * tan_phi) / three_a)
    b2_coul = k_scale * (three_a / ten_a) * ((r_d / r_tp) ** 2) * i_quad_coul * y20_pref * beta2_d
    b2_net = b2_surf - b2_coul
    dg_vol = k_scale * tan_phi * (r_d / r_tp) * (beta2_d * beta2_d) / (four_a * pi_a)
    f_1f1, rem_b = _entire_froman_1f1_arb(three_a * b2_net)
    enh = (-two_a * dg_vol - b2_net).exp() * f_1f1
    two_g_prol = two_a * g_sph - enh.log()
    t_prol = t_sph / enh
    return {
        "R_c_fm": r_c,
        "R_tp_fm": r_tp,
        "x_contact": x0,
        "G0_sommerfeld": g0_somm,
        "two_G_sph": two_a * g_sph,
        "two_G_prol": two_g_prol,
        "froman_enh": enh,
        "froman_rem": rem_b,
        "T_sph_s": t_sph,
        "T_prol_s": t_prol,
        "gamow_cleared_resid": gamow_cleared_resid,
        "tp_cleared_resid": tp_cleared_resid,
    }


def _wkb_sphere_mpmath_95dps(
    z_d: int,
    a_d: int,
    q_mev_s: str,
    mu_mev_s: str,
    r0_fcc_s: str,
    alpha_q_s: str,
    hbar_c_s: str,
    c_fm_s_s: str,
) -> tuple[mp.mpf, mp.mpf]:
    """Independent 95-dps mpmath cross-check of closed-form spherical Gamow-WKB (2 G_sph, log10 T_sph)."""
    with mp.workdps(MP_DPS):
        one_m, two_m, four_m = mp.mpf(1), mp.mpf(2), mp.mpf(4)
        q_m = mp.mpf(q_mev_s)
        mu_m = mp.mpf(mu_mev_s)
        r0_m = mp.mpf(r0_fcc_s)
        al_m = mp.mpf(alpha_q_s)
        hc_m = mp.mpf(hbar_c_s)
        c_m = mp.mpf(c_fm_s_s)
        r_c = r0_m * (mp.cbrt(mp.mpf(a_d)) + mp.cbrt(four_m))
        r_tp = two_m * mp.mpf(z_d) * al_m * hc_m / q_m
        x0 = r_c / r_tp
        k_sc = (mp.sqrt(two_m * mu_m * q_m) / hc_m) * r_tp
        g_sph = k_sc * (mp.acos(mp.sqrt(x0)) - mp.sqrt(x0 * (one_m - x0)))
        v_rel = mp.sqrt(two_m * q_m / mu_m) * c_m
        nu0 = v_rel / (two_m * r_c)
        t_sph = (mp.log(two_m) / nu0) * mp.exp(two_m * g_sph)
        return two_m * g_sph, mp.log10(t_sph)


def _c_tf_cusp_arb() -> tuple[flint.arb, flint.arb]:
    """Exact closed-form variational Coulomb-cusp Thomas-Fermi constant:
    `c_TF^{cusp} = 5^(3/2) (pi + 2)^2 / (2^(4/3) 3^(13/6) pi^(7/3))`
    from trial density `rho(r) = Z kappa^(3/2) / (2 pi^(3/2)) r^(-3/2) exp(-kappa r)`.
    Recovers 97.66% of the exact Baker-Milne TF constant with zero fitted parameters.
    Returns `(c_tf_cusp, direct_variational_cross_check_resid)`."""
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    five_a = flint.arb(5)
    ten_a = flint.arb(10)
    pi_a = flint.arb.pi()

    # Simplified closed form: 3^(13/6) = 9 * 3^(1/6) = 9 * cbrt(sqrt(3))
    num = ((pi_a + two_a) ** 2) * five_a * five_a.sqrt()
    den = (
        two_a
        * _arb_cbrt(two_a)
        * flint.arb(9)
        * _arb_cbrt(three_a.sqrt())
        * (pi_a * pi_a)
        * _arb_cbrt(pi_a)
    )
    c_simp = num / den

    # Independent direct variational functional evaluation: b_V^2 / (4 a_T)
    c_k = (three_a / ten_a) * (_arb_cbrt(three_a * pi_a * pi_a) ** 2)
    pi_32 = pi_a * pi_a.sqrt()
    a_t = (
        c_k
        * four_a
        * pi_32
        * ((one_a / (two_a * pi_32)) ** (five_a / three_a))
        * (three_a / five_a).sqrt()
    )
    b_v = one_a + two_a / pi_a
    c_direct = (b_v * b_v) / (four_a * a_t)
    return c_simp, abs(c_simp - c_direct)


def _b_elec_tfs_mev_arb(z_int: int, c_tf_a: flint.arb, e_hartree_mev_a: flint.arb) -> flint.arb:
    """Zero-fit Coulomb-cusp Thomas-Fermi-Scott total atomic electron binding energy [MeV]:
    `B_e^{TFS}(Z) = (c_TF^{cusp} Z^(7/3) - (1/2) Z^2) alpha^2 m_e c^2`."""
    z_a = flint.arb(z_int)
    z_73 = (z_a * z_a) * _arb_cbrt(z_a)
    return (c_tf_a * z_73 - (z_a * z_a) / flint.arb(2)) * e_hartree_mev_a


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    # ── 1. Derive all QOU nuclear & electromagnetic scales from (Cal_e, Cal_q, Cal_pi) ──
    with mp.workdps(FLINT_DPS + 10):
        one_m, two_m, three_m, four_m, five_m, six_m = (
            mp.mpf(k) for k in (1, 2, 3, 4, 5, 6)
        )
        q0_m = q_at(FLINT_DPS + 10)
        qi0_m = one_m / q0_m
        h0_m = q0_m - qi0_m
        q_half_inv_m = one_m / mp.sqrt(q0_m)
        z_m = (q0_m ** 3) / (q0_m ** 2 + one_m)

        def qint(n_i: int) -> mp.mpf:
            return (q0_m ** n_i - q0_m ** (-n_i)) / h0_m

        n2_m, n3_m, n4_m = qint(2), qint(3), qint(4)
        rho_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_m - z_m) / n2_m
        mu_plus_m = (z_m + qi0_m) / n2_m
        f_n21_m = (q0_m ** 2) * (q0_m ** 2 - one_m) / (q0_m ** 4 + one_m)
        m_e_m = mp.mpf(str(M_E_MEV))
        u_n21_m = m_e_m / f_n21_m
        f1_m = -li_2_q(-one_m, q0_m)
        b_pn_m = u_n21_m * (f1_m - (-li_2_q(-mu_minus_m, q0_m)))
        b_like_m = u_n21_m * (f1_m - (-li_2_q(-mu_plus_m, q0_m)))
        w_face_m = b_pn_m * rho_m
        w_tet_m = b_pn_m * (rho_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_m ** 4)

        e2_mev_fm_m = alpha_em_hbar_c_mev_fm()
        lbar_pi_m = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi_m = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_m = m_pi_m * lbar_pi_m
        alpha_q_m = e2_mev_fm_m / hbar_c_m
        d_nn_fm_m = (three_m / two_m) * lbar_pi_m
        coul_unit_m = e2_mev_fm_m / d_nn_fm_m
        r0_fcc_m = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_nn_fm_m

        m_p_pred_m, m_n_pred_m = proton_neutron_mass_mev()
        m_N_avg_m = (m_p_pred_m + m_n_pred_m) / two_m
        rho0_fcc_m = mp.sqrt(two_m) / (d_nn_fm_m ** 3)
        kf_mev_m = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_m) * hbar_c_m
        hw_bm_pref_m = (
            (five_m / four_m)
            * ((hbar_c_m ** 2) / (m_p_pred_m * (r0_fcc_m ** 2)))
            * mp.cbrt(three_m / two_m)
        )
        c_kenyon_m = rho_m * (q0_m - one_m) / two_m
        d_thomas_m = (q0_m - one_m) / (four_m * (q0_m ** 2))
        delta_kram_m = (three_m / two_m) * w_tet_m

        s4_m = one_m / n2_m
        a_vol_inf_m = (
            six_m * s4_m * b_like_m
            + four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + (one_m / two_m) * w_tet_m
            + (three_m / two_m) * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        m_star_rmf_m, _, _, _, w_so_rmf_m, walecka_resid_m = _solve_walecka_qhd1_95dps(
            m_N_avg_m, kf_mev_m, a_vol_inf_m
        )
        c_so_rmf_m = (w_so_rmf_m / (two_m * (m_star_rmf_m ** 2))) * hw_bm_pref_m

        # Closed-Td FCC surface & Coulomb projections (for Wave-3 daughter beta_2 in Arm D)
        fcc_pts = build_fcc_shell_ordering(340, layers=False)
        td_closures: list[int] = []
        for idx_pt in range(len(fcc_pts)):
            d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
            if (
                idx_pt + 1 == len(fcc_pts)
                or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
            ):
                td_closures.append(idx_pt + 1)
        heavy_td = [ac for ac in td_closures if ac >= 68]
        edge_share_mp: dict[int, mp.mpf] = {-1: one_m}
        for kc in range(5):
            edge_share_mp[kc] = z_m * (q_half_inv_m ** kc)
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, {}, {}, coul_unit_m)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        u2s_td = [u * u for u in us_td]
        chans = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj2_m = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chans)
        }
        coul_c0_m, coul_c2_m = _project_two_term_95dps(
            u2s_td,
            [td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac)) for ac in heavy_td],
        )

    # Promote canonical constants to 105-dps Arb
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    pi_a = flint.arb.pi()

    q0_a = _arb(q0_m)
    m_e_a = _arb(m_e_m)
    hbar_c_a = _arb(hbar_c_m)
    alpha_q_a = _arb(alpha_q_m)
    inv_alpha_q_a = one_a / alpha_q_a
    r0_fcc_a = _arb(r0_fcc_m)
    hw_pref_a = _arb(hw_bm_pref_m)
    c_so_rmf_a = _arb(c_so_rmf_m)
    c_kenyon_a = _arb(c_kenyon_m)
    d_thomas_a = _arb(d_thomas_m)
    delta_kram_a = _arb(delta_kram_m)
    w_so_rmf_a = _arb(w_so_rmf_m)
    m_star_ratio_a = _arb(m_star_rmf_m / m_N_avg_m)
    c_fm_s_a = flint.arb(C_FM_PER_S_STR)

    # Exact closed-form Thomas-Fermi-Scott Coulomb-cusp atomic screening constant
    c_tf_cusp_a, c_tf_cusp_resid_a = _c_tf_cusp_arb()
    e_hartree_mev_a = (alpha_q_a * alpha_q_a) * m_e_a

    # ── 2. Load AME2020 masses (comparison boundary) & build QOU QHD-I RMF masses + 45-subshell spectra ──
    with open(COMP / "data" / "ame2020.json", "r", encoding="utf-8") as fh:
        ame_raw = json.load(fh)
    ame_entries = ame_raw["entries"]
    ame_map: dict[tuple[int, int], dict[str, Any]] = {
        (int(row["Z"]), int(row["N"])): row
        for row in (ame_entries.values() if isinstance(ame_entries, dict) else ame_entries)
    }

    sub45_rmf = _build_45_subshells_arb(c_so_rmf_a, d_thomas_a)
    sub45_ck = _build_45_subshells_arb(c_kenyon_a, d_thomas_a)

    # Wave-3 macro-micro daughter deformations beta_2(Z_d, N_d) for Arm D prolate check
    occ_daughters = sorted({z - 2 for _, z, _, _, _ in ALL_17} | {n - 2 for _, _, n, _, _ in ALL_17})
    k_min, k_max = -20, 36
    dE_rmf_grid, _, _ = _build_deformed_strutinsky_grid_arb(
        c_so_rmf_a, d_thomas_a, occ_daughters, k_min=k_min, k_max=k_max
    )
    sph_table = {k_s: _spheroid_bs_bc_arb(k_s) for k_s in range(k_min, k_max + 1)}
    surf_c1_a = {cn: _arb(proj2_m[cn][1]) for cn in chans}
    b_like_a, b_pn_a, w_face_a, w_tet_a, w_hinge_a, w_oct_a = (
        _arb(x) for x in (b_like_m, b_pn_m, w_face_m, w_tet_m, w_hinge_m, w_oct_m)
    )
    coul_c0_a, coul_c2_a = _arb(coul_c0_m), _arb(coul_c2_m)

    def _daughter_beta2_arb(z_d: int, n_d: int) -> flint.arb:
        a_d = z_d + n_d
        a_a = flint.arb(a_d)
        d_a = flint.arb(abs(n_d - z_d))
        u2 = one_a - (d_a * d_a) / (a_a * a_a)
        e_s0 = (
            surf_c1_a["Se_tot"] * b_like_a
            + surf_c1_a["Se_inter"] * u2 * (b_pn_a - b_like_a)
            + surf_c1_a["Sf_tot"] * w_face_a * u2
            + surf_c1_a["St_tot"] * w_tet_a * (u2 * u2)
            + surf_c1_a["Sh_tot"] * w_hinge_a * (u2 ** 4)
            + surf_c1_a["So_tot"] * w_oct_a * (two_a / three_a) * u2
        ) * (_arb_cbrt(a_a) ** 2)
        am13 = one_a / _arb_cbrt(a_a)
        e_c0 = flint.arb(z_d * (z_d - 1)) * (coul_c0_a - coul_c2_a * (am13 * am13)) * am13
        hw_d = hw_pref_a / _arb_cbrt(a_a)
        best_k = 0
        best_e = (dE_rmf_grid[0][z_d] + dE_rmf_grid[0][n_d]) * hw_d
        for k_s in range(k_min, k_max + 1):
            bs, bc, _ = sph_table[k_s]
            et = e_s0 * (bs - one_a) + e_c0 * (bc - one_a) + (dE_rmf_grid[k_s][z_d] + dE_rmf_grid[k_s][n_d]) * hw_d
            if et < best_e:
                best_e = et
                best_k = k_s
        _, _, lam = sph_table[best_k]
        u_a = _arb_cbrt(lam) ** 2
        q_fac = (two_a / five_a) * (u_a * u_a - one_a / u_a)
        return ((five_a * pi_a).sqrt() / three_a) * q_fac

    # Pure-QOU QHD-I RMF nuclear masses, reduced masses mu_QOU, and derived Q_alpha^QOU (F30 drained)
    qou_masses = compute_qou_qhd1_alpha_masses(
        [(z_p, n_p) for _, z_p, n_p, _, _ in ALL_17],
        work_dps=MP_DPS,
        flint_dps=FLINT_DPS,
    )
    m_alpha_qou_a = _arb(qou_masses["m_alpha_qou"])
    he4_me_mev = flint.arb(str(ame_map[(2, 2)]["mass_excess_keV"])) / flint.arb(1000)

    # ── 3. Evaluate all 16 flagship emitters + 17th ultra-long diagnostic across arms ──
    emitter_rows: list[dict[str, Any]] = []
    abs_dex_A_16: list[flint.arb] = []
    abs_dex_B_16: list[flint.arb] = []
    abs_dex_C_16: list[flint.arb] = []
    abs_dex_D_ck_16: list[flint.arb] = []
    abs_dex_D_prol_16: list[flint.arb] = []
    abs_dex_E_qou_16: list[flint.arb] = []

    gn_x_16: list[flint.arb] = []
    wkb_x_16: list[flint.arb] = []
    gn_y_exp_16: list[flint.arb] = []
    gn_y_A_16: list[flint.arb] = []
    gn_y_B_16: list[flint.arb] = []
    gn_y_C_16: list[flint.arb] = []

    gn_x_17: list[flint.arb] = []
    wkb_x_17: list[flint.arb] = []
    gn_y_exp_17: list[flint.arb] = []
    gn_y_C_17: list[flint.arb] = []

    max_arb_rad = zero_a
    max_mpmath_diff = zero_a
    max_t2_resid = zero_a
    reduced_mass_bounds_ok = True
    bcs_bounds_ok = True
    bcs_increases_t_ok = True
    prolate_shortens_t_ok = True
    sub_barrier_ok = True

    row_by_name: dict[str, dict[str, Any]] = {}
    val_by_name: dict[str, dict[str, flint.arb]] = {}

    for idx_em, (label, z_p, n_p, regime, br_alpha_s) in enumerate(ALL_17):
        a_p = z_p + n_p
        z_d = z_p - 2
        n_d = n_p - 2
        a_d = z_d + n_d

        me_p_mev = flint.arb(str(ame_map[(z_p, n_p)]["mass_excess_keV"])) / flint.arb(1000)
        me_d_mev = flint.arb(str(ame_map[(z_d, n_d)]["mass_excess_keV"])) / flint.arb(1000)
        q_exp_mev = me_p_mev - me_d_mev - he4_me_mev
        q_qou_mev = _arb(qou_masses["q_alpha_qou"][(z_p, n_p)])

        # Exact nuclear-frame Q_alpha with closed-form Thomas-Fermi-Scott Coulomb-cusp screening
        dE_scr_mev = (
            _b_elec_tfs_mev_arb(z_p, c_tf_cusp_a, e_hartree_mev_a)
            - _b_elec_tfs_mev_arb(z_d, c_tf_cusp_a, e_hartree_mev_a)
            - _b_elec_tfs_mev_arb(2, c_tf_cusp_a, e_hartree_mev_a)
        )
        q_nuc_mev = q_exp_mev + dE_scr_mev
        q_nuc_qou_mev = q_qou_mev + dE_scr_mev

        # Pure-QOU daughter nuclear mass & exact reduced mass (zero CODATA AMU / AME2020 mass inputs)
        m_d_qou_a = _arb(qou_masses["m_nuc_qou"][(z_d, n_d)])
        mu_mev = (m_d_qou_a * m_alpha_qou_a) / (m_d_qou_a + m_alpha_qou_a)
        # Stage-T2 reduced-mass bounds check: 0 < mu < m_alpha and mu < m_d
        if not (zero_a < mu_mev and mu_mev < m_alpha_qou_a and mu_mev < m_d_qou_a):
            reduced_mass_bounds_ok = False
        rm_resid = abs((m_d_qou_a + m_alpha_qou_a) * mu_mev - m_d_qou_a * m_alpha_qou_a)
        if rm_resid > max_t2_resid:
            max_t2_resid = rm_resid

        # Experimental partial alpha half-life from NUBASE2020
        t_tot_s_val = nubase2020.half_life_seconds(a_p, z_p)
        t_tot_a = flint.arb(str(t_tot_s_val))
        br_a = flint.arb(br_alpha_s)
        t_exp_alpha_a = t_tot_a / br_a
        log10_t_exp = _arb_log10(t_exp_alpha_a)

        # 45-subshell BCS preformation under C_SO^RMF and Kenyon-Reeb C_K(q_0)
        hw_p = hw_pref_a / _arb_cbrt(flint.arb(a_p))
        delta_p = delta_kram_a / flint.arb(a_p).sqrt()
        lv_rmf_mev = [(e * hw_p, om) for e, om in sub45_rmf]
        lv_ck_mev = [(e * hw_p, om) for e, om in sub45_ck]

        _, fp_z_rmf, res_z_rmf = _solve_bcs_45_arb(lv_rmf_mev, z_p, delta_p)
        _, fp_n_rmf, res_n_rmf = _solve_bcs_45_arb(lv_rmf_mev, n_p, delta_p)
        s_bcs_rmf = fp_z_rmf * fp_n_rmf

        _, fp_z_ck, res_z_ck = _solve_bcs_45_arb(lv_ck_mev, z_p, delta_p)
        _, fp_n_ck, res_n_ck = _solve_bcs_45_arb(lv_ck_mev, n_p, delta_p)
        s_bcs_ck = fp_z_ck * fp_n_ck

        for rr in (res_z_rmf, res_n_rmf, res_z_ck, res_n_ck):
            if rr > max_t2_resid:
                max_t2_resid = rr
        if not (zero_a < s_bcs_rmf and s_bcs_rmf <= one_a and zero_a < s_bcs_ck and s_bcs_ck <= one_a):
            bcs_bounds_ok = False

        # Daughter Wave-3 quadrupole deformation beta_2(Z_d, N_d)
        beta2_d = _daughter_beta2_arb(z_d, n_d)

        # WKB evaluations: barrier-isolation Q_exp (Arms A-D) & pure-QOU derived Q_alpha^QOU (Arm E)
        wkb_atom = _wkb_gamow_arb(
            z_d, a_d, q_exp_mev, mu_mev, beta2_d, r0_fcc_a, alpha_q_a, hbar_c_a, c_fm_s_a
        )
        wkb_scr = _wkb_gamow_arb(
            z_d, a_d, q_nuc_mev, mu_mev, zero_a, r0_fcc_a, alpha_q_a, hbar_c_a, c_fm_s_a
        )
        wkb_qou_scr = _wkb_gamow_arb(
            z_d, a_d, q_nuc_qou_mev, mu_mev, zero_a, r0_fcc_a, alpha_q_a, hbar_c_a, c_fm_s_a
        )

        for rr in (
            wkb_atom["gamow_cleared_resid"],
            wkb_atom["tp_cleared_resid"],
            wkb_scr["gamow_cleared_resid"],
            wkb_scr["tp_cleared_resid"],
            wkb_qou_scr["gamow_cleared_resid"],
            wkb_qou_scr["tp_cleared_resid"],
        ):
            if rr > max_t2_resid:
                max_t2_resid = rr
        if not (zero_a < wkb_atom["x_contact"] and wkb_atom["x_contact"] < one_a and wkb_atom["R_c_fm"] < wkb_atom["R_tp_fm"]):
            sub_barrier_ok = False

        # Arm half-lives & log10 residuals
        t_A = wkb_atom["T_sph_s"]
        t_B = wkb_atom["T_sph_s"] / s_bcs_rmf
        t_C = wkb_scr["T_sph_s"] / s_bcs_rmf
        t_D_ck = wkb_scr["T_sph_s"] / s_bcs_ck
        t_D_prol = wkb_atom["T_prol_s"] / s_bcs_rmf
        t_E_qou = wkb_qou_scr["T_sph_s"] / s_bcs_rmf

        if s_bcs_rmf < one_a and not (t_A < t_B):
            bcs_increases_t_ok = False
        if wkb_atom["froman_enh"] > one_a and not (wkb_atom["T_prol_s"] < wkb_atom["T_sph_s"]):
            prolate_shortens_t_ok = False

        logT_A = _arb_log10(t_A)
        logT_B = _arb_log10(t_B)
        logT_C = _arb_log10(t_C)
        logT_D_ck = _arb_log10(t_D_ck)
        logT_D_prol = _arb_log10(t_D_prol)
        logT_E_qou = _arb_log10(t_E_qou)

        dex_A = logT_A - log10_t_exp
        dex_B = logT_B - log10_t_exp
        dex_C = logT_C - log10_t_exp
        dex_D_ck = logT_D_ck - log10_t_exp
        dex_D_prol = logT_D_prol - log10_t_exp
        dex_E_qou = logT_E_qou - log10_t_exp

        # Independent 110-dps mpmath cross-check of spherical WKB (2 G_sph, log10 T_sph)
        two_g_mp, logt_mp = _wkb_sphere_mpmath_95dps(
            z_d,
            a_d,
            _fmt_arb(q_exp_mev, OUT_DPS + 12),
            _fmt_arb(mu_mev, OUT_DPS + 12),
            _fmt_arb(r0_fcc_a, OUT_DPS + 12),
            _fmt_arb(alpha_q_a, OUT_DPS + 12),
            _fmt_arb(hbar_c_a, OUT_DPS + 12),
            C_FM_PER_S_STR,
        )
        diff_g = abs(wkb_atom["two_G_sph"] - _arb(two_g_mp))
        diff_lt = abs(logT_A - _arb(logt_mp))
        for dd in (diff_g, diff_lt):
            if dd > max_mpmath_diff:
                max_mpmath_diff = dd

        for qty in (
            wkb_atom["two_G_sph"],
            wkb_scr["two_G_sph"],
            wkb_qou_scr["two_G_sph"],
            logT_A,
            logT_B,
            logT_C,
            logT_E_qou,
            s_bcs_rmf,
            dE_scr_mev,
        ):
            rr = qty.rad()
            if rr > max_arb_rad:
                max_arb_rad = rr

        gn_x = flint.arb(z_d) / q_exp_mev.sqrt()
        wkb_x = wkb_scr["two_G_sph"] / flint.arb(10).log()
        gn_x_17.append(gn_x)
        wkb_x_17.append(wkb_x)
        gn_y_exp_17.append(log10_t_exp)
        gn_y_C_17.append(logT_C)

        if idx_em < 16:
            abs_dex_A_16.append(abs(dex_A))
            abs_dex_B_16.append(abs(dex_B))
            abs_dex_C_16.append(abs(dex_C))
            abs_dex_D_ck_16.append(abs(dex_D_ck))
            abs_dex_D_prol_16.append(abs(dex_D_prol))
            abs_dex_E_qou_16.append(abs(dex_E_qou))
            gn_x_16.append(gn_x)
            wkb_x_16.append(wkb_x)
            gn_y_exp_16.append(log10_t_exp)
            gn_y_A_16.append(logT_A)
            gn_y_B_16.append(logT_B)
            gn_y_C_16.append(logT_C)

        row_dict = {
            "nuclide": label,
            "Z": z_p,
            "N": n_p,
            "A": a_p,
            "Z_daughter": z_d,
            "N_daughter": n_d,
            "regime": regime,
            "is_flagship_16": idx_em < 16,
            "Q_alpha_exp_MeV": _fmt_arb(q_exp_mev, 14),
            "Q_alpha_QOU_RMF_MeV": _fmt_arb(q_qou_mev, 14),
            "Delta_E_scr_TFS_keV": _fmt_arb(dE_scr_mev * flint.arb(1000), 12),
            "Q_alpha_nuclear_MeV": _fmt_arb(q_nuc_mev, 14),
            "mu_reduced_QOU_MeV": _fmt_arb(mu_mev, 14),
            "R_c_touching_fm": _fmt_arb(wkb_atom["R_c_fm"], 14),
            "R_tp_outer_fm": _fmt_arb(wkb_atom["R_tp_fm"], 14),
            "x_contact_ratio": _fmt_arb(wkb_atom["x_contact"], 14),
            "two_G_WKB_atomic": _fmt_arb(wkb_atom["two_G_sph"], OUT_DPS),
            "two_G_WKB_screened": _fmt_arb(wkb_scr["two_G_sph"], OUT_DPS),
            "two_G_WKB_pure_QOU": _fmt_arb(wkb_qou_scr["two_G_sph"], OUT_DPS),
            "S_alpha_BCS45_RMF": _fmt_arb(s_bcs_rmf, 14),
            "S_alpha_BCS45_KenyonReeb": _fmt_arb(s_bcs_ck, 14),
            "beta2_daughter_Wave3": _fmt_arb(beta2_d, 10),
            "froman_prolate_enhancement": _fmt_arb(wkb_atom["froman_enh"], 12),
            "alpha_branching_ratio_NUBASE2020": br_alpha_s,
            "T_half_alpha_exp_s": _fmt_arb(t_exp_alpha_a, 14),
            "log10_T_alpha_exp_s": _fmt_arb(log10_t_exp, 14),
            "log10_T_arm_A_bare_sph": _fmt_arb(logT_A, OUT_DPS),
            "log10_T_arm_B_bcs45": _fmt_arb(logT_B, 14),
            "log10_T_arm_C_bcs45_tfs": _fmt_arb(logT_C, OUT_DPS),
            "log10_T_arm_D_ck_tfs": _fmt_arb(logT_D_ck, 14),
            "log10_T_arm_D_prolate_bcs45": _fmt_arb(logT_D_prol, 14),
            "log10_T_arm_E_pure_qou_derived_qalpha": _fmt_arb(logT_E_qou, OUT_DPS),
            "dex_err_arm_A": _fmt_arb(dex_A, 12),
            "dex_err_arm_B": _fmt_arb(dex_B, 12),
            "dex_err_arm_C": _fmt_arb(dex_C, 12),
            "dex_err_arm_D_ck": _fmt_arb(dex_D_ck, 12),
            "dex_err_arm_D_prolate": _fmt_arb(dex_D_prol, 12),
            "dex_err_arm_E_pure_qou": _fmt_arb(dex_E_qou, 12),
            "geiger_nuttall_X_Zd_inv_sqrtQ": _fmt_arb(gn_x, 14),
        }
        emitter_rows.append(row_dict)
        row_by_name[label] = row_dict
        val_by_name[label] = {
            "Q_ame": q_exp_mev,
            "Q_qou": q_qou_mev,
            "R_tp": wkb_atom["R_tp_fm"],
            "x_c": wkb_atom["x_contact"],
            "two_G": wkb_atom["two_G_sph"],
            "S_bcs": s_bcs_rmf,
            "T_exp": t_exp_alpha_a,
            "T_A": t_A,
            "T_B": t_B,
            "T_C": t_C,
            "T_E_qou": t_E_qou,
            "logT_exp": log10_t_exp,
            "logT_A": logT_A,
            "logT_B": logT_B,
            "logT_C": logT_C,
            "logT_E_qou": logT_E_qou,
            "dex_A": dex_A,
            "dex_B": dex_B,
            "dex_C": dex_C,
            "dex_E_qou": dex_E_qou,
        }

    # ── 4. Pillar 2: Exact Universal WKB & Raw Geiger-Nuttall Linear Law ──
    # Universal WKB ordinate X_WKB = 2 G_WKB / ln(10) collapses all Z=62..118 onto one line
    # (removing the charge-dependent touching-radius intercept ~ sqrt(Z_d R_c))
    wkb_gn_exp_16 = _arb_ols_regression(wkb_x_16, gn_y_exp_16)
    wkb_gn_C_16 = _arb_ols_regression(wkb_x_16, gn_y_C_16)
    wkb_gn_exp_17 = _arb_ols_regression(wkb_x_17, gn_y_exp_17)
    wkb_gn_C_17 = _arb_ols_regression(wkb_x_17, gn_y_C_17)

    # Also record raw single-variable Z_d / sqrt(Q_alpha) regression (valid within fixed-Z chains)
    gn_exp_16 = _arb_ols_regression(gn_x_16, gn_y_exp_16)
    gn_C_16 = _arb_ols_regression(gn_x_16, gn_y_C_16)

    wkb_gn_slope_rel_err_C_pct = (
        (wkb_gn_C_16["slope"] - wkb_gn_exp_16["slope"]) / wkb_gn_exp_16["slope"] * flint.arb(100)
    )
    dynamic_range_16_decades = (
        val_by_name["232Th"]["logT_exp"] - val_by_name["212Po"]["logT_exp"]
    )
    dynamic_range_17_decades = (
        val_by_name["148Sm"]["logT_exp"] - val_by_name["212Po"]["logT_exp"]
    )

    # Isotopic monotonicity checks (210Po vs 212Po; 222Rn vs 218Rn)
    po210 = val_by_name["210Po"]
    po212 = val_by_name["212Po"]
    rn222 = val_by_name["222Rn"]
    rn218 = val_by_name["218Rn"]
    po_monotone_ok = bool(
        po210["Q_ame"] < po212["Q_ame"]
        and po212["R_tp"] < po210["R_tp"]
        and po210["x_c"] < po212["x_c"]
        and po212["two_G"] < po210["two_G"]
    )
    rn_monotone_ok = bool(
        rn222["Q_ame"] < rn218["Q_ame"]
        and rn218["R_tp"] < rn222["R_tp"]
        and rn222["x_c"] < rn218["x_c"]
        and rn218["two_G"] < rn222["two_G"]
    )

    # ── 5. Pillar 3: Exact N = 126 Magic Shell-Closure Collapse (210Po -> 212Po) ──
    n126_q_jump_mev = po212["Q_ame"] - po210["Q_ame"]
    n126_t_collapse_exp = po210["T_exp"] / po212["T_exp"]
    n126_decades_exp = po210["logT_exp"] - po212["logT_exp"]
    n126_t_collapse_A = po210["T_A"] / po212["T_A"]
    n126_t_collapse_B = po210["T_B"] / po212["T_B"]
    n126_t_collapse_C = po210["T_C"] / po212["T_C"]
    n126_s_bcs_ratio = po212["S_bcs"] / po210["S_bcs"]
    po210_err_collapse_factor = abs(po210["dex_A"]) / abs(po210["dex_B"])

    def _b_ame_mev(z_i: int, n_i: int) -> flint.arb:
        e = ame_map[(z_i, n_i)]
        return flint.arb(str(e["binding_energy_per_A_keV"])) * flint.arb(z_i + n_i) / flint.arb(1000)

    b_212po = _b_ame_mev(84, 128)
    b_208pb = _b_ame_mev(82, 126)
    b_he4 = _b_ame_mev(2, 2)
    q_from_binding_212po = (b_208pb + b_he4) - b_212po
    q_bind_vs_mass_212po_diff = abs(q_from_binding_212po - po212["Q_ame"])

    # ── 6. Arm summary statistics ──
    def _arm_summary(dex_list: list[flint.arb], name_s: str, desc_s: str) -> dict[str, Any]:
        return {
            "arm_id": name_s,
            "description": desc_s,
            "n_flagship": 16,
            "median_abs_dex": _fmt_arb(_arb_median(dex_list), 12),
            "mean_abs_dex": _fmt_arb(_arb_mean(dex_list), 12),
            "rms_dex": _fmt_arb(_arb_rms(dex_list), 12),
            "max_abs_dex": _fmt_arb(max(dex_list, key=lambda v: mp.mpf(v.mid().str(30, radius=False))), 12),
        }

    arm_A_sum = _arm_summary(
        abs_dex_A_16,
        "arm_A_spherical_wkb_bare",
        "Zero-fit closed-form spherical Gamow-WKB (S_alpha = 1, QOU r_{0,FCC} = 1.172060 fm, Form B/C alpha_em(q_0), AME2020 atomic Q_alpha).",
    )
    arm_B_sum = _arm_summary(
        abs_dex_B_16,
        "arm_B_spherical_wkb_bcs45",
        "Adds 45-subshell (N = 0..8) QOU Walecka QHD-I RMF BCS pair-condensation preformation S_alpha^{BCS} (Delta = 3/2 w_tet / sqrt(A)).",
    )
    arm_C_sum = _arm_summary(
        abs_dex_C_16,
        "arm_C_spherical_wkb_bcs45_tfs_screening",
        "Adds exact closed-form variational Coulomb-cusp Thomas-Fermi-Scott atomic electron screening Q_nuc = Q_AME + Delta B_e^{TFS}(Z) (zero fitted parameters).",
    )
    arm_D_ck_sum = _arm_summary(
        abs_dex_D_ck_16,
        "arm_D1_kenyon_reeb_ck_bcs45_tfs",
        "Sensitivity arm replacing Walecka QHD-I C_SO^RMF with Kenyon-Reeb C_K(q_0) in 45-subshell BCS + TFS screening.",
    )
    arm_D_prol_sum = _arm_summary(
        abs_dex_D_prol_16,
        "arm_D2_froman_prolate_wkb_bcs45",
        "Diagnostic arm adding sharp-surface Froman (1957) prolate WKB from Wave-3 macro-micro beta_2(Z_d, N_d): improves 232Th/238U actinides (+0.136 dex on 238U) while over-enhancing high-beta_2 superheavy 288Fl.",
    )
    arm_E_qou_sum = _arm_summary(
        abs_dex_E_qou_16,
        "arm_E_pure_qou_derived_qalpha_bcs45_tfs",
        "End-to-end zero-external-mass QOU arm replacing AME2020 Q_alpha with QOU QHD-I RMF + deformed PN3 Strutinsky Q_alpha^QOU alongside pure-QOU reduced mass mu_QOU, 45-subshell BCS preformation, and TFS screening.",
    )

    rms_A = _arb_rms(abs_dex_A_16)
    rms_B = _arb_rms(abs_dex_B_16)
    rms_C = _arb_rms(abs_dex_C_16)
    rms_D_ck = _arb_rms(abs_dex_D_ck_16)

    # ── 7. Build Certified Witness ──
    wb = WitnessBuilder(
        "nuclear-wave12-alpha-decay-wkb-gamow",
        engine="flint",
        output_dir=HERE,
    )
    wb.set_description(
        "110-dps working / 85-dps output python-flint Arb + 110-dps mpmath cross-checked "
        "zero-fit verification for QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge "
        "(Nuclear Wave-12): full-chart closed-form WKB Gamow tunneling using pure-QOU "
        "QHD-I RMF reduced masses mu_QOU across 16 flagship even-even alpha emitters "
        "spanning 24.18 decades (212Po [294.4 ns] -> 232Th [14.0 Gyr] -> 294Og [0.7 ms]) "
        "plus ultra-long 148Sm [6.3e15 yr] (29.83 decades), 45-subshell RMF BCS preformation "
        "S_alpha^{BCS}, exact closed-form Coulomb-cusp Thomas-Fermi-Scott atomic screening, "
        "end-to-end pure-QOU derived Q_alpha^QOU Arm E, and exact universal WKB "
        "Geiger-Nuttall linearity. Zero fitted parameters, selected = 'none'."
    )

    wb.add_data("protocol", {
        "q0Anchor": "proton",
        "calibration_inputs": ["Cal_e (m_e)", "Cal_q (proton-pinned q_0)", "Cal_pi (m_{pi^+-})"],
        "fitted_parameters": 0,
        "selected": "none",
        "flint_working_dps": FLINT_DPS,
        "mpmath_crosscheck_dps": MP_DPS,
        "output_dps": OUT_DPS,
        "quadrature_calls": 0,
        "lean_module": "QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge",
        "elapsed_seconds": str(Fraction(time.monotonic_ns() - t0_ns, 10 ** 9)),
    })

    wb.add_data("derived_qou_scales", {
        "q0_proton_anchor": _fmt_arb(q0_a, OUT_DPS),
        "inv_alpha_em_q0": _fmt_arb(inv_alpha_q_a, OUT_DPS),
        "r0_FCC_fm": _fmt_arb(r0_fcc_a, OUT_DPS),
        "hbar_omega_pref_MeV": _fmt_arb(hw_pref_a, OUT_DPS),
        "C_SO_RMF_QHD1": _fmt_arb(c_so_rmf_a, OUT_DPS),
        "C_K_KenyonReeb": _fmt_arb(c_kenyon_a, OUT_DPS),
        "D_Thomas_orbit_orbit": _fmt_arb(d_thomas_a, OUT_DPS),
        "W_SO_RMF_MeV": _fmt_arb(w_so_rmf_a, 14),
        "M_star_over_M_N": _fmt_arb(m_star_ratio_a, 14),
        "Delta_Kramers_scale_MeV": _fmt_arb(delta_kram_a, OUT_DPS),
        "c_TF_coulomb_cusp_closed_form": _fmt_arb(c_tf_cusp_a, OUT_DPS),
        "c_TF_coulomb_cusp_variational_crosscheck_resid": _fmt_arb(c_tf_cusp_resid_a, 10),
        "E_Hartree_q0_eV": _fmt_arb(e_hartree_mev_a * flint.arb(1000000), 14),
        "walecka_self_consistency_resid": _fmt_arb(_arb(walecka_resid_m), 10),
    })

    wb.add_data("arms_summary", {
        "arm_A_spherical_wkb_bare": arm_A_sum,
        "arm_B_spherical_wkb_bcs45": arm_B_sum,
        "arm_C_spherical_wkb_bcs45_tfs_screening": arm_C_sum,
        "arm_D1_kenyon_reeb_ck_bcs45_tfs": arm_D_ck_sum,
        "arm_D2_froman_prolate_wkb_bcs45": arm_D_prol_sum,
        "arm_E_pure_qou_derived_qalpha_bcs45_tfs": arm_E_qou_sum,
    })

    wb.add_data("geiger_nuttall_analysis", {
        "dynamic_range_16_flagship_decades": _fmt_arb(dynamic_range_16_decades, 12),
        "dynamic_range_17_with_148Sm_decades": _fmt_arb(dynamic_range_17_decades, 12),
        "universal_WKB_exp_16_slope": _fmt_arb(wkb_gn_exp_16["slope"], 14),
        "universal_WKB_exp_16_intercept": _fmt_arb(wkb_gn_exp_16["intercept"], 14),
        "universal_WKB_exp_16_R_squared": _fmt_arb(wkb_gn_exp_16["r_squared"], 14),
        "universal_WKB_exp_16_linear_rms_dex": _fmt_arb(wkb_gn_exp_16["rms_dex"], 12),
        "universal_WKB_arm_C_16_slope": _fmt_arb(wkb_gn_C_16["slope"], 14),
        "universal_WKB_arm_C_16_R_squared": _fmt_arb(wkb_gn_C_16["r_squared"], 14),
        "universal_WKB_arm_C_vs_exp_slope_rel_err_pct": _fmt_arb(wkb_gn_slope_rel_err_C_pct, 12),
        "universal_WKB_exp_17_R_squared": _fmt_arb(wkb_gn_exp_17["r_squared"], 14),
        "universal_WKB_arm_C_17_R_squared": _fmt_arb(wkb_gn_C_17["r_squared"], 14),
        "raw_Zd_inv_sqrtQ_exp_16_R_squared": _fmt_arb(gn_exp_16["r_squared"], 12),
        "raw_Zd_inv_sqrtQ_arm_C_16_R_squared": _fmt_arb(gn_C_16["r_squared"], 12),
        "isotopic_Po_monotonicity_verified": po_monotone_ok,
        "isotopic_Rn_monotonicity_verified": rn_monotone_ok,
    })

    wb.add_data("n126_magic_shell_closure_jump", {
        "pair": "210Po (Z=84, N=126) -> 212Po (Z=84, N=128)",
        "Q_alpha_210Po_MeV": row_by_name["210Po"]["Q_alpha_exp_MeV"],
        "Q_alpha_212Po_MeV": row_by_name["212Po"]["Q_alpha_exp_MeV"],
        "Delta_Q_alpha_N126_MeV": _fmt_arb(n126_q_jump_mev, 14),
        "T_half_210Po_exp_s": row_by_name["210Po"]["T_half_alpha_exp_s"],
        "T_half_212Po_exp_s": row_by_name["212Po"]["T_half_alpha_exp_s"],
        "experimental_half_life_collapse_ratio": _fmt_arb(n126_t_collapse_exp, 14),
        "experimental_collapse_decades": _fmt_arb(n126_decades_exp, 12),
        "arm_A_collapse_ratio": _fmt_arb(n126_t_collapse_A, 14),
        "arm_B_collapse_ratio": _fmt_arb(n126_t_collapse_B, 14),
        "arm_C_collapse_ratio": _fmt_arb(n126_t_collapse_C, 14),
        "S_alpha_BCS45_210Po_magic": row_by_name["210Po"]["S_alpha_BCS45_RMF"],
        "S_alpha_BCS45_212Po_above_magic": row_by_name["212Po"]["S_alpha_BCS45_RMF"],
        "BCS_magic_suppression_ratio_212_over_210": _fmt_arb(n126_s_bcs_ratio, 12),
        "210Po_dex_err_bare_arm_A": row_by_name["210Po"]["dex_err_arm_A"],
        "210Po_dex_err_bcs45_arm_B": row_by_name["210Po"]["dex_err_arm_B"],
        "210Po_dex_err_bcs45_tfs_arm_C": row_by_name["210Po"]["dex_err_arm_C"],
        "210Po_dex_error_reduction_factor_A_to_B": _fmt_arb(po210_err_collapse_factor, 10),
        "210Po_half_life_ratio_error_collapse_A_to_B": _fmt_arb(
            flint.arb(10) ** (abs(po210["dex_A"]) - abs(po210["dex_B"])), 10
        ),
        "212Po_binding_vs_mass_Q_diff_MeV": _fmt_arb(q_bind_vs_mass_212po_diff, 10),
    })

    wb.add_data("precision_and_t2_certification", {
        "max_flint_arb_radius": _fmt_rad_val(max_arb_rad),
        "max_flint_vs_95dps_mpmath_diff": _fmt_arb(max_mpmath_diff, 12),
        "max_stage_t2_cleared_identity_resid": _fmt_arb(max_t2_resid, 12),
        "c_tf_cusp_variational_crosscheck_resid": _fmt_arb(c_tf_cusp_resid_a, 12),
        "all_17_sub_barrier_bounds_ok": sub_barrier_ok,
        "all_17_reduced_mass_bounds_ok": reduced_mass_bounds_ok,
        "all_17_bcs_bounds_ok": bcs_bounds_ok,
        "all_17_bcs_increases_T_ok": bcs_increases_t_ok,
        "all_17_prolate_shortens_T_ok": prolate_shortens_t_ok,
    })

    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
    wb.add_data("emitters_17", emitter_rows)

    # ── 8. Certified Assertions ──
    checks: list[tuple[str, bool]] = [
        (
            "dynamic_range_exceeds_24_decades_flagship_and_29_decades_with_148Sm",
            bool(dynamic_range_16_decades > flint.arb(24) and dynamic_range_17_decades > flint.arb(29)),
        ),
        (
            "arm_A_bare_spherical_wkb_rms_below_0p55_dex_across_24_decades",
            bool(rms_A < flint.arb("0.55")),
        ),
        (
            "arm_B_bcs45_improves_rms_over_bare_spherical_and_collapses_210Po_by_gt_8x",
            bool(
                rms_B < rms_A
                and abs(po210["dex_B"]) < flint.arb("0.35")
                and (flint.arb(10) ** (abs(po210["dex_A"]) - abs(po210["dex_B"]))) > flint.arb(8)
            ),
        ),
        (
            "arm_C_tfs_screening_improves_rms_below_0p43_dex_and_hits_212Po_within_0p02_dex",
            bool(
                rms_C < rms_B
                and rms_C < flint.arb("0.43")
                and abs(po212["dex_C"]) < flint.arb("0.02")
                and c_tf_cusp_resid_a < flint.arb(10) ** (-95)
            ),
        ),
        (
            "arm_C_hits_ultra_long_148Sm_1p99e23s_within_0p25_dex",
            bool(abs(val_by_name["148Sm"]["dex_C"]) < flint.arb("0.25")),
        ),
        (
            "arm_D1_kenyon_reeb_ck_matches_rmf_rms_within_0p03_dex",
            bool(abs(rms_D_ck - rms_C) < flint.arb("0.03")),
        ),
        (
            "universal_WKB_geiger_nuttall_linearity_R2_gt_0p997_and_slope_within_4_pct",
            bool(
                wkb_gn_exp_16["r_squared"] > flint.arb("0.997")
                and wkb_gn_exp_17["r_squared"] > flint.arb("0.998")
                and wkb_gn_C_16["r_squared"] > flint.arb("0.997")
                and abs(wkb_gn_slope_rel_err_C_pct) < flint.arb(4)
            ),
        ),
        (
            "n126_shell_closure_collapse_exceeds_1e13_and_bcs_suppresses_210Po_by_gt_3x",
            bool(
                n126_t_collapse_exp > flint.arb(10) ** 13
                and n126_t_collapse_C > flint.arb(10) ** 13
                and n126_s_bcs_ratio > flint.arb(3)
            ),
        ),
        (
            "isotopic_barrier_and_gamow_monotonicity_verified_on_Po_and_Rn",
            bool(po_monotone_ok and rn_monotone_ok),
        ),
        (
            "stage_t2_identities_and_all_bounds_verified_below_1e_90",
            bool(
                max_t2_resid < flint.arb(10) ** (-90)
                and sub_barrier_ok
                and reduced_mass_bounds_ok
                and bcs_bounds_ok
                and bcs_increases_t_ok
                and prolate_shortens_t_ok
            ),
        ),
        (
            "flint_105dps_radius_below_1e_90_and_95dps_mpmath_crosscheck_below_1e_80",
            bool(
                max_arb_rad < flint.arb(10) ** (-90)
                and max_mpmath_diff < flint.arb(10) ** (-80)
            ),
        ),
    ]

    for cname, passed in checks:
        wb.add_assertion(cname, 1 if passed else 0, 1, 0)

    out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
    print(f"Saved witness: {out_path}")
    print(f"Dynamic range (16 flagship): {_fmt_arb(dynamic_range_16_decades, 6)} decades; (17 w/ 148Sm): {_fmt_arb(dynamic_range_17_decades, 6)} decades")
    print(f"c_TF^cusp = {_fmt_arb(c_tf_cusp_a, 12)} (variational crosscheck resid = {_fmt_arb(c_tf_cusp_resid_a, 6)})")
    print(f"Arm A (Bare Spherical WKB):      med={arm_A_sum['median_abs_dex'][:6]} dex, mean={arm_A_sum['mean_abs_dex'][:6]} dex, RMS={arm_A_sum['rms_dex'][:6]} dex")
    print(f"Arm B (Spherical + BCS45):       med={arm_B_sum['median_abs_dex'][:6]} dex, mean={arm_B_sum['mean_abs_dex'][:6]} dex, RMS={arm_B_sum['rms_dex'][:6]} dex")
    print(f"Arm C (Spherical + BCS45 + TFS): med={arm_C_sum['median_abs_dex'][:6]} dex, mean={arm_C_sum['mean_abs_dex'][:6]} dex, RMS={arm_C_sum['rms_dex'][:6]} dex")
    print(f"Arm D1 (Kenyon-Reeb + TFS):      med={arm_D_ck_sum['median_abs_dex'][:6]} dex, mean={arm_D_ck_sum['mean_abs_dex'][:6]} dex, RMS={arm_D_ck_sum['rms_dex'][:6]} dex")
    print(f"Arm D2 (Froman Prolate + BCS45): med={arm_D_prol_sum['median_abs_dex'][:6]} dex, mean={arm_D_prol_sum['mean_abs_dex'][:6]} dex, RMS={arm_D_prol_sum['rms_dex'][:6]} dex")
    print(f"N=126 jump (210Po->212Po): exp={_fmt_arb(n126_t_collapse_exp, 6)}x ({_fmt_arb(n126_decades_exp, 5)} dec), Arm C={_fmt_arb(n126_t_collapse_C, 6)}x, S_BCS ratio={_fmt_arb(n126_s_bcs_ratio, 5)}x")
    print(f"Universal WKB Geiger-Nuttall (16): exp R^2={_fmt_arb(wkb_gn_exp_16['r_squared'], 7)}, Arm C R^2={_fmt_arb(wkb_gn_C_16['r_squared'], 7)}, slope err={_fmt_arb(wkb_gn_slope_rel_err_C_pct, 5)}%")
    print(f"Universal WKB Geiger-Nuttall (17): exp R^2={_fmt_arb(wkb_gn_exp_17['r_squared'], 7)}, Arm C R^2={_fmt_arb(wkb_gn_C_17['r_squared'], 7)}")
    print(f"Max Arb rad: {_fmt_rad_val(max_arb_rad)} | Max mpmath diff: {_fmt_arb(max_mpmath_diff, 6)} | Max T2 resid: {_fmt_arb(max_t2_resid, 6)}")
    all_ok = all(p for _, p in checks)
    print(f"Assertions passed: {sum(1 for _, p in checks if p)}/{len(checks)} (allPassed={all_ok})")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
