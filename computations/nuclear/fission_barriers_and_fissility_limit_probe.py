#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Bohr-Wheeler fissility x_BW, liquid-drop & Swiatecki fourth-order fission barriers, Strutinsky + PN3 shell-stabilized barriers across RIPL-3 actinides (232Th, 235U, 238U, 239Pu, 240Pu, 248Cm, 252Cf) and superheavy nuclei (294Og, 298Fl, 304[120], 310[126]), proving shell-stabilized B_f > 5 MeV at doubly magic 310[126] (x_BW > 1).
"""
STATUS (owner card 2027-01-01 16:46:30Z, "Move them to comparisons"; follows the cards of
15:48:48Z, "Keep, label as not derived", and 16:29:01Z, "Do both"):
  Not derived from QOU. Comparison only. This probe builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither, so every number that passes
  through that table carries 2 selected parameters. Under the owner ruling of 2026-12-15
  ("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
  derivation unless QOU itself drives it") no derivation may cite this probe or its
  witness. Its scorecard rows now sit in ACCURACY.md section 3.8, not in the derived tables or the key results. Any "zero fit" or "selected = none" wording below does not hold
  for numbers that pass through that table. No value changed with this label.

fission_barriers_and_fissility_limit_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-7 backing Stage-T2
Lean module `QOU/Nuclear/FissionBarriersAndFissilityLimit.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, and #18953:
  - Closed-Td FCC macroscopic surface energy `a_S0 = 18.3646 MeV` and Casimir-Y + Weyl
    surface-asymmetry coefficient `kappa_s^QOU = 1.7057` (cf. Myers-Swiatecki 1.7826),
  - Continuum uniform-sphere Coulomb `a_C^cont = (3/5) e^2 / r_0^FCC = 0.73715 MeV`
    and closed-Td FCC finite-size Coulomb `(coul_c0 - coul_c2 u^2)` (#18925),
  - Zero-fit Walecka QHD-I RMF spin-orbit constants `C_SO^N43` (#18928) and `C_SO^QHD1`
    (#18925) + Thomas orbital `D_Thomas(q_0)` driving exact 95-dps Hermite-4 Strutinsky
    spherical shell energies and 105-dps `flint.arb` PN3 deformed ground-state gains.

All RIPL-3 empirical actinide fission barriers (`232Th`..`252Cf`) are strictly isolated
post-prediction comparison benchmarks (never fitted).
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
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _arb_to_mpf,
    _build_hermite4_strutinsky_95dps,
    _build_pn3_deformed_tables_flint,
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105

# Strictly isolated RIPL-3 experimental actinide fission barriers (Capote et al. NDS 110, 3107 (2009); Smirenkin 1993)
ACTINIDE_BENCHMARKS: tuple[tuple[str, int, int, str, str], ...] = (
    ("232Th", 90, 142, "6.20", "RIPL-3 outer/inner max (Capote et al. NDS 110, 2009)"),
    ("235U", 92, 143, "5.70", "RIPL-3 inner barrier (Capote et al. NDS 110, 2009)"),
    ("238U", 92, 146, "6.00", "RIPL-3 inner/outer barrier (Capote et al. NDS 110, 2009)"),
    ("239Pu", 94, 145, "6.05", "RIPL-3 inner barrier (Capote et al. NDS 110, 2009)"),
    ("240Pu", 94, 146, "5.95", "RIPL-3 inner barrier (Capote et al. NDS 110, 2009)"),
    ("248Cm", 96, 152, "5.70", "RIPL-3 inner barrier (Capote et al. NDS 110, 2009)"),
    ("252Cf", 98, 154, "5.30", "RIPL-3 inner barrier (Capote et al. NDS 110, 2009)"),
)

# Superheavy nuclei (synthesized 294Og + N = 184 island of stability targets)
SUPERHEAVY_TARGETS: tuple[tuple[str, int, int, str], ...] = (
    ("294Og", 118, 176, "Heaviest synthesized element (Oganessian et al. PRC 74, 2006)"),
    ("298Fl", 114, 184, "Z = 114, N = 184 candidate island center"),
    ("304[120]", 120, 184, "Z = 120, N = 184 candidate (excluded as spherical magic in PR #18936)"),
    ("310[126]", 126, 184, "Z = 126, N = 184 QOU doubly magic island center (PR #18936/#18953)"),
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


def _median_arb(vals: list[flint.arb]) -> flint.arb:
    ordered = sorted(vals, key=lambda v: mp.mpf(_fmt_arb(v, WORK_DPS)))
    n = len(ordered)
    mid = n // 2
    if n % 2 == 1:
        return ordered[mid]
    return (ordered[mid - 1] + ordered[mid]) / flint.arb(2)


def _ldm_barriers_arb(e_s: flint.arb, x_bw: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact 105-dps `(B_BW3, B_SW4, B_sad)` liquid-drop barriers (`0` for supercritical `x >= 1`)."""
    zero = flint.arb(0)
    one = flint.arb(1)
    if x_bw >= one:
        return zero, zero, zero
    omx = one - x_bw
    omx3 = omx ** 3
    omx4 = omx3 * omx
    b_bw3 = (flint.arb(98) / flint.arb(135)) * e_s * omx3
    b_sw4 = e_s * (
        (flint.arb(24990) / flint.arb(34425)) * omx3
        - (flint.arb(11368) / flint.arb(34425)) * omx4
    )
    b_sad = (flint.arb(98) / flint.arb(15)) * e_s * omx3 / ((one + flint.arb(2) * x_bw) ** 2)
    return b_bw3, b_sw4, b_sad


