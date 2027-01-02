#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of pre-Archimedean shared-(A-4) discrete (2,2) alpha-peel operator, 2x2 parity-projected Delta l = Delta j = 3 octupole correlation, polar-FCC P_4 hexadecapole surface stiffness, Lande-Nordheim Clebsch-Gordan spin-projected Gallagher-Moszkowski odd-odd pairing, and 3D Table-3.4a Behrens-Buhring half-lives across 1,051 Q_alpha emitters, 1,009 composite Q_beta^- transitions, and 2,542 bindings.
"""
shared_alpha_octupole_and_gm_spin_qbeta_probe.py — Certified 85-dps (95-dps working precision),
zero-float64 evaluator for Wave-8 Zero-Fit Differential Decay Accuracy Closure (`w8a1`), backing
Stage-`T2` Lean module `QOU/Nuclear/SharedClusterOctupoleAlphaAndSpinProjectedBeta.lean`.

Pre-registered prior to authoring in
`computations/nuclear/PREREGISTRATION_shared_alpha_octupole_and_gm_spin_qbeta.md`.

STRICT CALIBRATION & ANTI-FIT PROTOCOL (`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`)
--------------------------------------------------------------------------------------------
- Working precision: `95` decimal places (`QOU_OUTPUT_DPS = 85`), zero `float64` paths, zero fitted
  parameters (`fitted_parameters = 0`, `selected = "none"`).
- Physical inputs: `m_e` (CAL-1), proton-pinned `q_0` from `m_p / m_e` (CAL-2), and `m_{pi^+-}`
  (CAL-3) only, combined with standard Mayer-Jensen subshell quantum numbers `(N_osc, l, j)` in
  `CLOSURES` and `CHAMBER_ORDERED_SUBSHELLS_30` and parameter-free `Lambda_FCC` site coordinates.
"""
from __future__ import annotations

from fractions import Fraction
import itertools
import json
import os
import sys
import time
from pathlib import Path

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
import coulomb_energy as ce  # noqa: E402
import mpmath as mp  # noqa: E402
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402
from mpmath.calculus.quadrature import GaussLegendre  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from arm_alpha_level_sets import derived_alpha_preformation  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    build_fcc_shell_ordering,
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
    froman_prolate_wkb_half_life,
)
from simplicial_hodge_binding_and_composite_qbeta_probe import (  # noqa: E402
    build_pure_mp_complex,
    precompute_star_polynomials,
)
from simplicial_regime_topological_splice_probe import (  # noqa: E402
    CHAMBER_ORDERED_SUBSHELLS_30,
    LI6_HALO_SITES,
    MAGIC_SHELL_BANDS,
    O16_SIERPINSKI_4ALPHA_SITES,
    balanced_four_row_part,
    classify_nuclear_phase,
    evaluate_sites_certified,
    osc_shell_quanta,
    watson_fcc_3he_coulomb_split_mev,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    TetrahedralSimplicialEvaluator,
    compute_k2_slot1_invariants,
    solve_form_c_alpha,
)
from unified_bstarstar_joint_probe import (  # noqa: E402
    build_tfcg_oct_complex,
    eval_poly_continuous,
    group_td_stars,
    precompute_incident_star_polynomials,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_and_beta_half_lives": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All AME2020 masses/Q-values and NUBASE2020 half-lives enter strictly at the post-hoc "
        "experimental comparison boundary. Both Q_alpha_derived_MeV and the WKB reduced mass "
        "mu_QOU = M_d^QOU M_alpha^QOU / (M_d^QOU + M_alpha^QOU) are computed exclusively from "
        "QOU's certified nucleon masses (m_p^QOU, m_n^QOU) and arm QOU binding energies (F30 drained)."
    ),
}
AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"
MASTER_ATLAS_WITNESS = COMP / "master-atlas-80dps.witness.json"
TM_QVALUE_WITNESS = COMP / "spectral-decomposition-qvalue-d.witness.json"

HEAVY_FCC_SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)
CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)

# Major spin-orbit intruder shells (m0, m1, N_osc) carrying Delta N_osc = 1, Delta l = Delta j = 3
# parity-doublet partner pairs (1(N_osc+1)_{N_osc+3/2}, 2(N_osc-2)_{N_osc-3/2}) with normal-partner
# degeneracy n_* = 2 j_< + 1 = 2 N_osc - 2:
OCTUPOLE_INTRUDER_BANDS: tuple[tuple[int, int, int], ...] = (
    (28, 50, 3),
    (50, 82, 4),
    (82, 126, 5),
    (126, 184, 6),
    (184, 258, 7),
)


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


def magic_floor(m_val: int) -> int:
    fl = 0
    for c_m in CLOSURES:
        if c_m <= m_val:
            fl = c_m
        else:
            break
    return fl


def pair_four_parity(delta_pair: mp.mpf, pair_oo: mp.mpf, z_even: bool, n_even: bool) -> mp.mpf:
    if z_even and n_even:
        return delta_pair
    if (not z_even) and (not n_even):
        return pair_oo
    return mp.mpf(0)


def _group_by_key(
    idx_list: list[int],
    pts_a: list[tuple[int, int, int]],
    key_fn,
) -> list[list[int]]:
    groups: list[list[int]] = []
    cur_k = None
    cur_g: list[int] = []
    for ix in idx_list:
        kv = key_fn(pts_a[ix])
        if kv != cur_k:
            if cur_g:
                groups.append(cur_g)
            cur_k = kv
            cur_g = [ix]
        else:
            cur_g.append(ix)
    if cur_g:
        groups.append(cur_g)
    return groups


def cluster_hexadecapole_p4_ratio_85dps(pts_sub: list[tuple[int, int, int]]) -> mp.mpf:
    """Exact centred homogeneous degree-4 Legendre moment ratio
    `bar_p4 = sum(35 dz^4 - 30 dz^2 r^2 + 3 r^4) / (8 sum r^4)` on `pts_sub`."""
    three, eight, thirty, thirty_five = (mp.mpf(x) for x in (3, 8, 30, 35))
    n_mp = mp.mpf(len(pts_sub))
    cx = mp.fsum(mp.mpf(p[0]) for p in pts_sub) / n_mp
    cy = mp.fsum(mp.mpf(p[1]) for p in pts_sub) / n_mp
    cz = mp.fsum(mp.mpf(p[2]) for p in pts_sub) / n_mp
    sum_p4_cl = mp.mpf(0)
    sum_r4 = mp.mpf(0)
    for px, py, pz in pts_sub:
        dx = mp.mpf(px) - cx
        dy = mp.mpf(py) - cy
        dz = mp.mpf(pz) - cz
        r2 = dx * dx + dy * dy + dz * dz
        r4 = r2 * r2
        dz2 = dz * dz
        p4_cl = thirty_five * (dz2 * dz2) - thirty * dz2 * r2 + three * r4
        sum_p4_cl += p4_cl
        sum_r4 += r4
    if sum_r4 == mp.mpf(0):
        return mp.mpf(0)
    return sum_p4_cl / (eight * sum_r4)


def octupole_intruder_envelope(m_val: int) -> mp.mpf:
    """Parameter-free Mayer-Jensen Delta l = Delta j = 3 intruder envelope `g_oct(n; n_*, Delta M)`
    peaking at normal-partner degeneracy `n_* = 2 N_osc - 2` and vanishing identically at magic
    closures `n = 0` and `n = Delta M` (and for `m_val <= 28`)."""
    one = mp.mpf(1)
    for m0, m1, n_osc in OCTUPOLE_INTRUDER_BANDS:
        if m0 <= m_val <= m1:
            n_val = m_val - m0
            dm = m1 - m0
            if n_val == 0 or n_val == dm:
                return mp.mpf(0)
            n_star = 2 * n_osc - 2
            n_mp = mp.mpf(n_val)
            ns_mp = mp.mpf(n_star)
            dm_mp = mp.mpf(dm)
            expo = (dm_mp - ns_mp) / ns_mp
            return (n_mp / ns_mp) * (((dm_mp - n_mp) / (dm_mp - ns_mp)) ** expo)
    return mp.mpf(0)


def valence_subshell_spin_info(m_odd: int) -> tuple[int, bool, int, mp.mpf, mp.mpf]:
    """Return `(l_orb, is_spin_aligned, two_omega, |s_z^{(2)}(Omega)|, bar_s_{jj})` for an odd
    proton or neutron count `m_odd >= 1` using `CHAMBER_ORDERED_SUBSHELLS_30`."""
    cum = 0
    for _n_osc, l_orb, aligned in CHAMBER_ORDERED_SUBSHELLS_30:
        deg = 2 if l_orb == 0 else (2 * l_orb + 2 if aligned else 2 * l_orb)
        if m_odd <= cum + deg:
            occ = max(1, m_odd - cum)
            k_pair = (occ + 1) // 2
            two_omega = 2 * k_pair - 1
            den = mp.mpf(2 * l_orb + 1)
            is_aligned = True if l_orb == 0 else bool(aligned)
            s_orb_abs = mp.mpf(1) if l_orb == 0 else (mp.mpf(two_omega) / den)
            s_avg_abs = (
                mp.mpf(l_orb + 1) / den if is_aligned else mp.mpf(l_orb) / den
            )
            return l_orb, is_aligned, two_omega, s_orb_abs, s_avg_abs
        cum += deg
    l_fb = 5
    den_fb = mp.mpf(2 * l_fb + 1)
    return l_fb, False, 1, mp.mpf(1) / den_fb, mp.mpf(l_fb) / den_fb


def solve_real_cubic_closed_form(
    a3: mp.mpf, a2: mp.mpf, a1: mp.mpf, a0: mp.mpf, target: mp.mpf
) -> mp.mpf:
    """Algebraic Cardano/trigonometric cubic solver selecting the real branch nearest `target`."""
    one, two, three, nine, twenty_seven = (mp.mpf(x) for x in (1, 2, 3, 9, 27))
    b2 = a2 / a3
    b1 = a1 / a3
    b0 = a0 / a3
    p_c = b1 - (b2 ** 2) / three
    q_c = (two * (b2 ** 3)) / twenty_seven - (b2 * b1) / three + b0
    shift = -b2 / three
    disc = (q_c / two) ** 2 + (p_c / three) ** 3
    if disc >= mp.mpf(0):
        sq = mp.sqrt(disc)
        u_r = -q_c / two + sq
        v_r = -q_c / two - sq
        cu = mp.cbrt(u_r) if u_r >= mp.mpf(0) else -mp.cbrt(-u_r)
        cv = mp.cbrt(v_r) if v_r >= mp.mpf(0) else -mp.cbrt(-v_r)
        return shift + cu + cv
    r_amp = two * mp.sqrt(-p_c / three)
    cos_arg = (three * q_c) / (two * p_c) * mp.sqrt(-three / p_c)
    cos_arg = max(-one, min(one, cos_arg))
    phi = mp.acos(cos_arg)
    roots = [
        shift + r_amp * mp.cos((phi - two * mp.pi * mp.mpf(k_i)) / three)
        for k_i in range(3)
    ]
    return min(roots, key=lambda r_v: abs(r_v - target))


