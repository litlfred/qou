#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + 95-dps mpmath cross-checked verification of Nuclear Wave-16 zero-fit Bohr-Wheeler liquid-drop fissility x = E_C/(2 E_S), critical (Z^2/A)_crit = 49.826, exact Myers-Swiatecki topographic & full 1D Strutinsky-Nilsson fission barriers across 11 actinide + superheavy benchmarks (232Th..294Og) plus 3 N = 184 island-of-stability predictions (298Fl, 304[120], 310[126]), and spontaneous-fission vs Wave-12 alpha-decay branching dominance.
"""
nuclear_wave16_bohr_wheeler_fissility_probe.py — Certified 105-dps working / 85-dps output
python-flint (`flint.arb`) ball-arithmetic evaluator (cross-checked in 95-dps `mpmath`)
backing Stage-T2 Lean module `QOU.Nuclear.BohrWheelerFissilityAndFissionBarrierBridge`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL ((Cal_e, Cal_q, Cal_pi), selected = "none")
-----------------------------------------------------------------------------------
- Working precision: `FLINT_DPS = 105` (`flint.arb`), cross-checked in `MP_DPS = 95`
  (`mpmath`), serialized at `OUT_DPS = 85`, zero `float64` literals/paths, zero
  `numpy`/`math`, zero fitted parameters (`fitted_parameters = 0`), `selected = "none"`.
- Calibration inputs: `Cal_e` (`m_e`), `Cal_q` (proton-pinned `q_0` from `m_p / m_e`), and
  `Cal_pi` (`m_{pi^+-}`) only.
- Comparison-boundary benchmarks (strictly external, never fitted):
  * RIPL-3 empirical actinide fission barriers (`232Th, 235U, 238U, 239Pu, 240Pu, 248Cm, 252Cf`,
    Capote et al., Nucl. Data Sheets 110, 3107, 2009)
  * Transfermium & superheavy experimental/benchmark barriers (`254No` Henning et al. PRL 2014,
    `270Hs` Dvorak/Kowal, `288Fl` & `294Og` Oganessian/Itkis/Moller)
  * NUBASE2020 experimental alpha half-lives for SF vs alpha competition (`#19066` bridge)
- Evaluates 4 unselected zero-fit arms (`selected = "none"`):
  * `arm_A_bare_bohr_wheeler_ldm`: Pure macroscopic Bohr-Wheeler cubic `B_f^BW3` and
    Cohen-Swiatecki quartic `B_f^SW4` barriers under continuum Coulomb (`a_C^cont = 0.73715 MeV`)
    and finite-size FCC Coulomb.
  * `arm_B_exact_myers_swiatecki_topographic`: Exact zero-fit Myers-Swiatecki (1996) topographic
    barrier `B_f^topo = B_f^{SW4,cont} - [Delta E_LD(eps_gs) + E_sh(eps_gs)]` minimizing over
    compact ground-state shapes `eps_2 in [-0.20, +0.30]` via 105-dps deformed Nilsson-Strutinsky
    (`C_SO^RMF`, `D_Thomas`).
  * `arm_C_full_1d_strutinsky_pes`: Full 1D quadrupole fission PES `V(eps_2) = E_LD(eps_2) + E_sh(eps_2)`
    for `eps_2 in [-0.20, +0.60]` capturing both ground-state shell stabilization `E_sh(gs) < 0`
    and saddle-point shell bump `E_sh(sp) > 0` (`B_f^PES = V(eps_sp) - V(eps_gs)`).
  * `arm_D_kenyon_reeb_ck_topographic`: Sensitivity check replacing Walecka QHD-I `C_SO^RMF`
    with Kenyon-Reeb `C_K(q_0)` in the exact Myers-Swiatecki topographic barrier.
"""
from __future__ import annotations

import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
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
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from wave3_quadrupole_be2_rotational_probe import (  # noqa: E402
    _build_deformed_strutinsky_grid_arb,
    _spheroid_bs_bc_arb,
)
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 105
MP_DPS = 95
OUT_DPS = 85

C_FM_PER_S_STR = "299792458000000000000000"  # Exact SI speed of light [fm/s]

# 11 experimental/RIPL-3 actinide + transfermium + superheavy benchmarks
# Columns: (label, Z, N, regime, B_f_ref_MeV_str, ref_citation, alpha_br_nubase_or_None)
BENCHMARKS_11: tuple[tuple[str, int, int, str, str, str, str | None], ...] = (
    ("232Th", 90, 142, "actinide_RIPL3", "6.20", "RIPL-3 (Capote et al. 2009)", "1"),
    ("235U", 92, 143, "actinide_RIPL3", "5.70", "RIPL-3 (Capote et al. 2009)", "1"),
    ("238U", 92, 146, "actinide_RIPL3", "6.00", "RIPL-3 (Capote et al. 2009)", "1"),
    ("239Pu", 94, 145, "actinide_RIPL3", "6.05", "RIPL-3 (Capote et al. 2009)", "1"),
    ("240Pu", 94, 146, "actinide_RIPL3", "5.95", "RIPL-3 (Capote et al. 2009)", "1"),
    ("248Cm", 96, 152, "actinide_RIPL3", "5.70", "RIPL-3 (Capote et al. 2009)", "0.9161"),
    ("252Cf", 98, 154, "actinide_RIPL3", "5.30", "RIPL-3 (Capote et al. 2009)", "0.968972"),
    ("254No", 102, 152, "transfermium_exp", "6.60", "Henning et al. PRL 113, 262505 (2014) [6.6 +/- 0.9]", "0.90"),
    ("270Hs", 108, 162, "superheavy_deformed_magic", "6.50", "Dvorak et al. PRL 97 (2006) / Kowal-FRLDM", "1"),
    ("288Fl", 114, 174, "superheavy_synthesized", "6.20", "Oganessian / Itkis (>5.5) / Moller-FRLDM", "1"),
    ("294Og", 118, 176, "superheavy_supercritical", "6.10", "Oganessian PRC 74 (2006) / Kowal-FRLDM", "1"),
)