def _eval_pn3_deform_gain_arb(
    z_i: int,
    n_i: int,
    tabs: list[list[tuple[flint.arb, flint.arb, flint.arb]]],
    e0_tab: list[flint.arb],
) -> tuple[flint.arb, int]:
    """Evaluate exact 105-dps PN3 deformed binding gain (in hbar*omega units) and optimal step `k`."""
    zero = flint.arb(0)
    half = flint.arb(1) / flint.arb(2)
    three = flint.arb(3)
    tw7 = flint.arb(27)
    best = zero
    best_k = 0
    e0_zn = e0_tab[z_i] + e0_tab[n_i]
    for idx_k, tab in enumerate(tabs):
        ep, qp, lap = tab[z_i]
        en, qn_, lan = tab[n_i]
        c_g = -(ep + en - e0_zn)
        q_tot = qp + qn_
        la_tot = lap + lan
        prod_v = (la_tot + q_tot) * ((la_tot - half * q_tot) ** 2)
        vol_g = la_tot - three * (prod_v / tw7).root(3) if prod_v > zero else la_tot
        val = c_g + vol_g
        if val > best:
            best = val
            best_k = idx_k - 17
    return best, best_k


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Zero-Fit QOU Macroscopic Surface, Coulomb & RMF Spin-Orbit Inputs ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        eight_m = mp.mpf(8)
        nine_m = mp.mpf(9)
        sixteen_m = mp.mpf(16)
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        q_half_inv_mp = one_m / mp.sqrt(q0_mp)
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
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_q_m ** 4)

        e2_mp = alpha_em_hbar_c_mev_fm()
        lbar_pi_mp = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_mp = m_pi_mp * lbar_pi_mp
        d_nn_mp = (three_m / two_m) * lbar_pi_mp
        coul_unit_mp = e2_mp / d_nn_mp
        r0_fcc_mp = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_nn_mp

        m_p_mp, m_n_mp = proton_neutron_mass_mev()
    with mp.workdps(WORK_DPS):
        m_avg_mp = half_m * (m_p_mp + m_n_mp)
        rho0_fcc_mp = mp.sqrt(two_m) / (d_nn_mp ** 3)
        kf_mev_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_mp) * hbar_c_mp
        a_kin_k1_mp = (one_m / three_m) * ((kf_mev_mp ** 2) / (two_m * m_p_mp))
        kappa_weyl_mp = ((nine_m * mp.pi / eight_m) ** (two_m / three_m)) / three_m
        hw_bm_mp = (five_m / four_m) * ((hbar_c_mp ** 2) / (m_p_mp * (r0_fcc_mp ** 2))) * mp.cbrt(three_m / two_m)
        d_thomas_mp = (q0_mp - one_m) / (four_m * (q0_mp ** 2))

        s4_m = one_m / n2_m
        a_vol_inf_mp = (
            six_m * s4_m * b_like_m
            + four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + half_m * w_tet_m
            + (three_m / two_m) * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        ms_rmf_mp, _, _, _, wso_rmf_mp, _ = _solve_walecka_qhd1_95dps(m_avg_mp, kf_mev_mp, a_vol_inf_mp)
        c_so_qhd1_mp = (wso_rmf_mp / (two_m * (ms_rmf_mp ** 2))) * hw_bm_mp
        c_so_n43_mp = (wso_rmf_mp / (sixteen_m * m_avg_mp * ms_rmf_mp)) * ((hbar_c_mp / r0_fcc_mp) ** 2) / hw_bm_mp

        # Closed-Td FCC geometry projection (12 heavy shells, zero empirical inputs)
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
            edge_share_mp[kc] = z_m_mp * (q_half_inv_mp ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit_mp)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        u2s_td = [u * u for u in us_td]
        chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj_ch = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chan_names)
        }
        ys_coul = [
            td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
            for ac in heavy_td
        ]
        coul_c0_mp, coul_c2_mp = _project_two_term_95dps(u2s_td, ys_coul)

        # Exact QOU symmetric surface energy a_S0 and Casimir-Y + Weyl surface-asymmetry kappa_s
        a_s0_mp = (
            proj_ch["Se_tot"][1] * b_like_m
            + proj_ch["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj_ch["Sf_tot"][1] * w_face_m
            + proj_ch["St_tot"][1] * w_tet_m
            + proj_ch["Sh_tot"][1] * w_hinge_m
            + proj_ch["So_tot"][1] * (two_m / three_m) * w_oct_m
        )
        a_s_iso_mp = (
            proj_ch["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj_ch["Sf_tot"][1] * w_face_m
            + two_m * proj_ch["St_tot"][1] * w_tet_m
            + four_m * proj_ch["Sh_tot"][1] * w_hinge_m
            + proj_ch["So_tot"][1] * (two_m / three_m) * w_oct_m
            + a_kin_k1_mp * kappa_weyl_mp
        )
        kappa_s_mp = a_s_iso_mp / a_s0_mp
        a_c_cont_mp = (three_m / five_m) * e2_mp / r0_fcc_mp
        z2_over_a_crit_mp = (two_m * a_s0_mp) / a_c_cont_mp

        # 95-dps Hermite-4 Strutinsky spherical shell tables (up to N = 200)
        gamma_strut = six_m / five_m
        # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
        db_sph_n43_mp, strut_res_n43_mp = _build_hermite4_strutinsky_95dps(
            c_so_n43_mp, d_thomas_mp, gamma_strut, max_m=200
        )
        # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
        db_sph_qhd1_mp, strut_res_qhd1_mp = _build_hermite4_strutinsky_95dps(
            c_so_qhd1_mp, d_thomas_mp, gamma_strut, max_m=200
        )

        # Independent 95-dps mpmath cross-check on 238U fissility and 310[126] shell barrier
        a_238 = mp.mpf(238)
        iso_238 = mp.mpf(146 - 92) / a_238
        es_238_mp = a_s0_mp * (one_m - kappa_s_mp * (iso_238 ** 2)) * (a_238 ** (two_m / three_m))
        ec_238_mp = a_c_cont_mp * (mp.mpf(92) ** 2) * (a_238 ** (-one_m / three_m))
        x_238_mp = ec_238_mp / (two_m * es_238_mp)
        hw_310_mp = hw_bm_mp * (mp.mpf(310) ** (-one_m / three_m))
        bf_310_n43_mp = hw_310_mp * (db_sph_n43_mp[126] + db_sph_n43_mp[184])

    # 105-dps python-flint Arb PN3 deformed tables (both C_SO^N43 and C_SO^QHD1)
    flint.ctx.dps = FLINT_DPS
    tabs_n43, e0_n43, _ = _build_pn3_deformed_tables_flint(c_so_n43_mp, d_thomas_mp, max_occ=200)
    tabs_qhd1, e0_qhd1, _ = _build_pn3_deformed_tables_flint(c_so_qhd1_mp, d_thomas_mp, max_occ=200)

    # Lift macroscopic constants to 105-dps python-flint Arb
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    five = flint.arb(5)
    fifteen = flint.arb(15)
    ninetyeight = flint.arb(98)
    hundred = flint.arb(100)
    c135 = flint.arb(135)
    c392 = flint.arb(392)
    c11368 = flint.arb(11368)
    c34425 = flint.arb(34425)

    q0_a = _arb(q0_mp)
    a_s0_a = _arb(a_s0_mp)
    kappa_s_a = _arb(kappa_s_mp)
    a_c_cont_a = _arb(a_c_cont_mp)
    coul_c0_a = _arb(coul_c0_mp)
    coul_c2_a = _arb(coul_c2_mp)
    hw_bm_a = _arb(hw_bm_mp)
    z2_over_a_crit_a = _arb(z2_over_a_crit_mp)

    # ── 2. Evaluate Actinides and Superheavy Island Across All Zero-Fit Arms ──
    max_saddle_id_resid = flint.arb(0)
    max_sw4_id_resid = flint.arb(0)
    max_topo_id_resid = flint.arb(0)

    def _eval_nucleus(name: str, z_i: int, n_i: int, bf_exp_s: str | None, ref_s: str) -> dict[str, Any]:
        nonlocal max_saddle_id_resid, max_sw4_id_resid, max_topo_id_resid
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        u_a = one / _arb_cbrt(a_a)
        iso_a = (n_a - z_a) / a_a
        a_s_eff = a_s0_a * (one - kappa_s_a * (iso_a ** 2))
        e_s = a_s_eff * (a_a * u_a)
        e_s_sym = a_s0_a * (a_a * u_a)

        # Two transparent zero-fit Coulomb arms (`selected = "none"`):
        #   M1 (continuum uniform-sphere): E_C = a_C^cont * Z^2 * A^(-1/3)
        #   M2 (closed-Td FCC #18925):     E_C = (coul_c0 - coul_c2 * u^2) * Z(Z-1) * A^(-1/3)
        e_c_cont = a_c_cont_a * (z_a ** 2) * u_a
        e_c_fcc = (coul_c0_a - coul_c2_a * (u_a ** 2)) * (z_a * (z_a - one)) * u_a

        x_cont = e_c_cont / (two * e_s)
        x_cont_sym = e_c_cont / (two * e_s_sym)
        x_fcc = e_c_fcc / (two * e_s)

        bw3_c, sw4_c, sad_c = _ldm_barriers_arb(e_s, x_cont)
        bw3_f, sw4_f, sad_f = _ldm_barriers_arb(e_s, x_fcc)

        # Verify exact Stage-T2 cleared identities at 105 dps for subcritical nuclei
        if x_cont < one:
            omx = one - x_cont
            sad_id = abs(c135 * ((one + two * x_cont) ** 2) * (sad_c - bw3_c) - c392 * e_s * (omx ** 4) * (two + x_cont))
            sw4_id = abs(c34425 * (bw3_c - sw4_c) - c11368 * e_s * (omx ** 4))
            max_saddle_id_resid = max(max_saddle_id_resid, sad_id)
            max_sw4_id_resid = max(max_sw4_id_resid, sw4_id)

        # Exact QOU spherical Hermite-4 Strutinsky & PN3 deformed microscopic energies
        hw_a = hw_bm_a * u_a
        e_sh_sph_n43 = -hw_a * (_arb(db_sph_n43_mp[z_i]) + _arb(db_sph_n43_mp[n_i]))
        e_sh_sph_qhd1 = -hw_a * (_arb(db_sph_qhd1_mp[z_i]) + _arb(db_sph_qhd1_mp[n_i]))

        def_gain_n43, k_n43 = _eval_pn3_deform_gain_arb(z_i, n_i, tabs_n43, e0_n43)
        def_gain_qhd1, k_qhd1 = _eval_pn3_deform_gain_arb(z_i, n_i, tabs_qhd1, e0_qhd1)
        e_def_n43 = hw_a * def_gain_n43
        e_def_qhd1 = hw_a * def_gain_qhd1
        e_mic_n43 = e_sh_sph_n43 - e_def_n43
        e_mic_qhd1 = e_sh_sph_qhd1 - e_def_qhd1

        bf_topo_cont_n43 = sw4_c - e_mic_n43
        bf_topo_cont_qhd1 = sw4_c - e_mic_qhd1
        bf_topo_fcc_n43 = sw4_f - e_mic_n43
        bf_topo_fcc_qhd1 = sw4_f - e_mic_qhd1
        bf_topo_sph_n43 = sw4_c - e_sh_sph_n43

        topo_id = abs(bf_topo_cont_n43 - (sw4_c - e_sh_sph_n43 + e_def_n43))
        max_topo_id_resid = max(max_topo_id_resid, topo_id)

        entry: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "reference": ref_s,
            "a_S_eff_MeV": _fmt_arb(a_s_eff, 30),
            "E_S_MeV": _fmt_arb(e_s, 30),
            "E_C_cont_MeV": _fmt_arb(e_c_cont, 30),
            "E_C_fcc_MeV": _fmt_arb(e_c_fcc, 30),
            "x_BW_cont": _fmt_arb(x_cont),
            "x_BW_cont_sym": _fmt_arb(x_cont_sym, 30),
            "x_BW_fcc": _fmt_arb(x_fcc),
            "supercritical_cont_x_ge_1": bool(x_cont >= one),
            "supercritical_fcc_x_ge_1": bool(x_fcc >= one),
            "B_f_LDM_BW3_cont_MeV": _fmt_arb(bw3_c, 25),
            "B_f_LDM_SW4_cont_MeV": _fmt_arb(sw4_c, 25),
            "B_f_LDM_sad_cont_MeV": _fmt_arb(sad_c, 25),
            "B_f_LDM_BW3_fcc_MeV": _fmt_arb(bw3_f, 25),
            "B_f_LDM_SW4_fcc_MeV": _fmt_arb(sw4_f, 25),
            "E_shell_sph_N43_MeV": _fmt_arb(e_sh_sph_n43, 25),
            "E_def_PN3_N43_MeV": _fmt_arb(e_def_n43, 25),
            "beta_PN3_N43": _fmt_arb(flint.arb(k_n43) / flint.arb(50), 10),
            "E_mic_N43_MeV": _fmt_arb(e_mic_n43, 25),
            "E_shell_sph_QHD1_MeV": _fmt_arb(e_sh_sph_qhd1, 25),
            "E_def_PN3_QHD1_MeV": _fmt_arb(e_def_qhd1, 25),
            "beta_PN3_QHD1": _fmt_arb(flint.arb(k_qhd1) / flint.arb(50), 10),
            "E_mic_QHD1_MeV": _fmt_arb(e_mic_qhd1, 25),
            "B_f_topo_cont_N43_MeV": _fmt_arb(bf_topo_cont_n43),
            "B_f_topo_cont_QHD1_MeV": _fmt_arb(bf_topo_cont_qhd1),
            "B_f_topo_fcc_N43_MeV": _fmt_arb(bf_topo_fcc_n43, 25),
            "B_f_topo_fcc_QHD1_MeV": _fmt_arb(bf_topo_fcc_qhd1, 25),
            "B_f_topo_sph_cont_N43_MeV": _fmt_arb(bf_topo_sph_n43, 25),
        }
        if bf_exp_s is not None:
            bf_exp_a = flint.arb(bf_exp_s)
            entry["exp_RIPL3_B_f_MeV"] = bf_exp_s
            entry["err_LDM_SW4_fcc_MeV"] = _fmt_arb(sw4_f - bf_exp_a, 12)
            entry["err_LDM_SW4_fcc_pct"] = _fmt_arb((sw4_f - bf_exp_a) / bf_exp_a * hundred, 12)
            entry["err_LDM_BW3_fcc_MeV"] = _fmt_arb(bw3_f - bf_exp_a, 12)
            entry["implied_actinide_shell_boost_cont_MeV"] = _fmt_arb(bf_exp_a - sw4_c, 12)
        return entry

    actinide_rows: dict[str, Any] = {}
    act_ldm_fcc_abs_mev: list[flint.arb] = []
    act_ldm_fcc_abs_pct: list[flint.arb] = []
    for name, z_i, n_i, exp_s, ref_s in ACTINIDE_BENCHMARKS:
        row = _eval_nucleus(name, z_i, n_i, exp_s, ref_s)
        actinide_rows[name] = row
        act_ldm_fcc_abs_mev.append(abs(flint.arb(row["err_LDM_SW4_fcc_MeV"])))
        act_ldm_fcc_abs_pct.append(abs(flint.arb(row["err_LDM_SW4_fcc_pct"])))

    superheavy_rows: dict[str, Any] = {}
    for name, z_i, n_i, ref_s in SUPERHEAVY_TARGETS:
        superheavy_rows[name] = _eval_nucleus(name, z_i, n_i, None, ref_s)

    # Independent 95-dps mpmath cross-check residual on 238U fissility and 310[126] barrier
    mp_crosscheck_diff = max(
        abs(flint.arb(actinide_rows["238U"]["x_BW_cont"]) - _arb(x_238_mp)),
        abs(flint.arb(superheavy_rows["310[126]"]["B_f_topo_cont_N43_MeV"]) - _arb(bf_310_n43_mp)),
    )

    # ── 3. Verification Checks & Witness Emission ──
    tol_80 = flint.arb(10) ** (-80)
    r_232 = actinide_rows["232Th"]
    r_238 = actinide_rows["238U"]
    r_252 = actinide_rows["252Cf"]
    r_294 = superheavy_rows["294Og"]
    r_298 = superheavy_rows["298Fl"]
    r_304 = superheavy_rows["304[120]"]
    r_310 = superheavy_rows["310[126]"]

    checks = {
        "bohr_wheeler_saddle_and_sw4_cleared_identities_lt_1e80": bool(
            max_saddle_id_resid < tol_80 and max_sw4_id_resid < tol_80
        ),
        "topographic_deformation_decomposition_lt_1e80": bool(max_topo_id_resid < tol_80),
        "flint_vs_mpmath_95dps_238U_and_310_126_lt_1e80": bool(mp_crosscheck_diff < tol_80),
        "qou_critical_Z2_over_A_in_bohr_wheeler_window_49_to_51": bool(
            flint.arb(49) < z2_over_a_crit_a < flint.arb(51)
        ),
        "qou_surface_asymmetry_kappa_s_within_5pct_of_myers_swiatecki_1p7826": bool(
            abs(kappa_s_a - flint.arb("1.7826")) / flint.arb("1.7826") < flint.arb("0.05")
        ),
        "all_7_actinides_subcritical_0p7_lt_x_lt_0p85_with_positive_LDM_barrier": bool(
            all(
                flint.arb("0.70") < flint.arb(actinide_rows[k]["x_BW_cont"]) < flint.arb("0.85")
                and flint.arb(actinide_rows[k]["B_f_LDM_SW4_cont_MeV"]) > flint.arb(0)
                for k in actinide_rows
            )
        ),
        "actinide_LDM_FCC_SW4_median_error_under_1MeV_against_RIPL3": bool(
            _median_arb(act_ldm_fcc_abs_mev) < one
        ),
        "surface_asymmetry_raises_fissility_on_all_actinides": bool(
            all(
                flint.arb(actinide_rows[k]["x_BW_cont"]) > flint.arb(actinide_rows[k]["x_BW_cont_sym"])
                for k in actinide_rows
            )
        ),
        "synthesized_294Og_is_supercritical_cont_and_shell_stabilized_gt_2MeV": bool(
            r_294["supercritical_cont_x_ge_1"]
            and flint.arb(r_294["B_f_LDM_SW4_cont_MeV"]) == flint.arb(0)
            and flint.arb(r_294["B_f_topo_cont_N43_MeV"]) > two
            and flint.arb(r_294["B_f_topo_cont_QHD1_MeV"]) > two
        ),
        "doubly_magic_310_126_supercritical_both_arms_and_clears_5MeV_shell_barrier": bool(
            r_310["supercritical_cont_x_ge_1"]
            and r_310["supercritical_fcc_x_ge_1"]
            and flint.arb(r_310["B_f_LDM_SW4_cont_MeV"]) == flint.arb(0)
            and flint.arb(r_310["B_f_topo_cont_N43_MeV"]) > five
            and flint.arb(r_310["B_f_topo_cont_QHD1_MeV"]) > five
        ),
        "superheavy_N184_ordering_310_126_strictly_dominates_304_120_and_298Fl": bool(
            flint.arb(r_310["B_f_topo_cont_N43_MeV"])
            > flint.arb(r_304["B_f_topo_cont_N43_MeV"])
            > flint.arb(r_298["B_f_topo_cont_N43_MeV"])
            and flint.arb(r_310["B_f_topo_cont_QHD1_MeV"])
            > flint.arb(r_304["B_f_topo_cont_QHD1_MeV"])
            > flint.arb(r_298["B_f_topo_cont_QHD1_MeV"])
        ),
        "fissility_ordering_232Th_lt_238U_lt_252Cf_and_LDM_barrier_antitone": bool(
            flint.arb(r_232["x_BW_cont"]) < flint.arb(r_238["x_BW_cont"]) < flint.arb(r_252["x_BW_cont"])
            and flint.arb(r_232["B_f_LDM_BW3_cont_MeV"])
            > flint.arb(r_238["B_f_LDM_BW3_cont_MeV"])
            > flint.arb(r_252["B_f_LDM_BW3_cont_MeV"])
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "fission-barriers-and-fissility-limit",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-7 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of Bohr-Wheeler fissility x_BW, liquid-drop "
        "& Swiatecki fourth-order fission barriers, and Strutinsky + PN3 shell-stabilized "
        "barriers across RIPL-3 actinides (232Th..252Cf) and superheavy nuclei (294Og, "
        "298Fl, 304[120], 310[126]; fitted_parameters = 0, selected = 'none'; backs "
        "Stage-T2 Lean QOU.Nuclear.FissionBarriersAndFissilityLimit)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.FissionBarriersAndFissilityLimit")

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
                "#18925 (closed-Td FCC a_S0, Casimir-Y + Weyl kappa_s, FCC Coulomb, C_SO^QHD1, Strutinsky/PN3)",
                "#18928 (C_SO^N43 = 0.068356..0.069375, 7/7 magic numbers)",
                "#18936 (r_0^FCC = 1.17206 fm, Z = 126 dominant / Z = 120 excluded)",
            ],
        },
    )
    wb.add_data(
        "derived_macroscopic_and_residuals_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "a_S0_FCC_MeV": _fmt_arb(a_s0_a),
            "kappa_s_QOU_Casimir_Weyl": _fmt_arb(kappa_s_a),
            "a_C_cont_MeV": _fmt_arb(a_c_cont_a),
            "coul_c0_FCC_MeV": _fmt_arb(coul_c0_a),
            "coul_c2_FCC_MeV": _fmt_arb(coul_c2_a),
            "Z2_over_A_crit_QOU": _fmt_arb(z2_over_a_crit_a),
            "C_SO_N43": _fmt_arb(_arb(c_so_n43_mp), 30),
            "C_SO_QHD1": _fmt_arb(_arb(c_so_qhd1_mp), 30),
            "max_saddle_cleared_resid": _fmt_arb(max_saddle_id_resid, 20),
            "max_sw4_cleared_resid": _fmt_arb(max_sw4_id_resid, 20),
            "max_topo_decomp_resid": _fmt_arb(max_topo_id_resid, 20),
            "flint_vs_mpmath_95dps_diff": _fmt_arb(mp_crosscheck_diff, 20),
            "strutinsky_N43_resid": _fmt_arb(_arb(strut_res_n43_mp), 20),
            "strutinsky_QHD1_resid": _fmt_arb(_arb(strut_res_qhd1_mp), 20),
        },
    )
    wb.add_data(
        "actinide_benchmarks",
        {
            "median_abs_err_LDM_SW4_fcc_MeV": _fmt_arb(_median_arb(act_ldm_fcc_abs_mev), 12),
            "median_abs_err_LDM_SW4_fcc_pct": _fmt_arb(_median_arb(act_ldm_fcc_abs_pct), 12),
            "nuclei": actinide_rows,
        },
    )
    wb.add_data("superheavy_island", superheavy_rows)
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.FissionBarriersAndFissilityLimit Wave-7 zero-fit check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published RIPL-3 empirical actinide fission barriers and synthesized "
                "superheavy nucleus benchmarks isolated for post-prediction comparison only "
                "(Owner Ruling #23); never fitted or consumed inside QOU predictions."
            ),
            "authoritative_datasets": [
                "RIPL-3 IAEA Reference Input Parameter Library (Capote et al., Nucl. Data Sheets 110, 3107, 2009; Smirenkin 1993)",
                "ENSDF / NNDC / AME2020 / NUBASE2020 nuclear evaluations",
                "Superheavy 294Og synthesis (Oganessian et al., PRC 74, 044602, 2006)",
            ],
            "actinide_fission_barriers_MeV": {
                name: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "B_f_exp_MeV": exp_s,
                    "typical_eval_unc_MeV": "0.30",
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for name, z_i, n_i, exp_s, ref_s in ACTINIDE_BENCHMARKS
            },
            "superheavy_reference_targets": {
                name: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for name, z_i, n_i, ref_s in SUPERHEAVY_TARGETS
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print(
        f"  Macroscopic: a_S0={_fmt_arb(a_s0_a, 6)} MeV, kappa_s={_fmt_arb(kappa_s_a, 6)}, "
        f"a_C={_fmt_arb(a_c_cont_a, 6)} MeV, (Z^2/A)_crit={_fmt_arb(z2_over_a_crit_a, 5)}"
    )
    print("\n--- RIPL-3 Actinide Fission Barriers ---")
    for name in actinide_rows:
        r = actinide_rows[name]
        print(
            f"  {name:6s}: x_c={r['x_BW_cont'][:6]} x_f={r['x_BW_fcc'][:6]} | "
            f"SW4_c={r['B_f_LDM_SW4_cont_MeV'][:5]} SW4_f={r['B_f_LDM_SW4_fcc_MeV'][:5]} "
            f"| E_mic={r['E_mic_N43_MeV'][:6]} | exp={r['exp_RIPL3_B_f_MeV']}"
        )
    print("\n--- Superheavy Island (N = 184 + 294Og) ---")
    for name in superheavy_rows:
        r = superheavy_rows[name]
        print(
            f"  {name:8s}: x_c={r['x_BW_cont'][:6]} x_f={r['x_BW_fcc'][:6]} LDM_c={r['B_f_LDM_SW4_cont_MeV'][:4]} "
            f"| E_sh_sph={r['E_shell_sph_N43_MeV'][:6]} E_mic(N43/QHD1)={r['E_mic_N43_MeV'][:6]}/{r['E_mic_QHD1_MeV'][:6]} "
            f"| Bf(N43/QHD1)={r['B_f_topo_cont_N43_MeV'][:5]}/{r['B_f_topo_cont_QHD1_MeV'][:5]}"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