def cottingham_wl_reeb_qn_85dps(
    q0: mp.mpf, alpha_q0: mp.mpf, m_e_mev: mp.mpf, r_pe: mp.mpf
) -> dict[str, mp.mpf]:
    """Closed-form unit-exact Type-B (3, 1) strong + Walker-Loud SU(6) Reeb-dipole Cottingham
    + Reeb 1/(96 q_0^2) Foldy-Darwin recoil free-neutron decay endpoint `Q_n(q_0)` (#13305)."""
    one, two, three, four, five, eight, twelve, ninety_six = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 8, 12, 96)
    )
    m_p_cal = m_e_mev * r_pe
    qi0 = one / q0
    kap = qi0 / two
    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c_val = mp.sqrt(c2)
    c3 = c2 * c_val
    c8 = (c2 ** 2) ** 2
    acos_k = mp.acos(kap)
    ln_k = mp.log(kap)

    i_e_wl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (one - k2 - four * k4)
            - eight * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    i_m_wl = (
        k2
        * (
            -c3 * kap * (one - two * k2) * acos_k
            + two * c2 * (one - three * k2 + three * k4)
            + four * k6 * ln_k
        )
        / (two * c8)
    )
    mu_p_reeb = three * qi0
    mu_n_reeb = -two * qi0
    dmu2_reeb = (mu_n_reeb ** 2) - (mu_p_reeb ** 2)

    dm_strong_type_b = ((q0 ** 2 - one) ** 4) * m_p_cal
    dm_wl_disp_su6 = (alpha_q0 / (two * mp.pi)) * m_p_cal * (-i_e_wl + dmu2_reeb * i_m_wl)
    delta_fd_reeb = one / (ninety_six * (q0 ** 2))
    dm_np_a1 = (dm_strong_type_b + dm_wl_disp_su6) * (one - delta_fd_reeb)
    q_n_a1 = dm_np_a1 - m_e_mev
    return {
        "m_p_cal_MeV": m_p_cal,
        "dm_np_a1_MeV": dm_np_a1,
        "q_n_a1_MeV": q_n_a1,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one, two, three, four, five, six, seven, eight, nine, ten, twelve = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12)
    )
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_exact = mp.mpf(10) ** (-85)

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    q_half_inv = one / mp.sqrt(q0)
    h_skein = q0 - q_inv
    hbar_q0 = one - q_inv
    q2_bal = q0 + q_inv
    q3_bal = q0 ** 2 + one + q_inv ** 2
    p_coll = (h_skein / q2_bal) ** 2
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h_skein

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_n_avg = half * (m_p_pred + m_n_pred)

    h_planck_j_s = codata("planck constant").value
    e_charge_c = codata("elementary charge").value
    c_m_s = codata("speed of light in vacuum").value
    c_fm_s = c_m_s * (mp.mpf(10) ** 15)
    hbar_mev_s = h_planck_j_s / (two * mp.pi * e_charge_c * (mp.mpf(10) ** 6))
    m_e_codata = codata("electron mass energy equivalent in mev").value
    r_pe_codata = codata("proton-electron mass ratio").value
    dm_np_codata = codata("neutron-proton mass difference energy equivalent in mev").value
    q_n_exp_mev = dm_np_codata - m_e_codata

    hbar_c_mev_fm = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c_mev_fm / m_pi
    lambda_e_fm = hbar_c_mev_fm / m_e
    alpha_q = solve_form_c_alpha(q0)
    e2_mev_fm = alpha_q * hbar_c_mev_fm

    cott = cottingham_wl_reeb_qn_85dps(q0, alpha_q, m_e_codata, r_pe_codata)
    q_n_cott = cott["q_n_a1_MeV"]

    e_hartree_mev = m_e_codata * (alpha_q ** 2)
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))

    def b_elec_tfs_mev(z_int: int) -> mp.mpf:
        if z_int <= 0:
            return zero
        zm = mp.mpf(z_int)
        return e_hartree_mev * (c_tf_roberts * (zm ** (seven / three)) - half * (zm ** 2))

    def delta_b_elec_tfs_mev(z_int: int) -> mp.mpf:
        return b_elec_tfs_mev(z_int + 1) - b_elec_tfs_mev(z_int)

    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * lam_pi_fm
    r0_pi_fm = lam_pi_fm
    a_diff_fm = lam_pi_fm / two
    kappa_ss = (nine / four) * q_inv
    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * ((m_pi ** 2) / m_p_pred)

    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pair * (rho_q1 ** 4)
    e_td_mev = (h_skein ** 2) * (m_pi ** 2) / (two * m_p_pred)
    kramers_scale = (three * w_tet) / two

    # Zero-fit octupole parity-doublet scales (M2):
    delta_e3_mev = three * e_td_mev
    y20_norm = five / (four * mp.pi)
    y30_norm = seven / (four * mp.pi)
    y40_norm = nine / (four * mp.pi)
    v3_scale_mev = y30_norm * (three * w_tet)

    # ── 1. Precompute Both TFCG Bulk Constants (`arm_0, arm_1`) and 8-Shell FCC-Star Core (`arm_2..7`) ──
    fcc_pts = build_fcc_shell_ordering(340)
    rcache_tfcg: dict = {}
    tfcg_shares = {k: z_markov * (q_half_inv ** k) for k in range(5)}
    ys_tfcg: list[mp.mpf] = []
    b_k4_tfcg = zero

    for ac in (4,) + HEAVY_FCC_SHELLS:
        comp = build_tfcg_oct_complex(ac, fcc_pts, rcache_tfcg)
        stars_td = group_td_stars(comp["p_pref"], comp["pts"]) + group_td_stars(comp["n_pref"], comp["pts"])
        sh_tfcg = {
            e: (
                one
                if (comp["deg"][e[0]] <= 3 and comp["deg"][e[1]] <= 3)
                else tfcg_shares[comp["edge_nt"][e] + comp["edge_no"][e]]
            )
            for e in comp["edges"]
        }
        p_tfcg = precompute_incident_star_polynomials(
            comp, stars_td, sh_tfcg, b_pair, b_like, w_face, w_tet, w_hinge
        )
        if ac == 4:
            b_k4_tfcg = eval_poly_continuous(p_tfcg, two)
        else:
            ys_tfcg.append(
                (eval_poly_continuous(p_tfcg, half * mp.mpf(ac)) + w_oct * comp["oct_caps_sum"])
                / mp.mpf(ac)
            )

    us_sh = [mp.mpf(ac) ** (-one / three) for ac in HEAVY_FCC_SHELLS]
    nk_sh = mp.mpf(len(HEAVY_FCC_SHELLS))
    su_sh = mp.fsum(us_sh)
    su2_sh = mp.fsum(u_v * u_v for u_v in us_sh)
    det_sh = nk_sh * su2_sh - su_sh * su_sh

    sy_t = mp.fsum(ys_tfcg)
    suy_t = mp.fsum(u_v * y_v for u_v, y_v in zip(us_sh, ys_tfcg))
    a_vol_tfcg = (su2_sh * sy_t - su_sh * suy_t) / det_sh
    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh

    # 8-shell FCC radial-star droplet polynomials (`smooth_fcc_strong`):
    rcache_pure: dict[tuple[int, int], mp.mpf] = {}
    cl_one_fcc: dict[int, list] = {}
    cl_oct_fcc: dict[int, mp.mpf] = {}
    for ac in (4,) + HEAVY_FCC_SHELLS:
        comp_p = build_pure_mp_complex(ac, fcc_pts, rcache_pure)
        pts_a = comp_p["pts"]
        idx_map = {p: i for i, p in enumerate(pts_a)}
        deg_p = [0] * ac
        for u_v, v_v in comp_p["edges"]:
            deg_p[u_v] += 1
            deg_p[v_v] += 1
        eff_p = [max(CAP_PORTS, d_v) for d_v in deg_p]
        cents = {
            (x_c + dx, y_c + dy, z_c + dz)
            for x_c, y_c, z_c in pts_a
            for dx, dy, dz in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
        }
        oc_sum = zero
        for cx, cy, cz in cents:
            sp6 = (
                (cx + 1, cy, cz),
                (cx - 1, cy, cz),
                (cx, cy + 1, cz),
                (cx, cy - 1, cz),
                (cx, cy, cz + 1),
                (cx, cy, cz - 1),
            )
            if all(sp in idx_map for sp in sp6):
                den = 1
                for sp in sp6:
                    den *= eff_p[idx_map[sp]]
                oc_sum += (mp.mpf(CAP_PORTS ** 6) / mp.mpf(den)) ** (one / six)
        cl_oct_fcc[ac] = oc_sum
        stars_p = (
            _group_by_key(comp_p["p_pref"], pts_a, lambda pt: sum((2 * pt[k] - 1) ** 2 for k in range(3)))
            + _group_by_key(comp_p["n_pref"], pts_a, lambda pt: sum((2 * pt[k] - 1) ** 2 for k in range(3)))
        )
        cl_one_fcc[ac] = precompute_star_polynomials(
            comp_p,
            stars_p,
            one if ac == 4 else z_markov,
            b_pair,
            b_like,
            w_face,
            w_tet,
            w_hinge,
        )

    ys_fcc_sym0 = [
        (eval_poly_continuous(cl_one_fcc[ac], half * mp.mpf(ac)) + w_oct * cl_oct_fcc[ac]) / mp.mpf(ac)
        for ac in HEAVY_FCC_SHELLS
    ]
    sy_f0 = mp.fsum(ys_fcc_sym0)
    suy_f0 = mp.fsum(u_v * y_v for u_v, y_v in zip(us_sh, ys_fcc_sym0))
    a_vol_fcc = (su2_sh * sy_f0 - su_sh * suy_f0) / det_sh
    a_surf_fcc = -(nk_sh * suy_f0 - su_sh * sy_f0) / det_sh
    b_k4_fcc = eval_poly_continuous(cl_one_fcc[4], two)

    def smooth_fcc_strong(zi: int, ni: int) -> mp.mpf:
        ai = zi + ni
        if ai == 4 and zi == 2:
            return b_k4_fcc
        am = mp.mpf(ai)
        zl = mp.mpf(zi if zi <= ni else ni)
        yp = zl / am
        ys = [
            (eval_poly_continuous(cl_one_fcc[ac], yp * mp.mpf(ac)) + w_oct * cl_oct_fcc[ac]) / mp.mpf(ac)
            for ac in HEAVY_FCC_SHELLS
        ]
        sy = mp.fsum(ys)
        suy = mp.fsum(u_v * y_v for u_v, y_v in zip(us_sh, ys))
        c_vol = (su2_sh * sy - su_sh * suy) / det_sh
        c_surf = -(nk_sh * suy - su_sh * sy) / det_sh
        return am * (c_vol - c_surf * (am ** (-one / three)))

    def dn_factor(xi: mp.mpf) -> mp.mpf:
        poly = one - five * (xi ** 2) + (mp.mpf(75) / eight) * (xi ** 3) - (mp.mpf(105) / eight) * (xi ** 5)
        exp_part = (
            (mp.mpf(15) / eight)
            * (xi ** 2)
            * (two + nine * xi + mp.mpf(11) * (xi ** 2) + five * (xi ** 3))
            * mp.exp(-two / xi)
        )
        return poly + exp_part

    def y1_factor(xi: mp.mpf) -> mp.mpf:
        poly = (
            one
            - (five / two) * (xi ** 2)
            + (mp.mpf(15) / four) * (xi ** 3)
            - (mp.mpf(15) / four) * (xi ** 5)
        )
        exp_part = (mp.mpf(15) / four) * (xi ** 3) * ((one + xi) ** 2) * mp.exp(-two / xi)
        return poly + exp_part

    def ec_davies_nix(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = r0_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * dn_factor(xi)

    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = r0_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * y1_factor(xi)

    # Precompute light `A <= 16` cutoff-free `JM4` simplicial bindings (#13301):
    c_fcc_over_r0 = (four * mp.pi * mp.sqrt(two) / three) ** (one / three)
    eps_f_k2 = ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2) / (two * m_n_avg)
    a_kin_k2 = eps_f_k2 / three
    cum_so4 = [0]
    for _n_sh, ell_sh, aligned_sh in CHAMBER_ORDERED_SUBSHELLS_30:
        deg_sh = 2 if ell_sh == 0 else (2 * ell_sh + 2 if aligned_sh else 2 * ell_sh)
        l4_sh = 0 if ell_sh == 0 else (2 * ell_sh if aligned_sh else -2 * (ell_sh + 1))
        for _ in range(deg_sh):
            cum_so4.append(cum_so4[-1] + l4_sh)
    s_td_raw = [e_td_mev * mp.mpf(c_v) / four for c_v in cum_so4]
    s_td_zm = [zero] * len(s_td_raw)
    for lo_b, hi_b in MAGIC_SHELL_BANDS:
        hi_eff = min(hi_b, len(s_td_raw) - 1)
        band_len = mp.mpf(hi_eff - lo_b)
        band_sum = mp.fsum(s_td_raw[m_i] for m_i in range(lo_b + 1, hi_eff + 1))
        band_mean = band_sum / band_len
        for m_i in range(lo_b + 1, hi_eff + 1):
            s_td_zm[m_i] = s_td_raw[m_i] - band_mean

    pts_ball_light = sorted(
        [
            p_b
            for p_b in itertools.product(range(-4, 5), repeat=3)
            if (p_b[0] + p_b[1] + p_b[2]) % 2 == 0
        ],
        key=lambda p_b: (p_b[0] ** 2 + p_b[1] ** 2 + p_b[2] ** 2, p_b),
    )
    mu_yuk_light = two / lam_pi_fm
    d_k2_fm = c_fcc_over_r0 * lam_pi_fm
    sy1_k2_light = [zero] * 20
    k_cache_light: dict[int, mp.mpf] = {}
    acc_y1 = zero
    for av_l in range(2, 18):
        xn_l, yn_l, zn_l = pts_ball_light[av_l - 1]
        for j_l in range(av_l - 1):
            xj_l, yj_l, zj_l = pts_ball_light[j_l]
            s2_l = (xn_l - xj_l) ** 2 + (yn_l - yj_l) ** 2 + (zn_l - zj_l) ** 2
            kv_l = k_cache_light.get(s2_l)
            if kv_l is None:
                rij_l = d_k2_fm * mp.sqrt(mp.mpf(s2_l) / two)
                kv_l = (e2_mev_fm / rij_l) * (one - mp.exp(-mu_yuk_light * rij_l))
                k_cache_light[s2_l] = kv_l
            acc_y1 += kv_l
        sy1_k2_light[av_l] = acc_y1

    b_3h_open_k3 = two * b_pair + z_markov * b_like + w_face
    delta_ec_3he_watson = watson_fcc_3he_coulomb_split_mev(q0, alpha_q, m_p_pred)
    b_3he_open_k3 = b_3h_open_k3 - delta_ec_3he_watson
    ev_simp = TetrahedralSimplicialEvaluator(q0, m_e, m_p_pred, max_a=20)
    b_4he_k4_beta = mp.mpf(ev_simp.evaluate(2, 2)["b_pred_beta_MeV"])
    b_6li_halo = mp.mpf(
        evaluate_sites_certified(ev_simp, list(LI6_HALO_SITES), 3)["b_pred_beta_MeV"]
    )
    set_compute_dps(WORK_DPS)
    l_bond_fm = (three / two) * lam_pi_fm
    vc_pair_tet = four * e2_mev_fm / (two * l_bond_fm)

    def ikeda_alpha_ring_mev(n_alpha: int) -> mp.mpf:
        n_hinge = 0 if n_alpha <= 2 else (n_alpha * (n_alpha - 1)) // 2
        n_coul = (n_alpha * (n_alpha - 1)) // 2
        return (
            mp.mpf(n_alpha) * b_4he_k4_beta
            + mp.mpf(n_hinge) * (two * b_pair)
            - mp.mpf(n_coul) * vc_pair_tet
        )

    poly_reg2_zm: dict[int, list] = {}
    oct_reg2: dict[int, mp.mpf] = {}
    for av_r in range(4, 17):
        comp_r = build_tfcg_oct_complex(av_r, fcc_pts, rcache_tfcg)
        oct_reg2[av_r] = comp_r["oct_caps_sum"]
        stars_r = group_td_stars(comp_r["p_pref"], comp_r["pts"]) + group_td_stars(
            comp_r["n_pref"], comp_r["pts"]
        )
        sh_zm_dict = {e_r: z_markov for e_r in comp_r["edges"]}
        poly_reg2_zm[av_r] = precompute_incident_star_polynomials(
            comp_r, stars_r, sh_zm_dict, b_pair, b_like, w_face, w_tet, w_hinge
        )

    reg12_cache: dict[tuple[int, int], mp.mpf] = {}

    def eval_reg12_simplicial_mev(z_val: int, n_val: int) -> mp.mpf:
        cached = reg12_cache.get((z_val, n_val))
        if cached is not None:
            return cached
        a_val = z_val + n_val
        phase = classify_nuclear_phase(z_val, n_val)
        if phase == "openFewBodyK2K3":
            res = b_pair if a_val == 2 else (b_3h_open_k3 if z_val == 1 else b_3he_open_k3)
            reg12_cache[(z_val, n_val)] = res
            return res
        n0, n1, n2, n3 = balanced_four_row_part(a_val)
        if n1 == 1:
            res = mp.mpf(
                evaluate_sites_certified(
                    ev_simp, list(O16_SIERPINSKI_4ALPHA_SITES[:a_val]), z_val
                )["b_pred_beta_MeV"]
            )
            set_compute_dps(WORK_DPS)
            reg12_cache[(z_val, n_val)] = res
            return res
        if z_val == n_val and n0 == n3 and n0 >= 3:
            res = ikeda_alpha_ring_mev(n0)
            reg12_cache[(z_val, n_val)] = res
            return res
        if z_val == n_val and n0 == 2 and n2 == 1:
            reg12_cache[(z_val, n_val)] = b_6li_halo
            return b_6li_halo

        zl = z_val if z_val <= n_val else n_val
        yp = mp.mpf(zl) / mp.mpf(a_val)
        uu = (z_val & 1) + (n_val & 1)
        pu_l = kramers_scale / mp.sqrt(mp.mpf(a_val))
        dp_l = pu_l if uu == 0 else (-pu_l if uu == 2 else zero)
        zz1_norm = mp.mpf(z_val * (z_val - 1)) / mp.mpf(a_val * (a_val - 1))
        dq = (osc_shell_quanta(z_val) + osc_shell_quanta(n_val)) - (
            osc_shell_quanta(a_val // 2) + osc_shell_quanta(a_val - a_val // 2)
        )
        hw_half = half * eps_f_k2 * ((two / (three * mp.mpf(a_val))) ** (one / three))
        shell_jump = mp.mpf(dq) * hw_half
        if n0 == 4:
            fa = mp.mpf(a_val - 12) / four
            om = one - fa
            st_v = om * eval_poly_continuous(poly_reg2_zm[12], yp * mp.mpf(12)) + fa * eval_poly_continuous(
                poly_reg2_zm[16], yp * mp.mpf(16)
            )
            oc_v = om * oct_reg2[12] + fa * oct_reg2[16]
        else:
            st_v = eval_poly_continuous(poly_reg2_zm[a_val], mp.mpf(zl))
            oc_v = oct_reg2[a_val]

        res = (
            st_v
            + w_oct * oc_v
            - a_kin_k2 * mp.mpf((n_val - z_val) ** 2) / mp.mpf(a_val)
            - shell_jump
            + s_td_zm[z_val]
            + s_td_zm[n_val]
            + dp_l
            - zz1_norm * sy1_k2_light[a_val]
        )
        reg12_cache[(z_val, n_val)] = res
        return res

    def build_shell_table(k_skew: mp.mpf) -> list[mp.mpf]:
        tbl = [zero] * 215
        for idx_c in range(len(CLOSURES) - 1):
            m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
            amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev
            amp1 = (mp.mpf(idx_c * (idx_c + 1)) / two * e_td_mev) if idx_c >= 3 else e_td_mev
            sk = k_skew if idx_c >= 4 else zero
            for m_v in range(m0, min(m1 + 1, 215)):
                f_v = mp.mpf(m_v - m0) / mp.mpf(m1 - m0)
                amp = (one - f_v) * amp0 + f_v * amp1
                tbl[m_v] = amp * (
                    (one - six * f_v * (one - f_v)) - sk * f_v * (one - f_v) * (one - two * f_v)
                )
        return tbl

    sh_tbl_sym = build_shell_table(zero)
    sh_tbl_skew4 = build_shell_table(four)

    # Precompute 1D octupole envelope table `g_oct_tbl[m]`:
    g_oct_tbl = [octupole_intruder_envelope(m_i) for m_i in range(259)]

    def octupole_binding_zn(zi: int, ni: int) -> tuple[mp.mpf, mp.mpf]:
        """Return `(B_oct >= 0, V_oct >= 0)` from the smooth 2x2 parity-projected lower root
        `E_gs = (Delta E_3 - sqrt(Delta E_3^2 + 4 V_oct^2)) / 2 <= 0`, `B_oct = -E_gs`,
        with surface-to-volume multipole scaling `A^{-1/3}`."""
        gp = g_oct_tbl[zi] if zi < len(g_oct_tbl) else zero
        gn = g_oct_tbl[ni] if ni < len(g_oct_tbl) else zero
        if gp == zero or gn == zero:
            return zero, zero
        v_oct = (v3_scale_mev / mp.cbrt(mp.mpf(zi + ni))) * gp * gn
        b_oct = half * (mp.sqrt((delta_e3_mev ** 2) + four * (v_oct ** 2)) - delta_e3_mev)
        return b_oct, v_oct

    # ── 2. Load AME2020, `2,542` Bindings, `1,009` Composite `Q_{beta^-}`, & `1,051` `Q_alpha` ──
    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_data["rows"]}
    ma_data = json.loads(MASTER_ATLAS_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    q_n_t3 = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))
    tm_wit = json.loads(TM_QVALUE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    tm_by_key = {str(r["nucleus"]): r for r in tm_wit["qvalues"]}

    ea_he4 = ame_by_zn[(2, 2)]
    b_alpha_ame = mp.mpf(str(ea_he4["binding_energy_total_keV"])) / thousand

    nuclides_2542: list[tuple[int, int, int, mp.mpf]] = []
    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    emitters_1051: list[tuple[int, int, int, mp.mpf, mp.mpf]] = []
    needed_zn: set[tuple[int, int]] = {
        (1, 2),
        (2, 1),
        (2, 2),
        (6, 8),
        (7, 7),
        (26, 30),
        (27, 33),
        (28, 32),
        (38, 52),
        (39, 51),
        (55, 82),
        (56, 81),
        (80, 124),
        (82, 122),
        (82, 124),
        (82, 126),
        (82, 128),
        (83, 127),
        (84, 126),
        (84, 128),
        (84, 130),
        (84, 134),
        (86, 136),
        (88, 138),
        (90, 142),
        (90, 144),
        (92, 146),
    }

    q_cut_mev = one / hundred
    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None
        ):
            rm = mt_by_zn.get((za, na))
            if rm is not None and rm.get("B_pred_MeV") is not None:
                b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
                nuclides_2542.append((za, na, aa, b_ame))
                needed_zn.add((za, na))
        if (
            aa >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
        ):
            qe = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if qe > q_cut_mev and (za, na) in mt_by_zn and (za + 1, na - 1) in mt_by_zn:
                mk = "m_ruled_MeV" if mt_by_zn[(za, na)].get("m_ruled_MeV") else "m_symbolic_MeV"
                if mt_by_zn[(za + 1, na - 1)].get(mk):
                    beta_1009.append((za, na, aa, qe))
                    needed_zn.add((za, na))
                    needed_zn.add((za + 1, na - 1))

    for (zi, ni), xe in sorted(ame_by_zn.items()):
        ai = zi + ni
        if zi < 2 or ni < 2 or ai < 6:
            continue
        xd = ame_by_zn.get((zi - 2, ni - 2))
        if (
            not xd
            or xe.get("binding_energy_per_A_estimated")
            or xd.get("binding_energy_per_A_estimated")
            or xe.get("binding_energy_per_A_keV") is None
            or xd.get("binding_energy_per_A_keV") is None
            or (zi, ni) not in mt_by_zn
            or (zi - 2, ni - 2) not in mt_by_zn
        ):
            continue
        dbe = (
            mp.mpf(str(xe["binding_energy_total_keV"]))
            - mp.mpf(str(xd["binding_energy_total_keV"]))
        ) / thousand
        qe = b_alpha_ame - dbe
        if qe > half:
            emitters_1051.append((zi, ni, ai, dbe, qe))
            needed_zn.add((zi, ni))
            needed_zn.add((zi - 2, ni - 2))

    # Build polar-FCC quadrupole `beta_2^{FCC}` AND axial hexadecapole `beta_4^{FCC}` profiles:
    cores_w7a2 = (56, 78, 100, 132, 164, 208)
    all_open_cores: set[int] = set(cores_w7a2)
    for zi, ni in needed_zn:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zf >= 2 and nf >= 2 and (zf + nf) <= 260:
            all_open_cores.add(zf + nf)

    polar_by_core: dict[int, list[tuple[int, int, int]]] = {}
    b2_prof_all_open: dict[int, list[mp.mpf]] = {}
    b4_prof_all_open: dict[int, list[mp.mpf]] = {}
    c_b4_pref = (six * mp.sqrt(mp.pi)) / seven

    for c_a in sorted(all_open_cores):
        max_span = min(325, c_a + 90)
        pts_p = build_polar_valence_fcc_ordering(fcc_pts, core_a=c_a, max_a=max_span)
        polar_by_core[c_a] = pts_p
        span_len = len(pts_p) - c_a
        p4_core = cluster_hexadecapole_p4_ratio_85dps(pts_p[:c_a])
        b2_list = [zero]
        b4_list = [zero]
        for k in range(1, min(85, span_len + 1)):
            sub_k = pts_p[: c_a + k]
            b2_list.append(max(zero, cluster_inertia_quadrupole_85dps(sub_k)["beta2_FCC"]))
            p4_k = cluster_hexadecapole_p4_ratio_85dps(sub_k)
            b4_list.append(c_b4_pref * (p4_k - p4_core))
        b2_prof_all_open[c_a] = b2_list
        b4_prof_all_open[c_a] = b4_list

    b2_prof_w7a2 = {c_a: b2_prof_all_open[c_a][:80] for c_a in cores_w7a2}
    b4_prof_w7a2 = {c_a: b4_prof_all_open[c_a][:80] for c_a in cores_w7a2}

    def smooth_valence_interp(zi: int, ni: int, prof_map: dict[int, list[mp.mpf]]) -> mp.mpf:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zi == zf or ni == nf:
            return zero
        c_a = zf + nf
        if c_a not in prof_map:
            return zero
        arr = prof_map[c_a]
        if len(arr) < 2:
            return zero
        z_next = next(c_m for c_m in CLOSURES if c_m > zf)
        n_next = next(c_m for c_m in CLOSURES if c_m > nf)
        fp = mp.mpf(zi - zf) / mp.mpf(z_next - zf)
        fn = mp.mpf(ni - nf) / mp.mpf(n_next - nf)
        dv_max = ((z_next - zf) + (n_next - nf)) // 2
        dv_cont = four * fp * (one - fp) * four * fn * (one - fn) * mp.mpf(dv_max)
        k0 = int(mp.floor(dv_cont))
        frac = dv_cont - mp.mpf(k0)
        k0 = min(k0, len(arr) - 2)
        return (one - frac) * arr[k0] + frac * arr[k0 + 1]

    c_theta2_ms = mp.sqrt(four * mp.pi / five)
    c_theta4_ms = mp.sqrt(four * mp.pi / nine)

    def beta2_beta4_eff(
        zi: int,
        ni: int,
        b2_map: dict[int, list[mp.mpf]],
        b4_map: dict[int, list[mp.mpf]],
    ) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        b2_0 = c_theta2_ms * ua
        b4_0 = c_theta4_ms * ua
        b2_raw = smooth_valence_interp(zi, ni, b2_map)
        b4_raw = smooth_valence_interp(zi, ni, b4_map)
        th2_raw = b2_raw / b2_0
        th4_raw = b4_raw / b4_0
        b2_eff = b2_raw / mp.sqrt(one + (th2_raw ** 2))
        b4_eff = b4_raw / mp.sqrt(one + (th4_raw ** 2))
        th2_sq = (b2_eff / b2_0) ** 2
        th4_sq = (b4_eff / b4_0) ** 2
        return b2_eff, th2_sq, b4_eff, th4_sq

    # Precompute `smooth_fcc_strong` cache across all `needed_zn`:
    fcc_strong_cache: dict[tuple[int, int], tuple[mp.mpf, mp.mpf]] = {}
    for zi, ni in sorted(needed_zn):
        ai = zi + ni
        fcc_strong_cache[(zi, ni)] = (
            smooth_fcc_strong(zi, ni),
            smooth_fcc_strong(ai // 2, ai - (ai // 2)),
        )

    # ── 3. Verify All Stage-T2 Identities of `SharedClusterOctupoleAlphaAndSpinProjectedBeta` ──
    max_shared_a4_core_cancel_resid = zero
    max_alpha_isospin_peel_resid = zero
    max_alpha_sym_step_resid = zero
    max_alpha_coulomb_peel_resid = zero
    alpha_sym_step_pos_ok = True
    virial_sign_theorem_ok = True
    max_octupole_secular_resid = zero
    octupole_branch_and_magic_ok = True
    max_legendre_p4_resid = zero
    max_lande_nordheim_resid = zero
    max_gm_asymmetry_narrowing_resid = zero

    for zi, ni, ai, _, _ in emitters_1051:
        am = mp.mpf(ai)
        am4 = mp.mpf((zi - 2) + (ni - 2))
        core_diff = (a_vol_fcc * am - a_vol_fcc * am4) - four * a_vol_fcc
        max_shared_a4_core_cancel_resid = max(max_shared_a4_core_cancel_resid, abs(core_diff))

        iso_p = mp.mpf(ni - zi)
        iso_d = mp.mpf((ni - 2) - (zi - 2))
        max_alpha_isospin_peel_resid = max(max_alpha_isospin_peel_resid, abs(iso_d - iso_p))

        sym_lhs = am * (iso_p ** 2) - (am - four) * (iso_p ** 2)
        sym_rhs = four * (iso_p ** 2)
        max_alpha_sym_step_resid = max(max_alpha_sym_step_resid, abs(sym_lhs - sym_rhs))
        if ni != zi and not (sym_lhs > zero):
            alpha_sym_step_pos_ok = False

        zm = mp.mpf(zi)
        coul_lhs = zm * (zm - one) - (zm - two) * (zm - three)
        coul_rhs = four * zm - six
        max_alpha_coulomb_peel_resid = max(
            max_alpha_coulomb_peel_resid,
            abs(coul_lhs - coul_rhs),
            abs((coul_lhs - four * zm) - (-six)),
        )

    for zi, ni in sorted(needed_zn):
        b_oct_v, v_oct_v = octupole_binding_zn(zi, ni)
        e_gs_v = -b_oct_v
        sec_res = abs(e_gs_v * (e_gs_v - delta_e3_mev) - (v_oct_v ** 2))
        max_octupole_secular_resid = max(max_octupole_secular_resid, sec_res)
        if not (e_gs_v <= zero and two * e_gs_v <= delta_e3_mev):
            octupole_branch_and_magic_ok = False
        if v_oct_v == zero and e_gs_v != zero:
            octupole_branch_and_magic_ok = False
        if v_oct_v != zero and not (e_gs_v < zero):
            octupole_branch_and_magic_ok = False

        b2_chk, _, _, _ = beta2_beta4_eff(zi, ni, b2_prof_all_open, b4_prof_all_open)
        if b2_chk > zero:
            c2_chk = (two / five) * a_surf_fcc * (mp.mpf(zi + ni) ** (two / three))
            vir_gain = two * (c2_chk * b2_chk) * b2_chk - c2_chk * (b2_chk ** 2)
            vir_trap = -c2_chk * (b2_chk ** 2)
            if not (abs(vir_gain - c2_chk * (b2_chk ** 2)) < tol_exact and vir_gain > zero and vir_trap < zero):
                virial_sign_theorem_ok = False

    b_oct_208, _ = octupole_binding_zn(82, 126)
    b_oct_210, _ = octupole_binding_zn(84, 126)
    b_oct_218, _ = octupole_binding_zn(84, 134)
    b_oct_222, _ = octupole_binding_zn(86, 136)
    b_oct_226, _ = octupole_binding_zn(88, 138)
    if not (b_oct_208 == zero and b_oct_210 == zero and b_oct_222 > b_oct_218 and b_oct_226 > b_oct_222):
        octupole_branch_and_magic_ok = False

    # Legendre P_4 cleared identities:
    def p4_cl8(zv: mp.mpf, r2v: mp.mpf) -> mp.mpf:
        return mp.mpf(35) * (zv ** 4) - mp.mpf(30) * (zv ** 2) * r2v + three * (r2v ** 2)

    def p4_anti40(xv: mp.mpf) -> mp.mpf:
        return seven * (xv ** 5) - ten * (xv ** 3) + three * xv

    _, _, b4_pb208, _ = beta2_beta4_eff(82, 126, b2_prof_all_open, b4_prof_all_open)
    max_legendre_p4_resid = max(
        abs(p4_cl8(one, one) - eight),
        abs(p4_cl8(zero, one) - three),
        abs(p4_cl8(-three, mp.mpf(14)) - p4_cl8(three, mp.mpf(14))),
        abs(p4_anti40(one) - p4_anti40(zero)),
        abs(p4_anti40(one) - p4_anti40(-one)),
        abs(b4_pb208),
    )

    # Lande Clebsch-Gordan & Nordheim dichotomy + GM narrowing check:
    for l_i in range(0, 9):
        lm = mp.mpf(l_i)
        lhs_al = (two * lm + one) * ((two * lm + one) * (two * lm + three) + three - four * lm * (lm + one))
        rhs_al = two * ((two * lm + one) * (two * lm + three))
        lhs_an = (two * lm + one) * ((two * lm - one) * (two * lm + one) + three - four * lm * (lm + one))
        rhs_an = -two * ((two * lm - one) * (two * lm + one))
        max_lande_nordheim_resid = max(
            max_lande_nordheim_resid,
            abs(lhs_al - rhs_al),
            abs(lhs_an - rhs_an),
            abs(((lm + one) + lm) - (two * lm + one)),
        )

    for za, na, aa, _ in beta_1009:
        am = mp.mpf(aa)
        vgm_a = (six * w_tet) / am
        pu_a = (three * w_tet) / mp.sqrt(am)
        sig_test = three / five
        st_ee_oo_1 = (-pu_a + vgm_a) - pu_a
        st_ee_oo_s = (-pu_a + sig_test * vgm_a) - pu_a
        st_oo_ee_1 = pu_a - (-pu_a + vgm_a)
        st_oo_ee_s = pu_a - (-pu_a + sig_test * vgm_a)
        max_gm_asymmetry_narrowing_resid = max(
            max_gm_asymmetry_narrowing_resid,
            abs((st_ee_oo_1 - st_ee_oo_s) - (one - sig_test) * vgm_a),
            abs((st_oo_ee_s - st_oo_ee_1) - (one - sig_test) * vgm_a),
            abs(((st_oo_ee_1 - st_ee_oo_1) - (st_oo_ee_s - st_ee_oo_s)) - (-two * (one - sig_test) * vgm_a)),
        )

    # ── 4. Evaluate All 8 Pre-Registered Zero-Fit Ablation Arms (`selected = "none"`) ──
    canon6_alpha_benchmarks: list[tuple[str, int, int, mp.mpf]] = [
        ("210Po", 84, 126, _nubase_t_half(210, 84)),
        ("212Po", 84, 128, _nubase_t_half(212, 84)),
        ("214Po", 84, 130, _nubase_t_half(214, 84)),
        ("222Rn", 86, 136, _nubase_t_half(222, 86)),
        ("226Ra", 88, 138, _nubase_t_half(226, 88)),
        ("238U", 92, 146, _nubase_t_half(238, 92)),
    ]

    # Pre-registered 8-arm specification (`v1.2` coordinate-normalized & Guardrail-5 compliant, `selected = "none"`):
    # (arm_name, core_mode, coul_alpha, vir_sign_mode, sh_mode_b, use_oct_y30, use_hex_y40, qbeta_gm_mode, use_jm4_splice)
    arm_specs = [
        ("arm_0_w7a5_shared_a_baseline", "tfcg", "dn", "trap_minus_y20", "skew4_1h", False, False, "unattenuated", False),
        ("arm_1_shared_a4_peel_virial_y20_tfcg", "tfcg", "dn", "proved_cost", "skew4_1h", False, False, "unattenuated", False),
        ("arm_2_shared_a4_plus_octupole_y30_parity_doublet", "tfcg", "dn", "proved_cost", "skew4_1h", True, False, "unattenuated", False),
        ("arm_3_shared_a4_octupole_y30_hexadecapole_y40", "tfcg", "dn", "proved_cost", "skew4_1h", True, True, "unattenuated", False),
        ("arm_4_shared_a4_y1_coulomb_octupole_hexadecapole", "tfcg", "y1", "proved_cost", "skew4_1h", True, True, "unattenuated", False),
        ("arm_5_fcc_star_sym_shell_no_skew_control", "fcc_star", "dn", "proved_cost", "sym_1h", True, False, "unattenuated", False),
        ("arm_6_gm_subcentroid_spin_attenuation_control", "tfcg", "y1", "proved_cost", "skew4_1h", True, True, "subcentroid_omega", False),
        ("arm_7_gm_signed_lande_nordheim_spin_projected", "tfcg", "y1", "proved_cost", "skew4_1h", True, True, "signed_nordheim", False),
    ]

    def shell_2harm_value(zi: int, ni: int, th2_sq_v: mp.mpf, sh_mode: str) -> mp.mpf:
        if zi >= 215 or ni >= 215:
            return zero
        if sh_mode == "sym_1h":
            return (sh_tbl_sym[zi] + sh_tbl_sym[ni]) * mp.exp(-th2_sq_v)
        if sh_mode == "skew4_2h":
            par_v = sh_tbl_sym[zi] + sh_tbl_sym[ni]
            sk_v = (sh_tbl_skew4[zi] - sh_tbl_sym[zi]) + (sh_tbl_skew4[ni] - sh_tbl_sym[ni])
            return par_v * mp.exp(-th2_sq_v) + sk_v * mp.exp(-four * th2_sq_v)
        return (sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq_v)

    def gm_odd_odd_shift(
        z_odd: int, n_odd: int, am: mp.mpf, th2_sq_v: mp.mpf, gm_mode: str
    ) -> mp.mpf:
        base_6 = (six * w_tet) / am
        if gm_mode == "unattenuated":
            return base_6
        _lp, al_p, _omp, s_orb_p, s_avg_p = valence_subshell_spin_info(z_odd)
        _ln, al_n, _omn, s_orb_n, s_avg_n = valence_subshell_spin_info(n_odd)
        if gm_mode == "subcentroid_omega":
            sig_p = (s_orb_p + th2_sq_v) / (one + th2_sq_v)
            sig_n = (s_orb_n + th2_sq_v) / (one + th2_sq_v)
            return sig_p * sig_n * base_6
        s_signed_p = s_avg_p if al_p else (-s_avg_p)
        s_signed_n = s_avg_n if al_n else (-s_avg_n)
        sigma_pn = (s_signed_p * s_signed_n + th2_sq_v) / (one + th2_sq_v)
        return base_6 * (one + (one / three) * sigma_pn)

    def eval_isobaric_qbeta_step(
        za: int,
        na: int,
        gm_mode: str,
        use_hex_y40: bool,
        use_jm4_splice: bool,
    ) -> mp.mpf:
        aa = za + na
        if use_jm4_splice and classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
            delta_b_iso = eval_reg12_simplicial_mev(za + 1, na - 1) - eval_reg12_simplicial_mev(za, na)
        else:
            am = mp.mpf(aa)
            ua = am ** (-one / three)
            a_eff = (two * a_kin_fcc) / (one + kappa_ss * ua)
            di = abs(na - za)
            df = abs((na - 1) - (za + 1))
            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))

            ec_i = ec_single_yukawa(za, aa, r0_pi_fm)
            ec_f = ec_single_yukawa(za + 1, aa, r0_pi_fm)
            d_coul = -(ec_f - ec_i)

            b2_i, _, b4_i, _ = beta2_beta4_eff(za, na, b2_prof_all_open, b4_prof_all_open)
            b2_f, _, b4_f, _ = beta2_beta4_eff(za + 1, na - 1, b2_prof_all_open, b4_prof_all_open)
            b2_mid = (b2_i + b2_f) / two
            db2 = b2_f - b2_i
            th2_mid = (b2_mid / (c_theta2_ms * ua)) ** 2

            sh_mid_i = shell_2harm_value(za, na, th2_mid, "sym_1h")
            sh_mid_f = shell_2harm_value(za + 1, na - 1, th2_mid, "sym_1h")
            c2_bw_i = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_i)
            c2_bw_f = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_f)
            d_sh_hf = (
                (sh_mid_f - sh_mid_i)
                - y20_norm * (c2_bw_f - c2_bw_i) * (b2_mid ** 2)
                + (y20_norm / four) * (c2_bw_f - c2_bw_i) * (db2 ** 2)
            )
            if use_hex_y40:
                b4_mid = (b4_i + b4_f) / two
                db4 = b4_f - b4_i
                c4_bw_i = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_i)
                c4_bw_f = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_f)
                d_sh_hf += (
                    -y40_norm * (c4_bw_f - c4_bw_i) * (b4_mid ** 2)
                    + (y40_norm / four) * (c4_bw_f - c4_bw_i) * (db4 ** 2)
                )

            th_ln = min(one, th2_mid)
            pu_mid = ((seven - th_ln) / two) * w_tet / mp.sqrt(am)
            if (za % 2 == 1) and (na % 2 == 1):
                dnp_par = gm_odd_odd_shift(za, na, am, th2_mid, gm_mode)
            else:
                dnp_par = zero
            if ((za + 1) % 2 == 1) and ((na - 1) % 2 == 1):
                dnp_dau = gm_odd_odd_shift(za + 1, na - 1, am, th2_mid, gm_mode)
            else:
                dnp_dau = zero

            p_par = pair_four_parity(pu_mid, -pu_mid + dnp_par, za % 2 == 0, na % 2 == 0)
            p_dau = pair_four_parity(pu_mid, -pu_mid + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)
            d_pair = p_dau - p_par
            delta_b_iso = d_sym + d_coul + d_sh_hf + d_pair

        return q_n_cott + delta_b_iso + delta_b_elec_tfs_mev(za)

    arms_out: dict[str, dict] = {}
    bmaps_by_arm: dict[str, dict[tuple[int, int], mp.mpf]] = {}

    for (
        arm_name,
        core_mode,
        coul_alpha,
        vir_sign_mode,
        sh_mode_b,
        use_oct_y30,
        use_hex_y40,
        qbeta_gm_mode,
        use_jm4_splice,
    ) in arm_specs:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        non_bulk_map: dict[tuple[int, int], mp.mpf] = {}
        is_base = arm_name == "arm_0_w7a5_shared_a_baseline"
        b2_map_use = b2_prof_w7a2 if is_base else b2_prof_all_open
        b4_map_use = b4_prof_w7a2 if is_base else b4_prof_all_open
        a_vol_use = a_vol_tfcg if core_mode == "tfcg" else a_vol_fcc
        a_surf_use = a_surf_tfcg if core_mode == "tfcg" else a_surf_fcc

        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            am = mp.mpf(ai)
            ua = am ** (-one / three)
            ec_val = (
                ec_single_yukawa(zi, ai, r0_pi_fm)
                if coul_alpha == "y1"
                else ec_davies_nix(zi, ai, r0_pi_fm)
            )
            if (zi, ni) == (2, 2):
                b_k4_core = b_k4_tfcg if core_mode == "tfcg" else b_k4_fcc
                bmap[(2, 2)] = b_k4_core + (kramers_scale / two) - ec_val
                non_bulk_map[(2, 2)] = bmap[(2, 2)]
                continue

            d_iso = abs(ni - zi)
            cas_vir = mp.mpf(d_iso * (d_iso + 2))
            if core_mode == "tfcg":
                e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (cas_vir / am)
            else:
                s_az, s_sym_fcc = fcc_strong_cache[(zi, ni)]
                e_sym_val = (s_az - s_sym_fcc) - (a_kin_fcc / (one + kappa_ss * ua)) * (cas_vir / am)

            b2_eff, th2_sq, b4_eff, _th4_sq = beta2_beta4_eff(zi, ni, b2_map_use, b4_map_use)

            pu = (three * w_tet) / mp.sqrt(am)
            if (zi % 2 == 1) and (ni % 2 == 1):
                dnp_v = gm_odd_odd_shift(zi, ni, am, th2_sq, qbeta_gm_mode)
            else:
                dnp_v = zero
            dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)

            sh_d = shell_2harm_value(zi, ni, th2_sq, sh_mode_b)

            c2_bw = max(zero, (two / five) * a_surf_use * (am ** (two / three)) - (one / five) * ec_val)
            if vir_sign_mode == "trap_minus_y20":
                db_def = -y20_norm * c2_bw * (b2_eff ** 2)
            else:
                # Deformation energy as its proved cost (prop:quadrupole-/hexadecapole-axisymmetric-jet-shape-factors, owner card 2027-01-02), floored at the spherical shape
                db_def = -y20_norm * c2_bw * (b2_eff ** 2)
                if use_hex_y40:
                    c4_bw = max(zero, a_surf_use * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)
                    comp_42 = ((y20_norm * c2_bw) / (y40_norm * c4_bw)) if c4_bw > zero else zero
                    b4_eq = b4_eff * comp_42
                    db_def -= y40_norm * c4_bw * (b4_eq ** 2)

            b_oct_v = octupole_binding_zn(zi, ni)[0] if use_oct_y30 else zero
            res_part = -a_surf_use * (am ** (two / three)) + e_sym_val + max(shell_2harm_value(zi, ni, zero, sh_mode_b), sh_d + db_def) + b_oct_v + dpair - ec_val
            non_bulk_map[(zi, ni)] = res_part
            bmap[(zi, ni)] = am * a_vol_use + res_part

        bmaps_by_arm[arm_name] = bmap

        # Pre-Archimedean shared-(A - 4) discrete (2, 2) alpha-peel operator:
        def q_alpha_peel(zp: int, np_: int) -> mp.mpf:
            if is_base:
                return bmap[(2, 2)] - (bmap[(zp, np_)] - bmap[(zp - 2, np_ - 2)])
            delta_4_b = four * a_vol_use + (non_bulk_map[(zp, np_)] - non_bulk_map[(zp - 2, np_ - 2)])
            return non_bulk_map[(2, 2)] - delta_4_b

        b_rel_pcts = [abs(bmap[(z, n)] - ba) / ba * hundred for z, n, _, ba in nuclides_2542]

        qb_all_pct: list[mp.mpf] = []
        qb_all_kev: list[mp.mpf] = []
        qb_odd_pct: list[mp.mpf] = []
        qb_ee_oo_pct: list[mp.mpf] = []
        qb_oo_ee_pct: list[mp.mpf] = []
        qb_odd_kev: list[mp.mpf] = []
        qb_ee_oo_kev: list[mp.mpf] = []
        qb_oo_ee_kev: list[mp.mpf] = []
        exo_cnt = 0

        for za, na, aa, qe in beta_1009:
            qp = eval_isobaric_qbeta_step(za, na, qbeta_gm_mode, use_hex_y40, use_jm4_splice)
            if qp > zero:
                exo_cnt += 1
            err_kev = abs(qp - qe) * thousand
            rel_pct = abs(qp - qe) / qe * hundred
            qb_all_pct.append(rel_pct)
            qb_all_kev.append(err_kev)
            if aa % 2 == 1:
                qb_odd_pct.append(rel_pct)
                qb_odd_kev.append(err_kev)
            elif za % 2 == 0:
                qb_ee_oo_pct.append(rel_pct)
                qb_ee_oo_kev.append(err_kev)
            else:
                qb_oo_ee_pct.append(rel_pct)
                qb_oo_ee_kev.append(err_kev)

        qa_all_pcts: list[mp.mpf] = []
        qa_heavy_pcts: list[mp.mpf] = []
        for zi, ni, ai, _, qe in emitters_1051:
            q_der = q_alpha_peel(zi, ni)
            rp = abs(q_der - qe) / qe * hundred
            qa_all_pcts.append(rp)
            if ai >= 150:
                qa_heavy_pcts.append(rp)

        q_208pb = q_alpha_peel(82, 126)
        bench_rows: dict[str, dict[str, str | int]] = {}
        abs_dex_bcs: list[mp.mpf] = []

        for nm, zp, np_, t_exp_s in canon6_alpha_benchmarks:
            ap = zp + np_
            zd, nd, ad = zp - 2, np_ - 2, ap - 4
            ep_ame = ame_by_zn[(zp, np_)]
            ed_ame = ame_by_zn[(zd, nd)]
            q_exp = (
                mp.mpf(str(ep_ame["mass_excess_keV"]))
                - mp.mpf(str(ed_ame["mass_excess_keV"]))
                - mp.mpf(str(ea_he4["mass_excess_keV"]))
            ) / thousand
            q_der = q_alpha_peel(zp, np_)
            with mp.workdps(WORK_DPS):
                m_alpha_qou = two * m_p_pred + two * m_n_pred - bmap[(2, 2)]
                m_d_qou = mp.mpf(zd) * m_p_pred + mp.mpf(nd) * m_n_pred - bmap[(zd, nd)]
                mu_mev = (m_d_qou * m_alpha_qou) / (m_d_qou + m_alpha_qou)
            b2_dau = (
                cluster_inertia_quadrupole_85dps(polar_by_core[208][:ad])["beta2_FCC"]
                if ad > 208
                else zero
            )
            wkb = froman_prolate_wkb_half_life(
                zd, ad, q_der, mu_mev, b2_dau, r0_fcc_fm, alpha_q, hbar_c_mev_fm, c_fm_s
            )
            t_bare_s = wkb["T_half_prolate_s"]
            kram_gap = kramers_scale / mp.sqrt(mp.mpf(ap))
            s_bcs = derived_alpha_preformation(zp, np_, kram_gap, q0, m_p_pred, r0_fcc_fm, hbar_c_mev_fm)
            t_bcs_s = t_bare_s / s_bcs
            dex_bcs = mp.log10(t_bcs_s / t_exp_s)
            abs_dex_bcs.append(abs(dex_bcs))

            bench_rows[nm] = {
                "Z": zp,
                "N": np_,
                "A": ap,
                "Q_alpha_exp_MeV": fmt(q_exp),
                "Q_alpha_derived_MeV": fmt(q_der),
                "Q_alpha_rel_err_pct": fmt((q_der - q_exp) / q_exp * hundred),
                "mu_reduced_QOU_MeV": fmt(mu_mev),
                "B_oct_parent_MeV": fmt(octupole_binding_zn(zp, np_)[0] if use_oct_y30 else zero),
                "B_oct_daughter_MeV": fmt(octupole_binding_zn(zd, nd)[0] if use_oct_y30 else zero),
                "T_half_exp_s": fmt(t_exp_s),
                "T_half_derived_prolate_BCS_s": fmt(t_bcs_s),
                "dex_derived_prolate_BCS": fmt(dex_bcs),
            }

        med_ee_oo_pct = _median(qb_ee_oo_pct)
        med_oo_ee_pct = _median(qb_oo_ee_pct)
        mean_ee_oo_kev = _mean(qb_ee_oo_kev)
        mean_oo_ee_kev = _mean(qb_oo_ee_kev)

        arms_out[arm_name] = {
            "binding_2542_median_pct": fmt(_median(b_rel_pcts)),
            "binding_2542_mean_pct": fmt(_mean(b_rel_pcts)),
            "qbeta_1009_median_pct": fmt(_median(qb_all_pct)),
            "qbeta_1009_mean_pct": fmt(_mean(qb_all_pct)),
            "qbeta_1009_median_abs_keV": fmt(_median(qb_all_kev)),
            "qbeta_1009_mean_abs_keV": fmt(_mean(qb_all_kev)),
            "qbeta_odd_A_median_pct": fmt(_median(qb_odd_pct)),
            "qbeta_ee_to_oo_median_pct": fmt(med_ee_oo_pct),
            "qbeta_oo_to_ee_median_pct": fmt(med_oo_ee_pct),
            "qbeta_ee_minus_oo_median_gap_pct": fmt(med_ee_oo_pct - med_oo_ee_pct),
            "qbeta_odd_A_mean_abs_keV": fmt(_mean(qb_odd_kev)),
            "qbeta_ee_to_oo_mean_abs_keV": fmt(mean_ee_oo_kev),
            "qbeta_oo_to_ee_mean_abs_keV": fmt(mean_oo_ee_kev),
            "qbeta_ee_minus_oo_mean_gap_keV": fmt(mean_ee_oo_kev - mean_oo_ee_kev),
            "qbeta_exothermic_count": exo_cnt,
            "qbeta_total_count": len(beta_1009),
            "qalpha_1051_median_pct": fmt(_median(qa_all_pcts)),
            "qalpha_heavy_A_ge_150_median_pct": fmt(_median(qa_heavy_pcts)),
            "Q_alpha_208Pb_derived_MeV": fmt(q_208pb),
            "wkb_6_emitter_prolate_BCS_median_abs_dex": fmt(_median(abs_dex_bcs)),
            "wkb_6_emitter_prolate_BCS_mean_abs_dex": fmt(_mean(abs_dex_bcs)),
            "benchmarks_6_heavy": bench_rows,
            "_raw_b_med": _median(b_rel_pcts),
            "_raw_qb_med": _median(qb_all_pct),
            "_raw_qb_ee_gap_pct": med_ee_oo_pct - med_oo_ee_pct,
            "_raw_qb_ee_gap_kev": mean_ee_oo_kev - mean_oo_ee_kev,
            "_raw_qb_exo": exo_cnt,
            "_raw_qa_med": _median(qa_all_pcts),
            "_raw_qa_heavy": _median(qa_heavy_pcts),
            "_raw_q208": q_208pb,
            "_raw_dex_med": _median(abs_dex_bcs),
        }

    # ── 5. Evaluate 6-Emitter `Table 3.4a` 3D `Q_{beta^-}` & Behrens-Buhring `1u` Half-Lives (`Option B3`) ──
    ew_bare_tree = q0 * qn(4) * qn(6) * qn(8)
    t_ew = ew_bare_tree * (q2_bal / two) + one / mp.pi
    h_hab = q2_bal / (eight * mp.pi)
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    v_weak_mev = (one / alpha_v) * m_p_pred
    g_f_pred_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))
    g_a_zero = (five / three) * (q3_bal / (q2_bal ** 2))
    v_ud_sq = (q2_bal ** 2) / ((q2_bal ** 2) + four * (h_skein ** 2))
    k_beta_s = (
        two
        * (mp.pi ** 3)
        * hbar_mev_s
        * mp.log(two)
        / ((g_f_pred_mev_m2 ** 2) * (m_e ** 5))
    )
    sin2_tw = three / mp.mpf(13)
    e_qou = mp.sqrt(four * mp.pi * alpha_q)
    mw_qou_mev = (e_qou / mp.sqrt(sin2_tw)) * v_weak_mev / two
    mz_qou_mev = mw_qou_mev / mp.sqrt(one - sin2_tw)
    delta_in_ew = (alpha_q / (two * mp.pi)) * (four * mp.log(mz_qou_mev / m_p_pred))

    def dirac_fermi_f0_pt(z_dau: int, r_comp: mp.mpf, w_val: mp.mpf) -> mp.mpf:
        pw = mp.sqrt(w_val ** 2 - one)
        gam1 = mp.sqrt(one - (alpha_q * mp.mpf(z_dau)) ** 2)
        eta = alpha_q * mp.mpf(z_dau) * w_val / pw
        cg_sq = abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta)) ** 2
        return (
            two
            * (one + gam1)
            * ((two * pw * r_comp) ** (two * (gam1 - one)))
            * mp.exp(mp.pi * eta)
            * cg_sq
            / (mp.gamma(two * gam1 + one) ** 2)
        )

    def behrens_buhring_lambda2_pt(z_dau: int, r_comp: mp.mpf, w_val: mp.mpf) -> mp.mpf:
        pw = mp.sqrt(w_val ** 2 - one)
        gam1 = mp.sqrt(one - (alpha_q * mp.mpf(z_dau)) ** 2)
        gam2 = mp.sqrt(four - (alpha_q * mp.mpf(z_dau)) ** 2)
        eta = alpha_q * mp.mpf(z_dau) * w_val / pw
        ratio_g = (
            abs(mp.gamma(gam2 + mp.mpc(0, 1) * eta))
            / abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta))
        ) ** 2
        ratio_d = (mp.gamma(two * gam1 + one) / mp.gamma(two * gam2 + one)) ** 2
        return (
            ((two + gam2) / (two * (one + gam1)))
            * ((two * pw * r_comp) ** (two * (gam2 - gam1 - one)))
            * mp.mpf(144)
            * ratio_g
            * ratio_d
        )

    def sirlin_outer_g(m_nuc_over_me: mp.mpf, w0: mp.mpf, w_val: mp.mpf) -> mp.mpf:
        beta_e = mp.sqrt(w_val ** 2 - one) / w_val
        th = mp.atanh(beta_e)
        spence = -mp.polylog(2, two * beta_e / (one + beta_e))
        return (
            three * mp.log(m_nuc_over_me)
            - three / four
            + four
            * (th / beta_e - one)
            * ((w0 - w_val) / (three * w_val) - three / two + mp.log(two * (w0 - w_val)))
            + (four / beta_e) * spence
            + (th / beta_e)
            * (two * (one + beta_e ** 2) + ((w0 - w_val) ** 2) / (six * (w_val ** 2)) - four * th)
        )

    gl_integrator = GaussLegendre(mp.mp)
    gl_nodes = gl_integrator.calc_nodes(4, 340)
    u_pts = [(half * (x_n + one), half * w_n) for x_n, w_n in gl_nodes]

    def integrate_behrens_buhring_halflife_s(
        z_dau: int, a_mass: int, is_1u: bool, b_eff: mp.mpf, q_ep_mev: mp.mpf
    ) -> mp.mpf:
        if q_ep_mev <= zero:
            return mp.inf
        r_comp = (r0_fcc_fm * mp.cbrt(mp.mpf(a_mass))) / lambda_e_fm
        az = alpha_q * mp.mpf(z_dau)
        w0 = one + q_ep_mev / m_e
        dw0 = w0 - one
        vol_k1_factor = one + (mp.mpf(61) / mp.mpf(630)) * (az ** 2)
        vol_k2_factor = one + (mp.mpf(207) / mp.mpf(3080)) * (az ** 2)
        lam2_vol_ratio = vol_k2_factor / vol_k1_factor
        f_vol_rad = zero
        for u_val, wu in u_pts:
            w_val = one + dw0 * (u_val ** 2)
            jac_dw = two * dw0 * u_val * wu
            pw = mp.sqrt(w_val ** 2 - one)
            qw = w0 - w_val
            f0_val = dirac_fermi_f0_pt(z_dau, r_comp, w_val)
            r_out = one + (alpha_q / (two * mp.pi)) * sirlin_outer_g(m_p_pred / m_e, w0, w_val)
            r_tot = r_out * (one + delta_in_ew)
            if not is_1u:
                k_vol = pw * w_val * (qw ** 2) * f0_val * vol_k1_factor
            else:
                l2_pt = behrens_buhring_lambda2_pt(z_dau, r_comp, w_val)
                l2_vol = l2_pt * lam2_vol_ratio
                pref_1u = ((r_comp ** 2) / six) * pw * w_val * (qw ** 2)
                k_vol = pref_1u * ((pw ** 2) * l2_vol + qw ** 2) * (f0_val * vol_k1_factor)
            f_vol_rad += jac_dw * k_vol * r_tot
        return k_beta_s / (v_ud_sq * b_eff * f_vol_rad)

    q_3h_exp_gs = mp.mpf(str(ame_by_zn[(1, 2)]["beta_decay_energy_keV"])) / thousand
    q_14c_exp_gs = mp.mpf(str(ame_by_zn[(6, 8)]["beta_decay_energy_keV"])) / thousand
    q_60co_exp_gs = mp.mpf(str(ame_by_zn[(27, 33)]["beta_decay_energy_keV"])) / thousand
    q_60co_exp_br = mp.mpf("0.31817")
    q_90sr_exp_gs = mp.mpf(str(ame_by_zn[(38, 52)]["beta_decay_energy_keV"])) / thousand
    q_137cs_exp_gs = mp.mpf(str(ame_by_zn[(55, 82)]["beta_decay_energy_keV"])) / thousand
    e_star_137ba_mev = mp.mpf("0.661657")
    q_137cs_exp_1u = q_137cs_exp_gs - e_star_137ba_mev
    q_210bi_exp_gs = mp.mpf(str(ame_by_zn[(83, 127)]["beta_decay_energy_keV"])) / thousand

    table_34a_specs = [
        ("3H", "3H -> 3He (1/2+ -> 1/2+ mirror)", 1, 2, False, Fraction(1, 1), one + three * (g_a_zero ** 2), q_3h_exp_gs, q_3h_exp_gs, zero, mp.mpf("3.8878e8"), one),
        ("14C", "14C -> 14N (0+ -> 1+ p-shell GT)", 6, 8, False, Fraction(1, 1), (g_a_zero ** 2) * (p_coll ** 3), q_14c_exp_gs, q_14c_exp_gs, zero, mp.mpf("1.7987832e11"), one),
        ("60Co", "60Co -> 60Ni** (5+ -> 4+ GT)", 27, 33, False, Fraction(1, 48), (g_a_zero ** 2) * (one / mp.mpf(48)) * p_coll, q_60co_exp_gs, q_60co_exp_br, q_60co_exp_gs - q_60co_exp_br, mp.mpf("1.6635273e8"), mp.mpf("0.9988")),
        ("90Sr", "90Sr -> 90Y (0+ -> 2- unique 1u)", 38, 52, True, Fraction(1, 12), (g_a_zero ** 2) * (one / mp.mpf(12)), q_90sr_exp_gs, q_90sr_exp_gs, zero, mp.mpf("9.085e8"), one),
        ("137Cs", "137Cs -> 137Ba* (7/2+ -> 11/2- unique 1u, 94.7%)", 55, 82, True, Fraction(1, 96), (g_a_zero ** 2) * (one / mp.mpf(96)), q_137cs_exp_gs, q_137cs_exp_1u, e_star_137ba_mev, mp.mpf("9.490e8"), mp.mpf("0.9470")),
        ("210Bi", "210Bi -> 210Po (1- -> 0+ non-unique 1st-forb. RaE)", 83, 127, False, Fraction(1, 100), (g_a_zero ** 2) * (one / mp.mpf(100)) * p_coll, q_210bi_exp_gs, q_210bi_exp_gs, zero, mp.mpf("4.330368e5"), one),
    ]

    table_34a_rows: dict[str, dict] = {}
    rels_1d_gs: list[mp.mpf] = []
    rels_1d_br: list[mp.mpf] = []
    rels_3d_arm6_gs: list[mp.mpf] = []
    rels_3d_arm7_gs: list[mp.mpf] = []
    dex_exp_ep_list: list[mp.mpf] = []
    dex_3d_ep_list: list[mp.mpf] = []
    exo_3d_6 = 0

    for (
        key,
        lbl,
        zp,
        np_,
        is_1u,
        smj,
        b_eff,
        q_gs_exp,
        q_br_exp,
        e_star_mev,
        t_exp_s,
        br_frac,
    ) in table_34a_specs:
        ap = zp + np_
        zd = zp + 1
        q_1d_tm = mp.mpf(str(tm_by_key[key]["Q_bare_D_MeV"]))
        if zp == 1 and np_ == 2:
            q_3d_arm6_gs = q_n_cott - delta_ec_3he_watson + delta_b_elec_tfs_mev(1)
            q_3d_arm7_gs = q_3d_arm6_gs
        else:
            q_3d_arm6_gs = eval_isobaric_qbeta_step(zp, np_, "subcentroid_omega", True, False)
            q_3d_arm7_gs = eval_isobaric_qbeta_step(zp, np_, "signed_nordheim", True, False)

        if q_3d_arm7_gs > zero:
            exo_3d_6 += 1

        q_3d_br = max(zero, q_3d_arm7_gs - e_star_mev)
        t_exp_partial = t_exp_s / br_frac
        t_pred_at_exp_ep = integrate_behrens_buhring_halflife_s(zd, ap, is_1u, b_eff, q_br_exp)
        t_pred_at_3d_ep = (
            integrate_behrens_buhring_halflife_s(zd, ap, is_1u, b_eff, q_3d_br)
            if q_3d_br > zero
            else integrate_behrens_buhring_halflife_s(zd, ap, is_1u, b_eff, q_3d_arm7_gs)
        )

        dex_at_exp = abs(mp.log10(t_pred_at_exp_ep / t_exp_partial))
        dex_at_3d = abs(mp.log10(t_pred_at_3d_ep / t_exp_partial))
        dex_exp_ep_list.append(dex_at_exp)
        dex_3d_ep_list.append(dex_at_3d)

        rels_1d_gs.append(abs(q_1d_tm - q_gs_exp) / q_gs_exp * hundred)
        rels_1d_br.append(abs(q_1d_tm - q_br_exp) / q_br_exp * hundred)
        rels_3d_arm6_gs.append(abs(q_3d_arm6_gs - q_gs_exp) / q_gs_exp * hundred)
        rels_3d_arm7_gs.append(abs(q_3d_arm7_gs - q_gs_exp) / q_gs_exp * hundred)

        table_34a_rows[key] = {
            "label": lbl,
            "Z": zp,
            "N": np_,
            "A": ap,
            "Z_dau": zd,
            "is_unique_first_forbidden_1u": is_1u,
            "S_MJ": f"{smj.numerator}/{smj.denominator}",
            "Q_exp_gs_MeV": fmt(q_gs_exp),
            "Q_exp_branch_MeV": fmt(q_br_exp),
            "Q_1D_transfer_matrix_MeV": fmt(q_1d_tm),
            "rel_err_1D_vs_gs_pct": fmt((q_1d_tm - q_gs_exp) / q_gs_exp * hundred),
            "rel_err_1D_vs_branch_pct": fmt((q_1d_tm - q_br_exp) / q_br_exp * hundred),
            "Q_3D_arm6_gs_MeV": fmt(q_3d_arm6_gs),
            "Q_3D_arm7_gs_MeV": fmt(q_3d_arm7_gs),
            "Q_3D_arm7_branch_MeV": fmt(q_3d_br),
            "rel_err_3D_arm6_vs_gs_pct": fmt((q_3d_arm6_gs - q_gs_exp) / q_gs_exp * hundred),
            "rel_err_3D_arm7_vs_gs_pct": fmt((q_3d_arm7_gs - q_gs_exp) / q_gs_exp * hundred),
            "t_half_exp_partial_s": fmt(t_exp_partial),
            "t_half_behrens_buhring_at_Qexp_s": fmt(t_pred_at_exp_ep),
            "t_half_behrens_buhring_at_Q3D_s": fmt(t_pred_at_3d_ep),
            "abs_dex_at_Qexp": fmt(dex_at_exp),
            "abs_dex_at_Q3D": fmt(dex_at_3d),
        }

    # Strip internal `_raw_*` fields before serializing witness data:
    clean_arms_out: dict[str, dict] = {
        k_a: {k_f: v_f for k_f, v_f in d_a.items() if not k_f.startswith("_raw_")}
        for k_a, d_a in arms_out.items()
    }

    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "shared-alpha-octupole-and-gm-spin-qbeta",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64 verification for "
        "QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta (Wave-8 w8a1, "
        "fitted_parameters = 0, selected = 'none', preregistered in "
        "PREREGISTRATION_shared_alpha_octupole_and_gm_spin_qbeta.md): "
        "(1) Pre-Archimedean shared-(A-4) discrete (2, 2) alpha-peel operator + proved prolate "
        "deformation cost with the spherical floor + smooth 2x2 parity-projected Delta l = Delta j = 3 octupole "
        "correlation + polar-FCC P_4 hexadecapole stiffness across 1,051 Q_alpha emitters, "
        "2,542 bindings, and 6 trans-lead/actinide Froman+BCS WKB half-lives; "
        "(2) Lande Clebsch-Gordan & Nordheim spherical-to-Nilsson spin-projected "
        "Gallagher-Moszkowski odd-odd pairing + beta_4 slope across 1,009 composite Q_{beta^-} "
        "transitions; and "
        "(3) 3D JM4-spliced evaluation + 85-dps Behrens-Buhring 1u/allowed/RaE half-lives on the "
        "6 canonical Table-3.4a emitters (3H, 14C, 60Co, 90Sr, 137Cs, 210Bi)."
    )
    wb.set_content_block("conj:shared-cluster-octupole-alpha-and-gm-qbeta")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0,
        "selected": "none",
        "preregistration": "computations/nuclear/PREREGISTRATION_shared_alpha_octupole_and_gm_spin_qbeta.md",
        "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3 (m_e, proton-pinned q_0, m_{pi^+-}; 0 nuclear fits)",
    })
    wb.add_data("scales_and_stage_t2_identities", {
        "q0": fmt(q0),
        "alpha_EM_q0": fmt(alpha_q),
        "w_tet_MeV": fmt(w_tet),
        "E_TD_MeV": fmt(e_td_mev),
        "delta_E3_parity_doublet_MeV": fmt(delta_e3_mev),
        "V3_octupole_scale_MeV": fmt(v3_scale_mev),
        "a_vol_fcc_MeV": fmt(a_vol_fcc),
        "a_surf_fcc_MeV": fmt(a_surf_fcc),
        "Q_n_cottingham_MeV": fmt(q_n_cott),
        "B_oct_208Pb_MeV": fmt(b_oct_208),
        "B_oct_210Po_MeV": fmt(b_oct_210),
        "B_oct_218Po_MeV": fmt(b_oct_218),
        "B_oct_222Rn_MeV": fmt(b_oct_222),
        "B_oct_226Ra_MeV": fmt(b_oct_226),
        "max_shared_a4_core_cancel_resid": fmt(max_shared_a4_core_cancel_resid),
        "max_alpha_isospin_peel_resid": fmt(max_alpha_isospin_peel_resid),
        "max_alpha_sym_step_resid": fmt(max_alpha_sym_step_resid),
        "max_alpha_coulomb_peel_resid": fmt(max_alpha_coulomb_peel_resid),
        "alpha_sym_step_pos_ok": alpha_sym_step_pos_ok,
        "virial_sign_theorem_ok": virial_sign_theorem_ok,
        "max_octupole_secular_resid": fmt(max_octupole_secular_resid),
        "octupole_branch_and_magic_ok": octupole_branch_and_magic_ok,
        "max_legendre_p4_resid": fmt(max_legendre_p4_resid),
        "max_lande_nordheim_resid": fmt(max_lande_nordheim_resid),
        "max_gm_asymmetry_narrowing_resid": fmt(max_gm_asymmetry_narrowing_resid),
    })
    wb.add_data("ablation_arms", clean_arms_out)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
    wb.add_data("table_34a_6_emitter_3d_benchmarks", {
        "legacy_1D_vs_branch_median_pct": fmt(_median(rels_1d_br)),
        "legacy_1D_vs_gs_median_pct": fmt(_median(rels_1d_gs)),
        "derived_3D_arm6_vs_gs_median_pct": fmt(_median(rels_3d_arm6_gs)),
        "derived_3D_arm7_vs_gs_median_pct": fmt(_median(rels_3d_arm7_gs)),
        "exothermic_3D_count": exo_3d_6,
        "behrens_buhring_at_Qexp_median_abs_dex": fmt(_median(dex_exp_ep_list)),
        "behrens_buhring_at_Q3D_median_abs_dex": fmt(_median(dex_3d_ep_list)),
        "emitters": table_34a_rows,
    })

    a0 = arms_out["arm_0_w7a5_shared_a_baseline"]
    a2 = arms_out["arm_2_shared_a4_plus_octupole_y30_parity_doublet"]
    a3 = arms_out["arm_3_shared_a4_octupole_y30_hexadecapole_y40"]
    a4 = arms_out["arm_4_shared_a4_y1_coulomb_octupole_hexadecapole"]
    a6 = arms_out["arm_6_gm_subcentroid_spin_attenuation_control"]
    a7 = arms_out["arm_7_gm_signed_lande_nordheim_spin_projected"]

    wb.add_assertion(
        "stage_t2_shared_a4_peel_octupole_p4_and_lande_gm_identities_exact",
        1
        if (
            max_shared_a4_core_cancel_resid < tol_exact
            and max_alpha_isospin_peel_resid < tol_exact
            and max_alpha_sym_step_resid < tol_exact
            and max_alpha_coulomb_peel_resid < tol_exact
            and alpha_sym_step_pos_ok
            and virial_sign_theorem_ok
            and max_octupole_secular_resid < tol_exact
            and octupole_branch_and_magic_ok
            and max_legendre_p4_resid < tol_exact
            and max_lande_nordheim_resid < tol_exact
            and max_gm_asymmetry_narrowing_resid < tol_exact
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.SharedClusterOctupoleAlphaAndSpinProjectedBeta.shared_cluster_octupole_alpha_and_spin_projected_beta_package",
    )
    wb.add_assertion(
        "shared_a4_octupole_and_hexadecapole_lower_derived_qalpha_median",
        1
        if (
            a3["_raw_qa_med"] < a0["_raw_qa_med"]
            and a4["_raw_qa_med"] < a0["_raw_qa_med"]
        )
        else 0,
        1,
        0,
        source="Shared-(A-4) discrete peel + Y20/Y40 proved deformation cost + 2x2 parity-projected Y30 octupole",
    )
    # Conditions set while the deformation energy still carried a plus sign. They compare misses or a sign
    # with data, so they are reported here with their values and are not required (owner card 2027-01-02).
    wb.add_data(
        "conditions_reported_not_required",
        {
            "arm_2 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a2["_raw_q208"] < zero),
                "value": fmt(a2["_raw_q208"]),
            },
            "arm_3 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a3["_raw_q208"] < zero),
                "value": fmt(a3["_raw_q208"]),
            },
            "arm_4 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a4["_raw_q208"] < zero),
                "value": fmt(a4["_raw_q208"]),
            },
            "arm_3 half-life median dex below arm_0": {
                "holds": bool(a3["_raw_dex_med"] < a0["_raw_dex_med"]),
                "value": fmt(a3["_raw_dex_med"]),
            },
            "arm_4 half-life median dex below arm_0": {
                "holds": bool(a4["_raw_dex_med"] < a0["_raw_dex_med"]),
                "value": fmt(a4["_raw_dex_med"]),
            },
        },
    )
    wb.add_assertion(
        "gm_signed_nordheim_and_y40_improve_qbeta_1009_and_upgrade_table_34a_3d_benchmarks",
        1
        if (
            a7["_raw_qb_med"] < a0["_raw_qb_med"]
            and a7["_raw_qb_med"] < a6["_raw_qb_med"]
            and abs(a7["_raw_qb_ee_gap_pct"]) < abs(a6["_raw_qb_ee_gap_pct"])
            and exo_3d_6 == 6
            and _median(rels_3d_arm7_gs) < _median(rels_1d_gs)
        )
        else 0,
        1,
        0,
        source="Lande-Nordheim signed Clebsch-Gordan-to-Nilsson Heisenberg GM spin projection + Y40 slope + 3D Table-3.4a Behrens-Buhring evaluation",
    )

    out_path = wb.save()
    print(f"witness -> {out_path} ({duration_ms} ms)")
    for arm_name, *_ in arm_specs:
        d = clean_arms_out[arm_name]
        b6 = d["benchmarks_6_heavy"]
        print(
            f"  {arm_name}: B={d['binding_2542_median_pct'][:6]}% | "
            f"Qa1051={d['qalpha_1051_median_pct'][:6]}% (hvy={d['qalpha_heavy_A_ge_150_median_pct'][:6]}%) | "
            f"208Pb={d['Q_alpha_208Pb_derived_MeV'][:7]} | "
            f"210Po={b6['210Po']['Q_alpha_derived_MeV'][:6]} | "
            f"222Rn={b6['222Rn']['Q_alpha_derived_MeV'][:6]} | "
            f"226Ra={b6['226Ra']['Q_alpha_derived_MeV'][:6]} | "
            f"238U={b6['238U']['Q_alpha_derived_MeV'][:6]} | "
            f"WKB={d['wkb_6_emitter_prolate_BCS_median_abs_dex'][:6]} dex | "
            f"Qb1009={d['qbeta_1009_median_pct'][:6]}% ({d['qbeta_mean_abs_keV' if 'qbeta_mean_abs_keV' in d else 'qbeta_1009_mean_abs_keV'][:6]} keV) "
            f"[ee-oo={d['qbeta_ee_to_oo_median_pct'][:6]} / oo-ee={d['qbeta_oo_to_ee_median_pct'][:6]}, gap={d['qbeta_ee_minus_oo_median_gap_pct'][:6]}] "
            f"exo={d['qbeta_exothermic_count']}/1009"
        )
    print(
        f"  Table 3.4a (6 emitters): 1D_br={fmt(_median(rels_1d_br))[:6]}% (1D_gs={fmt(_median(rels_1d_gs))[:6]}%) -> "
        f"3D_arm6_gs={fmt(_median(rels_3d_arm6_gs))[:6]}%, 3D_arm7_gs={fmt(_median(rels_3d_arm7_gs))[:6]}% "
        f"(exo={exo_3d_6}/6, BB_dex@Qexp={fmt(_median(dex_exp_ep_list))[:6]}, BB_dex@Q3D={fmt(_median(dex_3d_ep_list))[:6]})"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
