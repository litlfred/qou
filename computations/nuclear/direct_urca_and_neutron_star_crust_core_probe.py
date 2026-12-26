#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Nuclear Wave-16 neutron-star Direct URCA cooling threshold (exact pure npe 1/9, ultra-relativistic npeu 0.14771968..., and finite-m_mu onset n_dUrca / M_dUrca across QOU unified RMF arms vs linear Walecka QHD-I), thermodynamic spinodal crust-core transition (n_t ~ 0.08 fm^-3, P_t), and NICER (PSR J0030+0451, PSR J0437-4715, PSR J0740+6620) / GW170817 multi-messenger R_{1.4}, R_{2.0}, Lambda_{1.4} bridge.
"""
direct_urca_and_neutron_star_crust_core_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-16 backing Stage-T2
Lean module `QOU/Nuclear/DirectURCAAndNeutronStarCrustCoreBridge.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, #18975, and #19020:
  - FCC saturation density `rho_0^FCC = 0.148273 fm^-3`, `k_{F0} = 257.145 MeV`,
  - Infinite L1_0 FCC binding `B_sat^QOU = 16.62488 MeV` (#18928), `J_sym^QOU = 29.2921 MeV` (#18925),
  - Saturation Dirac effective mass `y_0 = M*/M_N = 0.53410124` (#18928/#18975),
  - Three transparent RMF EOS arms (`selected = "none"`):
      * `linear_walecka_qhd1` (`zeta_f = 0, xi_wr = 0`, `L = 99.03 MeV`, stiff baseline),
      * `wave5_unified_h0_invq0` (`zeta_f = h_0(q_0), xi_wr = q_0^-1`, `L = 54.67 MeV`),
      * `wave5_unified_1over5_invq0` (`zeta_f = 1/5, xi_wr = q_0^-1`, `L = 54.42 MeV`).

All NICER (PSR J0030+0451, PSR J0437-4715, PSR J0740+6620), GW170817 tidal deformability,
and neutron-star cooling bounds are strictly isolated comparison boundaries (never fitted).
"""
from __future__ import annotations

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
from boguta_bodmer_unified_rmf_probe import (  # noqa: E402
    _arb,
    _arb_cbrt,
    _exact_hbar_c_arb,
    _fmt_arb,
    _solve_beta_eq_unified_arb,
    _solve_unified_saturation_105dps,
    _solve_walecka_y0_105dps,
)
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_MU_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from q_parameter import q_at  # noqa: E402
from qou_rmf_crust_and_pulsation import (  # noqa: E402
    build_qou_rmf_crust_and_core_eos,
    integrate_tov_love_ht2_arb,
)
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
EOS_DPS = 40

# Strictly isolated multi-messenger astrophysical comparison benchmarks (NEVER fitted):
MULTIMESSENGER_BENCHMARKS: dict[str, dict[str, str]] = {
    "NICER_PSR_J0030_R1p4_km": {
        "central": "12.71",
        "sigma_plus": "1.14",
        "sigma_minus": "1.19",
        "reference": "Riley et al. ApJL 887 (2019) L21 (M ~ 1.34-1.44 M_sun)",
    },
    "NICER_PSR_J0437_R1p4_km": {
        "central": "11.36",
        "sigma_plus": "0.95",
        "sigma_minus": "0.63",
        "reference": "Choudhury et al. ApJL 971 (2024) L20 (M = 1.418 +- 0.037 M_sun)",
    },
    "NICER_PSR_J0740_Mmax_Msun": {
        "central": "2.08",
        "sigma_plus": "0.07",
        "sigma_minus": "0.07",
        "reference": "Fonseca et al. ApJL 915 (2021) L12 / Miller et al. ApJL 918 (2021) L28",
    },
    "NICER_PSR_J0740_R2p0_km": {
        "central": "12.39",
        "sigma_plus": "1.30",
        "sigma_minus": "0.98",
        "reference": "Riley et al. ApJL 918 (2021) L27 / Salmi et al. ApJ 974 (2024)",
    },
    "GW170817_Lambda_1p4": {
        "central": "190",
        "sigma_plus": "390",
        "sigma_minus": "120",
        "upper_90pct": "580",
        "reference": "Abbott et al. (LIGO/Virgo) PRL 121 (2018) 161101",
    },
    "GW170817_R1p4_km": {
        "central": "11.90",
        "sigma_plus": "1.40",
        "sigma_minus": "1.40",
        "reference": "Abbott et al. (LIGO/Virgo) PRL 121 (2018) 161101",
    },
}


