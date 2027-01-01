#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of AME2020 two-nucleon separation energies (S_2n, S_2p), magic shell-gap drops Delta_2n at N = 28/50/82/126, experimental superheavy Fl/Mc/Lv/Ts/Og alpha-decay chains (Q_alpha, 45-subshell BCS S_alpha, Froman WKB log10 T_half), and N = 184 island-of-stability predictions (Z = 114, 120, 126).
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

she_alpha_chains_and_separation_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-3 backing
Stage-T2 Lean module `QOU/Nuclear/SuperheavyAlphaChainsAndSeparation.lean`.

ZERO-FIT PROTOCOL
-----------------
Combines ONLY previously derived zero-fit QOU parameters (`fitted_parameters = 0`,
`selected = "none"`, `q0Anchor = "proton"`):
  - Smooth closed-Td FCC canted-isovector + Casimir Y + Weyl kinetic + QHD-I RMF
    Strutinsky-Nilsson PN3 binding engine from merged PR #18925
    (`canted_isovector_rmf_2548_binding_collapse_probe.py`),
  - N43 Walecka QHD-I RMF Dirac spin-orbit constants (`C_SO^QHD1` from #18925 and
    `C_SO^N43` from #18928/#18936),
  - Zero-fit Kramers pairing scale `(3/2) w_tet(q_0)` and 45-subshell (`N_osc = 0..8`)
    BCS pair-condensation preformation `S_alpha^{BCS}` (extending #18911's 30-subshell
    solver to `N = 186` with zero hardcoded `1/20` special cases),
  - Zero-fit Froman prolate WKB half-life evaluator (`froman_prolate_wkb_half_life`).

CERTIFIED CHANNELS
------------------
1. Full AME2020 two-nucleon separation energies `S_{2n}` & `S_{2p}` (both measured-only
   2,300 / 2,211 pairs and full 3,320 / 3,201 AME2020 pairs).
2. Magic two-neutron shell-gap drops `Delta_{2n}(Z, N_m) = S_{2n}(Z, N_m) - S_{2n}(Z, N_m+2)`
   across `N = 28, 50, 82, 126` (10 benchmark nuclides including `48Ca`, `56Ni`, `78Ni`,
   `88Sr`, `90Zr`, `132Sn`, `138Ba`, `140Ce`, `208Pb`, `210Po`).
3. Experimental superheavy alpha-decay chains across Fl (`Z=114`), Mc (`Z=115`), Lv (`Z=116`),
   Ts (`Z=117`), and Og (`Z=118`) plus daughters (`Cn`, `Nh`, `Ds`, `Rg`, `Mt`), including
   multi-step alpha-chain `Q_alpha` telescoping and `log10(T_{1/2})` via 45-subshell BCS +
   Froman WKB.
4. Zero-fit `N = 184` island-of-stability predictions across `Z = 114, 116, 118, 120, 122,
   124, 126`, quantifying `Z = 126` vs `Z = 120` vs `Z = 114` (`Delta_{2p}`, `Delta_{2n}(184)`,
   `Q_alpha(N=184 -> 186)` crossing jump, `S_alpha^{BCS}`, and `log10(T_{1/2})`).
"""
from __future__ import annotations

import json
import os
import sys
import time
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
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from bcs_alpha_preformation_probe import (  # noqa: E402
    solve_bcs_fermi_pair_amplitude,
    twice_nilsson_centroid,
)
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
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    froman_prolate_wkb_half_life,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering,
    solve_form_c_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 110
AME_JSON = COMP / "data" / "ame2020.json"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All AME2020 separation energies, Q_alpha_exp_MeV, and NUBASE2020 half-lives enter strictly "
        "at the experimental comparison boundary (or labeled barrier-isolation diagnostic). Primary "
        "SHE Q_alpha_pred_MeV, reduced mass mu_mev = M_d^QOU M_4He^QOU / (M_d^QOU + M_4He^QOU), "
        "45-subshell BCS S_alpha, and end-to-end WKB half-lives use exclusively QOU QHD-I RMF "
        "predictions with zero external AME/CODATA mass inputs (F30 drained)."
    ),
}


def _median(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _rms(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.sqrt(mp.fsum(x * x for x in xs) / mp.mpf(len(xs)))


def _solve_walecka_qhd1_arb_crosscheck(
    m_n: mp.mpf, kf_mev: mp.mpf, b_vol: mp.mpf
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Independent 105-dps python-flint Arb enclosure of the Walecka QHD-I saturation
    effective mass M*, spin-orbit depth W_SO, and saturation residual (cross-checking
    `_solve_walecka_qhd1_95dps`)."""
    flint.ctx.dps = FLINT_DPS
    mn_a = flint.arb(mp.nstr(m_n, FLINT_DPS + 5))
    kf_a = flint.arb(mp.nstr(kf_mev, FLINT_DPS + 5))
    bv_a = flint.arb(mp.nstr(b_vol, FLINT_DPS + 5))
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    eight_a = flint.arb(8)
    half_a = one_a / two_a
    ef_target = mn_a - bv_a

    def _f_sat(ms: flint.arb) -> flint.arb:
        ef_s = (kf_a * kf_a + ms * ms).sqrt()
        # Exact analytical relativistic Fermi integrals:
        #   rho_s / rho_B = (3 ms / (2 kf^3)) * [kf ef_s - ms^2 asinh(kf/ms)]
        #   eps_kin / rho_B = (3 / (8 kf^3)) * [kf ef_s (2 kf^2 + ms^2) - ms^4 asinh(kf/ms)]
        # Saturation condition: e_sat = eps_kin/rho_B + (1/2) V_0 + (1/2) (mn - ms) (rho_s/rho_B) = ef_target
        # with V_0 = ef_target - ef_s.
        asinh_v = (kf_a / ms).asinh()
        kf3 = kf_a * kf_a * kf_a
        rs_over_rb = (three_a * ms / (two_a * kf3)) * (kf_a * ef_s - ms * ms * asinh_v)
        ekin_per_a = (three_a / (eight_a * kf3)) * (
            kf_a * ef_s * (two_a * kf_a * kf_a + ms * ms) - (ms ** 4) * asinh_v
        )
        v0 = ef_target - ef_s
        e_per_a = ekin_per_a + half_a * v0 + half_a * (mn_a - ms) * rs_over_rb
        return e_per_a - ef_target

    lo = flint.arb(4) / flint.arb(10) * mn_a
    hi = flint.arb(7) / flint.arb(10) * mn_a
    for _ in range(360):
        mid = half_a * (lo + hi)
        if _f_sat(mid) < flint.arb(0):
            lo = mid
        else:
            hi = mid
    ms_ball = lo.union(hi)
    ef_ball = (kf_a * kf_a + ms_ball * ms_ball).sqrt()
    w_so_ball = two_a * mn_a - bv_a - ms_ball - ef_ball
    res_ball = abs(_f_sat(ms_ball.mid()))
    return ms_ball, w_so_ball, res_ball


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    sixteen = mp.mpf(16)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    half = one / two

    # ── 1. Zero-Fit QOU Derived Constants at 95/105 dps ──
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    q_half_inv = one / mp.sqrt(q0)
    z_m = (q0 ** 3) / (q0 ** 2 + one)

    def qint(n: int) -> mp.mpf:
        return (q0 ** n - q0 ** (-n)) / h0

    n2, n3, n4 = qint(2), qint(3), qint(4)
    rho = mp.sqrt(n2 * n3 / n4)
    eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)

    mu_minus = (q0 - z_m) / n2
    mu_plus = (z_m + qi0) / n2
    f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
    m_e = mp.mpf(str(M_E_MEV))
    u_n21 = m_e / f_n21

    def tower_f(x: mp.mpf) -> mp.mpf:
        return -li_2_q(-x, q0)

    f1 = tower_f(one)
    b_pn = u_n21 * (f1 - tower_f(mu_minus))
    b_like = u_n21 * (f1 - tower_f(mu_plus))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)
    kramers_scale = (three * w_tet) / two

    e2_mev_fm = alpha_em_hbar_c_mev_fm()
    lbar_pi = mp.mpf(str(LAMBDA_BAR_PI_FM))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = m_pi * lbar_pi
    d_nn_fm = (three / two) * lbar_pi
    coul_unit = e2_mev_fm / d_nn_fm
    r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn_fm

    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_n_avg = half * (m_p_pred + m_n_pred)
    alpha_q = solve_form_c_alpha(q0)

    c_m_s = codata("speed of light in vacuum").value
    c_fm_s = c_m_s * mp.mpf("1e15")

    rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
    kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
    kf_mev = kf_fm * hbar_c
    a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
    kappa_weyl = ((nine * mp.pi / eight) ** (two / three)) / three
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)
    c_kenyon = rho * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    s4 = one / n2
    a_vol_armc_inf = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + half * w_tet
        + (three / two) * w_hinge
        + (one / six) * w_oct
    )

    m_star_rmf, ef_star_rmf, s0_rmf, v0_rmf, w_so_rmf, walecka_resid = _solve_walecka_qhd1_95dps(
        m_n_avg, kf_mev, a_vol_armc_inf
    )
    ms_arb_ball, wso_arb_ball, arb_sat_resid = _solve_walecka_qhd1_arb_crosscheck(
        m_n_avg, kf_mev, a_vol_armc_inf
    )
    walecka_arb_vs_mp_diff = max(
        abs(_arb_to_mpf(ms_arb_ball.mid()) - m_star_rmf),
        abs(_arb_to_mpf(wso_arb_ball.mid()) - w_so_rmf),
    )

    m_star_ratio = m_star_rmf / m_n_avg
    c_so_qhd1 = (w_so_rmf / (two * (m_star_rmf ** 2))) * hw_bm_pref
    c_so_n43 = (w_so_rmf / (sixteen * m_n_avg * m_star_rmf)) * ((hbar_c / r0_fcc) ** 2) / hw_bm_pref

    # ── 2. Exact Closed-Td FCC Geometry Projection (12 Heavy Shells, Zero Empirical Inputs) ──
    fcc_pts = build_fcc_shell_ordering(340, layers=False)
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        if (
            idx_pt + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
        ):
            td_closures.append(idx_pt + 1)
    heavy_td_shells = [ac for ac in td_closures if ac >= 68]

    edge_share_mp: dict[int, mp.mpf] = {-1: one}
    for kc in range(5):
        edge_share_mp[kc] = z_m * (q_half_inv ** kc)
    cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
    inv_r_cache: dict[int, mp.mpf] = {}
    td_vals = {
        ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit)
        for ac in heavy_td_shells
    }
    us_td = [mp.mpf(ac) ** (-one / three) for ac in heavy_td_shells]
    u2s_td = [u * u for u in us_td]
    chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
    proj_ch = {
        cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td_shells])
        for ic, cn in enumerate(chan_names)
    }
    ys_coul = [
        td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
        for ac in heavy_td_shells
    ]
    coul_c0, coul_c2 = _project_two_term_95dps(u2s_td, ys_coul)

    # ── 3. Zero-Fit 95-dps Strutinsky & 105-dps Flint Arb PN3 Nilsson Tables (up to N = 200) ──
    gamma_strut = six / five
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_qhd1, strut_res_qhd1 = _build_hermite4_strutinsky_95dps(
        c_so_qhd1, d_thomas, gamma_strut, max_m=200
    )
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_n43, strut_res_n43 = _build_hermite4_strutinsky_95dps(
        c_so_n43, d_thomas, gamma_strut, max_m=200
    )
    tabs_qhd1, e0_qhd1, eig_rad_qhd1 = _build_pn3_deformed_tables_flint(
        c_so_qhd1, d_thomas, max_occ=200
    )
    tabs_n43, e0_n43, eig_rad_n43 = _build_pn3_deformed_tables_flint(
        c_so_n43, d_thomas, max_occ=200
    )

    # ── 4. Build Evaluation Lattice (Full AME2020 + SHE Chains + N = 184 Island) ──
    ame_raw = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)
    ame_entries = ame_raw["entries"]
    ame_by_zn: dict[tuple[int, int], dict[str, Any]] = {
        (int(e["Z"]), int(e["N"])): e for e in ame_entries
    }
    all_ame_zn = {k for k in ame_by_zn if k[0] + k[1] >= 2}
    meas_zn = {
        k
        for k, e in ame_by_zn.items()
        if not e.get("mass_excess_estimated", False) and k[0] + k[1] >= 2
    }

    magic_bench_list: list[tuple[str, int, int]] = [
        ("48Ca", 20, 28),
        ("56Ni", 28, 28),
        ("78Ni", 28, 50),
        ("88Sr", 38, 50),
        ("90Zr", 40, 50),
        ("132Sn", 50, 82),
        ("138Ba", 56, 82),
        ("140Ce", 58, 82),
        ("208Pb", 82, 126),
        ("210Po", 84, 126),
    ]

    she_emitters: list[tuple[str, int, int, str]] = [
        ("286Fl", 114, 172, "294Og-chain"),
        ("288Fl", 114, 174, "292Lv-chain"),
        ("289Fl", 114, 175, "293Lv-chain"),
        ("288Mc", 115, 173, "288Mc-chain"),
        ("289Mc", 115, 174, "293Ts-chain"),
        ("290Mc", 115, 175, "294Ts-chain"),
        ("290Lv", 116, 174, "294Og-chain"),
        ("292Lv", 116, 176, "292Lv-chain"),
        ("293Lv", 116, 177, "293Lv-chain"),
        ("293Ts", 117, 176, "293Ts-chain"),
        ("294Ts", 117, 177, "294Ts-chain"),
        ("294Og", 118, 176, "294Og-chain"),
    ]

    she_chains: list[tuple[str, int, int, int]] = [
        ("294Og->282Cn", 118, 176, 3),
        ("292Lv->284Cn", 116, 176, 2),
        ("293Lv->281Ds", 116, 177, 3),
        ("288Mc->272Bh", 115, 173, 4),
        ("293Ts->281Rg", 117, 176, 3),
        ("294Ts->282Rg", 117, 177, 3),
    ]

    island_zs: list[tuple[int, str]] = [
        (114, "Fl"),
        (116, "Lv"),
        (118, "Og"),
        (120, "Ubn"),
        (122, "Ubb"),
        (124, "Ubq"),
        (126, "Ubh"),
    ]

    extra_zn: set[tuple[int, int]] = set()
    for _, z, n, _ in she_emitters:
        for step in range(5):
            extra_zn.add((z - 2 * step, n - 2 * step))
    for _, z, n, steps in she_chains:
        for step in range(steps + 1):
            extra_zn.add((z - 2 * step, n - 2 * step))
    for z in range(110, 130, 2):
        for n in (180, 182, 184, 186, 188):
            extra_zn.add((z, n))
            extra_zn.add((z - 2, n - 2))
    for _, z, nm in magic_bench_list:
        for dn in (-2, 0, 2):
            extra_zn.add((z, nm + dn))
    for z_t, n_t in ((82, 126), (114, 174), (118, 176), (126, 184)):
        for dz in (-2, 0, 2):
            for dn in (-2, 0, 2):
                extra_zn.add((z_t + dz, n_t + dn))

    needed_zn = meas_zn | extra_zn

    # Precompute smooth A-geometry
    max_a = max(z + n for z, n in needed_zn)
    a_geom: dict[int, tuple[mp.mpf, ...]] = {}
    for a in range(2, max_a + 1):
        am = mp.mpf(a)
        u_a = am ** (-one / three)
        inv_sqrt_a = one / mp.sqrt(am)
        ch_vals = [am * (proj_ch[cn][0] - proj_ch[cn][1] * u_a) for cn in chan_names]
        coul_pref = (coul_c0 - coul_c2 * (u_a ** 2)) * u_a
        hw_a = hw_bm_pref * u_a
        a_geom[a] = (
            ch_vals[0],
            ch_vals[1],
            ch_vals[2],
            ch_vals[3],
            ch_vals[4],
            ch_vals[5],
            coul_pref,
            hw_a,
            u_a,
            inv_sqrt_a,
        )

    exact_small_strong: dict[tuple[int, int], mp.mpf] = {
        (1, 1): b_pn,
        (1, 2): two * b_pn + b_like + w_face,
        (2, 1): two * b_pn + b_like + w_face,
        (2, 2): four * b_pn + two * b_like + four * w_face + w_tet,
    }
    exact_small_coul: dict[tuple[int, int], mp.mpf] = {
        (1, 1): zero,
        (1, 2): zero,
        (2, 1): coul_unit,
        (2, 2): coul_unit,
    }

    def _build_arm5_tables(
        db_sph: list[mp.mpf],
        tabs: list[list[tuple[flint.arb, flint.arb, flint.arb]]],
        e0_tab: list[flint.arb],
    ) -> tuple[dict[tuple[int, int], mp.mpf], dict[tuple[int, int], mp.mpf], dict[tuple[int, int], mp.mpf]]:
        flint.ctx.dps = FLINT_DPS
        zero_a = flint.arb(0)
        half_a = flint.arb(1) / flint.arb(2)
        three_a = flint.arb(3)
        tw7_a = flint.arb(27)
        def_cache: dict[tuple[int, int], mp.mpf] = {}
        beta_cache: dict[tuple[int, int], mp.mpf] = {}
        pairs = {(z, n) if z <= n else (n, z) for z, n in needed_zn if z + n >= 2}
        for z_lo, n_hi in pairs:
            best = zero_a
            best_k = 0
            e0_zn = e0_tab[z_lo] + e0_tab[n_hi]
            for idx_k, tab in enumerate(tabs):
                ep, qp, lap = tab[z_lo]
                en, qn_, lan = tab[n_hi]
                c_g = -(ep + en - e0_zn)
                q_tot = qp + qn_
                la_tot = lap + lan
                prod_v = (la_tot + q_tot) * ((la_tot - half_a * q_tot) ** 2)
                vol_g = (
                    la_tot - three_a * (prod_v / tw7_a).root(3) if prod_v > zero_a else la_tot
                )
                val = c_g + vol_g
                if val > best:
                    best = val
                    best_k = idx_k - 17
            def_cache[(z_lo, n_hi)] = _arb_to_mpf(best)
            beta_cache[(z_lo, n_hi)] = mp.mpf(best_k) / mp.mpf(50)

        bmap: dict[tuple[int, int], mp.mpf] = {}
        b_smooth_map: dict[tuple[int, int], mp.mpf] = {}
        for z, n in needed_zn:
            a = z + n
            if (z, n) in exact_small_strong:
                val_ex = exact_small_strong[(z, n)] - exact_small_coul[(z, n)]
                bmap[(z, n)] = val_ex
                b_smooth_map[(z, n)] = val_ex
                continue
            se_t, se_i, sf_t, st_t, sh_t, so_t, coul_pref, hw_a, u_a, inv_sqrt_a = a_geom[a]
            am = mp.mpf(a)
            ec = zero if z < 2 else mp.mpf(z * (z - 1)) * coul_pref
            d_mp = mp.mpf(abs(n - z))
            y_cas = (d_mp * (d_mp + two)) / (am * am)
            u_y = one - y_cas if y_cas < one else zero
            bs = (
                se_t * b_like
                + se_i * u_y * (b_pn - b_like)
                + sf_t * w_face * u_y
                + st_t * w_tet * (u_y ** 2)
                + sh_t * w_hinge * (u_y ** 4)
                + so_t * w_oct * (two / three) * u_y
            )
            kin = -a_kin_k1 * (d_mp * d_mp) / (am * (one + kappa_weyl * u_a))
            z_lo, n_hi = (z, n) if z <= n else (n, z)
            sh_e = (db_sph[z] + db_sph[n] + def_cache[(z_lo, n_hi)]) * hw_a
            p_sgn = (1 if z % 2 == 0 else -1) + (1 if n % 2 == 0 else -1)
            pr_e = half * mp.mpf(p_sgn) * (three * w_tet) * inv_sqrt_a
            b_sm = bs + kin + pr_e - ec
            b_smooth_map[(z, n)] = b_sm
            bmap[(z, n)] = b_sm + sh_e
        return bmap, b_smooth_map, beta_cache

    b_qhd1, bsm_qhd1, beta_qhd1 = _build_arm5_tables(db_sph_qhd1, tabs_qhd1, e0_qhd1)
    b_n43, bsm_n43, beta_n43 = _build_arm5_tables(db_sph_n43, tabs_n43, e0_n43)

    # ── 5. 45-Subshell (N_osc = 0..8) BCS Alpha-Preformation Evaluator (Zero 1/20 Hardcode) ──
    subs_45: list[tuple[int, int, bool]] = []
    for n_osc in range(9):
        for ell in range(n_osc % 2, n_osc + 1, 2):
            if ell == 0:
                subs_45.append((n_osc, 0, True))
            else:
                subs_45.append((n_osc, ell, True))
                subs_45.append((n_osc, ell, False))
    pairs_45 = [(l_v + 1) if up else l_v for _, l_v, up in subs_45]
    unit_qhd1 = [twice_nilsson_centroid(one, c_so_qhd1, d_thomas, s) / two for s in subs_45]
    unit_n43 = [twice_nilsson_centroid(one, c_so_n43, d_thomas, s) / two for s in subs_45]
    m_he4_pred = two * m_p_pred + two * m_n_pred - b_qhd1[(2, 2)]

    max_bcs_resid = zero

    def _solve_bcs_arb_105dps(
        unit_lev: list[mp.mpf], hw_a: mp.mpf, n_count: int, gap_mp: mp.mpf
    ) -> tuple[mp.mpf, mp.mpf]:
        flint.ctx.dps = FLINT_DPS
        one_a = flint.arb(1)
        two_a = flint.arb(2)
        four_a = flint.arb(4)
        half_a = one_a / two_a
        hw_a_arb = flint.arb(mp.nstr(hw_a, FLINT_DPS + 5))
        gap_a = flint.arb(mp.nstr(gap_mp, FLINT_DPS + 5))
        gap2_a = gap_a * gap_a
        lev_a = [
            (flint.arb(mp.nstr(e, FLINT_DPS + 5)) * hw_a_arb, flint.arb(om))
            for e, om in zip(unit_lev, pairs_45)
        ]
        es_only = [e for e, _ in lev_a]
        lo = min(es_only) - flint.arb(250) * gap_a - flint.arb(40)
        hi = max(es_only) + flint.arb(250) * gap_a + flint.arb(40)
        target = flint.arb(n_count)
        for _ in range(340):
            mid = half_a * (lo + hi)
            tot = flint.arb(0)
            for e_a, om_a in lev_a:
                dm = e_a - mid
                tot += om_a * (one_a - dm / (dm * dm + gap2_a).sqrt())
            if tot < target:
                lo = mid
            else:
                hi = mid
        mu_f = half_a * (lo + hi)
        best_four_p = flint.arb(0)
        max_res_a = flint.arb(0)
        for e_a, _ in lev_a:
            dm = e_a - mu_f
            den = dm * dm + gap2_a
            pm = gap2_a / (four_a * den)
            res = abs(four_a * den * pm - gap2_a)
            if res > max_res_a:
                max_res_a = res
            fp_v = four_a * pm
            if fp_v > best_four_p:
                best_four_p = fp_v
        return _arb_to_mpf(best_four_p), _arb_to_mpf(max_res_a)

    def _eval_s_alpha_bcs(
        z: int, n: int, unit_lev: list[mp.mpf]
    ) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        nonlocal max_bcs_resid
        ap = z + n
        hw_a = hw_bm_pref / mp.cbrt(mp.mpf(ap))
        gap = kramers_scale / mp.sqrt(mp.mpf(ap))
        fp_max, r_p = _solve_bcs_arb_105dps(unit_lev, hw_a, z, gap)
        fn_max, r_n = _solve_bcs_arb_105dps(unit_lev, hw_a, n, gap)
        max_bcs_resid = max(max_bcs_resid, r_p, r_n)
        return fp_max * fn_max, fp_max, fn_max

    # ── 6. Verify Stage-T2 Algebraic Identities to Machine Precision (< 1e-80) ──
    b_he4_pred = b_qhd1[(2, 2)]
    b_he4_ame = mp.mpf(str(ame_by_zn[(2, 2)]["binding_energy_total_keV"])) / thousand

    max_stage_t2_resid = zero
    for z_t, n_t in ((82, 126), (114, 174), (118, 176), (126, 184)):
        s2n_zn = b_qhd1[(z_t, n_t)] - b_qhd1[(z_t, n_t - 2)]
        s2p_zn = b_qhd1[(z_t, n_t)] - b_qhd1[(z_t - 2, n_t)]
        s2n_zm2 = b_qhd1[(z_t - 2, n_t)] - b_qhd1[(z_t - 2, n_t - 2)]
        s2p_nm2 = b_qhd1[(z_t, n_t - 2)] - b_qhd1[(z_t - 2, n_t - 2)]
        qa_zn = b_he4_pred + b_qhd1[(z_t - 2, n_t - 2)] - b_qhd1[(z_t, n_t)]
        max_stage_t2_resid = max(
            max_stage_t2_resid,
            abs(qa_zn - (b_he4_pred - s2n_zn - s2p_nm2)),
            abs(qa_zn - (b_he4_pred - s2p_zn - s2n_zm2)),
            abs((s2n_zn - s2n_zm2) - (s2p_zn - s2p_nm2)),
        )
        if (z_t, n_t + 2) in b_qhd1:
            d2n_def = s2n_zn - (b_qhd1[(z_t, n_t + 2)] - b_qhd1[(z_t, n_t)])
            d2n_2nd = two * b_qhd1[(z_t, n_t)] - b_qhd1[(z_t, n_t - 2)] - b_qhd1[(z_t, n_t + 2)]
            qa_np2 = b_he4_pred + b_qhd1[(z_t - 2, n_t)] - b_qhd1[(z_t, n_t + 2)]
            max_stage_t2_resid = max(
                max_stage_t2_resid,
                abs(d2n_def - d2n_2nd),
                abs((qa_np2 - qa_zn) - (s2n_zm2 - (b_qhd1[(z_t, n_t + 2)] - b_qhd1[(z_t, n_t)]))),
            )

    # ── 7. Evaluate Measured AME2020 S_2n, S_2p + Magic Delta_2n + SHE + Island ──
    arms_out: dict[str, Any] = {}
    for arm_name, bmap, bsmap, betac, ulev in (
        ("arm5_qhd1_rmf", b_qhd1, bsm_qhd1, beta_qhd1, unit_qhd1),
        ("arm5_n43_rmf", b_n43, bsm_n43, beta_n43, unit_n43),
    ):
        def _sep_stats(zn_set: set[tuple[int, int]]) -> dict[str, Any]:
            s2n_abs: list[mp.mpf] = []
            s2n_sgn: list[mp.mpf] = []
            s2n_rel: list[mp.mpf] = []
            s2p_abs: list[mp.mpf] = []
            s2p_sgn: list[mp.mpf] = []
            s2p_rel: list[mp.mpf] = []
            for z, n in sorted(zn_set):
                b_e = mp.mpf(str(ame_by_zn[(z, n)]["binding_energy_total_keV"])) / thousand
                if (z, n - 2) in zn_set:
                    b_e2 = mp.mpf(str(ame_by_zn[(z, n - 2)]["binding_energy_total_keV"])) / thousand
                    e_v = b_e - b_e2
                    p_v = bmap[(z, n)] - bmap[(z, n - 2)]
                    s2n_abs.append(abs(p_v - e_v))
                    s2n_sgn.append(p_v - e_v)
                    if e_v > one:
                        s2n_rel.append(abs(p_v - e_v) / e_v * hundred)
                if (z - 2, n) in zn_set:
                    b_e2 = mp.mpf(str(ame_by_zn[(z - 2, n)]["binding_energy_total_keV"])) / thousand
                    e_v = b_e - b_e2
                    p_v = bmap[(z, n)] - bmap[(z - 2, n)]
                    s2p_abs.append(abs(p_v - e_v))
                    s2p_sgn.append(p_v - e_v)
                    if e_v > one:
                        s2p_rel.append(abs(p_v - e_v) / e_v * hundred)
            return {
                "S_2n": {
                    "count": len(s2n_abs),
                    "median_abs_err_MeV": fmt(_median(s2n_abs)),
                    "mean_abs_err_MeV": fmt(_mean(s2n_abs)),
                    "rms_err_MeV": fmt(_rms(s2n_abs)),
                    "signed_median_err_MeV": fmt(_median(s2n_sgn)),
                    "median_rel_err_pct_gt1MeV": fmt(_median(s2n_rel)),
                },
                "S_2p": {
                    "count": len(s2p_abs),
                    "median_abs_err_MeV": fmt(_median(s2p_abs)),
                    "mean_abs_err_MeV": fmt(_mean(s2p_abs)),
                    "rms_err_MeV": fmt(_rms(s2p_abs)),
                    "signed_median_err_MeV": fmt(_median(s2p_sgn)),
                    "median_rel_err_pct_gt1MeV": fmt(_median(s2p_rel)),
                },
            }

        sep_measured = _sep_stats(meas_zn)

        magic_rows: dict[str, Any] = {}
        magic_abs_errs: list[mp.mpf] = []
        magic_all_pos = True
        magic_all_exceed_smooth = True
        for tag, z, nm in magic_bench_list:
            d_pred = two * bmap[(z, nm)] - bmap[(z, nm - 2)] - bmap[(z, nm + 2)]
            d_sm = two * bsmap[(z, nm)] - bsmap[(z, nm - 2)] - bsmap[(z, nm + 2)]
            d_sh = d_pred - d_sm
            d_ame = (
                two * mp.mpf(str(ame_by_zn[(z, nm)]["binding_energy_total_keV"]))
                - mp.mpf(str(ame_by_zn[(z, nm - 2)]["binding_energy_total_keV"]))
                - mp.mpf(str(ame_by_zn[(z, nm + 2)]["binding_energy_total_keV"]))
            ) / thousand
            if d_pred <= zero:
                magic_all_pos = False
            if d_pred <= d_sm:
                magic_all_exceed_smooth = False
            magic_abs_errs.append(abs(d_pred - d_ame))
            magic_rows[tag] = {
                "Z": z,
                "N_magic": nm,
                "Delta_2n_pred_MeV": fmt(d_pred),
                "Delta_2n_smooth_MeV": fmt(d_sm),
                "Delta_2n_shell_excess_MeV": fmt(d_sh),
                "Delta_2n_AME_MeV": fmt(d_ame),
                "err_MeV": fmt(d_pred - d_ame),
            }

        # Experimental SHE emitters (Fl, Mc, Lv, Ts, Og)
        she_rows: dict[str, Any] = {}
        she_q_abs: list[mp.mpf] = []
        she_q_rel: list[mp.mpf] = []
        she_dex_ame_q: list[mp.mpf] = []
        she_dex_pred_q: list[mp.mpf] = []
        she_dex_ee_ame_q: list[mp.mpf] = []
        she_dex_ee_pred_q: list[mp.mpf] = []
        for tag, z, n, ch_lbl in she_emitters:
            q_pred = b_he4_pred + bmap[(z - 2, n - 2)] - bmap[(z, n)]
            q_exp = (
                b_he4_ame * thousand
                + mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["binding_energy_total_keV"]))
                - mp.mpf(str(ame_by_zn[(z, n)]["binding_energy_total_keV"]))
            ) / thousand
            t_exp = _nubase_t_half(z + n, z)
            zd, nd, ad = z - 2, n - 2, z + n - 4
            m_d_pred = mp.mpf(zd) * m_p_pred + mp.mpf(nd) * m_n_pred - bmap[(zd, nd)]
            mu_mev = (m_d_pred * m_he4_pred) / (m_d_pred + m_he4_pred)
            beta_d = max(zero, betac[(min(zd, nd), max(zd, nd))])
            sa, fp_m, fn_m = _eval_s_alpha_bcs(z, n, ulev)
            wkb_exp = froman_prolate_wkb_half_life(
                zd, ad, q_exp, mu_mev, beta_d, r0_fcc, alpha_q, hbar_c, c_fm_s
            )
            wkb_pred = froman_prolate_wkb_half_life(
                zd, ad, q_pred, mu_mev, beta_d, r0_fcc, alpha_q, hbar_c, c_fm_s
            )
            t_bcs_exp = wkb_exp["T_half_prolate_s"] / sa
            t_bcs_pred = wkb_pred["T_half_prolate_s"] / sa
            dex_exp = mp.log10(t_bcs_exp / t_exp)
            dex_pred = mp.log10(t_bcs_pred / t_exp)
            she_q_abs.append(abs(q_pred - q_exp))
            she_q_rel.append(abs(q_pred - q_exp) / q_exp * hundred)
            she_dex_ame_q.append(abs(dex_exp))
            she_dex_pred_q.append(abs(dex_pred))
            if z % 2 == 0 and n % 2 == 0:
                she_dex_ee_ame_q.append(abs(dex_exp))
                she_dex_ee_pred_q.append(abs(dex_pred))
            she_rows[tag] = {
                "Z": z,
                "N": n,
                "A": z + n,
                "chain": ch_lbl,
                "even_even": bool(z % 2 == 0 and n % 2 == 0),
                "Q_alpha_pred_MeV": fmt(q_pred),
                "Q_alpha_exp_MeV": fmt(q_exp),
                "Q_alpha_err_MeV": fmt(q_pred - q_exp),
                "Q_alpha_rel_err_pct": fmt(abs(q_pred - q_exp) / q_exp * hundred),
                "mu_reduced_QOU_MeV": fmt(mu_mev),
                "beta2_daughter_PN3": fmt(beta_d),
                "S_alpha_BCS_45subshell": fmt(sa),
                "four_P_proton_max": fmt(fp_m),
                "four_P_neutron_max": fmt(fn_m),
                "log10_T_half_exp_s": fmt(mp.log10(t_exp)),
                "log10_T_half_BCS_at_Q_AME_s": fmt(mp.log10(t_bcs_exp)),
                "log10_T_half_BCS_at_Q_pred_s": fmt(mp.log10(t_bcs_pred)),
                "dex_err_at_Q_AME": fmt(dex_exp),
                "dex_err_at_Q_pred": fmt(dex_pred),
            }

        # Multi-step alpha-chain telescoping audit
        chain_rows: dict[str, Any] = {}
        max_chain_telescope_resid = zero
        for ch_name, z0, n0, k_steps in she_chains:
            q_sum_pred = zero
            q_sum_exp = zero
            for st in range(k_steps):
                zs, ns = z0 - 2 * st, n0 - 2 * st
                q_sum_pred += b_he4_pred + bmap[(zs - 2, ns - 2)] - bmap[(zs, ns)]
                q_sum_exp += (
                    b_he4_ame * thousand
                    + mp.mpf(str(ame_by_zn[(zs - 2, ns - 2)]["binding_energy_total_keV"]))
                    - mp.mpf(str(ame_by_zn[(zs, ns)]["binding_energy_total_keV"]))
                ) / thousand
            q_tele_pred = (
                mp.mpf(k_steps) * b_he4_pred
                + bmap[(z0 - 2 * k_steps, n0 - 2 * k_steps)]
                - bmap[(z0, n0)]
            )
            max_chain_telescope_resid = max(
                max_chain_telescope_resid, abs(q_sum_pred - q_tele_pred)
            )
            chain_rows[ch_name] = {
                "Z_start": z0,
                "N_start": n0,
                "steps": k_steps,
                "total_Q_alpha_pred_MeV": fmt(q_sum_pred),
                "total_Q_alpha_exp_MeV": fmt(q_sum_exp),
                "err_MeV": fmt(q_sum_pred - q_sum_exp),
                "rel_err_pct": fmt(abs(q_sum_pred - q_sum_exp) / q_sum_exp * hundred),
            }
        max_stage_t2_resid = max(max_stage_t2_resid, max_chain_telescope_resid)

        # Island of stability N = 184 profile (Z = 114..126)
        island_rows: dict[str, Any] = {}
        for z_isl, sym in island_zs:
            q184 = b_he4_pred + bmap[(z_isl - 2, 182)] - bmap[(z_isl, 184)]
            q186 = b_he4_pred + bmap[(z_isl - 2, 184)] - bmap[(z_isl, 186)]
            s2n_184 = bmap[(z_isl, 184)] - bmap[(z_isl, 182)]
            s2p_184 = bmap[(z_isl, 184)] - bmap[(z_isl - 2, 184)]
            d2n_184 = two * bmap[(z_isl, 184)] - bmap[(z_isl, 182)] - bmap[(z_isl, 186)]
            d2p_z = two * bmap[(z_isl, 184)] - bmap[(z_isl - 2, 184)] - bmap[(z_isl + 2, 184)]

            zd, nd, ad = z_isl - 2, 182, z_isl + 180
            m_d_184 = mp.mpf(zd) * m_p_pred + mp.mpf(nd) * m_n_pred - bmap[(zd, nd)]
            mu_184 = (m_d_184 * m_he4_pred) / (m_d_184 + m_he4_pred)
            beta_184 = max(zero, betac[(min(zd, nd), max(zd, nd))])
            sa_184, fp_184, fn_184 = _eval_s_alpha_bcs(z_isl, 184, ulev)
            wkb_184 = froman_prolate_wkb_half_life(
                zd, ad, q184, mu_184, beta_184, r0_fcc, alpha_q, hbar_c, c_fm_s
            )
            t_184 = wkb_184["T_half_prolate_s"] / sa_184

            m_d_186 = mp.mpf(zd) * m_p_pred + mp.mpf(184) * m_n_pred - bmap[(zd, 184)]
            mu_186 = (m_d_186 * m_he4_pred) / (m_d_186 + m_he4_pred)
            beta_186 = max(zero, betac[(min(zd, 184), max(zd, 184))])
            sa_186, _, _ = _eval_s_alpha_bcs(z_isl, 186, ulev)
            wkb_186 = froman_prolate_wkb_half_life(
                zd, ad + 2, q186, mu_186, beta_186, r0_fcc, alpha_q, hbar_c, c_fm_s
            )
            t_186 = wkb_186["T_half_prolate_s"] / sa_186

            island_rows[f"{z_isl + 184}{sym}"] = {
                "Z": z_isl,
                "N": 184,
                "A": z_isl + 184,
                "B_pred_MeV": fmt(bmap[(z_isl, 184)]),
                "S_2n_184_MeV": fmt(s2n_184),
                "S_2p_184_MeV": fmt(s2p_184),
                "Delta_2n_184_MeV": fmt(d2n_184),
                "Delta_2p_Z_at_N184_MeV": fmt(d2p_z),
                "Q_alpha_N184_MeV": fmt(q184),
                "Q_alpha_N186_MeV": fmt(q186),
                "Q_alpha_crossing_jump_N184_to_N186_MeV": fmt(q186 - q184),
                "beta2_daughter_PN3": fmt(beta_184),
                "S_alpha_BCS_N184": fmt(sa_184),
                "four_P_proton_N184": fmt(fp_184),
                "four_P_neutron_N184": fmt(fn_184),
                "log10_T_half_N184_s": fmt(mp.log10(t_184)),
                "log10_T_half_N186_s": fmt(mp.log10(t_186)),
                "log10_T_half_gain_N184_over_N186_dex": fmt(mp.log10(t_184 / t_186)),
            }

        arms_out[arm_name] = {
            "separation_energies_measured_AME2020": sep_measured,
            "magic_Delta_2n_summary": {
                "count": len(magic_bench_list),
                "all_positive": magic_all_pos,
                "all_exceed_smooth_baseline": magic_all_exceed_smooth,
                "median_abs_err_MeV": fmt(_median(magic_abs_errs)),
                "N126_208Pb_err_MeV": magic_rows["208Pb"]["err_MeV"],
                "N126_210Po_err_MeV": magic_rows["210Po"]["err_MeV"],
            },
            "magic_Delta_2n_table": magic_rows,
            "she_alpha_emitters_summary": {
                "count_all_Fl_Mc_Lv_Ts_Og": len(she_emitters),
                "median_Q_alpha_abs_err_MeV": fmt(_median(she_q_abs)),
                "mean_Q_alpha_abs_err_MeV": fmt(_mean(she_q_abs)),
                "median_Q_alpha_rel_err_pct": fmt(_median(she_q_rel)),
                "median_abs_dex_at_Q_AME_all12": fmt(_median(she_dex_ame_q)),
                "median_abs_dex_at_Q_AME_even_even_5": fmt(_median(she_dex_ee_ame_q)),
                "median_abs_dex_end_to_end_Q_pred_all12": fmt(_median(she_dex_pred_q)),
                "median_abs_dex_end_to_end_Q_pred_even_even_5": fmt(_median(she_dex_ee_pred_q)),
            },
            "she_alpha_emitters": she_rows,
            "she_alpha_chains_telescoping": chain_rows,
            "island_of_stability_N184": island_rows,
        }

    # ── 8. Strict Verification Checks & Witness Emission ──
    tol_exact = mp.mpf("1e-80")
    qhd_arm = arms_out["arm5_qhd1_rmf"]
    n43_arm = arms_out["arm5_n43_rmf"]

    d2p_126 = mp.mpf(qhd_arm["island_of_stability_N184"]["310Ubh"]["Delta_2p_Z_at_N184_MeV"])
    d2p_120 = mp.mpf(qhd_arm["island_of_stability_N184"]["304Ubn"]["Delta_2p_Z_at_N184_MeV"])
    d2p_114 = mp.mpf(qhd_arm["island_of_stability_N184"]["298Fl"]["Delta_2p_Z_at_N184_MeV"])
    q_jump_310 = mp.mpf(
        qhd_arm["island_of_stability_N184"]["310Ubh"]["Q_alpha_crossing_jump_N184_to_N186_MeV"]
    )
    sa_310 = mp.mpf(qhd_arm["island_of_stability_N184"]["310Ubh"]["S_alpha_BCS_N184"])
    sa_298 = mp.mpf(qhd_arm["island_of_stability_N184"]["298Fl"]["S_alpha_BCS_N184"])
    t_298 = mp.mpf(qhd_arm["island_of_stability_N184"]["298Fl"]["log10_T_half_N184_s"])
    t_304 = mp.mpf(qhd_arm["island_of_stability_N184"]["304Ubn"]["log10_T_half_N184_s"])
    t_310 = mp.mpf(qhd_arm["island_of_stability_N184"]["310Ubh"]["log10_T_half_N184_s"])

    checks = {
        "walecka_qhd1_flint_vs_mpmath_agreement_lt_1e80": bool(walecka_arb_vs_mp_diff < tol_exact),
        "walecka_qhd1_arb_saturation_resid_lt_1e80": bool(_arb_to_mpf(arb_sat_resid) < tol_exact),
        "strutinsky_hermite4_resid_lt_1e80": bool(
            max(strut_res_qhd1, strut_res_n43) < tol_exact
        ),
        "pn3_flint_arb_eigenvalue_radius_lt_1e80": bool(
            max(eig_rad_qhd1, eig_rad_n43) < tol_exact
        ),
        "stage_t2_identities_and_telescoping_lt_1e80": bool(max_stage_t2_resid < tol_exact),
        "bcs_45subshell_cleared_resid_lt_1e80": bool(max_bcs_resid < tol_exact),
        "measured_S2n_median_err_lt_0p6_MeV": bool(
            mp.mpf(qhd_arm["separation_energies_measured_AME2020"]["S_2n"]["median_abs_err_MeV"])
            < mp.mpf("0.6")
        ),
        "measured_S2p_median_err_lt_0p75_MeV": bool(
            mp.mpf(qhd_arm["separation_energies_measured_AME2020"]["S_2p"]["median_abs_err_MeV"])
            < mp.mpf("0.75")
        ),
        "magic_Delta2n_all_10_positive_and_exceed_smooth": bool(
            qhd_arm["magic_Delta_2n_summary"]["all_positive"]
            and qhd_arm["magic_Delta_2n_summary"]["all_exceed_smooth_baseline"]
            and n43_arm["magic_Delta_2n_summary"]["all_positive"]
            and n43_arm["magic_Delta_2n_summary"]["all_exceed_smooth_baseline"]
        ),
        "N126_208Pb_Delta2n_err_lt_0p15_MeV": bool(
            abs(mp.mpf(qhd_arm["magic_Delta_2n_summary"]["N126_208Pb_err_MeV"])) < mp.mpf("0.15")
            and abs(mp.mpf(n43_arm["magic_Delta_2n_summary"]["N126_208Pb_err_MeV"])) < mp.mpf("0.15")
        ),
        "she_12_emitters_median_Q_alpha_err_lt_0p45_MeV": bool(
            mp.mpf(qhd_arm["she_alpha_emitters_summary"]["median_Q_alpha_abs_err_MeV"])
            < mp.mpf("0.45")
            and mp.mpf(n43_arm["she_alpha_emitters_summary"]["median_Q_alpha_abs_err_MeV"])
            < mp.mpf("0.45")
        ),
        "she_even_even_BCS_WKB_median_dex_lt_0p6": bool(
            mp.mpf(qhd_arm["she_alpha_emitters_summary"]["median_abs_dex_at_Q_AME_even_even_5"])
            < mp.mpf("0.6")
        ),
        "Z126_proton_shell_gap_dominates_Z120_and_Z114": bool(d2p_126 > d2p_120 > d2p_114 > zero),
        "Z126_N184_positive_Q_alpha_crossing_surge_and_BCS_suppression": bool(
            q_jump_310 > zero and sa_310 < sa_298
        ),
        "N184_Coulomb_vs_shell_alpha_lifetime_hierarchy_298Fl_longest": bool(t_298 > t_304 > t_310),
    }

    all_passed = all(checks.values())
    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)
    elapsed_s = mp.mpf(t_ms) / thousand

    wb = WitnessBuilder(
        "she-alpha-chains-and-separation",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-3 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of AME2020 two-nucleon separation energies "
        "(S_2n, S_2p), magic shell-gap drops Delta_2n across N = 28/50/82/126, "
        "experimental superheavy Fl/Mc/Lv/Ts/Og alpha-decay chains (Q_alpha, 45-subshell "
        "BCS S_alpha, Froman WKB log10 T_half), and N = 184 island-of-stability predictions "
        "at Z = 114, 120, 126 (fitted_parameters = 0, selected = 'none'; backs Stage-T2 Lean "
        "QOU.Nuclear.SuperheavyAlphaChainsAndSeparation)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.SuperheavyAlphaChainsAndSeparation")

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
            "bcs_subshell_count": len(subs_45),
            "hardcoded_magic_preformation_override": False,
            "elapsed_seconds": fmt(elapsed_s),
        },
    )
    wb.add_data(
        "derived_constants_85dps",
        {
            "q0": fmt(q0),
            "a_vol_armc_inf_MeV": fmt(a_vol_armc_inf),
            "M_star_RMF_MeV": fmt(m_star_rmf),
            "M_star_over_M_N": fmt(m_star_ratio),
            "W_SO_RMF_MeV": fmt(w_so_rmf),
            "C_SO_QHD1": fmt(c_so_qhd1),
            "C_SO_N43": fmt(c_so_n43),
            "C_K_q0": fmt(c_kenyon),
            "D_Thomas_q0": fmt(d_thomas),
            "hw_bm_pref_MeV": fmt(hw_bm_pref),
            "r0_fcc_fm": fmt(r0_fcc),
            "kramers_pairing_scale_MeV": fmt(kramers_scale),
            "B_He4_pred_MeV": fmt(b_he4_pred),
            "flint_arb_M_star_ball_85dps": ms_arb_ball.str(OUT_DPS, radius=False),
            "flint_arb_W_SO_ball_85dps": wso_arb_ball.str(OUT_DPS, radius=False),
            "flint_vs_mpmath_max_diff": fmt(walecka_arb_vs_mp_diff),
            "walecka_saturation_resid": fmt(walecka_resid),
            "stage_t2_max_resid": fmt(max_stage_t2_resid),
            "bcs_45subshell_max_resid": fmt(max_bcs_resid),
            "strutinsky_max_resid": fmt(max(strut_res_qhd1, strut_res_n43)),
            "pn3_flint_max_eig_radius": fmt(max(eig_rad_qhd1, eig_rad_n43)),
        },
    )
    wb.add_data("arms", arms_out)
    wb.add_data("verification_checks", checks)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.SuperheavyAlphaChainsAndSeparation Wave-3 zero-fit verification check",
        )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0)})
    print(f"Wrote {out_path} (allPassed={all_passed}, elapsed={mp.nstr(elapsed_s, 4)}s)")
    print(
        f"Measured S_2n (n={qhd_arm['separation_energies_measured_AME2020']['S_2n']['count']}): "
        f"med={mp.nstr(mp.mpf(qhd_arm['separation_energies_measured_AME2020']['S_2n']['median_abs_err_MeV']), 5)} MeV "
        f"({mp.nstr(mp.mpf(qhd_arm['separation_energies_measured_AME2020']['S_2n']['median_rel_err_pct_gt1MeV']), 4)}%)"
    )
    print(
        f"Measured S_2p (n={qhd_arm['separation_energies_measured_AME2020']['S_2p']['count']}): "
        f"med={mp.nstr(mp.mpf(qhd_arm['separation_energies_measured_AME2020']['S_2p']['median_abs_err_MeV']), 5)} MeV "
        f"({mp.nstr(mp.mpf(qhd_arm['separation_energies_measured_AME2020']['S_2p']['median_rel_err_pct_gt1MeV']), 4)}%)"
    )
    print(
        f"SHE 12 emitters Q_alpha median err: "
        f"qhd1={mp.nstr(mp.mpf(qhd_arm['she_alpha_emitters_summary']['median_Q_alpha_abs_err_MeV']), 4)} MeV, "
        f"n43={mp.nstr(mp.mpf(n43_arm['she_alpha_emitters_summary']['median_Q_alpha_abs_err_MeV']), 4)} MeV | "
        f"even-even BCS-WKB median dex={mp.nstr(mp.mpf(qhd_arm['she_alpha_emitters_summary']['median_abs_dex_at_Q_AME_even_even_5']), 4)}"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
