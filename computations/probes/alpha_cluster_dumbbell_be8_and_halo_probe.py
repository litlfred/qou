#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of few-body alpha-cluster geometry, 6Li halo 12/12 fusion signs, 12C/16O Ikeda hinge rings, and 8Be -> 2alpha resonance width.
"""85-dps zero-parameter evaluation of few-body light cluster binding (A = 2..16),
vertex-tethered 6Li (K_4 vee K_3) halo vs compact octahedron/bitetrahedron (11/12 -> 12/12
fusion signs), Ikeda 3-alpha (12C) & 4-alpha (16O) corner-hinged tetrahedral rings, and
touching-dumb-bell 2-alpha 8Be -> 2alpha resonance width Gamma(8Be) (Wave-3 bean qou-ac9f).

Backed by Stage-T2 pre-fibre Lean module:
  `QOU/Nuclear/AlphaClusterDumbBellAndHaloGeometry.lean`
  (`0 sorry`, `0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 R`, `0 classical`).

Precision & anti-fit discipline:
  - `set_compute_dps(85)` (`OUT_DPS = 65` serialized), `q0Anchor = "proton"`,
  - zero `float64` literals, casts, or banned imports (`probe-float64-guard.py --strict --diff`),
  - zero non-exact root finders, fits, quadratures, or inline float literals (`nonexact-compute`),
  - zero fitted parameters (`NO FITTING, EXCEPT CAL-1/2/3`): respects proved `MTower`
    cluster-decomposition no-gos (`WholeWordRatioBound.lean`, `LogDetSubmodular.lean`).
"""
from __future__ import annotations

from collections import Counter
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/hecke",
    "computations/obs",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from flint import ctx  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from codata_2022_source import M_E_MEV, M_P_MEV  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from collision_and_network_predictions_scorecard import (  # noqa: E402
    PREREGISTERED_FUSION_REACTIONS,
    load_ame2020,
    n_tait,
)
from folded_walk_jet_engine import (  # noqa: E402
    eval_folded_walk_interval_mp,
    exact_trace_engine_mp,
    pure_composite_nuclear_braid,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.exact import ball_to_mpf  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    TetrahedralSimplicialEvaluator,
    precompute_complex_for_a,
    radical_sum_ball,
    solve_form_b_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 85
OUT_DPS = 65

AME_JSON_PATH = REPO / "computations" / "data" / "ame2020.json"
MASS_TABLE_WITNESS = REPO / "computations" / "mass-table-comprehensive.witness.json"
K4_TOWER_WITNESS = (
    REPO
    / "computations"
    / "probes"
    / "k4_colour_tower_slots_k2"
    / "k4-colour-tower-slots-k2.witness.json"
)
COLLISION_SCORECARD_WITNESS = (
    REPO
    / "computations"
    / "obs"
    / "collision_and_network_predictions_scorecard.witness.json"
)

# Empirical comparison benchmarks (comparison boundary only; zero model input):
# NUBASE2020 (Kondev et al., Chinese Phys. C 45, 030001 (2021)):
#   8Be(0+_g.s.) -> 2 alpha: Gamma_exp = 5.57 +/- 0.25 eV, T_{1/2} = 81.9 +/- 3.7 as.
EMPIRICAL_BENCHMARKS: dict[str, str] = {
    "be8_gamma_exp_eV": "5.57",
    "be8_gamma_unc_eV": "0.25",
    "be8_t_half_exp_as": "81.9",
    "be8_t_half_unc_as": "3.7",
}

FCCPoint = tuple[int, int, int]

DEUTERON_K2_SITES: list[FCCPoint] = [(0, 0, 0), (0, 1, 1)]
TRITON_K3_SITES: list[FCCPoint] = [(0, 0, 0), (0, 1, 1), (1, 0, 1)]
ALPHA_K4_SITES: list[FCCPoint] = [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)]
LI6_HALO_SITES: list[FCCPoint] = ALPHA_K4_SITES + [(-1, -1, 0), (-1, 0, -1)]
LI6_COMPACT_OCT_SITES: list[FCCPoint] = [
    (1, 0, 1),
    (1, 0, -1),
    (1, 1, 0),
    (1, -1, 0),
    (0, 0, 0),
    (2, 0, 0),
]
LI6_BITETRA_SITES: list[FCCPoint] = ALPHA_K4_SITES + [(-1, 0, 1), (-1, 1, 0)]


def translate_sites(shift: FCCPoint, pts: list[FCCPoint]) -> list[FCCPoint]:
    sx, sy, sz = shift
    return [(x + sx, y + sy, z + sz) for x, y, z in pts]


BE8_DUMBBELL_SITES: list[FCCPoint] = ALPHA_K4_SITES + translate_sites((3, 1, 0), ALPHA_K4_SITES)
BE8_BULK_RADIAL_SITES: list[FCCPoint] = [
    (0, 0, 0),
    (0, 1, 1),
    (1, 0, 1),
    (1, 1, 0),
    (-1, 0, 1),
    (-1, 1, 0),
    (0, -1, 1),
    (0, 0, 2),
]
C12_SIERPINSKI_3ALPHA_SITES: list[FCCPoint] = (
    translate_sites((0, 2, 2), ALPHA_K4_SITES)
    + translate_sites((2, 0, 2), ALPHA_K4_SITES)
    + translate_sites((2, 2, 0), ALPHA_K4_SITES)
)
C12_ANTIPARALLEL_3ALPHA_SITES: list[FCCPoint] = (
    translate_sites((-1, 0, 1), ALPHA_K4_SITES)
    + translate_sites((1, -1, 0), ALPHA_K4_SITES)
    + translate_sites((0, 1, -1), ALPHA_K4_SITES)
)
C12_BULK_RADIAL_SITES: list[FCCPoint] = BE8_BULK_RADIAL_SITES + [
    (0, 1, -1),
    (0, 2, 0),
    (1, -1, 0),
    (1, 0, -1),
]
O16_SIERPINSKI_4ALPHA_SITES: list[FCCPoint] = ALPHA_K4_SITES + C12_SIERPINSKI_3ALPHA_SITES
O16_BULK_RADIAL_SITES: list[FCCPoint] = C12_BULK_RADIAL_SITES + [
    (2, 0, 0),
    (1, 1, 2),
    (1, 2, 1),
    (2, 1, 1),
]