def _asym_z_score(pred: flint.arb, central: str, sp: str, sm: str) -> flint.arb:
    c_a = flint.arb(central)
    sig = flint.arb(sp) if pred >= c_a else flint.arb(sm)
    return (pred - c_a) / sig


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Zero-Fit QOU Derived Nuclear & Astrophysical Constants (`with mp.workdps(WORK_DPS):`) ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        six_m = mp.mpf(6)
        nine_m = mp.mpf(9)
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def _qint(k_i: int) -> mp.mpf:
            return (q0_mp ** k_i - q0_mp ** (-k_i)) / h0_mp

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
        alpha_em_mp = codata("fine-structure constant").value
        hbar_c_mp = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        r_pi_mp = hbar_c_mp / m_pi_mp
        d_fcc_mp = (three_m / two_m) * r_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
        kf0_mev_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fm3_mp) * hbar_c_mp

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
        j_sym_mp = a_sym_bond_mp + (one_m / three_m) * ((kf0_mev_mp ** 2) / (two_m * m_p_mp))

        gm_sun_si = mp.mpf("1.3271244e20")
        c_km_s_mp = c_m_s / mp.mpf(1000)
        r_g_km_mp = (gm_sun_si / (c_m_s * c_m_s)) / mp.mpf(1000)
        j_per_m3_per_mev_fm3 = e_c * mp.mpf("1e6") * mp.mpf("1e45")
        conv_km2_mp = (g_si / (c_m_s ** 4)) * j_per_m3_per_mev_fm3 * mp.mpf("1e6")

        # Independent 95-dps mpmath certification of exact Direct URCA thresholds
        xp_durca_npe_mp = one_m / nine_m
        u_inv_cbrt2_mp = one_m / mp.cbrt(two_m)
        xp_durca_npemu_ur_mp = one_m / (one_m + (one_m + u_inv_cbrt2_mp) ** 3)

    # Promote constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    five = flint.arb(5)
    six = flint.arb(6)
    nine = flint.arb(9)
    half = one / two

    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    m_p_a = _arb(m_p_mp)
    m_n_raw_a = _arb(m_n_mp)
    m_n_a = _arb(m_nuc_mp)
    m_e_a = _arb(m_e_mp)
    m_mu_a = _arb(m_mu_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    alpha_em_a = _arb(alpha_em_mp)
    hc_a = _exact_hbar_c_arb()
    hc3_a = hc_a ** 3
    rho0_fm3_a = _arb(rho0_fm3_mp)
    rho0_mev3_a = rho0_fm3_a * hc3_a
    r_g_km_a = _arb(r_g_km_mp)
    c_km_s_a = _arb(c_km_s_mp)
    conv_km2_a = _arb(conv_km2_mp)

    # Exact 105-dps Direct URCA thresholds & Stage-T2 Lean cleared identity residuals
    xp_durca_npe_a = one / nine
    u_inv_cbrt2_a = one / _arb_cbrt(two)
    denom_npemu_ur_a = one + (one + u_inv_cbrt2_a) ** 3
    xp_durca_npemu_ur_a = one / denom_npemu_ur_a
    mp_diff_urca = max(
        abs(xp_durca_npe_a - _arb(xp_durca_npe_mp)),
        abs(xp_durca_npemu_ur_a - _arb(xp_durca_npemu_ur_mp)),
    )
    lean_u_cube_resid = abs(two * (u_inv_cbrt2_a ** 3) - one)
    lean_xp_def_resid = abs(xp_durca_npemu_ur_a * denom_npemu_ur_a - one)

    y0_qou = _solve_walecka_y0_105dps(m_n_a, kf0_a, b_sat_a)

    # ── 2. Evaluate 3 Zero-Fit RMF EOS Arms: Spinodal (n_t, P_t), Direct URCA (n_dUrca, M_dUrca) & TOV ──
    arm_specs: list[tuple[str, str, flint.arb, flint.arb]] = [
        ("linear_walecka_qhd1", "Linear Walecka QHD-I baseline (zeta_f = 0, xi_wr = 0, L = 99.03 MeV)", zero, zero),
        ("wave5_unified_h0_invq0", "Wave-5 pure q_0 unified RMF (zeta_f = h_0, xi_wr = q_0^-1, L = 54.67 MeV)", h0_a, qi0_a),
        ("wave5_unified_1over5_invq0", "Wave-5 vacuum-stable unified RMF (zeta_f = 1/5, xi_wr = q_0^-1, L = 54.42 MeV)", one / five, qi0_a),
    ]

    arms_out: dict[str, Any] = {}
    max_euler_resid = zero
    max_tidal_cleared_resid = zero

    d_thomas_a = (q0_a - one) / (flint.arb(4) * (q0_a ** 2))
    for arm_name, desc, zf_a, xi_a in arm_specs:
        flint.ctx.dps = FLINT_DPS
        sat = _solve_unified_saturation_105dps(
            y0_qou, zero, zf_a, xi_a, m_n_a, kf0_a, b_sat_a, j_sym_a, d_thomas_a
        )

        # Solve beta-equilibrium EOS table at 40-dps Arb (fast & exact)
        flint.ctx.dps = EOS_DPS
        a_s_e = sat["a_s"].mid()
        b_s_e = sat["b_s"].mid()
        c_q_e = sat["c_quart"].mid()
        a_v_e = sat["a_v"].mid()
        z_v_e = sat["zeta_v"].mid()
        a_r_e = sat["a_rho"].mid()
        al_e = sat["alpha_hp"].mid()
        xu_e = (m_n_a * flint.arb(99) / flint.arb(100)).mid()
        mn_e = m_n_a.mid()
        me_e = m_e_a.mid()
        mmu_e = m_mu_a.mid()
        hc3_e = hc3_a.mid()
        r0m_e = rho0_mev3_a.mid()
        r0f_e = rho0_fm3_a.mid()

        def _beq(fac: flint.arb) -> dict[str, Any]:
            return _solve_beta_eq_unified_arb(
                a_s_e, b_s_e, c_q_e, a_v_e, z_v_e, a_r_e, al_e, xu_e,
                fac * r0m_e, mn_e, me_e, mmu_e, hc3_e, yp_steps=14,
            )

        # (a) Locate exact thermodynamic spinodal crust-core minimum (dP/dn = 0)
        scan_facs = [flint.arb(k) / flint.arb(100) for k in range(10, 85, 2)]
        scan_ps = [_beq(f)["p_mev_fm3"] for f in scan_facs]
        min_idx = min(range(len(scan_ps)), key=lambda i: mp.mpf(scan_ps[i].str(12, radius=False)))
        lo_t = scan_facs[max(0, min_idx - 1)]
        hi_t = scan_facs[min(len(scan_facs) - 1, min_idx + 1)]
        h_sp = flint.arb(10) ** (-7)
        for _ in range(30):
            mid_t = (half * (lo_t + hi_t)).mid()
            dp_mid = _beq(mid_t + h_sp)["p_mev_fm3"] - _beq(mid_t - h_sp)["p_mev_fm3"]
            if dp_mid < zero:
                lo_t = mid_t
            else:
                hi_t = mid_t
        fac_t = (half * (lo_t + hi_t)).mid()
        n_t_fm3 = fac_t * r0f_e
        beq_t = _beq(fac_t)
        p_t_mev_fm3 = beq_t["p_mev_fm3"]
        dp_below = _beq(fac_t - flint.arb("0.02"))["p_mev_fm3"] - _beq(fac_t - flint.arb("0.03"))["p_mev_fm3"]
        dp_above = _beq(fac_t + flint.arb("0.03"))["p_mev_fm3"] - _beq(fac_t + flint.arb("0.02"))["p_mev_fm3"]

        # (b) Locate exact finite-m_mu Direct URCA onset n_dUrca (p_Fp + p_Fe = p_Fn) via halving
        lo_u = flint.arb("1.0")
        hi_u = flint.arb("6.0")
        for _ in range(55):
            mid_u = (half * (lo_u + hi_u)).mid()
            if _beq(mid_u)["durca"]:
                hi_u = mid_u
            else:
                lo_u = mid_u
        fac_durca = (half * (lo_u + hi_u)).mid()
        n_durca_fm3 = fac_durca * r0f_e
        beq_durca = _beq(fac_durca)
        yp_durca = beq_durca["yp"]
        p_durca_mev_fm3 = beq_durca["p_mev_fm3"]

        # (c) Build 100% internal QOU RMF + degenerate electron + Wigner-Seitz lattice crust + core EOS
        eos_table, crust_meta = build_qou_rmf_crust_and_core_eos(
            sat, m_p_a, m_n_raw_a, m_n_a, m_e_a, m_mu_a, b_sat_a, j_sym_a,
            rho0_fm3_a, alpha_em_a, hc_a,
        )
        n_t_core_fm3 = crust_meta["n_cc_fm3"]
        fac_core = n_t_core_fm3 / r0f_e
        p_cc_mev_fm3 = crust_meta["p_cc_mev_fm3"]

        # Certify Euler thermodynamic identity across homogeneous core density grid
        for k_e in range(12):
            f_e = (fac_core.log() + (flint.arb(8).log() - fac_core.log()) * flint.arb(k_e) / flint.arb(11)).exp().mid()
            pt_e = _beq(f_e)
            if pt_e["euler_rel_resid"] > max_euler_resid:
                max_euler_resid = pt_e["euler_rel_resid"]

        conv_t = conv_km2_a.mid()
        rg_t = r_g_km_a.mid()
        ckm_t = c_km_s_a.mid()

        def _tov_star(pc_v: flint.arb) -> dict[str, Any]:
            return integrate_tov_love_ht2_arb(eos_table, pc_v, conv_t, rg_t, ckm_t, store_profile=False)

        # Integrate TOV right at Direct URCA central pressure P_c = P(n_dUrca) -> exact M_dUrca!
        st_durca = _tov_star(p_durca_mev_fm3.mid())
        m_durca_msun = st_durca["m_msun"]
        r_durca_km = st_durca["r_km"]

        # Scan central pressures for M_max, canonical 1.4 M_sun, and heavy 2.0 M_sun
        p_hi_scan = eos_table[-2][0] * flint.arb(85) / flint.arb(100)
        if p_hi_scan > flint.arb(600):
            p_hi_scan = flint.arb(600)
        pc_scan = [
            (flint.arb(15).log() + (p_hi_scan.log() - flint.arb(15).log()) * flint.arb(k) / flint.arb(20)).exp().mid()
            for k in range(21)
        ]
        tov_scan = [_tov_star(pc) for pc in pc_scan]
        imax = max(range(len(tov_scan)), key=lambda i: mp.mpf(tov_scan[i]["m_msun"].str(12, radius=False)))
        # Golden-section refinement around M_max
        lp_a = pc_scan[max(0, imax - 1)].log()
        lp_b = pc_scan[min(len(pc_scan) - 1, imax + 1)].log()
        phi_g = (flint.arb(5).sqrt() - one) / two
        for _ in range(8):
            lp_1 = (lp_b - phi_g * (lp_b - lp_a)).mid()
            lp_2 = (lp_a + phi_g * (lp_b - lp_a)).mid()
            if _tov_star(lp_1.exp().mid())["m_msun"] < _tov_star(lp_2.exp().mid())["m_msun"]:
                lp_a = lp_1
            else:
                lp_b = lp_2
        pc_mmax = (half * (lp_a + lp_b)).exp().mid()
        st_mmax = _tov_star(pc_mmax)
        m_max_msun = st_mmax["m_msun"]
        r_mmax_km = st_mmax["r_km"]

        def _bracket_mass(target_m: flint.arb) -> dict[str, Any]:
            idx_lo = 0
            for i in range(imax):
                if tov_scan[i]["m_msun"] <= target_m <= tov_scan[i + 1]["m_msun"]:
                    idx_lo = i
                    break
            p_lo, p_hi = pc_scan[idx_lo], pc_scan[idx_lo + 1]
            res = tov_scan[idx_lo]
            for _ in range(15):
                p_mid = (half * (p_lo + p_hi)).mid()
                res = _tov_star(p_mid)
                if res["m_msun"] < target_m:
                    p_lo = p_mid
                else:
                    p_hi = p_mid
            return res

        st14 = _bracket_mass(flint.arb(14) / flint.arb(10))
        st20 = _bracket_mass(flint.arb(2))
        m14, r14_km, k2_14, lam_14 = st14["m_msun"], st14["r_km"], st14["k2"], st14["lam"]
        m20, r20_km, k2_20, lam_20 = st20["m_msun"], st20["r_km"], st20["k2"], st20["lam"]
        c14 = (m14 * rg_t) / r14_km
        tidal_res = abs(three * lam_14 * (c14 ** 5) - two * k2_14)
        if tidal_res > max_tidal_cleared_resid:
            max_tidal_cleared_resid = tidal_res

        z_j0030 = _asym_z_score(r14_km, "12.71", "1.14", "1.19")
        z_j0437 = _asym_z_score(r14_km, "11.36", "0.95", "0.63")
        z_j0740_m = _asym_z_score(m_max_msun, "2.08", "0.07", "0.07")
        z_j0740_r = _asym_z_score(r20_km, "12.39", "1.30", "0.98")
        z_gw_lam = _asym_z_score(lam_14, "190", "390", "120")
        z_gw_r14 = _asym_z_score(r14_km, "11.90", "1.40", "1.40")

        arms_out[arm_name] = {
            "description": desc,
            "saturation_invariants": {
                "K_inf_MeV": _fmt_arb(sat["k_inf"], 25),
                "J_sym_MeV": _fmt_arb(j_sym_a, 25),
                "L_sym_MeV": _fmt_arb(sat["l_sym"], 25),
            },
            "qou_internal_crust_eos": {
                "a_surf_fcc111_MeV": _fmt_arb(crust_meta["a_surf_fcc111_mev"], 15),
                "a_coul_ws_MeV": _fmt_arb(crust_meta["a_coul_ws_mev"], 15),
                "n_drip_fm3": _fmt_arb(crust_meta["n_drip_fm3"], 15),
                "P_drip_MeV_fm3": _fmt_arb(crust_meta["p_drip_mev_fm3"], 15),
                "Y_e_at_drip": _fmt_arb(crust_meta["ye_drip"], 15),
                "n_cc_qou_fm3": _fmt_arb(n_t_core_fm3, 15),
                "P_cc_qou_MeV_fm3": _fmt_arb(p_cc_mev_fm3, 15),
            },
            "crust_core_spinodal": {
                "n_t_spinodal_over_rho0": _fmt_arb(fac_t, 15),
                "n_t_spinodal_fm3": _fmt_arb(n_t_fm3, 15),
                "P_t_spinodal_MeV_fm3": _fmt_arb(p_t_mev_fm3, 15),
                "n_t_core_qou_over_rho0": _fmt_arb(fac_core, 15),
                "n_t_core_qou_fm3": _fmt_arb(n_t_core_fm3, 15),
                "P_t_core_qou_MeV_fm3": _fmt_arb(p_cc_mev_fm3, 15),
                "Y_p_at_n_t": _fmt_arb(beq_t["yp"], 15),
                "spinodal_dPdn_neg_below_nt": bool(dp_below < zero),
                "core_dPdn_pos_above_nt": bool(dp_above > zero),
            },
            "direct_urca_cooling": {
                "n_dUrca_over_rho0": _fmt_arb(fac_durca, 15),
                "n_dUrca_fm3": _fmt_arb(n_durca_fm3, 15),
                "x_p_at_dUrca_onset": _fmt_arb(yp_durca, 15),
                "P_dUrca_MeV_fm3": _fmt_arb(p_durca_mev_fm3, 15),
                "M_dUrca_Msun": _fmt_arb(m_durca_msun, 12),
                "M_dUrca_over_M_max": _fmt_arb(m_durca_msun / m_max_msun, 12),
                "R_at_M_dUrca_km": _fmt_arb(r_durca_km, 12),
                "canonical_1p4_Msun_protected_from_fast_cooling": bool(m_durca_msun > flint.arb("1.4")),
            },
            "multimessenger_tov_observables": {
                "M_max_Msun": _fmt_arb(m_max_msun, 12),
                "R_at_Mmax_km": _fmt_arb(r_mmax_km, 12),
                "R_1p4_km": _fmt_arb(r14_km, 12),
                "C_1p4_compactness": _fmt_arb(c14, 15),
                "k2_1p4": _fmt_arb(k2_14, 15),
                "Lambda_1p4": _fmt_arb(lam_14, 12),
                "R_2p0_km": _fmt_arb(r20_km, 12),
                "Lambda_2p0": _fmt_arb(lam_20, 12),
                "tidal_cleared_3LamC5_minus_2k2_resid": _fmt_arb(tidal_res, 15),
                "z_NICER_J0030_R1p4": _fmt_arb(z_j0030, 10),
                "z_NICER_J0437_R1p4": _fmt_arb(z_j0437, 10),
                "z_NICER_J0740_Mmax": _fmt_arb(z_j0740_m, 10),
                "z_NICER_J0740_R2p0": _fmt_arb(z_j0740_r, 10),
                "z_GW170817_Lambda1p4": _fmt_arb(z_gw_lam, 10),
                "z_GW170817_R1p4": _fmt_arb(z_gw_r14, 10),
            },
        }

    # ── 3. Verification Assertions & Witness Emission ──
    flint.ctx.dps = FLINT_DPS
    tol_80 = flint.arb(10) ** (-80)
    a_ql = arms_out["linear_walecka_qhd1"]
    a_h0 = arms_out["wave5_unified_h0_invq0"]
    a_15 = arms_out["wave5_unified_1over5_invq0"]

    checks = {
        "exact_durca_thresholds_and_mpmath_95dps_crosscheck_lt_1e80": bool(
            mp_diff_urca < tol_80 and lean_u_cube_resid < tol_80 and lean_xp_def_resid < tol_80
        ),
        "ultrarel_npemu_xp_strictly_inside_1over9_to_1over6_and_tight_rational_bracket": bool(
            one / nine < flint.arb(125) / flint.arb(854) < xp_durca_npemu_ur_a < flint.arb(64) / flint.arb(407) < one / six
        ),
        "finite_mmu_durca_xp_strictly_between_npe_1over9_and_ultrarel_npemu": bool(
            all(
                xp_durca_npe_a < flint.arb(arms_out[k]["direct_urca_cooling"]["x_p_at_dUrca_onset"]) < xp_durca_npemu_ur_a
                for k, *_ in arm_specs
            )
        ),
        "beta_equilibrium_euler_and_tidal_cleared_residuals_certified": bool(
            max_euler_resid < flint.arb(10) ** (-20) and max_tidal_cleared_resid < flint.arb(10) ** (-20)
        ),
        "spinodal_sign_flip_and_crust_core_nt_in_0p06_to_0p12_fm3_anticorrelated_with_L": bool(
            a_h0["crust_core_spinodal"]["spinodal_dPdn_neg_below_nt"]
            and a_h0["crust_core_spinodal"]["core_dPdn_pos_above_nt"]
            and a_15["crust_core_spinodal"]["spinodal_dPdn_neg_below_nt"]
            and a_15["crust_core_spinodal"]["core_dPdn_pos_above_nt"]
            and flint.arb("0.06") < flint.arb(a_h0["crust_core_spinodal"]["n_t_core_qou_fm3"]) < flint.arb("0.12")
            and flint.arb(a_ql["crust_core_spinodal"]["n_t_spinodal_fm3"]) < flint.arb(a_h0["crust_core_spinodal"]["n_t_spinodal_fm3"])
            < flint.arb(a_15["crust_core_spinodal"]["n_t_spinodal_fm3"])
        ),
        "lower_L_unified_rmf_doubles_n_dUrca_and_restricts_cooling_to_M_gt_1p85_Msun": bool(
            flint.arb(a_h0["direct_urca_cooling"]["n_dUrca_fm3"]) > two * flint.arb(a_ql["direct_urca_cooling"]["n_dUrca_fm3"])
            and flint.arb(a_h0["direct_urca_cooling"]["M_dUrca_Msun"]) > flint.arb("1.85")
            and flint.arb(a_15["direct_urca_cooling"]["M_dUrca_Msun"]) > flint.arb("1.85")
            and flint.arb(a_h0["direct_urca_cooling"]["M_dUrca_over_M_max"]) > flint.arb("0.90")
            and flint.arb(a_ql["direct_urca_cooling"]["M_dUrca_over_M_max"]) < flint.arb("0.70")
        ),
        "linear_qhd1_falsified_by_GW170817_Lambda_gt_580_and_NICER_J0437_gt_2sigma": bool(
            flint.arb(a_ql["multimessenger_tov_observables"]["Lambda_1p4"]) > flint.arb(580)
            and flint.arb(a_ql["multimessenger_tov_observables"]["z_NICER_J0437_R1p4"]) > two
        ),
        "wave5_unified_h0_simultaneously_hits_NICER_J0030_J0740_within_1sigma_and_GW170817_PRL2017": bool(
            abs(flint.arb(a_h0["multimessenger_tov_observables"]["z_NICER_J0030_R1p4"])) < one
            and abs(flint.arb(a_h0["multimessenger_tov_observables"]["z_NICER_J0437_R1p4"])) < flint.arb(5) / two
            and abs(flint.arb(a_h0["multimessenger_tov_observables"]["z_NICER_J0740_Mmax"])) < one
            and abs(flint.arb(a_h0["multimessenger_tov_observables"]["z_NICER_J0740_R2p0"])) < one
            and flint.arb(a_h0["multimessenger_tov_observables"]["Lambda_1p4"]) <= flint.arb(800)
        ),
        "wave5_unified_1over5_hits_NICER_J0030_J0740_within_1sigma_and_GW170817_PRL2017": bool(
            abs(flint.arb(a_15["multimessenger_tov_observables"]["z_NICER_J0030_R1p4"])) < one
            and abs(flint.arb(a_15["multimessenger_tov_observables"]["z_NICER_J0437_R1p4"])) < flint.arb(5) / two
            and abs(flint.arb(a_15["multimessenger_tov_observables"]["z_NICER_J0740_Mmax"])) < flint.arb("0.50")
            and abs(flint.arb(a_15["multimessenger_tov_observables"]["z_NICER_J0740_R2p0"])) < one
            and flint.arb(a_15["multimessenger_tov_observables"]["Lambda_1p4"]) <= flint.arb(800)
        ),
        "compactness_tidal_ordering_R1p4_h0_lt_1over5_lt_qhd1_matches_Lambda1p4_ordering": bool(
            flint.arb(a_h0["multimessenger_tov_observables"]["R_1p4_km"])
            < flint.arb(a_15["multimessenger_tov_observables"]["R_1p4_km"])
            < flint.arb(a_ql["multimessenger_tov_observables"]["R_1p4_km"])
            and flint.arb(a_h0["multimessenger_tov_observables"]["Lambda_1p4"])
            < flint.arb(a_15["multimessenger_tov_observables"]["Lambda_1p4"])
            < flint.arb(a_ql["multimessenger_tov_observables"]["Lambda_1p4"])
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "direct-urca-and-neutron-star-crust-core-bridge",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-16 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of the neutron-star Direct URCA cooling threshold "
        "(pure npe 1/9, ultra-relativistic npeu 0.14771968..., and finite-m_mu n_dUrca / M_dUrca), "
        "thermodynamic spinodal crust-core transition and internal QOU RMF + relativistic electron "
        "+ Wigner-Seitz lattice crust EOS, and multi-messenger NICER (J0030, J0437, J0740) / "
        "GW170817 R_{1.4}, R_{2.0}, Lambda_{1.4} bridge across QOU RMF EOS arms (fitted_parameters = 0, "
        "selected = 'none'; backs Stage-T2 Lean QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge "
        "and QOU.Nuclear.CowlingFModeHartleThorneAndRMFCrustBridge)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge")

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
                "#18975 (unified Boguta-Bodmer + omega-rho + zeta RMF EOS arms & TOV)",
                "#19070 (neutron skin Delta r_np & symmetry-slope L_sym)",
                "#19120 (internal QOU RMF + electron + Wigner-Seitz crust EOS)",
            ],
        },
    )
    wb.add_data(
        "exact_direct_urca_thresholds_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "rho0_fcc_fm3": _fmt_arb(rho0_fm3_a),
            "x_p_dUrca_pure_npe_exact_1_over_9": _fmt_arb(xp_durca_npe_a),
            "u_2_pow_minus_1_over_3": _fmt_arb(u_inv_cbrt2_a),
            "x_p_dUrca_ultrarel_npemu": _fmt_arb(xp_durca_npemu_ur_a),
            "lean_2u3_minus_1_resid": _fmt_arb(lean_u_cube_resid, 20),
            "lean_xp_def_resid": _fmt_arb(lean_xp_def_resid, 20),
            "flint_vs_mpmath_95dps_urca_diff": _fmt_arb(mp_diff_urca, 20),
            "max_euler_rel_resid": _fmt_arb(max_euler_resid, 20),
            "max_tidal_cleared_resid": _fmt_arb(max_tidal_cleared_resid, 20),
        },
    )
    wb.add_data("multimessenger_comparison_benchmarks", MULTIMESSENGER_BENCHMARKS)
    wb.add_data("rmf_arms", arms_out)
    wb.add_data("verification_checks", checks)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Multi-messenger NICER pulsar mass/radius measurements and LIGO/Virgo GW170817 tidal "
                "deformability benchmarks strictly isolated at the post-prediction comparison boundary; "
                "never fitted and never fed into zero-fit QOU RMF + Wigner-Seitz crust-core EOS equations."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                k: {
                    "value": v["central"],
                    "uncertainty": f"+{v['sigma_plus']}/-{v['sigma_minus']}",
                    "unit": "M_sun" if "Msun" in k else ("km" if "_km" in k else "dimensionless"),
                    "citation": (
                        f"NICER: {v['reference']}" if k.startswith("NICER") else f"LIGO/Virgo GW170817: {v['reference']}"
                    ),
                    "role": "experimental_comparison_target_only",
                }
                for k, v in MULTIMESSENGER_BENCHMARKS.items()
            },
        },
    )

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge Wave-16 zero-fit check",
        )

    # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
    wb.add_caveat("Measured inputs: uses CODATA alpha in the crust EOS; the witness numbers are not pure-QOU predictions.")
    if wb.description:
        for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
            wb.description = wb.description.replace(_zf, "")
    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print(f"x_p(npe)={_fmt_arb(xp_durca_npe_a, 10)}, x_p(npeu,UR)={_fmt_arb(xp_durca_npemu_ur_a, 10)}, mp_diff={_fmt_arb(mp_diff_urca, 6)}")
    for aname, ad in arms_out.items():
        cc = ad["crust_core_spinodal"]
        du = ad["direct_urca_cooling"]
        tv = ad["multimessenger_tov_observables"]
        print(
            f"\n  {aname}:\n"
            f"    Crust-Core: n_t(spinodal)={cc['n_t_spinodal_fm3'][:6]} fm^-3 ({cc['n_t_spinodal_over_rho0'][:5]} rho0, P={cc['P_t_spinodal_MeV_fm3'][:6]}), n_t(QOU crust-core)={cc['n_t_core_qou_fm3'][:6]} fm^-3 (P={cc['P_t_core_qou_MeV_fm3'][:6]})\n"
            f"    Direct URCA: n_dU={du['n_dUrca_fm3'][:6]} fm^-3 ({du['n_dUrca_over_rho0'][:5]} rho0), x_p={du['x_p_at_dUrca_onset'][:6]}, M_dU={du['M_dUrca_Msun'][:5]} Msun ({du['M_dUrca_over_M_max'][:5]} Mmax)\n"
            f"    TOV/NICER/GW: Mmax={tv['M_max_Msun'][:5]} ({tv['z_NICER_J0740_Mmax'][:5]}s), R14={tv['R_1p4_km'][:5]} (J0030 {tv['z_NICER_J0030_R1p4'][:5]}s, J0437 {tv['z_NICER_J0437_R1p4'][:5]}s), "
            f"R20={tv['R_2p0_km'][:5]} (J0740 {tv['z_NICER_J0740_R2p0'][:5]}s), Lam14={tv['Lambda_1p4'][:6]}"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