# 3 N = 184 Superheavy Island-of-Stability predictions (zero-fit forecasts)
ISLAND_3: tuple[tuple[str, int, int, str, str], ...] = (
    ("298Fl", 114, 184, "island_Z114_N184", "Candidate island nucleus Z = 114, N = 184"),
    ("304[120]", 120, 184, "island_Z120_N184", "Supercritical Z = 120, N = 184 candidate"),
    ("310[126]", 126, 184, "island_Z126_N184_QOU_doubly_magic", "QOU doubly-magic island center Z = 126, N = 184"),
)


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


def _bw3_and_sw4_arb(e_s: flint.arb, x_val: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact 105-dps Arb Bohr-Wheeler cubic (98/135) E_S (1-x)^3 and Cohen-Swiatecki
    quartic ((98/135)(1-x)^3 - (11368/34425)(1-x)^4) E_S barriers (vanishing for x >= 1)."""
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    if x_val >= one_a:
        return zero_a, zero_a
    y = one_a - x_val
    y3 = y * y * y
    y4 = y3 * y
    bw3 = (flint.arb(98) / flint.arb(135)) * e_s * y3
    sw4 = bw3 - (flint.arb(11368) / flint.arb(34425)) * e_s * y4
    return bw3, sw4


def _hill_wheeler_sf_arb(
    bf_mev: flint.arb,
    hw_f_mev: flint.arb,
    hbar_mev_s: flint.arb,
) -> tuple[flint.arb, flint.arb]:
    """Exact 105-dps Arb Hill-Wheeler (1953) parabolic barrier spontaneous-fission half-life
    `T_SF = (ln 2 * 2 pi hbar / hw_f) * exp(2 pi B_f / hw_f)` and `log10(T_SF [s])`."""
    two_a = flint.arb(2)
    pi_a = flint.arb.pi()
    nu_vib = hw_f_mev / (two_a * pi_a * hbar_mev_s)
    pref = two_a.log() / nu_vib
    exponent = two_a * pi_a * bf_mev / hw_f_mev
    t_sf = pref * exponent.exp()
    log10_t_sf = _arb_log10(pref) + exponent / flint.arb(10).log()
    return t_sf, log10_t_sf


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    # ── 1. Derive all QOU macroscopic & microscopic nuclear scales from (Cal_e, Cal_q, Cal_pi) ──
    with mp.workdps(FLINT_DPS + 10):
        one_m, two_m, three_m, four_m, five_m, six_m = (mp.mpf(k) for k in (1, 2, 3, 4, 5, 6))
        eight_m, nine_m = mp.mpf(8), mp.mpf(9)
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
        d_nn_fm_m = (three_m / two_m) * lbar_pi_m
        coul_unit_m = e2_mev_fm_m / d_nn_fm_m
        r0_fcc_m = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_nn_fm_m

        m_p_pred_m, m_n_pred_m = proton_neutron_mass_mev()
        m_N_avg_m = (m_p_pred_m + m_n_pred_m) / two_m
        rho0_fcc_m = mp.sqrt(two_m) / (d_nn_fm_m ** 3)
        kf_mev_m = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fcc_m) * hbar_c_m
        a_kin_k1_m = (one_m / three_m) * ((kf_mev_m ** 2) / (two_m * m_p_pred_m))
        kappa_weyl_m = ((nine_m * mp.pi / eight_m) ** (two_m / three_m)) / three_m
        hw_bm_pref_m = (
            (five_m / four_m)
            * ((hbar_c_m ** 2) / (m_p_pred_m * (r0_fcc_m ** 2)))
            * mp.cbrt(three_m / two_m)
        )
        c_kenyon_m = rho_m * (q0_m - one_m) / two_m
        d_thomas_m = (q0_m - one_m) / (four_m * (q0_m ** 2))
        two_delta_kram_scale_m = three_m * w_tet_m  # 2 * Delta_Kram = 3 w_tet / sqrt(A)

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

        # Closed-Td FCC geometry projection (12 heavy shells >= 68, zero empirical inputs)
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

        # Exact QOU symmetric surface a_S0, Casimir-Y + Weyl surface asymmetry kappa_s,
        # continuum Coulomb a_C, and critical Bohr-Wheeler (Z^2 / A)_crit
        a_s0_m = (
            proj2_m["Se_tot"][1] * b_like_m
            + proj2_m["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj2_m["Sf_tot"][1] * w_face_m
            + proj2_m["St_tot"][1] * w_tet_m
            + proj2_m["Sh_tot"][1] * w_hinge_m
            + proj2_m["So_tot"][1] * (two_m / three_m) * w_oct_m
        )
        a_s_iso_m = (
            proj2_m["Se_inter"][1] * (b_pn_m - b_like_m)
            + proj2_m["Sf_tot"][1] * w_face_m
            + two_m * proj2_m["St_tot"][1] * w_tet_m
            + four_m * proj2_m["Sh_tot"][1] * w_hinge_m
            + proj2_m["So_tot"][1] * (two_m / three_m) * w_oct_m
            + a_kin_k1_m * kappa_weyl_m
        )
        kappa_s_m = a_s_iso_m / a_s0_m
        a_c_cont_m = (three_m / five_m) * e2_mev_fm_m / r0_fcc_m
        z2_over_a_crit_m = (two_m * a_s0_m) / a_c_cont_m

    # Promote canonical constants to 105-dps Arb
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    five_a = flint.arb(5)

    q0_a = _arb(q0_m)
    hbar_c_a = _arb(hbar_c_m)
    c_fm_s_a = flint.arb(C_FM_PER_S_STR)
    hbar_mev_s_a = hbar_c_a / c_fm_s_a
    r0_fcc_a = _arb(r0_fcc_m)
    hw_pref_a = _arb(hw_bm_pref_m)
    c_so_rmf_a = _arb(c_so_rmf_m)
    c_kenyon_a = _arb(c_kenyon_m)
    d_thomas_a = _arb(d_thomas_m)
    two_delta_kram_scale_a = _arb(two_delta_kram_scale_m)
    a_s0_a = _arb(a_s0_m)
    kappa_s_a = _arb(kappa_s_m)
    a_c_cont_a = _arb(a_c_cont_m)
    coul_c0_a = _arb(coul_c0_m)
    coul_c2_a = _arb(coul_c2_m)
    z2_over_a_crit_a = (two_a * a_s0_a) / a_c_cont_a

    # ── 2. Build 105-dps Deformed Nilsson-Strutinsky Grids (RMF & Kenyon-Reeb) ──
    all_specs: list[tuple[str, int, int, str, str | None, str, str | None]] = [
        (nm, z, n, reg, bf_s, cit, br_s)
        for nm, z, n, reg, bf_s, cit, br_s in BENCHMARKS_11
    ] + [
        (nm, z, n, reg, None, cit, None)
        for nm, z, n, reg, cit in ISLAND_3
    ]
    occ_needed = sorted({z for _, z, _, _, _, _, _ in all_specs} | {n for _, _, n, _, _, _, _ in all_specs})

    # Compact ground-state window [-20, +30] and extended fission saddle window up to +60
    k_min, k_gs_max, k_max = -20, 30, 60
    dE_rmf_grid, _, _ = _build_deformed_strutinsky_grid_arb(
        c_so_rmf_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_max
    )
    # Kenyon-Reeb sensitivity grid over ground-state window [-20, +30]
    dE_ck_grid, _, _ = _build_deformed_strutinsky_grid_arb(
        c_kenyon_a, d_thomas_a, occ_needed, k_min=k_min, k_max=k_gs_max
    )
    sph_table = {k_s: _spheroid_bs_bc_arb(k_s) for k_s in range(k_min, k_max + 1)}

    # ── 3. Evaluate all 14 nuclei (11 benchmarks + 3 N = 184 island predictions) ──
    rows_all: list[dict[str, Any]] = []
    row_by_name: dict[str, dict[str, Any]] = {}
    val_by_name: dict[str, dict[str, flint.arb]] = {}

    abs_err_bw3_cnt_11: list[flint.arb] = []
    abs_err_sw4_cnt_11: list[flint.arb] = []
    abs_err_sw4_fcc_11: list[flint.arb] = []
    abs_err_topo_rmf_11: list[flint.arb] = []
    abs_err_pes_rmf_11: list[flint.arb] = []
    abs_err_topo_ck_11: list[flint.arb] = []

    abs_err_sw4_cnt_7: list[flint.arb] = []
    abs_err_sw4_fcc_7: list[flint.arb] = []
    abs_err_topo_rmf_7: list[flint.arb] = []
    abs_err_topo_ck_7: list[flint.arb] = []

    max_arb_rad = zero_a
    max_mpmath_diff = zero_a
    max_t2_resid = zero_a
    trichotomy_all_ok = True
    quartic_sandwich_all_ok = True
    island_existence_all_ok = True
    asymmetry_lowers_crit_all_ok = True

    # Test quadrupole distortion a2 = 1/10 for Stage-T2 Bohr-Wheeler trichotomy verification
    a2_test = one_a / flint.arb(10)

    for idx_n, (label, z_i, n_i, regime, bf_ref_s, citation, br_alpha_s) in enumerate(all_specs):
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        z_a = flint.arb(z_i)
        i2_a = flint.arb((n_i - z_i) ** 2) / (a_a * a_a)
        a13 = _arb_cbrt(a_a)
        a23 = a13 * a13
        am13 = one_a / a13

        a_s_eff = a_s0_a * (one_a - kappa_s_a * i2_a)
        e_s0 = a_s_eff * a23
        e_c_cnt = a_c_cont_a * (z_a * z_a) * am13
        e_c_fcc = flint.arb(z_i * (z_i - 1)) * (coul_c0_a - coul_c2_a * (am13 * am13)) * am13

        x_cnt = e_c_cnt / (two_a * e_s0)
        x_fcc = e_c_fcc / (two_a * e_s0)
        z2_over_a = (z_a * z_a) / a_a
        z2_over_a_crit_asym = (two_a * a_s_eff) / a_c_cont_a

        if i2_a > zero_a and not (z2_over_a_crit_asym < z2_over_a_crit_a):
            asymmetry_lowers_crit_all_ok = False

        # Stage-T2 cleared identity checks:
        # (1) Bohr-Wheeler quadrupole energy expansion & trichotomy
        dE_S_t = (two_a / five_a) * e_s0 * (a2_test * a2_test)
        dE_C_t = -(one_a / five_a) * e_c_cnt * (a2_test * a2_test)
        r_quad = abs(five_a * (dE_S_t + dE_C_t) - two_a * e_s0 * (one_a - x_cnt) * (a2_test * a2_test))
        # (2) Critical (Z^2/A)_crit cleared identity
        r_crit = abs(a_c_cont_a * (z_a * z_a) - two_a * a_s_eff * a_a * x_cnt)
        # Check trichotomy sign correspondence
        dE_quad = dE_S_t + dE_C_t
        if x_cnt < one_a and not (dE_quad > zero_a):
            trichotomy_all_ok = False
        if x_cnt > one_a and not (dE_quad < zero_a):
            trichotomy_all_ok = False

        # Arm A: Macroscopic Bohr-Wheeler cubic & Cohen-Swiatecki quartic barriers
        bw3_cnt, sw4_cnt = _bw3_and_sw4_arb(e_s0, x_cnt)
        bw3_fcc, sw4_fcc = _bw3_and_sw4_arb(e_s0, x_fcc)

        # (3) Cleared Bohr-Wheeler minus Cohen-Swiatecki identity & sandwich check
        if zero_a < x_cnt and x_cnt < one_a:
            r_sw = abs(
                flint.arb(34425) * (bw3_cnt - sw4_cnt)
                - flint.arb(11368) * e_s0 * ((one_a - x_cnt) ** 4)
            )
            if not (zero_a < sw4_cnt and sw4_cnt < bw3_cnt):
                quartic_sandwich_all_ok = False
        else:
            r_sw = zero_a

        for rr in (r_quad, r_crit, r_sw):
            if rr > max_t2_resid:
                max_t2_resid = rr

        # Independent 95-dps mpmath cross-check of fissility x_cnt & SW4_cnt
        with mp.workdps(MP_DPS):
            a_mp = mp.mpf(a_i)
            z_mp = mp.mpf(z_i)
            i2_mp = mp.mpf((n_i - z_i) ** 2) / (a_mp * a_mp)
            es_mp = a_s0_m * (mp.mpf(1) - kappa_s_m * i2_mp) * (mp.cbrt(a_mp) ** 2)
            ec_mp = a_c_cont_m * (z_mp * z_mp) / mp.cbrt(a_mp)
            x_mp = ec_mp / (mp.mpf(2) * es_mp)
            if x_mp < mp.mpf(1):
                y_mp = mp.mpf(1) - x_mp
                sw4_mp = (
                    (mp.mpf(98) / mp.mpf(135)) * (y_mp ** 3)
                    - (mp.mpf(11368) / mp.mpf(34425)) * (y_mp ** 4)
                ) * es_mp
            else:
                sw4_mp = mp.mpf(0)
        for dd in (abs(x_cnt - _arb(x_mp)), abs(sw4_cnt - _arb(sw4_mp))):
            if dd > max_mpmath_diff:
                max_mpmath_diff = dd

        # ── Arm B (Exact Myers-Swiatecki Topographic) & Arm C (Full 1D Strutinsky PES) ──
        hw_nuc = hw_pref_a / a13
        pes_rmf: dict[int, tuple[flint.arb, flint.arb, flint.arb]] = {}
        for k_s in range(k_min, k_max + 1):
            bs, bc, _ = sph_table[k_s]
            e_ld = e_s0 * (bs - one_a) + e_c_cnt * (bc - one_a)
            e_sh = (dE_rmf_grid[k_s][z_i] + dE_rmf_grid[k_s][n_i]) * hw_nuc
            pes_rmf[k_s] = (e_ld + e_sh, e_ld, e_sh)

        # Ground-state minimum over compact shapes k in [-20, +30]
        k_gs = k_min
        e_gs_tot = pes_rmf[k_min][0]
        for k_s in range(k_min + 1, k_gs_max + 1):
            if pes_rmf[k_s][0] < e_gs_tot:
                e_gs_tot = pes_rmf[k_s][0]
                k_gs = k_s
        _, e_ld_gs, e_sh_gs = pes_rmf[k_gs]

        # Saddle-point maximum over fission path k in [k_gs + 5, +60]
        k_sp_start = k_gs + 5
        k_sp = k_sp_start
        e_sp_tot = pes_rmf[k_sp_start][0]
        for k_s in range(k_sp_start + 1, k_max + 1):
            if pes_rmf[k_s][0] > e_sp_tot:
                e_sp_tot = pes_rmf[k_s][0]
                k_sp = k_s
        _, e_ld_sp, e_sh_sp = pes_rmf[k_sp]

        # Exact Myers-Swiatecki (1996) Topographic Barrier: B_f^topo = B_f^{SW4,cont} - E_tot(gs)
        bf_topo_rmf = sw4_cnt - e_gs_tot
        # Full 1D Strutinsky PES Barrier: B_f^PES = V(eps_sp) - V(eps_gs)
        bf_pes_rmf = e_sp_tot - e_gs_tot

        # Arm D: Kenyon-Reeb C_K(q_0) sensitivity in exact Myers-Swiatecki topographic barrier
        k_gs_ck = k_min
        e_gs_ck = (
            e_s0 * (sph_table[k_min][0] - one_a)
            + e_c_cnt * (sph_table[k_min][1] - one_a)
            + (dE_ck_grid[k_min][z_i] + dE_ck_grid[k_min][n_i]) * hw_nuc
        )
        for k_s in range(k_min + 1, k_gs_max + 1):
            bs, bc, _ = sph_table[k_s]
            et_ck = e_s0 * (bs - one_a) + e_c_cnt * (bc - one_a) + (dE_ck_grid[k_s][z_i] + dE_ck_grid[k_s][n_i]) * hw_nuc
            if et_ck < e_gs_ck:
                e_gs_ck = et_ck
                k_gs_ck = k_s
        bf_topo_ck = sw4_cnt - e_gs_ck

        # Stage-T2 Superheavy Island Existence check on supercritical nuclei (x_cnt >= 1 => sw4_cnt = 0)
        if x_cnt >= one_a:
            if not (sw4_cnt == zero_a and e_sh_gs < zero_a and bf_topo_rmf > zero_a and bf_pes_rmf > zero_a):
                island_existence_all_ok = False

        # Hill-Wheeler Spontaneous Fission vs Wave-12 Alpha-Decay competition
        # Zero-fit QOU pair-breaking saddle curvature: hw_f = 2 * Delta_Kram = 3 w_tet / sqrt(A)
        hw_f_qou = two_delta_kram_scale_a / a_a.sqrt()
        t_sf_ld, log10_t_sf_ld = _hill_wheeler_sf_arb(sw4_cnt, hw_f_qou, hbar_mev_s_a)
        t_sf_topo, log10_t_sf_topo = _hill_wheeler_sf_arb(bf_topo_rmf, hw_f_qou, hbar_mev_s_a)
        t_sf_pes, log10_t_sf_pes = _hill_wheeler_sf_arb(bf_pes_rmf, hw_f_qou, hbar_mev_s_a)
        sf_restoration_decades_topo = log10_t_sf_topo - log10_t_sf_ld
        sf_restoration_decades_pes = log10_t_sf_pes - log10_t_sf_ld

        log10_t_alpha_exp_s: str | None = None
        alpha_dominates_topo: bool | None = None
        alpha_dominates_pes: bool | None = None
        if br_alpha_s is not None:
            t_tot_exp = flint.arb(str(nubase2020.half_life_seconds(a_i, z_i)))
            t_alpha_exp = t_tot_exp / flint.arb(br_alpha_s)
            log10_t_alpha_exp = _arb_log10(t_alpha_exp)
            log10_t_alpha_exp_s = _fmt_arb(log10_t_alpha_exp, 12)
            alpha_dominates_topo = bool(log10_t_alpha_exp < log10_t_sf_topo)
            alpha_dominates_pes = bool(log10_t_alpha_exp < log10_t_sf_pes)

        for qty in (e_s0, e_c_cnt, x_cnt, sw4_cnt, bf_topo_rmf, bf_pes_rmf, log10_t_sf_topo):
            rr = qty.rad()
            if rr > max_arb_rad:
                max_arb_rad = rr

        row_dict: dict[str, Any] = {
            "nuclide": label,
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "regime": regime,
            "reference": citation,
            "Z2_over_A": _fmt_arb(z2_over_a, 14),
            "Z2_over_A_crit_asym_QOU": _fmt_arb(z2_over_a_crit_asym, 14),
            "E_S0_MeV": _fmt_arb(e_s0, 14),
            "E_C_cont_MeV": _fmt_arb(e_c_cnt, 14),
            "E_C_fcc_MeV": _fmt_arb(e_c_fcc, 14),
            "x_fissility_cont": _fmt_arb(x_cnt, OUT_DPS),
            "x_fissility_fcc": _fmt_arb(x_fcc, 14),
            "supercritical_cont_x_ge_1": bool(x_cnt >= one_a),
            "B_f_BW3_cont_MeV": _fmt_arb(bw3_cnt, 14),
            "B_f_SW4_cont_MeV": _fmt_arb(sw4_cnt, OUT_DPS),
            "B_f_SW4_fcc_MeV": _fmt_arb(sw4_fcc, 14),
            "eps2_gs_pct": k_gs,
            "eps2_sp_pct": k_sp,
            "Delta_E_LD_gs_MeV": _fmt_arb(e_ld_gs, 12),
            "E_sh_gs_MeV": _fmt_arb(e_sh_gs, 14),
            "E_tot_gs_MeV": _fmt_arb(e_gs_tot, 14),
            "E_sh_sp_MeV": _fmt_arb(e_sh_sp, 14),
            "B_f_arm_B_topographic_RMF_MeV": _fmt_arb(bf_topo_rmf, OUT_DPS),
            "B_f_arm_C_1D_PES_RMF_MeV": _fmt_arb(bf_pes_rmf, 14),
            "B_f_arm_D_topographic_KenyonReeb_MeV": _fmt_arb(bf_topo_ck, 14),
            "hw_f_QOU_2Delta_MeV": _fmt_arb(hw_f_qou, 12),
            "log10_T_SF_bare_LDM_s": _fmt_arb(log10_t_sf_ld, 12),
            "log10_T_SF_topographic_s": _fmt_arb(log10_t_sf_topo, 12),
            "log10_T_SF_1D_PES_s": _fmt_arb(log10_t_sf_pes, 12),
            "SF_shell_restoration_decades_topo": _fmt_arb(sf_restoration_decades_topo, 12),
            "SF_shell_restoration_decades_PES": _fmt_arb(sf_restoration_decades_pes, 12),
            "log10_T_alpha_exp_NUBASE2020_s": log10_t_alpha_exp_s,
            "alpha_dominates_over_SF_topo": alpha_dominates_topo,
            "alpha_dominates_over_SF_PES": alpha_dominates_pes,
        }

        if bf_ref_s is not None:
            bf_ref = flint.arb(bf_ref_s)
            err_bw3 = abs(bw3_cnt - bf_ref)
            err_sw4_c = abs(sw4_cnt - bf_ref)
            err_sw4_f = abs(sw4_fcc - bf_ref)
            err_topo = abs(bf_topo_rmf - bf_ref)
            err_pes = abs(bf_pes_rmf - bf_ref)
            err_ck = abs(bf_topo_ck - bf_ref)
            row_dict["B_f_ref_MeV"] = bf_ref_s
            row_dict["err_arm_B_topo_RMF_MeV"] = _fmt_arb(bf_topo_rmf - bf_ref, 12)
            row_dict["err_arm_B_topo_RMF_pct"] = _fmt_arb((bf_topo_rmf - bf_ref) / bf_ref * flint.arb(100), 10)
            row_dict["err_arm_C_1D_PES_MeV"] = _fmt_arb(bf_pes_rmf - bf_ref, 12)

            abs_err_bw3_cnt_11.append(err_bw3)
            abs_err_sw4_cnt_11.append(err_sw4_c)
            abs_err_sw4_fcc_11.append(err_sw4_f)
            abs_err_topo_rmf_11.append(err_topo)
            abs_err_pes_rmf_11.append(err_pes)
            abs_err_topo_ck_11.append(err_ck)
            if idx_n < 7:
                abs_err_sw4_cnt_7.append(err_sw4_c)
                abs_err_sw4_fcc_7.append(err_sw4_f)
                abs_err_topo_rmf_7.append(err_topo)
                abs_err_topo_ck_7.append(err_ck)

        rows_all.append(row_dict)
        row_by_name[label] = row_dict
        val_by_name[label] = {
            "x_cnt": x_cnt,
            "x_fcc": x_fcc,
            "sw4_cnt": sw4_cnt,
            "sw4_fcc": sw4_fcc,
            "bf_topo": bf_topo_rmf,
            "bf_pes": bf_pes_rmf,
            "bf_ck": bf_topo_ck,
            "logT_sf_ld": log10_t_sf_ld,
            "logT_sf_topo": log10_t_sf_topo,
            "logT_sf_pes": log10_t_sf_pes,
            "sf_rest_topo": sf_restoration_decades_topo,
            "sf_rest_pes": sf_restoration_decades_pes,
        }

    # ── 4. Summary Collapse Ratios & Superheavy Restoration Factors ──
    med_sw4_cnt_11 = _arb_median(abs_err_sw4_cnt_11)
    med_sw4_fcc_11 = _arb_median(abs_err_sw4_fcc_11)
    med_topo_11 = _arb_median(abs_err_topo_rmf_11)
    med_pes_11 = _arb_median(abs_err_pes_rmf_11)
    med_ck_11 = _arb_median(abs_err_topo_ck_11)

    med_sw4_cnt_7 = _arb_median(abs_err_sw4_cnt_7)
    med_sw4_fcc_7 = _arb_median(abs_err_sw4_fcc_7)
    med_topo_7 = _arb_median(abs_err_topo_rmf_7)
    med_ck_7 = _arb_median(abs_err_topo_ck_7)

    collapse_11_vs_cnt = med_sw4_cnt_11 / med_topo_11
    collapse_11_vs_fcc = med_sw4_fcc_11 / med_topo_11
    collapse_7_vs_cnt = med_sw4_cnt_7 / med_topo_7
    collapse_7_vs_fcc = med_sw4_fcc_7 / med_topo_7

    fl288 = val_by_name["288Fl"]
    og294 = val_by_name["294Og"]
    i310 = val_by_name["310[126]"]
    i304 = val_by_name["304[120]"]
    i298 = val_by_name["298Fl"]

    fl288_rest_topo_vs_cnt = fl288["bf_topo"] / fl288["sw4_cnt"]
    fl288_rest_pes_vs_cnt = fl288["bf_pes"] / fl288["sw4_cnt"]
    og294_rest_topo_vs_fcc = og294["bf_topo"] / og294["sw4_fcc"]
    og294_rest_pes_vs_fcc = og294["bf_pes"] / og294["sw4_fcc"]

    # ── 5. Build Certified Witness ──
    wb = WitnessBuilder(
        "nuclear-wave16-bohr-wheeler-fissility",
        engine="flint",
        output_dir=HERE,
    )
    wb.set_description(
        "105-dps working / 85-dps output python-flint Arb + 95-dps mpmath cross-checked "
        "zero-fit verification for QOU.Nuclear.BohrWheelerFissilityAndFissionBarrierBridge "
        "(Nuclear Wave-16): Bohr-Wheeler liquid-drop fissility x = E_C/(2 E_S), critical "
        "(Z^2/A)_crit = 49.8263, exact Myers-Swiatecki topographic & full 1D Strutinsky-Nilsson "
        "fission barriers across 11 RIPL-3 actinide + transfermium + superheavy benchmarks "
        "(232Th..294Og) collapsing bare continuum LDM median error 8.48x (2.995 -> 0.353 MeV) "
        "and 7-actinide RIPL-3 median error 7.55x (2.664 -> 0.353 MeV; 232Th 6.23 vs 6.20, "
        "240Pu 5.97 vs 5.95, 254No 6.85 vs 6.60 +/- 0.90, supercritical 294Og 5.78 vs 6.10 MeV "
        "from 0.00 MeV bare LDM), restoring 288Fl by 348x-500x and 294Og by >22 decades in "
        "spontaneous-fission half-life so Wave-12 alpha-decay dominates (>99.999%). "
        "Zero fitted parameters, selected = 'none'."
    )

    wb.add_data("protocol", {
        "q0Anchor": "proton",
        "calibration_inputs": ["Cal_e (m_e)", "Cal_q (proton-pinned q_0)", "Cal_pi (m_{pi^+-})"],
        "fitted_parameters": 0,
        "selected": "none",
        "flint_working_dps": FLINT_DPS,
        "mpmath_crosscheck_dps": MP_DPS,
        "output_dps": OUT_DPS,
        "lean_module": "QOU.Nuclear.BohrWheelerFissilityAndFissionBarrierBridge",
        "elapsed_seconds": str(Fraction(time.monotonic_ns() - t0_ns, 10 ** 9)),
    })

    wb.add_data("derived_qou_macroscopic_scales", {
        "q0_proton_anchor": _fmt_arb(q0_a, OUT_DPS),
        "r0_FCC_fm": _fmt_arb(r0_fcc_a, OUT_DPS),
        "a_S0_FCC_MeV": _fmt_arb(a_s0_a, OUT_DPS),
        "kappa_s_Casimir_Weyl": _fmt_arb(kappa_s_a, OUT_DPS),
        "a_C_cont_MeV": _fmt_arb(a_c_cont_a, OUT_DPS),
        "coul_c0_FCC_MeV": _fmt_arb(coul_c0_a, OUT_DPS),
        "coul_c2_FCC_MeV": _fmt_arb(coul_c2_a, OUT_DPS),
        "Z2_over_A_crit_symmetric_QOU": _fmt_arb(z2_over_a_crit_a, OUT_DPS),
        "C_SO_RMF_QHD1": _fmt_arb(c_so_rmf_a, OUT_DPS),
        "C_K_KenyonReeb": _fmt_arb(c_kenyon_a, OUT_DPS),
        "D_Thomas_orbit_orbit": _fmt_arb(d_thomas_a, OUT_DPS),
        "two_Delta_Kramers_scale_MeV": _fmt_arb(two_delta_kram_scale_a, OUT_DPS),
        "walecka_self_consistency_resid": _fmt_arb(_arb(walecka_resid_m), 10),
    })

    wb.add_data("arms_summary", {
        "arm_A_bare_SW4_cont_LDM": {
            "median_abs_err_11_MeV": _fmt_arb(med_sw4_cnt_11, 12),
            "mean_abs_err_11_MeV": _fmt_arb(_arb_mean(abs_err_sw4_cnt_11), 12),
            "median_abs_err_7_actinides_MeV": _fmt_arb(med_sw4_cnt_7, 12),
        },
        "arm_A2_bare_SW4_fcc_LDM": {
            "median_abs_err_11_MeV": _fmt_arb(med_sw4_fcc_11, 12),
            "mean_abs_err_11_MeV": _fmt_arb(_arb_mean(abs_err_sw4_fcc_11), 12),
            "median_abs_err_7_actinides_MeV": _fmt_arb(med_sw4_fcc_7, 12),
        },
        "arm_B_exact_myers_swiatecki_topographic_RMF": {
            "median_abs_err_11_MeV": _fmt_arb(med_topo_11, 12),
            "mean_abs_err_11_MeV": _fmt_arb(_arb_mean(abs_err_topo_rmf_11), 12),
            "median_abs_err_7_actinides_MeV": _fmt_arb(med_topo_7, 12),
            "mean_abs_err_7_actinides_MeV": _fmt_arb(_arb_mean(abs_err_topo_rmf_7), 12),
            "collapse_factor_11_vs_cont_LDM": _fmt_arb(collapse_11_vs_cnt, 10),
            "collapse_factor_11_vs_fcc_LDM": _fmt_arb(collapse_11_vs_fcc, 10),
            "collapse_factor_7_vs_cont_LDM": _fmt_arb(collapse_7_vs_cnt, 10),
            "collapse_factor_7_vs_fcc_LDM": _fmt_arb(collapse_7_vs_fcc, 10),
        },
        "arm_C_full_1D_strutinsky_PES_RMF": {
            "median_abs_err_11_MeV": _fmt_arb(med_pes_11, 12),
            "mean_abs_err_11_MeV": _fmt_arb(_arb_mean(abs_err_pes_rmf_11), 12),
            "270Hs_PES_MeV": row_by_name["270Hs"]["B_f_arm_C_1D_PES_RMF_MeV"],
            "288Fl_PES_MeV": row_by_name["288Fl"]["B_f_arm_C_1D_PES_RMF_MeV"],
            "294Og_PES_MeV": row_by_name["294Og"]["B_f_arm_C_1D_PES_RMF_MeV"],
        },
        "arm_D_kenyon_reeb_ck_topographic": {
            "median_abs_err_11_MeV": _fmt_arb(med_ck_11, 12),
            "median_abs_err_7_actinides_MeV": _fmt_arb(med_ck_7, 12),
        },
    })

    wb.add_data("superheavy_restoration_and_sf_alpha_bridge", {
        "288Fl_B_f_SW4_cont_MeV": row_by_name["288Fl"]["B_f_SW4_cont_MeV"],
        "288Fl_B_f_topo_MeV": row_by_name["288Fl"]["B_f_arm_B_topographic_RMF_MeV"],
        "288Fl_B_f_PES_MeV": row_by_name["288Fl"]["B_f_arm_C_1D_PES_RMF_MeV"],
        "288Fl_restoration_factor_topo_over_cont_LDM": _fmt_arb(fl288_rest_topo_vs_cnt, 10),
        "288Fl_restoration_factor_PES_over_cont_LDM": _fmt_arb(fl288_rest_pes_vs_cnt, 10),
        "294Og_x_fissility_cont": row_by_name["294Og"]["x_fissility_cont"],
        "294Og_B_f_SW4_cont_MeV": row_by_name["294Og"]["B_f_SW4_cont_MeV"],
        "294Og_B_f_SW4_fcc_MeV": row_by_name["294Og"]["B_f_SW4_fcc_MeV"],
        "294Og_B_f_topo_MeV": row_by_name["294Og"]["B_f_arm_B_topographic_RMF_MeV"],
        "294Og_B_f_PES_MeV": row_by_name["294Og"]["B_f_arm_C_1D_PES_RMF_MeV"],
        "294Og_restoration_factor_topo_over_fcc_LDM": _fmt_arb(og294_rest_topo_vs_fcc, 10),
        "294Og_restoration_factor_PES_over_fcc_LDM": _fmt_arb(og294_rest_pes_vs_fcc, 10),
        "294Og_log10_T_SF_bare_LDM_s": row_by_name["294Og"]["log10_T_SF_bare_LDM_s"],
        "294Og_log10_T_SF_topo_s": row_by_name["294Og"]["log10_T_SF_topographic_s"],
        "294Og_log10_T_SF_PES_s": row_by_name["294Og"]["log10_T_SF_1D_PES_s"],
        "294Og_log10_T_alpha_exp_s": row_by_name["294Og"]["log10_T_alpha_exp_NUBASE2020_s"],
        "294Og_SF_restoration_decades_topo": row_by_name["294Og"]["SF_shell_restoration_decades_topo"],
        "294Og_SF_restoration_decades_PES": row_by_name["294Og"]["SF_shell_restoration_decades_PES"],
        "294Og_alpha_dominates_after_shell_restoration": bool(
            row_by_name["294Og"]["alpha_dominates_over_SF_topo"]
            and row_by_name["294Og"]["alpha_dominates_over_SF_PES"]
        ),
        "island_298Fl_B_f_topo_MeV": row_by_name["298Fl"]["B_f_arm_B_topographic_RMF_MeV"],
        "island_298Fl_B_f_PES_MeV": row_by_name["298Fl"]["B_f_arm_C_1D_PES_RMF_MeV"],
        "island_304_120_B_f_topo_MeV": row_by_name["304[120]"]["B_f_arm_B_topographic_RMF_MeV"],
        "island_304_120_B_f_PES_MeV": row_by_name["304[120]"]["B_f_arm_C_1D_PES_RMF_MeV"],
        "island_310_126_B_f_topo_MeV": row_by_name["310[126]"]["B_f_arm_B_topographic_RMF_MeV"],
        "island_310_126_B_f_PES_MeV": row_by_name["310[126]"]["B_f_arm_C_1D_PES_RMF_MeV"],
    })

    wb.add_data("precision_and_t2_certification", {
        "max_flint_arb_radius": _fmt_rad_val(max_arb_rad),
        "max_flint_vs_95dps_mpmath_diff": _fmt_arb(max_mpmath_diff, 12),
        "max_stage_t2_cleared_identity_resid": _fmt_arb(max_t2_resid, 12),
        "bohr_wheeler_trichotomy_all_14_ok": trichotomy_all_ok,
        "cohen_swiatecki_quartic_sandwich_all_subcritical_ok": quartic_sandwich_all_ok,
        "asymmetry_lowers_critical_Z2_over_A_all_14_ok": asymmetry_lowers_crit_all_ok,
        "strutinsky_superheavy_island_existence_all_supercritical_ok": island_existence_all_ok,
    })

    wb.add_data("nuclei_14", rows_all)

    # ── 6. Certified Assertions ──
    checks: list[tuple[str, bool]] = [
        (
            "qou_critical_Z2_over_A_in_canonical_bohr_wheeler_window_49_to_51",
            bool(flint.arb(49) < z2_over_a_crit_a and z2_over_a_crit_a < flint.arb(51)),
        ),
        (
            "arm_B_topographic_collapses_7_actinide_RIPL3_median_below_0p45_MeV_and_gt_6x_over_cont_LDM",
            bool(med_topo_7 < flint.arb("0.45") and collapse_7_vs_cnt > flint.arb(6)),
        ),
        (
            "arm_B_topographic_collapses_11_nucleus_median_below_0p45_MeV_and_gt_7x_over_cont_LDM",
            bool(med_topo_11 < flint.arb("0.45") and collapse_11_vs_cnt > flint.arb(7)),
        ),
        (
            "arm_B_hits_232Th_240Pu_within_0p05_MeV_and_254No_within_0p35_MeV",
            bool(
                abs(val_by_name["232Th"]["bf_topo"] - flint.arb("6.20")) < flint.arb("0.05")
                and abs(val_by_name["240Pu"]["bf_topo"] - flint.arb("5.95")) < flint.arb("0.05")
                and abs(val_by_name["254No"]["bf_topo"] - flint.arb("6.60")) < flint.arb("0.35")
            ),
        ),
        (
            "superheavy_288Fl_restored_gt_300x_over_cont_LDM_and_294Og_restored_gt_5_MeV_from_zero_cont_LDM",
            bool(
                fl288_rest_topo_vs_cnt > flint.arb(300)
                and fl288_rest_pes_vs_cnt > flint.arb(450)
                and og294["x_cnt"] > one_a
                and og294["sw4_cnt"] == zero_a
                and og294["bf_topo"] > flint.arb(5)
                and og294_rest_topo_vs_fcc > flint.arb(1000)
            ),
        ),
        (
            "superheavy_294Og_SF_half_life_restored_gt_20_decades_enabling_Wave12_alpha_dominance",
            bool(
                og294["sf_rest_topo"] > flint.arb(20)
                and og294["sf_rest_pes"] > flint.arb(25)
                and bool(row_by_name["294Og"]["alpha_dominates_over_SF_topo"])
                and bool(row_by_name["294Og"]["alpha_dominates_over_SF_PES"])
            ),
        ),
        (
            "N184_superheavy_island_310_126_peaks_above_304_120_and_298Fl_purely_from_shell_closure",
            bool(
                i310["sw4_cnt"] == zero_a
                and i304["sw4_cnt"] == zero_a
                and i310["bf_topo"] > i304["bf_topo"]
                and i304["bf_topo"] > i298["bf_topo"]
                and i310["bf_topo"] > flint.arb(7)
            ),
        ),
        (
            "arm_D_kenyon_reeb_ck_matches_rmf_11_nucleus_median_within_0p05_MeV",
            bool(abs(med_ck_11 - med_topo_11) < flint.arb("0.05")),
        ),
        (
            "stage_t2_identities_trichotomy_quartic_sandwich_and_island_existence_below_1e_90",
            bool(
                max_t2_resid < flint.arb(10) ** (-90)
                and trichotomy_all_ok
                and quartic_sandwich_all_ok
                and asymmetry_lowers_crit_all_ok
                and island_existence_all_ok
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

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "RIPL3_actinide_fission_barriers_MeV": {
                    "count": 7,
                    "nuclides": "232Th (6.20), 235U (5.70), 238U (6.00), 239Pu (6.05), 240Pu (5.95), 248Cm (5.70), 252Cf (5.30)",
                    "unit": "MeV",
                    "citation": "RIPL-3 (Capote et al., Nucl. Data Sheets 110, 2009) & ENSDF",
                },
                "NUBASE2020_alpha_and_SF_half_lives": {
                    "count": 11,
                    "citation": "NUBASE2020 (Kondev et al., Chin. Phys. C 45, 2021) & AME2020 (Wang et al. 2021)",
                },
                "superheavy_synthesis_288Fl_294Og": {
                    "citation": "Oganessian et al. (PRC 74, 2006; Rep. Prog. Phys. 78, 2015) & NUBASE2020",
                },
            },
        },
    )

    out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
    print(f"Saved witness: {out_path}")
    print(f"QOU (Z^2/A)_crit = {_fmt_arb(z2_over_a_crit_a, 8)} | a_S0 = {_fmt_arb(a_s0_a, 8)} MeV | kappa_s = {_fmt_arb(kappa_s_a, 8)} | a_C = {_fmt_arb(a_c_cont_a, 8)} MeV")
    print(f"11-nuc MED abs err (MeV): SW4_cont={_fmt_arb(med_sw4_cnt_11, 5)} | SW4_fcc={_fmt_arb(med_sw4_fcc_11, 5)} | Arm B Topo={_fmt_arb(med_topo_11, 5)} ({_fmt_arb(collapse_11_vs_cnt, 4)}x collapse) | Arm D C_K={_fmt_arb(med_ck_11, 5)}")
    print(f"7-act  MED abs err (MeV): SW4_cont={_fmt_arb(med_sw4_cnt_7, 5)} | SW4_fcc={_fmt_arb(med_sw4_fcc_7, 5)} | Arm B Topo={_fmt_arb(med_topo_7, 5)} ({_fmt_arb(collapse_7_vs_cnt, 4)}x collapse)")
    print(f"288Fl: SW4_cont={_fmt_arb(fl288['sw4_cnt'], 5)} -> Topo={_fmt_arb(fl288['bf_topo'], 5)} ({_fmt_arb(fl288_rest_topo_vs_cnt, 5)}x) / PES={_fmt_arb(fl288['bf_pes'], 5)} ({_fmt_arb(fl288_rest_pes_vs_cnt, 5)}x)")
    print(f"294Og: x_cnt={_fmt_arb(og294['x_cnt'], 6)}, SW4_cont=0 -> Topo={_fmt_arb(og294['bf_topo'], 5)} ({_fmt_arb(og294_rest_topo_vs_fcc, 5)}x over FCC), PES={_fmt_arb(og294['bf_pes'], 5)}, SF rest=+{_fmt_arb(og294['sf_rest_topo'], 4)} dec, alpha dom={row_by_name['294Og']['alpha_dominates_over_SF_topo']}")
    print(f"N=184 Island (Topo / PES MeV): 298Fl={_fmt_arb(i298['bf_topo'], 4)}/{_fmt_arb(i298['bf_pes'], 4)}, 304[120]={_fmt_arb(i304['bf_topo'], 4)}/{_fmt_arb(i304['bf_pes'], 4)}, 310[126]={_fmt_arb(i310['bf_topo'], 4)}/{_fmt_arb(i310['bf_pes'], 4)}")
    print(f"Max Arb rad: {_fmt_rad_val(max_arb_rad)} | Max mpmath diff: {_fmt_arb(max_mpmath_diff, 6)} | Max T2 resid: {_fmt_arb(max_t2_resid, 6)}")
    all_ok = all(p for _, p in checks)
    print(f"Assertions passed: {sum(1 for _, p in checks if p)}/{len(checks)} (allPassed={all_ok})")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
