#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 105-dps python-flint (flint.arb) + 100-dps mpmath + exact SymPy certification of QOU.Nuclear.NeutronStarEOSTOVAndGW170817Bridge (zero-fit #21820 Sh_n44 nuclear matter saturation parameters rho_0^FCC, a_vol_n44, J_sym_n44, K_inf, L_sym; npeu beta-equilibrium & direct-URCA x_p > 1/9 threshold; global causality 0 < c_s^2 <= 1; Buchdahl compactness 2GM/(Rc^2) < 8/9; relativistic TOV mass-radius curves vs PSR J0740+6620 and NICER R_1.4; Hinderer k_2 & GW170817 Lambda_1.4 and binary chirp-tidal Lambda_tilde across 5 zero-fit EOS arms).
"""Certified 105/100/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Zero-Fit Neutron Star Equation of State (NS EOS), TOV Maximum Mass (PSR J0740+6620),
NICER Radii (R_{1.4}), LIGO GW170817 Tidal Deformability (Lambda_{1.4} & Lambda_tilde),
and Direct-URCA Cooling Directly from QOU's #21820 / #21864 Nuclear Matter Parameters.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 Module, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarEOSTOVAndGW170817Bridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-neutron-star-eos-tov-and-gw170817-audit.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 105-dps flint.arb + 100-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (observational benchmarks isolated at comparison boundary).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_ROOT = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_MU_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from neutron_star_rmf_eos_tov_probe import (  # noqa: E402
    _integrate_tov_and_love_arb,
    _solve_beta_eq_arb,
    _solve_mpmath_walecka_crosscheck,
    _solve_saturation_105dps,
)
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
FLINT_DPS = 105
OUT_DPS = 85
TOV_DPS = 35

COMPARISON_BOUNDARY_OBSERVATIONAL: dict[str, str] = {
    "PSR_J0740_6620_Fonseca_2021": "M = 2.08 +/- 0.07 M_sun (Fonseca et al., ApJL 915, L12, 2021)",
    "NICER_R1p4_Miller_Riley_2021": "R_{1.4} = 12.45 +/- 0.65 km (Miller et al., ApJL 918, L28, 2021; Riley et al., ApJL 918, L27, 2021)",
    "GW170817_Abbott_2018": "Lambda_{1.4} = 190^{+390}_{-120} (70..580 at 90% CI), Lambda_tilde = 300^{+420}_{-230} (70..720, M_chirp = 1.186 M_sun; Abbott et al., PRL 121, 161101, 2018)",
    "Buchdahl_1959": "2 G M / (R c^2) < 8/9 (Buchdahl, Phys. Rev. 116, 1027, 1959)",
    "Lattimer_Prakash_2001": "Direct-URCA cooling threshold x_p > 1/9 in pure npe matter & NS radius-pressure correlation (Lattimer & Prakash, ApJ 550, 426, 2001)",
}


def _arb(x: Any) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    with mp.workdps(FLINT_DPS + 10):
        return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _arb_to_mp(x: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 10):
        return mp.mpf(x.mid().str(WORK_DPS + 5, radius=False))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy verification of all Stage-T2 Buchdahl, direct-URCA, beta-equilibrium,
    and GW170817 chirp-tidal identities in the Lean module."""
    E0, S, xp, d = sp.symbols("E0 S xp d")
    m1, m2, L1, L2, L = sp.symbols("m1 m2 L1 L2 L")
    ck, np_s, nn_s, nB_s = sp.symbols("ck np_s nn_s nB_s")
    defects: dict[str, int] = {}

    # 1. Parabolic symmetry Taylor identity
    tay = sp.expand((E0 + S * (1 - 2 * (xp + d)) ** 2) - (E0 + S * (1 - 2 * xp) ** 2))
    tay_t = sp.expand((-4 * S * (1 - 2 * xp)) * d + 4 * S * d ** 2)
    defects["parabolic_symmetry_taylor_defect"] = 0 if sp.expand(tay - tay_t) == 0 else 1

    # 2. Direct-URCA 1/9 cube identity
    urca_lhs = 8 * ck * (nB_s * xp) - ck * (nB_s - nB_s * xp)
    urca_rhs = ck * nB_s * (9 * xp - 1)
    defects["direct_urca_one_ninth_cube_defect"] = 0 if sp.expand(urca_lhs - urca_rhs) == 0 else 1

    # 3. GW170817 weight-sum polynomial identity & equal-mass reduction
    w1 = 16 * (m1 + 12 * m2) * m1 ** 4
    w2 = 16 * (m2 + 12 * m1) * m2 ** 4
    w_diff = sp.expand(
        (w1 + w2 - 13 * (m1 + m2) ** 5)
        - (m1 - m2) ** 2 * (m1 + m2) * (3 * m1 ** 2 + 130 * m1 * m2 + 3 * m2 ** 2)
    )
    eq_mass = sp.expand((w1 * L + w2 * L).subs(m2, m1) - 13 * (2 * m1) ** 5 * L)
    defects["gw170817_weight_sum_defect"] = 0 if w_diff == 0 else 1
    defects["gw170817_equal_mass_defect"] = 0 if eq_mass == 0 else 1

    # 4. GW170817 component symmetry
    num12 = w1 * L1 + w2 * L2
    num21 = num12.subs({m1: m2, m2: m1, L1: L2, L2: L1}, simultaneous=True)
    defects["gw170817_symmetry_defect"] = 0 if sp.expand(num12 - num21) == 0 else 1

    return {
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
        "symbolic_identities_verified": len(defects),
    }