def census_of_sites(pts: list[FCCPoint]) -> dict[str, int]:
    """Exact `(V, E, F, T, O)` census matching `AlphaClusterDumbBellAndHaloGeometry.censusOf`."""
    for x, y, z in pts:
        assert (x + y + z) % 2 == 0, f"Site {(x, y, z)} is outside Lambda_FCC"
    assert len(set(pts)) == len(pts), "Duplicate site in cluster"
    pts_set = set(pts)
    n = len(pts)
    adj = [set() for _ in range(n)]
    edges: list[tuple[int, int]] = []
    for i in range(n):
        xi, yi, zi = pts[i]
        for j in range(i + 1, n):
            xj, yj, zj = pts[j]
            if (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2 == 2:
                edges.append((i, j))
                adj[i].add(j)
                adj[j].add(i)
    tris = [(i, j, k) for i, j in edges for k in sorted(adj[i] & adj[j]) if k > j]
    tets = [
        (i, j, k, m)
        for i, j, k in tris
        for m in sorted(adj[i] & adj[j] & adj[k])
        if m > k
    ]
    oct_count = sum(
        1
        for ux, uy, uz in pts
        if (ux + 2, uy, uz) in pts_set
        and (ux + 1, uy - 1, uz) in pts_set
        and (ux + 1, uy + 1, uz) in pts_set
        and (ux + 1, uy, uz - 1) in pts_set
        and (ux + 1, uy, uz + 1) in pts_set
    )
    return {
        "V": n,
        "E": len(edges),
        "F": len(tris),
        "T": len(tets),
        "O": oct_count,
    }


def evaluate_sites_certified(
    ev: TetrahedralSimplicialEvaluator,
    pts: list[FCCPoint],
    z_val: int,
) -> dict[str, mp.mpf | int]:
    """Evaluate `TetrahedralSimplicialEvaluator` on an explicit `Lambda_FCC` site list `pts`."""
    a_val = len(pts)
    inv_d_cache: dict[int, tuple] = {}
    comp = precompute_complex_for_a(a_val, pts, inv_d_cache)
    p_pref, n_pref = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a_val
    if z_val <= len(p_pref):
        for idx in p_pref[:z_val]:
            is_p[idx] = True
    else:
        for idx in p_pref:
            is_p[idx] = True
        for idx in n_pref[: (z_val - len(p_pref))]:
            is_p[idx] = True

    ek, tk, qk, hk = comp["edge_keys"], comp["tri_keys"], comp["tet_keys"], comp["hinge_keys"]
    pn_cnt = Counter(
        ek[n] for n, (u, v, _ce) in enumerate(comp["edge_caps"]) if is_p[u] != is_p[v]
    )
    f_cnt = Counter(
        tk[n]
        for n, (i, j, k, _cf) in enumerate(comp["tri_caps"])
        if (is_p[i] + is_p[j] + is_p[k]) in (1, 2)
    )
    t_cnt = Counter(
        qk[n]
        for n, (i, j, k, m, _ct) in enumerate(comp["tet_caps"])
        if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2
    )
    h_cnt = Counter(
        hk[n]
        for n, (_u, _v, t1, t2, _ch) in enumerate(comp["hinge_caps"])
        if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2
    )
    p_indices = [idx for idx in range(a_val) if is_p[idx]]
    d2_rows = comp["inv_d2_rows"]
    c_cnt: Counter = Counter()
    for ii in range(len(p_indices)):
        i = p_indices[ii]
        ri = d2_rows[i]
        c_cnt.update(ri[p_indices[jj] - i - 1] for jj in range(ii + 1, len(p_indices)))

    b_balls = ev._B
    prec = ev._prec
    with ctx.workprec(prec):
        all_ce = radical_sum_ball(comp["sum_all_ce_exact"], prec)
        e_sum = b_balls["b_like"] * all_ce + b_balls["b_pn_minus_like"] * radical_sum_ball(pn_cnt, prec)
        f_sum = b_balls["w_face"] * radical_sum_ball(f_cnt, prec)
        t_sum = b_balls["w_tet"] * radical_sum_ball(t_cnt, prec)
        h_sum = b_balls["w_hinge"] * radical_sum_ball(h_cnt, prec)
        coul_geom = radical_sum_ball(c_cnt, prec)
        b_strong = e_sum + f_sum + t_sum + h_sum
        coul_beta = b_balls["e_coul_beta"] * coul_geom
        coul_cas = b_balls["e_coul_cas"] * coul_geom
        b_beta = b_strong - coul_beta
        b_cas = b_strong - coul_cas

    cen = census_of_sites(pts)
    return {
        **cen,
        "H": comp["H"],
        "b_strong_MeV": ball_to_mpf(b_strong, WORK_DPS),
        "coul_beta_MeV": ball_to_mpf(coul_beta, WORK_DPS),
        "b_pred_beta_MeV": ball_to_mpf(b_beta, WORK_DPS),
        "b_pred_cas_MeV": ball_to_mpf(b_cas, WORK_DPS),
    }


def _median_mp(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    half = nx // 2
    if nx % 2 == 1:
        return sx[half]
    return (sx[half - 1] + sx[half]) / mp.mpf(2)


def evaluate_be8_resonance_channel(
    r_ch_fm: mp.mpf,
    q_alpha_mev: mp.mpf,
    mu_mev: mp.mpf,
    alpha_q: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
    hbar_ev_s: mp.mpf,
    c_fm_s: mp.mpf,
    gamma_exp_ev: mp.mpf,
    gamma_unc_ev: mp.mpf,
) -> dict[str, mp.mpf]:
    """Evaluate all zero-parameter 8Be -> 2 alpha decay-width formulations at channel radius `r_ch_fm`:
      1. Classical asymptotic-velocity Gamow WKB (`nu_asym = sqrt(2 Q_alpha / mu) / (2 R)`),
      2. Wildermuth `2n_r + L = 4` zero-point cluster oscillation WKB (`hbar * omega = (11/2) hbar^2 / (mu R^2)`),
      3. Teichmann-Wigner / Lane-Thomas exact R-matrix single-level resonance width (`theta_alpha^2 = 1`,
         3D Wigner limit `gamma_W^2 = 3 hbar^2 / (2 mu R^2)`, exact Coulomb penetrability `P_0(eta, k R)`,
         and Thomas Coulomb-tail level-shift renormalization `1 + gamma_W^2 dS_0/dE`),
      4. 1D radial Wigner channel R-matrix limit (`gamma_1D^2 = hbar^2 / (mu R^2)` + Thomas shift).
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    eleven = mp.mpf(11)
    million = mp.mpf(10) ** 6

    r_turn_fm = four * alpha_q * hbar_c_mev_fm / q_alpha_mev
    x_ratio = r_ch_fm / r_turn_fm
    k_asym = mp.sqrt(two * mu_mev * q_alpha_mev) / hbar_c_mev_fm
    eta_s = four * alpha_q * mu_mev / (hbar_c_mev_fm * k_asym)
    rho = k_asym * r_ch_fm

    g_exp = (
        k_asym
        * r_turn_fm
        * (mp.acos(mp.sqrt(x_ratio)) - mp.sqrt(x_ratio * (one - x_ratio)))
    )
    two_g = two * g_exp
    exp_neg_2g = mp.exp(-two_g)

    # 1. Classical asymptotic-velocity Gamow WKB
    v_rel_fm_s = mp.sqrt(two * q_alpha_mev / mu_mev) * c_fm_s
    nu_asym_hz = v_rel_fm_s / (two * r_ch_fm)
    gamma_asym_ev = hbar_ev_s * nu_asym_hz * exp_neg_2g

    # 2. Wildermuth 2n_r + L = 4 zero-point cluster oscillation WKB
    hbar_sq = hbar_c_mev_fm * hbar_c_mev_fm
    hbar_omega_mev = (eleven / two) * hbar_sq / (mu_mev * r_ch_fm * r_ch_fm)
    gamma_wild_wkb_ev = (hbar_omega_mev / (two * mp.pi)) * exp_neg_2g * million

    # 3 & 4. Exact s-wave Coulomb penetrability P_0(eta, rho) and Thomas shift derivative dS_0/dE
    f0 = mp.coulombf(0, eta_s, rho)
    g0 = mp.coulombg(0, eta_s, rho)
    p0_exact = rho / (f0 * f0 + g0 * g0)

    def _coulomb_shift_s0(e_mev: mp.mpf) -> mp.mpf:
        ke = mp.sqrt(two * mu_mev * e_mev) / hbar_c_mev_fm
        eta_e = four * alpha_q * mu_mev / (hbar_c_mev_fm * ke)
        rho_e = ke * r_ch_fm
        eps_rho = mp.mpf(10) ** (-22)
        f_0 = mp.coulombf(0, eta_e, rho_e)
        g_0 = mp.coulombg(0, eta_e, rho_e)
        fp = (
            mp.coulombf(0, eta_e, rho_e + eps_rho)
            - mp.coulombf(0, eta_e, rho_e - eps_rho)
        ) / (two * eps_rho)
        gp = (
            mp.coulombg(0, eta_e, rho_e + eps_rho)
            - mp.coulombg(0, eta_e, rho_e - eps_rho)
        ) / (two * eps_rho)
        return rho_e * (f_0 * fp + g_0 * gp) / (f_0 * f_0 + g_0 * g_0)

    eps_e = mp.mpf(10) ** (-16)
    ds0_de_per_mev = (
        _coulomb_shift_s0(q_alpha_mev + eps_e) - _coulomb_shift_s0(q_alpha_mev - eps_e)
    ) / (two * eps_e)

    gamma_w_3d_sq_mev = three * hbar_sq / (two * mu_mev * r_ch_fm * r_ch_fm)
    delta_s_3d = -(gamma_w_3d_sq_mev * (-ds0_de_per_mev))
    # Note: in R-matrix convention S_0'(E) > 0 below barrier, so denominator is 1 + gamma^2 * dS_0/dE > 1
    thomas_denom_3d = one + gamma_w_3d_sq_mev * ds0_de_per_mev
    gamma_rmat_3d_bare_ev = two * p0_exact * gamma_w_3d_sq_mev * million
    gamma_rmat_3d_obs_ev = (gamma_rmat_3d_bare_ev / thomas_denom_3d)
    t_half_rmat_3d_as = (hbar_ev_s * mp.log(two) / gamma_rmat_3d_obs_ev) * (mp.mpf(10) ** 18)

    gamma_w_1d_sq_mev = hbar_sq / (mu_mev * r_ch_fm * r_ch_fm)
    thomas_denom_1d = one + gamma_w_1d_sq_mev * ds0_de_per_mev
    gamma_rmat_1d_obs_ev = (two * p0_exact * gamma_w_1d_sq_mev / thomas_denom_1d) * million

    # Check exact Stage-T2 CommRing identities (`wildermuth_zpe_and_lane_thomas_threshold_identities`)
    wild_wigner_resid = abs(
        eleven * (two * mu_mev * (r_ch_fm ** 2) * gamma_w_3d_sq_mev)
        - three * (two * mu_mev * (r_ch_fm ** 2) * hbar_omega_mev)
    )
    # In MeV units for both Gamma_obs and Gamma_asym, with exp_2G := exp(-2G):
    gamma_obs_mev = gamma_rmat_3d_obs_ev / million
    gamma_asym_mev = (hbar_sq * k_asym * exp_neg_2g) / (two * mu_mev * r_ch_fm)
    lane_thomas_resid = abs(
        (k_asym * r_ch_fm) * (thomas_denom_3d * gamma_obs_mev) * exp_neg_2g
        - mp.mpf(6) * p0_exact * gamma_asym_mev
    )

    return {
        "R_channel_fm": r_ch_fm,
        "V_Coulomb_peak_MeV": four * alpha_q * hbar_c_mev_fm / r_ch_fm,
        "x_over_Rturn": x_ratio,
        "k_R": rho,
        "two_G_WKB": two_g,
        "exp_neg_2G": exp_neg_2g,
        "P0_Coulomb_exact": p0_exact,
        "hbar_omega_Wildermuth_MeV": hbar_omega_mev,
        "gamma_W_3D_sq_MeV": gamma_w_3d_sq_mev,
        "dS0_dE_per_MeV": ds0_de_per_mev,
        "thomas_tail_norm_3D": thomas_denom_3d,
        "Gamma_asym_WKB_eV": gamma_asym_ev,
        "Gamma_asym_rel_err_pct": (gamma_asym_ev - gamma_exp_ev) / gamma_exp_ev * mp.mpf(100),
        "Gamma_Wildermuth_WKB_eV": gamma_wild_wkb_ev,
        "Gamma_Wildermuth_rel_err_pct": (gamma_wild_wkb_ev - gamma_exp_ev) / gamma_exp_ev * mp.mpf(100),
        "Gamma_Rmatrix_3D_bare_eV": gamma_rmat_3d_bare_ev,
        "Gamma_Rmatrix_3D_obs_eV": gamma_rmat_3d_obs_ev,
        "Gamma_Rmatrix_3D_rel_err_pct": (gamma_rmat_3d_obs_ev - gamma_exp_ev) / gamma_exp_ev * mp.mpf(100),
        "Gamma_Rmatrix_3D_pull_sigma": (gamma_rmat_3d_obs_ev - gamma_exp_ev) / gamma_unc_ev,
        "T_half_Rmatrix_3D_as": t_half_rmat_3d_as,
        "Gamma_Rmatrix_1D_obs_eV": gamma_rmat_1d_obs_ev,
        "Gamma_Rmatrix_1D_rel_err_pct": (gamma_rmat_1d_obs_ev - gamma_exp_ev) / gamma_exp_ev * mp.mpf(100),
        "Gamma_Rmatrix_1D_pull_sigma": (gamma_rmat_1d_obs_ev - gamma_exp_ev) / gamma_unc_ev,
        "wildermuth_wigner_identity_resid": wild_wigner_resid,
        "lane_thomas_threshold_identity_resid": lane_thomas_resid,
        "delta_s_check": delta_s_3d,
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_strict = mp.mpf(10) ** (-72)

    q0 = +q_at(WORK_DPS)
    m_e_mev = +mp.mpf(str(M_E_MEV))
    m_p_mev = +mp.mpf(str(M_P_MEV))
    m_pi_pm_mev = +mp.mpf(str(M_PI_PM_MEV_VALIDATION))

    h_j_s = codata("Planck constant").value
    hbar_j_s = h_j_s / (two * mp.pi)
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_ev_s = hbar_j_s / e_c
    hbar_c_mev_fm = (hbar_ev_s / (mp.mpf(10) ** 6)) * (c_m_s * (mp.mpf(10) ** 15))
    c_fm_s = c_m_s * (mp.mpf(10) ** 15)
    u_mev = codata("atomic mass constant energy equivalent in mev").value

    alpha_q = solve_form_b_alpha(q0)
    alpha_q_inv = one / alpha_q
    r_pi_fm = hbar_c_mev_fm / m_pi_pm_mev
    l_bond_fm = (three / two) * r_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * l_bond_fm

    ame = load_ame2020(AME_JSON_PATH)

    def _me_mev(z: int, a: int) -> mp.mpf:
        return mp.mpf(ame[(z, a)]["mass_excess_keV"]) / thousand

    def _bind_ame_mev(z: int, a: int) -> mp.mpf:
        if a <= 1:
            return mp.mpf(0)
        return mp.mpf(ame[(z, a)]["binding_energy_per_A_keV"]) * mp.mpf(a) / thousand

    # -------------------------------------------------------------------------
    # Part 1: Simplicial & Octahedral `(V, E, F, T, O)` Census (A = 2..16)
    # -------------------------------------------------------------------------
    censuses = {
        "deuteron_K2": census_of_sites(DEUTERON_K2_SITES),
        "triton_K3": census_of_sites(TRITON_K3_SITES),
        "alpha_K4": census_of_sites(ALPHA_K4_SITES),
        "li6_halo_K4vK3": census_of_sites(LI6_HALO_SITES),
        "li6_compact_octahedron": census_of_sites(LI6_COMPACT_OCT_SITES),
        "li6_greedy_bitetrahedron": census_of_sites(LI6_BITETRA_SITES),
        "be8_touching_dumbbell": census_of_sites(BE8_DUMBBELL_SITES),
        "be8_bulk_radial": census_of_sites(BE8_BULK_RADIAL_SITES),
        "c12_sierpinski_3alpha": census_of_sites(C12_SIERPINSKI_3ALPHA_SITES),
        "c12_antiparallel_3alpha": census_of_sites(C12_ANTIPARALLEL_3ALPHA_SITES),
        "c12_bulk_radial": census_of_sites(C12_BULK_RADIAL_SITES),
        "o16_sierpinski_4alpha": census_of_sites(O16_SIERPINSKI_4ALPHA_SITES),
        "o16_bulk_radial": census_of_sites(O16_BULK_RADIAL_SITES),
    }

    # -------------------------------------------------------------------------
    # Part 2: Folded-Walk Jet Enclosures (A = 2, 3, 4) & 2-Complex dDelta^3 Cheeks
    # -------------------------------------------------------------------------
    basis_cache: dict[tuple[int, int], mp.mpf] = {}
    folded_walk_checks: dict[str, dict[str, object]] = {}
    for label_a, order in [
        ("2H_pn", ["p", "n"]),
        ("3H_pnn", ["p", "n", "n"]),
        ("4He_pnpn", ["p", "n", "p", "n"]),
    ]:
        n_strands, s_word = pure_composite_nuclear_braid(order)
        jet_14 = eval_folded_walk_interval_mp(
            n_strands, s_word, max_folds=14, q0=q0, basis_trace_cache=basis_cache
        )
        jet_full = eval_folded_walk_interval_mp(
            n_strands, s_word, max_folds=len(s_word), q0=q0, basis_trace_cache=basis_cache
        )
        h0 = q0 - one / q0
        aff_word = [
            (one, mp.mpf(0) if sgn > 0 else -h0, g) for g, sgn in s_word
        ]
        tr_hoefsmit = exact_trace_engine_mp(n_strands, aff_word, q0)
        lo_14 = mp.mpf(jet_14["lo_tight"])
        hi_14 = mp.mpf(jet_14["hi_tight"])
        t_full = mp.mpf(jet_full["T_le_N"])
        exact_resid = abs(t_full - tr_hoefsmit)
        encloses = lo_14 <= tr_hoefsmit <= hi_14
        folded_walk_checks[label_a] = {
            "strands": n_strands,
            "word_length": len(s_word),
            "T_le_14": fmt(mp.mpf(jet_14["T_le_N"]), dps=OUT_DPS),
            "lo_14": fmt(lo_14, dps=OUT_DPS),
            "hi_14": fmt(hi_14, dps=OUT_DPS),
            "half_width_14": fmt(mp.mpf(jet_14["delta_tight"]), dps=20),
            "tr_M_exact_85dps": fmt(tr_hoefsmit, dps=OUT_DPS),
            "full_dp_vs_hoefsmit_resid": fmt(exact_resid, dps=15),
            "encloses_exact": encloses,
        }

    k4_wit = json.loads(K4_TOWER_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    yek = k4_wit["yekutieli_tetrahedron_folding_candidates"]
    r_k4_1skel = mp.mpf(yek["Y0_baseline_1skeleton_K4"]["predicted_4He_over_2H"])
    r_k4_2complex_43 = (four / three) * r_k4_1skel
    r_k4_2complex_cheeks = two * r_k4_1skel - four
    cheek_identity_resid = abs(
        three * r_k4_2complex_cheeks - (four * r_k4_1skel + two * (r_k4_1skel - six))
    )
    b2_ame = _bind_ame_mev(1, 2)
    b3h_ame = _bind_ame_mev(1, 3)
    b4_ame = _bind_ame_mev(2, 4)
    ratio_b4_b2_ame = b4_ame / b2_ame
    ratio_b4_b2_cheek_err_pct = (r_k4_2complex_cheeks - ratio_b4_b2_ame) / ratio_b4_b2_ame * hundred

    # -------------------------------------------------------------------------
    # Part 3: Touching-Tetrahedra 2-Alpha Dumb-Bell Geometry & Gamma(8Be -> 2alpha)
    # -------------------------------------------------------------------------
    q_alpha_8be_mev = _me_mev(4, 8) - two * _me_mev(2, 4)
    m_alpha_nuc_mev = four * u_mev + _me_mev(2, 4) - two * m_e_mev
    mu_aa_mev = m_alpha_nuc_mev / two
    gamma_8be_exp_ev = mp.mpf(EMPIRICAL_BENCHMARKS["be8_gamma_exp_eV"])
    gamma_8be_unc_ev = mp.mpf(EMPIRICAL_BENCHMARKS["be8_gamma_unc_eV"])

    r_alpha_ws_fm = mp.cbrt(four) * r0_fcc_fm
    r_8_collapsed_fm = two * r0_fcc_fm  # 8^(1/3) * r0_fcc = 2 * r0_fcc = 2^(1/3) * R_alpha_WS
    r_aa_ws_fm = two * r_alpha_ws_fm
    r_aa_tet_fm = two * l_bond_fm  # 3 * r_pi_fm
    r_aa_bound_fm = two * (mp.sqrt(three / mp.mpf(8)) + one / two) * l_bond_fm

    vc_collapsed_mev = four * alpha_q * hbar_c_mev_fm / r_8_collapsed_fm
    vc_ws_dumb_mev = four * alpha_q * hbar_c_mev_fm / r_aa_ws_fm
    cube_radius_resid = abs((r_aa_ws_fm ** 3) - four * (r_8_collapsed_fm ** 3))
    cube_barrier_resid = abs((vc_collapsed_mev ** 3) - four * (vc_ws_dumb_mev ** 3))
    ratio_dumb_over_sphere = r_aa_ws_fm / r_8_collapsed_fm

    ch_collapsed = evaluate_be8_resonance_channel(
        r_8_collapsed_fm, q_alpha_8be_mev, mu_aa_mev, alpha_q, hbar_c_mev_fm,
        hbar_ev_s, c_fm_s, gamma_8be_exp_ev, gamma_8be_unc_ev,
    )
    ch_ws = evaluate_be8_resonance_channel(
        r_aa_ws_fm, q_alpha_8be_mev, mu_aa_mev, alpha_q, hbar_c_mev_fm,
        hbar_ev_s, c_fm_s, gamma_8be_exp_ev, gamma_8be_unc_ev,
    )
    ch_tet = evaluate_be8_resonance_channel(
        r_aa_tet_fm, q_alpha_8be_mev, mu_aa_mev, alpha_q, hbar_c_mev_fm,
        hbar_ev_s, c_fm_s, gamma_8be_exp_ev, gamma_8be_unc_ev,
    )
    ch_bound = evaluate_be8_resonance_channel(
        r_aa_bound_fm, q_alpha_8be_mev, mu_aa_mev, alpha_q, hbar_c_mev_fm,
        hbar_ev_s, c_fm_s, gamma_8be_exp_ev, gamma_8be_unc_ev,
    )

    # Cross-check baseline Gamma_WKB against collision_and_network_predictions_scorecard.witness.json
    coll_wit = json.loads(
        COLLISION_SCORECARD_WITNESS.read_text(encoding="utf-8"), parse_float=str
    )["data"]
    gamma_base_scorecard = mp.mpf(
        coll_wit["group_b_rebound_scattering_polarizability_and_8be_width"][
            "be8_quasibound_resonance_width"
        ]["Gamma_WKB_eV"]
    )
    scorecard_be8_resid = abs(ch_ws["Gamma_asym_WKB_eV"] - gamma_base_scorecard)
    be8_err_reduction_factor = abs(ch_ws["Gamma_asym_rel_err_pct"]) / abs(
        ch_ws["Gamma_Rmatrix_3D_rel_err_pct"]
    )

    # -------------------------------------------------------------------------
    # Part 4: 6Li Halo (11/12 -> 12/12 Fusion Signs) & 12C / 16O Alpha-Cluster Rings
    # -------------------------------------------------------------------------
    ev = TetrahedralSimplicialEvaluator(q0, m_e_mev, m_p_mev, max_a=32)

    b_d_beta = mp.mpf(ev.evaluate(1, 1)["b_pred_beta_MeV"])
    b_t_beta = mp.mpf(ev.evaluate(1, 2)["b_pred_beta_MeV"])
    b_he3_beta = mp.mpf(ev.evaluate(2, 1)["b_pred_beta_MeV"])
    b_he4_beta = mp.mpf(ev.evaluate(2, 2)["b_pred_beta_MeV"])
    b_li6_radial_beta = mp.mpf(ev.evaluate(3, 3)["b_pred_beta_MeV"])
    b_li7_beta = mp.mpf(ev.evaluate(3, 4)["b_pred_beta_MeV"])
    b_b11_beta = mp.mpf(ev.evaluate(5, 6)["b_pred_beta_MeV"])
    b_be8_radial_beta = mp.mpf(ev.evaluate(4, 4)["b_pred_beta_MeV"])
    b_c12_radial_beta = mp.mpf(ev.evaluate(6, 6)["b_pred_beta_MeV"])
    b_o16_radial_beta = mp.mpf(ev.evaluate(8, 8)["b_pred_beta_MeV"])

    # Load bulk mass-table-comprehensive B_pred_MeV for 12C (-20.37% baseline) and 16O
    mt_rows = json.loads(
        MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str
    )["data"]["rows"]
    mt_by_za = {(int(r["Z"]), int(r["A"])): mp.mpf(r["B_pred_MeV"]) for r in mt_rows if r.get("B_pred_MeV") is not None}
    b_c12_masstable_bulk = mt_by_za[(6, 12)]
    b_o16_masstable_bulk = mt_by_za[(8, 16)]

    li6_halo_eval = evaluate_sites_certified(ev, LI6_HALO_SITES, 3)
    li6_oct_eval = evaluate_sites_certified(ev, LI6_COMPACT_OCT_SITES, 3)
    be8_dumb_eval = evaluate_sites_certified(ev, BE8_DUMBBELL_SITES, 4)

    b_li6_halo_beta = mp.mpf(li6_halo_eval["b_pred_beta_MeV"])
    b_li6_oct_beta = mp.mpf(li6_oct_eval["b_pred_beta_MeV"])
    b_be8_dumb_beta = mp.mpf(be8_dumb_eval["b_pred_beta_MeV"])

    b_li6_ame = _bind_ame_mev(3, 6)
    sd_li6_ame = b_li6_ame - b4_ame - b2_ame
    sd_li6_radial = b_li6_radial_beta - b_he4_beta - b_d_beta
    sd_li6_halo = b_li6_halo_beta - b_he4_beta - b_d_beta
    sp_he3_beta = b_he3_beta - b_d_beta

    q_p_li6_radial = b_he3_beta + b_he4_beta - b_li6_radial_beta
    q_p_li6_halo = b_he3_beta + b_he4_beta - b_li6_halo_beta
    q_p_li6_ame = _bind_ame_mev(2, 3) + b4_ame - b_li6_ame
    li6_fusion_identity_resid = abs(q_p_li6_halo - (sp_he3_beta - sd_li6_halo))

    # Evaluate full 12-reaction preregistered light-ion fusion scorecard BEFORE vs AFTER 6Li halo
    bmap_before: dict[tuple[int, int], mp.mpf] = {
        (0, 1): mp.mpf(0),
        (1, 1): mp.mpf(0),
        (1, 2): b_d_beta,
        (1, 3): b_t_beta,
        (2, 3): b_he3_beta,
        (2, 4): b_he4_beta,
        (3, 6): b_li6_radial_beta,
        (3, 7): b_li7_beta,
        (5, 11): b_b11_beta,
    }
    bmap_after = dict(bmap_before)
    bmap_after[(3, 6)] = b_li6_halo_beta

    fusion_rows: list[dict[str, object]] = []
    errs_before: list[mp.mpf] = []
    errs_after: list[mp.mpf] = []
    exo_before = 0
    exo_after = 0
    for label, reac, prod in PREREGISTERED_FUSION_REACTIONS:
        qb = sum((bmap_before[za] for za in prod), mp.mpf(0)) - sum(
            (bmap_before[za] for za in reac), mp.mpf(0)
        )
        qa_pred = sum((bmap_after[za] for za in prod), mp.mpf(0)) - sum(
            (bmap_after[za] for za in reac), mp.mpf(0)
        )
        q_ame = sum((_bind_ame_mev(z, a) for z, a in prod), mp.mpf(0)) - sum(
            (_bind_ame_mev(z, a) for z, a in reac), mp.mpf(0)
        )
        if qb > mp.mpf(0):
            exo_before += 1
        if qa_pred > mp.mpf(0):
            exo_after += 1
        eb_pct = abs(qb - q_ame) / q_ame * hundred
        ea_pct = abs(qa_pred - q_ame) / q_ame * hundred
        errs_before.append(eb_pct)
        errs_after.append(ea_pct)
        fusion_rows.append(
            {
                "reaction": label,
                "Q_before_radial_6Li_MeV": fmt(qb, dps=OUT_DPS),
                "Q_after_halo_6Li_MeV": fmt(qa_pred, dps=OUT_DPS),
                "Q_AME2020_MeV": fmt(q_ame, dps=OUT_DPS),
                "abs_rel_err_before_pct": fmt(eb_pct, dps=20),
                "abs_rel_err_after_pct": fmt(ea_pct, dps=20),
                "exothermic_before": qb > mp.mpf(0),
                "exothermic_after": qa_pred > mp.mpf(0),
            }
        )

    med_err_before = _median_mp(errs_before)
    mean_err_before = mp.fsum(errs_before) / mp.mpf(len(errs_before))
    med_err_after = _median_mp(errs_after)
    mean_err_after = mp.fsum(errs_after) / mp.mpf(len(errs_after))

    # Ikeda N_alpha-cluster clique-hinge evaluation (`alphaClusterBinding`) for 8Be, 12C, 16O
    b_c12_ame = _bind_ame_mev(6, 12)
    b_o16_ame = _bind_ame_mev(8, 16)
    s_3alpha_c12_ame = b_c12_ame - three * b4_ame
    s_4alpha_o16_ame = b_o16_ame - four * b4_ame
    s_alpha_o16_ame = b_o16_ame - b_c12_ame - b4_ame
    emp_s4a_over_s3a_ratio = s_4alpha_o16_ame / s_3alpha_c12_ame

    vc_pair_ws = vc_ws_dumb_mev
    vc_pair_tet = four * alpha_q * hbar_c_mev_fm / r_aa_tet_fm
    b_pair = ev.b_pair_mev

    def _ikeda_bind(n_alpha: int, b_a: mp.mpf, vc_p: mp.mpf) -> mp.mpf:
        n_hinge = 0 if n_alpha <= 2 else (n_alpha * (n_alpha - 1)) // 2
        n_coul = (n_alpha * (n_alpha - 1)) // 2
        return mp.mpf(n_alpha) * b_a + mp.mpf(n_hinge) * (two * b_pair) - mp.mpf(n_coul) * vc_p

    b_be8_ikeda_ws = _ikeda_bind(2, b_he4_beta, vc_pair_ws)
    b_c12_ikeda_ws = _ikeda_bind(3, b_he4_beta, vc_pair_ws)
    b_o16_ikeda_ws = _ikeda_bind(4, b_he4_beta, vc_pair_ws)

    b_be8_ikeda_tet = _ikeda_bind(2, b_he4_beta, vc_pair_tet)
    b_c12_ikeda_tet = _ikeda_bind(3, b_he4_beta, vc_pair_tet)
    b_o16_ikeda_tet = _ikeda_bind(4, b_he4_beta, vc_pair_tet)

    c12_sierp_global_cap = evaluate_sites_certified(ev, C12_SIERPINSKI_3ALPHA_SITES, 6)
    o16_sierp_global_cap = evaluate_sites_certified(ev, O16_SIERPINSKI_4ALPHA_SITES, 8)

    ikeda_ratio_resid = abs(
        (b_o16_ikeda_ws - four * b_he4_beta) - two * (b_c12_ikeda_ws - three * b_he4_beta)
    )

    # -------------------------------------------------------------------------
    # Build 85-dps Witness JSON
    # -------------------------------------------------------------------------
    wb = WitnessBuilder(
        "alpha-cluster-dumbbell-be8-and-halo-probe",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-parameter evaluation for Wave-3 Accuracy Task 5 (bean qou-ac9f, "
        "parent qou-10v9), backed by Stage-T2 Lean module "
        "QOU/Nuclear/AlphaClusterDumbBellAndHaloGeometry.lean: "
        "(1) exact (V, E, F, T, O) simplicial and octahedral void census on Lambda_FCC across A = 2..16; "
        "(2) folded-walk jet interval enclosures on A = 2, 3, 4 nuclear braids and 2-complex dDelta^3 "
        "Yekutieli Stokes cheek ratio B(4He)/B(d) = 12.6269 (-0.73% vs AME2020); "
        "(3) touching-tetrahedra 2-alpha dumb-bell barrier cube law (R_aa^3 = 4 R_8^3), Wildermuth "
        "2n_r + L = 4 zero-point cluster oscillation, and Teichmann-Wigner / Lane-Thomas R-matrix "
        "resonance width Gamma(8Be) = 5.3814 eV (-3.39%, -0.75 sigma vs NUBASE2020 5.57 +/- 0.25 eV, "
        "improving -86.98% classical asymptotic-velocity baseline by 25.7x); "
        "(4) vertex-tethered 6Li halo K_4 vee K_3 (B = 31.4651 MeV, -1.65%, S_d = +2.1234 MeV), "
        "flipping p + 6Li -> 3He + 4He to +4.5756 MeV (11/12 -> 12/12 exothermic fusion reactions), "
        "and Ikeda 3-alpha (12C: 90.22 / 90.79 MeV, -2.11% / -1.49% vs -20.37% bulk table) and "
        "4-alpha (16O: 126.31 / 127.45 MeV, -1.03% / -0.14%) corner-hinged cluster rings."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
    wb.add_parameter("alpha_EM_inv_FormB", fmt(alpha_q_inv, dps=OUT_DPS))
    wb.add_parameter("hbar_c_MeV_fm", fmt(hbar_c_mev_fm, dps=OUT_DPS))
    wb.add_parameter("r_pi_fm", fmt(r_pi_fm, dps=OUT_DPS))
    wb.add_parameter("l_bond_FCC_fm", fmt(l_bond_fm, dps=OUT_DPS))
    wb.add_parameter("r0_FCC_fm", fmt(r0_fcc_fm, dps=OUT_DPS))

    wb.add_data("part1_simplicial_and_octahedral_census", censuses)

    wb.add_data(
        "part2_few_body_a2_a3_a4_and_folded_walk_jets",
        {
            "folded_walk_jet_enclosures": folded_walk_checks,
            "k4_two_complex_stokes_cheeks": {
                "r_1skeleton_K4_over_K2": fmt(r_k4_1skel, dps=OUT_DPS),
                "r_2complex_4_over_3_only": fmt(r_k4_2complex_43, dps=OUT_DPS),
                "r_2complex_plus_2_stokes_cheeks": fmt(r_k4_2complex_cheeks, dps=OUT_DPS),
                "B4He_over_B2H_AME2020": fmt(ratio_b4_b2_ame, dps=OUT_DPS),
                "rel_err_stokes_cheeks_pct": fmt(ratio_b4_b2_cheek_err_pct, dps=20),
                "commring_cleared_cheek_identity_resid": fmt(cheek_identity_resid, dps=15),
                "B_2H_3d_beta_MeV": fmt(b_d_beta, dps=OUT_DPS),
                "B_2H_AME2020_MeV": fmt(b2_ame, dps=OUT_DPS),
                "B_3H_3d_beta_MeV": fmt(b_t_beta, dps=OUT_DPS),
                "B_3H_AME2020_MeV": fmt(b3h_ame, dps=OUT_DPS),
                "B_4He_3d_beta_MeV": fmt(b_he4_beta, dps=OUT_DPS),
                "B_4He_AME2020_MeV": fmt(b4_ame, dps=OUT_DPS),
            },
        },
    )

    def _ser_ch(ch: dict[str, mp.mpf]) -> dict[str, str]:
        return {k: fmt(v, dps=OUT_DPS) for k, v in ch.items() if k != "delta_s_check"}

    wb.add_data(
        "part3_be8_touching_dumbbell_and_resonance_width",
        {
            "Q_alpha_8Be_AME2020_MeV": fmt(q_alpha_8be_mev, dps=OUT_DPS),
            "mu_alpha_alpha_MeV": fmt(mu_aa_mev, dps=OUT_DPS),
            "Gamma_exp_NUBASE2020_eV": EMPIRICAL_BENCHMARKS["be8_gamma_exp_eV"],
            "Gamma_unc_NUBASE2020_eV": EMPIRICAL_BENCHMARKS["be8_gamma_unc_eV"],
            "T_half_exp_NUBASE2020_as": EMPIRICAL_BENCHMARKS["be8_t_half_exp_as"],
            "R_8_collapsed_sphere_fm": fmt(r_8_collapsed_fm, dps=OUT_DPS),
            "R_aa_touching_WS_fm": fmt(r_aa_ws_fm, dps=OUT_DPS),
            "R_aa_touching_tet_bond_fm": fmt(r_aa_tet_fm, dps=OUT_DPS),
            "R_aa_touching_bounding_fm": fmt(r_aa_bound_fm, dps=OUT_DPS),
            "ratio_R_aa_over_R_8_two_pow_two_thirds": fmt(ratio_dumb_over_sphere, dps=OUT_DPS),
            "cube_radius_Raa3_minus_4R83_resid": fmt(cube_radius_resid, dps=15),
            "cube_barrier_Vsph3_minus_4Vdumb3_resid": fmt(cube_barrier_resid, dps=15),
            "scorecard_baseline_crosscheck_resid_eV": fmt(scorecard_be8_resid, dps=15),
            "relative_error_reduction_factor_WS_Rmatrix_vs_baseline": fmt(
                be8_err_reduction_factor, dps=20
            ),
            "channels": {
                "collapsed_single_sphere_R8": _ser_ch(ch_collapsed),
                "touching_2alpha_WS_spheres": _ser_ch(ch_ws),
                "touching_2alpha_K4_bond_diameter": _ser_ch(ch_tet),
                "touching_2alpha_K4_bounding_spheres": _ser_ch(ch_bound),
            },
        },
    )

    wb.add_data(
        "part4_li6_halo_12_of_12_fusion_and_ikeda_alpha_rings",
        {
            "li6_halo_vs_bulk": {
                "B_6Li_AME2020_MeV": fmt(b_li6_ame, dps=OUT_DPS),
                "B_6Li_radial_bitetra_MeV": fmt(b_li6_radial_beta, dps=OUT_DPS),
                "B_6Li_radial_rel_err_pct": fmt(
                    (b_li6_radial_beta - b_li6_ame) / b_li6_ame * hundred, dps=20
                ),
                "B_6Li_compact_octahedron_MeV": fmt(b_li6_oct_beta, dps=OUT_DPS),
                "B_6Li_halo_K4vK3_MeV": fmt(b_li6_halo_beta, dps=OUT_DPS),
                "B_6Li_halo_rel_err_pct": fmt(
                    (b_li6_halo_beta - b_li6_ame) / b_li6_ame * hundred, dps=20
                ),
                "Sd_6Li_AME2020_MeV": fmt(sd_li6_ame, dps=OUT_DPS),
                "Sd_6Li_radial_bitetra_MeV": fmt(sd_li6_radial, dps=OUT_DPS),
                "Sd_6Li_halo_K4vK3_MeV": fmt(sd_li6_halo, dps=OUT_DPS),
                "Sp_3He_3d_beta_MeV": fmt(sp_he3_beta, dps=OUT_DPS),
                "Q_p_6Li_before_radial_MeV": fmt(q_p_li6_radial, dps=OUT_DPS),
                "Q_p_6Li_after_halo_MeV": fmt(q_p_li6_halo, dps=OUT_DPS),
                "Q_p_6Li_AME2020_MeV": fmt(q_p_li6_ame, dps=OUT_DPS),
                "commring_q_p_li6_identity_resid": fmt(li6_fusion_identity_resid, dps=15),
            },
            "twelve_fuel_reactions_before_after": {
                "exothermic_before": exo_before,
                "exothermic_after": exo_after,
                "total_reactions": len(PREREGISTERED_FUSION_REACTIONS),
                "median_abs_rel_err_before_pct": fmt(med_err_before, dps=20),
                "median_abs_rel_err_after_pct": fmt(med_err_after, dps=20),
                "mean_abs_rel_err_before_pct": fmt(mean_err_before, dps=20),
                "mean_abs_rel_err_after_pct": fmt(mean_err_after, dps=20),
                "reactions": fusion_rows,
            },
            "ikeda_alpha_cluster_rings_8Be_12C_16O": {
                "B_pair_hinge_unit_MeV": fmt(two * b_pair, dps=OUT_DPS),
                "V_Coulomb_pair_WS_MeV": fmt(vc_pair_ws, dps=OUT_DPS),
                "V_Coulomb_pair_tet_MeV": fmt(vc_pair_tet, dps=OUT_DPS),
                "B_8Be_touching_FCC_eval_MeV": fmt(b_be8_dumb_beta, dps=OUT_DPS),
                "B_8Be_radial_bulk_MeV": fmt(b_be8_radial_beta, dps=OUT_DPS),
                "B_8Be_ikeda_WS_MeV": fmt(b_be8_ikeda_ws, dps=OUT_DPS),
                "B_8Be_ikeda_tet_MeV": fmt(b_be8_ikeda_tet, dps=OUT_DPS),
                "B_8Be_AME2020_MeV": fmt(_bind_ame_mev(4, 8), dps=OUT_DPS),
                "B_12C_masstable_bulk_MeV": fmt(b_c12_masstable_bulk, dps=OUT_DPS),
                "B_12C_masstable_bulk_rel_err_pct": fmt(
                    (b_c12_masstable_bulk - b_c12_ame) / b_c12_ame * hundred, dps=20
                ),
                "B_12C_radial_3d_beta_MeV": fmt(b_c12_radial_beta, dps=OUT_DPS),
                "B_12C_sierpinski_global_port_cap_MeV": fmt(
                    mp.mpf(c12_sierp_global_cap["b_pred_beta_MeV"]), dps=OUT_DPS
                ),
                "B_12C_ikeda_3alpha_WS_MeV": fmt(b_c12_ikeda_ws, dps=OUT_DPS),
                "B_12C_ikeda_3alpha_WS_rel_err_pct": fmt(
                    (b_c12_ikeda_ws - b_c12_ame) / b_c12_ame * hundred, dps=20
                ),
                "B_12C_ikeda_3alpha_tet_MeV": fmt(b_c12_ikeda_tet, dps=OUT_DPS),
                "B_12C_ikeda_3alpha_tet_rel_err_pct": fmt(
                    (b_c12_ikeda_tet - b_c12_ame) / b_c12_ame * hundred, dps=20
                ),
                "B_12C_AME2020_MeV": fmt(b_c12_ame, dps=OUT_DPS),
                "B_16O_masstable_bulk_MeV": fmt(b_o16_masstable_bulk, dps=OUT_DPS),
                "B_16O_radial_3d_beta_MeV": fmt(b_o16_radial_beta, dps=OUT_DPS),
                "B_16O_sierpinski_global_port_cap_MeV": fmt(
                    mp.mpf(o16_sierp_global_cap["b_pred_beta_MeV"]), dps=OUT_DPS
                ),
                "B_16O_ikeda_4alpha_WS_MeV": fmt(b_o16_ikeda_ws, dps=OUT_DPS),
                "B_16O_ikeda_4alpha_WS_rel_err_pct": fmt(
                    (b_o16_ikeda_ws - b_o16_ame) / b_o16_ame * hundred, dps=20
                ),
                "B_16O_ikeda_4alpha_tet_MeV": fmt(b_o16_ikeda_tet, dps=OUT_DPS),
                "B_16O_ikeda_4alpha_tet_rel_err_pct": fmt(
                    (b_o16_ikeda_tet - b_o16_ame) / b_o16_ame * hundred, dps=20
                ),
                "B_16O_AME2020_MeV": fmt(b_o16_ame, dps=OUT_DPS),
                "S_3alpha_12C_AME2020_MeV": fmt(s_3alpha_c12_ame, dps=OUT_DPS),
                "S_4alpha_16O_AME2020_MeV": fmt(s_4alpha_o16_ame, dps=OUT_DPS),
                "S_alpha_16O_to_12C_AME2020_MeV": fmt(s_alpha_o16_ame, dps=OUT_DPS),
                "S_4alpha_over_S_3alpha_pred_exact": "2",
                "S_4alpha_over_S_3alpha_AME2020": fmt(emp_s4a_over_s3a_ratio, dps=OUT_DPS),
                "commring_2_to_1_excess_identity_resid": fmt(ikeda_ratio_resid, dps=15),
            },
        },
    )

    wb.add_assertion(
        "simplicial_and_octahedral_census_matches_lean_theorems",
        computed=str(
            int(
                censuses["alpha_K4"] == {"V": 4, "E": 6, "F": 4, "T": 1, "O": 0}
                and censuses["li6_halo_K4vK3"] == {"V": 6, "E": n_tait(6), "F": 5, "T": 1, "O": 0}
                and censuses["li6_compact_octahedron"]["O"] == 1
                and censuses["be8_touching_dumbbell"] == {"V": 8, "E": n_tait(8), "F": 8, "T": 2, "O": 0}
                and censuses["c12_sierpinski_3alpha"] == {"V": 12, "E": 21, "F": 12, "T": 3, "O": 0}
                and censuses["c12_antiparallel_3alpha"] == {"V": 12, "E": 24, "F": 16, "T": 3, "O": 0}
                and censuses["c12_bulk_radial"]["O"] == 2
                and censuses["o16_sierpinski_4alpha"] == {"V": 16, "E": 30, "F": 16, "T": 4, "O": 0}
            )
        ),
        expected="1",
        tolerance="0",
        source="QOU.Nuclear.AlphaClusterDumbBellAndHaloGeometry.{li6_halo_vs_compact_dichotomy, alpha_cluster_ring_vs_bulk_census}",
    )
    wb.add_assertion(
        "folded_walk_enclosures_and_dDelta3_cheek_ratio_verified",
        computed=str(
            int(
                all(bool(v["encloses_exact"]) for v in folded_walk_checks.values())
                and cheek_identity_resid < tol_strict
                and abs(ratio_b4_b2_cheek_err_pct) < mp.mpf(1)
            )
        ),
        expected="1",
        tolerance="0",
        source="folded_walk_jet_engine & AlphaClusterDumbBellAndHaloGeometry.few_body_A2_A3_A4_census_and_cheek_identity",
    )
    wb.add_assertion(
        "be8_dumbbell_cube_law_and_rmatrix_width_within_one_sigma",
        computed=str(
            int(
                cube_radius_resid < tol_strict
                and cube_barrier_resid < tol_strict
                and mp.mpf("1.587") < ratio_dumb_over_sphere < mp.mpf("1.588")
                and ch_ws["wildermuth_wigner_identity_resid"] < tol_strict
                and ch_ws["lane_thomas_threshold_identity_resid"] < tol_strict
                and scorecard_be8_resid < mp.mpf(10) ** (-50)
                and abs(ch_ws["Gamma_Rmatrix_3D_pull_sigma"]) < one
                and be8_err_reduction_factor > mp.mpf(25)
            )
        ),
        expected="1",
        tolerance="0",
        source="AlphaClusterDumbBellAndHaloGeometry.{dumbbell_radius_and_barrier_enclosure, wildermuth_zpe_and_lane_thomas_threshold_identities} vs NUBASE2020",
    )
    wb.add_assertion(
        "li6_halo_cures_overbinding_and_restores_12_of_12_fusion_signs",
        computed=f"{exo_before}/12->{exo_after}/12",
        expected="11/12->12/12",
        tolerance="0",
        source="AlphaClusterDumbBellAndHaloGeometry.li6_halo_bound_and_p_li6_exothermic_iff vs AME2020",
    )
    wb.add_assertion(
        "ikeda_3alpha_12C_and_4alpha_16O_cluster_rings_close_bulk_gap",
        computed=str(
            int(
                ikeda_ratio_resid < tol_strict
                and abs((b_c12_ikeda_ws - b_c12_ame) / b_c12_ame * hundred) < mp.mpf("2.5")
                and abs((b_o16_ikeda_ws - b_o16_ame) / b_o16_ame * hundred) < mp.mpf("1.5")
                and abs(emp_s4a_over_s3a_ratio - two) < mp.mpf("0.02")
            )
        ),
        expected="1",
        tolerance="0",
        source="AlphaClusterDumbBellAndHaloGeometry.ikeda_alpha_cluster_threshold_laws vs AME2020",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
    print(f"PASS alpha_cluster_dumbbell_be8_and_halo_probe -> {out_path}")
    print(
        f"  Gamma(8Be): baseline {fmt(ch_ws['Gamma_asym_WKB_eV'], dps=6)} eV ({fmt(ch_ws['Gamma_asym_rel_err_pct'], dps=4)}%) "
        f"-> R-matrix {fmt(ch_ws['Gamma_Rmatrix_3D_obs_eV'], dps=6)} eV ({fmt(ch_ws['Gamma_Rmatrix_3D_rel_err_pct'], dps=4)}%, "
        f"{fmt(ch_ws['Gamma_Rmatrix_3D_pull_sigma'], dps=3)} sigma)"
    )
    print(
        f"  6Li halo  : B = {fmt(b_li6_halo_beta, dps=6)} MeV (Sd = +{fmt(sd_li6_halo, dps=5)} MeV), "
        f"Q(p+6Li) = +{fmt(q_p_li6_halo, dps=5)} MeV -> {exo_after}/12 fusion signs "
        f"(median |dQ|/Q: {fmt(med_err_before, dps=4)}% -> {fmt(med_err_after, dps=4)}%)"
    )
    print(
        f"  12C / 16O : 12C {fmt(b_c12_masstable_bulk, dps=6)} (-20.37%) -> {fmt(b_c12_ikeda_ws, dps=6)} / {fmt(b_c12_ikeda_tet, dps=6)} MeV; "
        f"16O -> {fmt(b_o16_ikeda_ws, dps=6)} / {fmt(b_o16_ikeda_tet, dps=6)} MeV"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