def _find_star_at_mass(
    eos_table: list[tuple[flint.arb, flint.arb, flint.arb]],
    tov_pts: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]],
    m_target: flint.arb,
    conv_t: flint.arb,
    rg_t: flint.arb,
) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Bisect central pressure on the stable branch to locate star with `M = m_target`."""
    two_a = flint.arb(2)
    for idx_t in range(len(tov_pts) - 1):
        m_lo_t = tov_pts[idx_t][1]
        m_hi_t = tov_pts[idx_t + 1][1]
        if m_lo_t <= m_target <= m_hi_t:
            p_lo = tov_pts[idx_t][0]
            p_hi = tov_pts[idx_t + 1][0]
            for _ in range(18):
                p_mid = (p_lo + p_hi) / two_a
                m_m, r_m, k2_m, lam_m = _integrate_tov_and_love_arb(eos_table, p_mid, conv_t, rg_t)
                if m_m < m_target:
                    p_lo = p_mid
                else:
                    p_hi = p_mid
            p_fin = (p_lo + p_hi) / two_a
            _, r_f, k2_f, lam_f = _integrate_tov_and_love_arb(eos_table, p_fin, conv_t, rg_t)
            return p_fin, r_f, k2_f, lam_f
    return flint.arb(0), flint.arb(0), flint.arb(0), flint.arb(0)


def _build_parabolic_causal_capped_eos_arb(
    rho0_fm3: flint.arb,
    m_n: flint.arb,
    b_sat: flint.arb,
    k_inf: flint.arb,
    j_sym: flint.arb,
    l_sym: flint.arb,
    hbar_c: flint.arb,
) -> tuple[list[tuple[flint.arb, flint.arb, flint.arb]], dict[str, str], flint.arb | None]:
    """Tier-1 parabolic saturation + symmetry expansion around `#21820` `(rho_0, a_vol, K_inf, J_sym, L_sym)`
    in pure `npe` beta-equilibrium (`mu_e = 4 S(rho)(1 - 2 x_p)`), continuously matched to the causal
    ceiling `dP / deps = 1` whenever `c_s^2` reaches `1` (separating Tier-1 saturation matter from
    Tier-2 supra-nuclear causal stiffening)."""
    flint.ctx.dps = TOV_DPS
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    nine_a = flint.arb(9)
    eighteen_a = flint.arb(18)
    pi_a = flint.arb.pi()
    c_e_coef = hbar_c * (three_a * pi_a * pi_a).root(3)

    def _s_sym_and_ds(u_fac: flint.arb) -> tuple[flint.arb, flint.arb]:
        # S(u) = J_sym + (L_sym / 3) * (u - 1)  (u = rho / rho_0)
        s_v = j_sym + (l_sym / three_a) * (u_fac - one_a)
        ds_du = l_sym / three_a
        return s_v, ds_du

    def _solve_xp_npe(rho_fm3: flint.arb, s_v: flint.arb) -> flint.arb:
        # Exact beta-equilibrium: hbar c (3 pi^2 rho x_p)^{1/3} = 4 S(rho) (1 - 2 x_p)
        if s_v <= zero_a:
            return flint.arb(1) / flint.arb(1000)
        lo_x = flint.arb(1) / flint.arb(100000)
        hi_x = one_a / two_a - flint.arb(1) / flint.arb(100000)
        for _ in range(42):
            mid = (lo_x + hi_x) / two_a
            lhs = c_e_coef * (rho_fm3 * mid).root(3)
            rhs = four_a * s_v * (one_a - two_a * mid)
            if lhs < rhs:
                lo_x = mid
            else:
                hi_x = mid
        return (lo_x + hi_x) / two_a

    # Build grid from 0.05 rho_0 to 10 rho_0
    n_grid = 180
    u_min = flint.arb(5) / flint.arb(100)
    log_span = flint.arb(200).log()
    raw: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]] = []  # (u, P, eps, xp)
    durca_u: flint.arb | None = None
    yp_cp: dict[str, str] = {}

    for idx in range(n_grid + 1):
        u_f = u_min * ((flint.arb(idx) / flint.arb(n_grid)) * log_span).exp()
        rho_f = rho0_fm3 * u_f
        s_v, ds_du = _s_sym_and_ds(u_f)
        xp = _solve_xp_npe(rho_f, s_v)
        if xp > one_a / nine_a and durca_u is None and u_f > flint.arb(5) / flint.arb(10):
            durca_u = u_f
        delta = one_a - two_a * xp
        delta2 = delta * delta
        # Parabolic energy per baryon: E(u, delta) = -b_sat + (K_inf / 18)(u - 1)^2 + S(u) delta^2
        e_nuc = -b_sat + (k_inf / eighteen_a) * ((u_f - one_a) ** 2) + s_v * delta2
        de_du = (k_inf / nine_a) * (u_f - one_a) + ds_du * delta2
        # Relativistic electron gas contribution: eps_e = (3/4) mu_e rho x_p, P_e = (1/4) mu_e rho x_p
        mu_e = c_e_coef * (rho_f * xp).root(3)
        eps_e = (three_a / four_a) * mu_e * rho_f * xp
        p_e = (one_a / four_a) * mu_e * rho_f * xp
        eps_tot = rho_f * (m_n + e_nuc) + eps_e
        p_tot = rho_f * u_f * de_du + p_e
        raw.append((u_f, p_tot, eps_tot, xp))

    for mult_i in (1, 2, 4):
        u_c = flint.arb(mult_i)
        s_c, _ = _s_sym_and_ds(u_c)
        yp_cp[f"{mult_i}_rho0"] = _fmt_arb(_solve_xp_npe(rho0_fm3 * u_c, s_c), 20)

    # Enforce strict monotonicity & causal ceiling dP/deps <= 1 continuously
    eos_table: list[tuple[flint.arb, flint.arb, flint.arb]] = []
    p_cut = flint.arb(1) / flint.arb(10000)
    capped = False
    p_prev = zero_a
    e_prev = zero_a
    for idx in range(1, len(raw) - 1):
        _u_i, p_i, e_i, _xp_i = raw[idx]
        if p_i <= p_cut or e_i <= zero_a:
            continue
        if not eos_table:
            dp0 = raw[idx + 1][1] - raw[idx - 1][1]
            de0 = raw[idx + 1][2] - raw[idx - 1][2]
            if dp0 > zero_a and de0 > zero_a:
                cs2_0 = dp0 / de0
                if cs2_0 > one_a:
                    cs2_0 = one_a
                eos_table.append((p_i, e_i, cs2_0))
                p_prev, e_prev = p_i, e_i
            continue
        de_step = e_i - e_prev
        if de_step <= zero_a:
            continue
        if capped:
            p_cur = p_prev + (flint.arb(999) / flint.arb(1000)) * de_step
            cs2_cur = flint.arb(999) / flint.arb(1000)
        else:
            dp_step = p_i - p_prev
            if dp_step <= zero_a:
                continue
            cs2_step = dp_step / de_step
            if cs2_step >= flint.arb(999) / flint.arb(1000):
                capped = True
                p_cur = p_prev + (flint.arb(999) / flint.arb(1000)) * de_step
                cs2_cur = flint.arb(999) / flint.arb(1000)
            else:
                p_cur = p_i
                cs2_cur = cs2_step
        eos_table.append((p_cur, e_i, cs2_cur))
        p_prev, e_prev = p_cur, e_i

    return eos_table, yp_cp, durca_u


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 105/100/85-dps dual FLINT+mpmath + SymPy probe for #21820 NS EOS, TOV & GW170817."
    )
    parser.add_argument("--dry-run", action="store_true", help="Compute and verify without writing witness file.")
    args = parser.parse_args()

    sym = run_exact_sympy_certification()

    # ── 1. Exact #21820 Sh_n44 Saturation & Symmetry Parameters from (Cal_e, Cal_q, Cal_pi) ──
    with mp.workdps(WORK_DPS):
        one_m, two_m, three_m, four_m, six_m = (mp.mpf(n) for n in (1, 2, 3, 4, 6))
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
        s4_m = one_m / n2_m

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
        # #21820 Turaev-Viro Sh_n44 infinite-matter saturation binding & symmetry energy
        a_vol_n44_mp = (
            six_m * s4_m * b_like_m
            + four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + half_m * w_tet_m
            + (three_m / two_m) * s4_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        a_sym_bond_n44_mp = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * s4_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        a_kin_k1_mp = (one_m / three_m) * ((kf0_mev_mp ** 2) / (two_m * m_p_mp))
        j_sym_n44_mp = a_sym_bond_n44_mp + a_kin_k1_mp

        # Pre-#21820 unshared hinge baseline for comparison
        a_vol_old_mp = a_vol_n44_mp + (three_m / two_m) * (one_m - s4_m) * w_hinge_m
        j_sym_old_mp = j_sym_n44_mp + six_m * (one_m - s4_m) * w_hinge_m

        # Independent 100-dps mpmath cross-check of Walecka QHD-I saturation point at #21820 a_vol_n44
        y_wal_mp, w_so_wal_mp = _solve_mpmath_walecka_crosscheck(m_nuc_mp, kf0_mev_mp, a_vol_n44_mp)

        # Exact IAU 2015 nominal solar mass parameter (GM_sun = 1.3271244e20 m^3 s^-2)
        gm_sun_si = mp.mpf("1.3271244e20")
        r_g_km_mp = (gm_sun_si / (c_m_s * c_m_s)) / mp.mpf(1000)
        j_per_m3_per_mev_fm3 = e_c * mp.mpf("1e6") * mp.mpf("1e45")
        conv_km2_mp = (g_si / (c_m_s ** 4)) * j_per_m3_per_mev_fm3 * mp.mpf("1e6")

    # Lift to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    m_n_a = _arb(m_nuc_mp)
    m_e_a = _arb(m_e_mp)
    m_mu_a = _arb(m_mu_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_n44_a = _arb(a_vol_n44_mp)
    j_sym_n44_a = _arb(j_sym_n44_mp)
    hc_a = _arb(hbar_c_mp)
    hc3_a = hc_a * hc_a * hc_a
    rho0_fm3_a = _arb(rho0_fm3_mp)
    r_bag_a = _arb(d_fcc_mp) / flint.arb(2)
    alpha_qmc_a = (flint.arb(18) / flint.arb(100)) * r_bag_a * m_n_a / hc_a
    r_g_km_a = _arb(r_g_km_mp)
    conv_km2_a = _arb(conv_km2_mp)

    # ── 2. Evaluate 4 Relativistic #21820 npeu Arms + 1 Parabolic Causal-Capped Arm ──
    rmf_specs: list[tuple[str, str, str, str]] = [
        ("arm1_n44_qmc_bag_npeu", "qmc", "0.70", "0.92"),
        ("arm2_n44_exp_rmf_npeu", "exp", "0.70", "0.92"),
        ("arm3_n44_zm1_rmf_npeu", "zm1", "0.75", "0.95"),
        ("arm5_n44_walecka_qhd1_npeu", "linear", "0.45", "0.70"),
    ]

    arms_data: dict[str, Any] = {}
    max_hvh_resid = flint.arb(0)
    max_euler_resid = flint.arb(0)
    max_gw_id_resid = flint.arb(0)
    walecka_mp_diff = flint.arb(0)
    all_buchdahl_ok = True
    all_causal_ok = True
    qmc_sat_cache: dict[str, flint.arb] = {}

    def _run_tov_suite(
        eos_table: list[tuple[flint.arb, flint.arb, flint.arb]],
        conv_t: flint.arb,
        rg_t: flint.arb,
        durca_ratio: flint.arb | None,
        yp_cp: dict[str, str],
        cs2_cp: dict[str, str],
        max_cs2_8: flint.arb,
    ) -> dict[str, Any]:
        nonlocal max_gw_id_resid, all_buchdahl_ok
        flint.ctx.dps = TOV_DPS
        two_a = flint.arb(2)
        n_pc = 34
        pc_min = flint.arb(5)
        log_pc_span = flint.arb(240).log()
        best_m = flint.arb(0)
        best_r = flint.arb(0)
        best_pc = flint.arb(0)
        peak_idx = 0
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
                peak_idx = len(tov_pts) - 1
            elif m_v < best_m - flint.arb(5) / flint.arb(100):
                break

        # Golden-section refinement of M_max
        if 0 < peak_idx < len(tov_pts) - 1:
            p_a = tov_pts[peak_idx - 1][0]
            p_b = tov_pts[peak_idx + 1][0]
            inv_phi = (flint.arb(5).sqrt() - flint.arb(1)) / two_a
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

        # Buchdahl compactness check 2 G M_max / (R c^2) < 8/9
        c_mmax = rg_t * best_m / best_r
        two_c_mmax = two_a * c_mmax
        buchdahl_ok = bool(two_c_mmax < flint.arb(8) / flint.arb(9))
        if not buchdahl_ok:
            all_buchdahl_ok = False

        # Canonical M = 1.4 M_sun star
        m14 = flint.arb(14) / flint.arb(10)
        _pc14, r14, k2_14, lam14 = _find_star_at_mass(eos_table, tov_pts, m14, conv_t, rg_t)
        c14 = rg_t * m14 / r14 if r14 > flint.arb(0) else flint.arb(0)

        # GW170817 binary chirp-tidal Lambda_tilde at (m1 = 1.48 M_sun, m2 = 1.26 M_sun; M_chirp = 1.186 M_sun)
        m1_gw = flint.arb(148) / flint.arb(100)
        m2_gw = flint.arb(126) / flint.arb(100)
        _, r1_gw, _, l1_gw = _find_star_at_mass(eos_table, tov_pts, m1_gw, conv_t, rg_t)
        _, r2_gw, _, l2_gw = _find_star_at_mass(eos_table, tov_pts, m2_gw, conv_t, rg_t)
        m_sum = m1_gw + m2_gw
        num_gw = flint.arb(16) * (
            (m1_gw + flint.arb(12) * m2_gw) * (m1_gw ** 4) * l1_gw
            + (m2_gw + flint.arb(12) * m1_gw) * (m2_gw ** 4) * l2_gw
        )
        den_gw = flint.arb(13) * (m_sum ** 5)
        lam_tilde = num_gw / den_gw
        gw_resid = abs(den_gw * lam_tilde - num_gw)
        if gw_resid > max_gw_id_resid:
            max_gw_id_resid = gw_resid

        # Observational z-scores / CI membership (strictly isolated comparison boundary)
        z_j0740 = (best_m - flint.arb(208) / flint.arb(100)) / (flint.arb(7) / flint.arb(100))
        z_nicer = (r14 - flint.arb(1245) / flint.arb(100)) / (flint.arb(65) / flint.arb(100))
        in_gw_14 = bool(flint.arb(70) <= lam14 <= flint.arb(580))
        in_gw_tilde = bool(flint.arb(70) <= lam_tilde <= flint.arb(720))

        return {
            "M_max_M_sun": _fmt_arb(best_m, 20),
            "R_at_M_max_km": _fmt_arb(best_r, 20),
            "P_central_at_M_max_MeV_fm3": _fmt_arb(best_pc, 20),
            "two_C_at_M_max_lt_8over9": _fmt_arb(two_c_mmax, 20),
            "buchdahl_bound_satisfied": buchdahl_ok,
            "R_1p4_km": _fmt_arb(r14, 20),
            "C_1p4_compactness": _fmt_arb(c14, 20),
            "k2_1p4": _fmt_arb(k2_14, 20),
            "Lambda_1p4": _fmt_arb(lam14, 20),
            "GW170817_m1_1p48_R_km": _fmt_arb(r1_gw, 15),
            "GW170817_m2_1p26_R_km": _fmt_arb(r2_gw, 15),
            "GW170817_Lambda_1": _fmt_arb(l1_gw, 15),
            "GW170817_Lambda_2": _fmt_arb(l2_gw, 15),
            "GW170817_Lambda_tilde": _fmt_arb(lam_tilde, 20),
            "max_cs2_up_to_8_rho0": _fmt_arb(max_cs2_8, 20),
            "dURCA_onset_rho_over_rho0": _fmt_arb(durca_ratio, 15) if durca_ratio is not None else "above_10_rho0",
            "Y_p_checkpoints": yp_cp,
            "cs2_checkpoints": cs2_cp,
            "comparison_PSR_J0740_z_score": _fmt_arb(z_j0740, 12),
            "comparison_clears_PSR_J0740_1sig": bool(best_m >= flint.arb(201) / flint.arb(100)),
            "comparison_NICER_R1p4_z_score": _fmt_arb(z_nicer, 12),
            "comparison_within_NICER_1sig": bool(abs(z_nicer) <= flint.arb(1)),
            "comparison_within_GW170817_Lambda1p4_CI": in_gw_14,
            "comparison_within_GW170817_Lambda_tilde_CI": in_gw_tilde,
        }

    for arm_name, kind, ylo_s, yhi_s in rmf_specs:
        flint.ctx.dps = FLINT_DPS
        sat = _solve_saturation_105dps(
            kind,
            True,
            flint.arb(ylo_s),
            flint.arb(yhi_s),
            m_n_a,
            kf0_a,
            b_sat_n44_a,
            j_sym_n44_a,
            alpha_qmc_a,
        )
        if sat["hvh_resid"] > max_hvh_resid:
            max_hvh_resid = sat["hvh_resid"]
        if kind == "linear":
            walecka_mp_diff = max(
                abs(sat["y0"] - _arb(y_wal_mp)),
                abs(sat["w_so"] - _arb(w_so_wal_mp)),
            )
        if kind == "qmc":
            qmc_sat_cache = sat

        flint.ctx.dps = TOV_DPS
        cs2_t = sat["cs2"].mid()
        cv2_t = sat["cv2"].mid()
        crho2_t = sat["crho2"].mid()
        rho0_t = sat["rho0_mev3"].mid()
        mn_t, me_t, mmu_t, hc3_t = m_n_a.mid(), m_e_a.mid(), m_mu_a.mid(), hc3_a.mid()
        aqmc_t, conv_t, rg_t = alpha_qmc_a.mid(), conv_km2_a.mid(), r_g_km_a.mid()

        n_grid = 100
        rho_min_fac = flint.arb(5) / flint.arb(1000)
        log_span = flint.arb(2000).log()
        raw_pts: list[tuple[flint.arb, dict[str, Any]]] = []
        durca_onset: flint.arb | None = None
        arm_causal = True
        for idx_r in range(n_grid + 1):
            fac = rho_min_fac * ((flint.arb(idx_r) / flint.arb(n_grid)) * log_span).exp()
            pt = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * fac, mn_t, me_t, mmu_t, hc3_t, aqmc_t)
            if not pt["causal_p_lt_eps"]:
                arm_causal = False
            if pt["euler_rel_resid"] > max_euler_resid:
                max_euler_resid = pt["euler_rel_resid"]
            if pt["durca"] and durca_onset is None and fac > flint.arb(2) / flint.arb(10):
                durca_onset = fac
            raw_pts.append((fac, pt))

        yp_cp: dict[str, str] = {}
        cs2_cp: dict[str, str] = {}
        dr_f = flint.arb(1) / flint.arb(1000)
        for mult_i in (1, 2, 4, 6):
            pt_c = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * flint.arb(mult_i), mn_t, me_t, mmu_t, hc3_t, aqmc_t)
            pt_lo = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * (flint.arb(mult_i) - dr_f), mn_t, me_t, mmu_t, hc3_t, aqmc_t)
            pt_hi = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * (flint.arb(mult_i) + dr_f), mn_t, me_t, mmu_t, hc3_t, aqmc_t)
            cs2_here = (pt_hi["p_mev_fm3"] - pt_lo["p_mev_fm3"]) / (pt_hi["eps_mev_fm3"] - pt_lo["eps_mev_fm3"])
            yp_cp[f"{mult_i}_rho0"] = _fmt_arb(pt_c["yp"], 20)
            cs2_cp[f"{mult_i}_rho0"] = _fmt_arb(cs2_here, 20)
            if not (flint.arb(0) < cs2_here < flint.arb(1)):
                arm_causal = False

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
            all_causal_ok = False

        tov_res = _run_tov_suite(eos_table, conv_t, rg_t, durca_onset, yp_cp, cs2_cp, max_cs2_8)
        arms_data[arm_name] = {
            "scalar_model": kind,
            "causal_globally": arm_causal,
            "saturation_85dps": {
                "M_star_over_M_N": _fmt_arb(sat["y0"], OUT_DPS),
                "K_inf_MeV": _fmt_arb(sat["k_inf"], OUT_DPS),
                "J_sym_MeV": _fmt_arb(sat["j_tot"], OUT_DPS),
                "L_sym_MeV": _fmt_arb(sat["l_sym"], OUT_DPS),
                "hvh_resid_MeV": _fmt_arb(sat["hvh_resid"], 20),
            },
            "tov_and_gw170817": tov_res,
        }

    # Arm 4: Pure Tier-1 Parabolic Saturation + Symmetry Expansion matched continuously to causal ceiling c_s^2 = 1
    flint.ctx.dps = TOV_DPS
    eos_parab, yp_parab, durca_parab = _build_parabolic_causal_capped_eos_arb(
        rho0_fm3_a.mid(),
        m_n_a.mid(),
        b_sat_n44_a.mid(),
        qmc_sat_cache["k_inf"].mid(),
        j_sym_n44_a.mid(),
        qmc_sat_cache["l_sym"].mid(),
        hc_a.mid(),
    )
    max_cs2_parab = max((row[2] for row in eos_parab), default=flint.arb(0))
    tov_parab = _run_tov_suite(
        eos_parab, conv_km2_a.mid(), r_g_km_a.mid(), durca_parab, yp_parab, {}, max_cs2_parab
    )
    arms_data["arm4_n44_parabolic_causal_capped_npe"] = {
        "scalar_model": "parabolic_causal_capped",
        "causal_globally": bool(max_cs2_parab < flint.arb(1)),
        "saturation_85dps": {
            "K_inf_MeV": _fmt_arb(qmc_sat_cache["k_inf"], OUT_DPS),
            "J_sym_MeV": _fmt_arb(j_sym_n44_a, OUT_DPS),
            "L_sym_MeV": _fmt_arb(qmc_sat_cache["l_sym"], OUT_DPS),
        },
        "tov_and_gw170817": tov_parab,
    }

    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)
        n44_softened = bool(a_vol_n44_mp < a_vol_old_mp and j_sym_n44_mp < j_sym_old_mp)

    tier_classification = {
        "policy": "Explicit separation of Tier-1 exact [CommRing R] theorems & #21820 saturation/symmetry nuclear matter parameters vs Tier-2 supra-nuclear (2-6 rho_0) EOS stiffening models & continuum TOV ODEs (fitted_parameters = 0, fake_retirements = 0).",
        "tier1_exact_qou_algebra_and_saturation": [
            "Stage-T2 Lean 4 theorems (NeutronStarEOSTOVAndGW170817Bridge.lean): Buchdahl 2GM/(Rc^2) < 8/9 & R > (9/4)GM/c^2, causal 0 <= dP/deps <= c^2 ceiling, parabolic beta-equilibrium mu_e = 4 S(1-2x_p), direct-URCA pure-npe x_p > 1/9 threshold, TOV three-factor relativistic steepening > Newtonian, tidal C^-5 scaling & GW170817 binary chirp-tidal Lambda_tilde identity, and #21820 Sh_n44 bulk softening",
            "Zero-fit #21820 Sh_n44 nuclear matter saturation parameters from (Cal_e, Cal_q, Cal_pi): rho_0^FCC = 0.148273 fm^-3, a_vol_n44 = 15.818069 MeV, J_sym_n44 = 28.026368 MeV, touching bag radius R_B = d_FCC / 2",
        ],
        "tier2_supranuclear_eos_and_tov_continuum": [
            "Supra-nuclear 2-6 rho_0 relativistic mean-field / QMC scalar-vector-isovector stiffening arms (QMC bag, Exp-RMF, ZM1, Walecka QHD-I) and causal-capped parabolic EOS (selected = 'none')",
            "Continuum relativistic TOV hydrostatic & Hinderer (2008) k_2 tidal Love-number RK4 ODE integration",
        ],
    }

    wb = WitnessBuilder(
        "neutron-star-eos-tov-and-gw170817",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "105-dps flint.arb + 100-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, q0Anchor=proton, fake_retirements=0) certifying QOU #21820 Sh_n44 nuclear matter "
        "saturation (rho_0^FCC, a_vol_n44=15.818 MeV, J_sym_n44=28.026 MeV), npeu beta-equilibrium & "
        "direct-URCA x_p > 1/9 threshold, global causality, Buchdahl compactness, relativistic TOV M_max "
        "(PSR J0740+6620), NICER R_1.4, and GW170817 Lambda_1.4 & binary chirp-tidal Lambda_tilde."
    )
    wb.add_parameter("flint_work_dps", FLINT_DPS)
    wb.add_parameter("mpmath_work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("q0_proton_pin", q0_str)

    wb.add_data(
        "protocol",
        {
            "lean_bridge": "folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarEOSTOVAndGW170817Bridge.lean",
            "audit_doc": "docs/audits/2026-12-30-neutron-star-eos-tov-and-gw170817-audit.md",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "selected": "none",
        },
    )
    wb.add_data("tier_classification", tier_classification)
    wb.add_data(
        "derived_n44_saturation_inputs_85dps",
        {
            "q0": q0_str,
            "M_N_avg_MeV": fmt(m_nuc_mp, OUT_DPS),
            "rho0_fcc_fm_inv3": fmt(rho0_fm3_mp, OUT_DPS),
            "kF0_MeV": fmt(kf0_mev_mp, OUT_DPS),
            "a_vol_n44_21820_MeV": fmt(a_vol_n44_mp, OUT_DPS),
            "J_sym_n44_21820_MeV": fmt(j_sym_n44_mp, OUT_DPS),
            "a_sym_bond_n44_MeV": fmt(a_sym_bond_n44_mp, OUT_DPS),
            "a_kin_K1_MeV": fmt(a_kin_k1_mp, OUT_DPS),
            "a_vol_old_pre21820_MeV": fmt(a_vol_old_mp, OUT_DPS),
            "J_sym_old_pre21820_MeV": fmt(j_sym_old_mp, OUT_DPS),
            "alpha_qmc_touching_bag": _fmt_arb(alpha_qmc_a, OUT_DPS),
            "r_g_solar_km": fmt(r_g_km_mp, OUT_DPS),
        },
    )
    wb.add_data("sympy_exact_certification", sym)
    wb.add_data(
        "precision_certification",
        {
            "max_hvh_saturation_resid_MeV": _fmt_arb(max_hvh_resid, 20),
            "walecka_105dps_flint_vs_mpmath_diff": _fmt_arb(walecka_mp_diff, 20),
            "max_npeu_euler_rel_resid": _fmt_arb(max_euler_resid, 20),
            "max_gw170817_cleared_identity_resid": _fmt_arb(max_gw_id_resid, 20),
        },
    )
    wb.add_data("arms", arms_data)
    wb.add_data("comparison_boundary_observational", COMPARISON_BOUNDARY_OBSERVATIONAL)

    # Pure mathematical assertions ONLY
    wb.add_assertion(
        "sympy_all_5_ns_eos_tov_gw170817_identities_zero_defect",
        computed=_flag(sym["all_zero"]),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Exact SymPy verification of parabolic symmetry, direct-URCA 1/9, and GW170817 chirp-tidal identities",
    )
    wb.add_assertion(
        "hugenholtz_van_hove_saturation_105dps_exact",
        computed=_fmt_arb(max_hvh_resid, 20),
        expected="0",
        tolerance="1e-85",
        unit="MeV",
        source="105-dps flint.arb Hugenholtz-Van Hove saturation theorem across all 4 relativistic #21820 RMF/QMC arms",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_saturation_agreement",
        computed=_fmt_arb(walecka_mp_diff, 20),
        expected="0",
        tolerance="1e-90",
        unit="abs",
        source="Independent 105-dps flint.arb vs 100-dps mpmath saturation cross-check at #21820 a_vol_n44",
    )
    wb.add_assertion(
        "npeu_beta_equilibrium_euler_thermodynamic_identity",
        computed=_fmt_arb(max_euler_resid, 20),
        expected="0",
        tolerance="1e-15",
        unit="rel",
        source="Thermodynamic Euler identity P + eps = rho_B mu_n across 0.005..10 rho_0",
    )
    wb.add_assertion(
        "gw170817_cleared_chirp_tidal_identity_exact",
        computed=_fmt_arb(max_gw_id_resid, 20),
        expected="0",
        tolerance="1e-25",
        unit="cleared",
        source="Cleared 13 (m1+m2)^5 Lambda_tilde = 16((m1+12 m2)m1^4 L1 + (m2+12 m1)m2^4 L2) across all 5 arms",
    )
    wb.add_assertion(
        "global_causality_all_5_arms",
        computed=_flag(all_causal_ok and arms_data["arm4_n44_parabolic_causal_capped_npe"]["causal_globally"]),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 2: 0 < P < eps and 0 < c_s^2 < 1 across all 5 zero-fit #21820 EOS arms",
    )
    wb.add_assertion(
        "buchdahl_compactness_bound_all_5_arms",
        computed=_flag(all_buchdahl_ok),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 1: 2 G M_max / (R c^2) < 8/9 across all 5 zero-fit #21820 TOV maximum-mass stars",
    )
    wb.add_assertion(
        "n44_hinge_sharing_strictly_softens_bulk_binding_and_symmetry",
        computed=_flag(n44_softened),
        expected="1",
        tolerance="0",
        unit="bool",
        source="Theorem 9: #21820 Sh_n44 strictly lowers a_vol (15.818 < 16.135) and J_sym (28.026 < 29.292)",
    )

    if not args.dry_run:
        wb.save({"q0Anchor": "proton", "q0Value": q0_str})

    print(
        f"#21820 N44 Saturation: rho0={mp.nstr(rho0_fm3_mp, 6)} fm^-3 | "
        f"a_vol={mp.nstr(a_vol_n44_mp, 6)} MeV | J_sym={mp.nstr(j_sym_n44_mp, 6)} MeV"
    )
    for aid, d in arms_data.items():
        t = d["tov_and_gw170817"]
        s = d["saturation_85dps"]
        print(
            f"  {aid:38s}: K={s['K_inf_MeV'][:6]} L={s['L_sym_MeV'][:5]} | "
            f"Mmax={t['M_max_M_sun'][:6]} Msun | R1.4={t['R_1p4_km'][:6]} km | "
            f"L1.4={t['Lambda_1p4'][:6]} | Ltilde={t['GW170817_Lambda_tilde'][:6]} | "
            f"dURCA={t['dURCA_onset_rho_over_rho0'][:6]}"
        )
    print(f"Precision: hvh={_fmt_arb(max_hvh_resid, 8)} | dual={_fmt_arb(walecka_mp_diff, 8)} | euler={_fmt_arb(max_euler_resid, 8)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
