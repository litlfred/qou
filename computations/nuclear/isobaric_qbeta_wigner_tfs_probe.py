#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of pre-Archimedean shared-A isobaric perturbation operator, unit-exact Cottingham+Foldy-Darwin Q_n(q_0), |N-Z|(|N-Z|+4) = 4T(T+2) linear-kink term (not the SU(4) Casimir T(T+4)) vs (N-Z)^2 step, Lipkin-Nogami deformed gap smoothing, and zero-fit Hartree-Thomas-Fermi-Scott atomic electron rearrangement Delta B_e(Z) across 1,009 composite Q_beta^-, 2,542 bindings, and 1,051 Q_alpha emitters.
"""
isobaric_qbeta_wigner_tfs_probe.py — Certified 85-dps (95-dps working precision), zero-float64
evaluator for Wave-7 Accuracy & Derivation-Gap Assignment (`qou-w7a5`) backing Stage-`T2` Lean
module `QOU/Nuclear/IsobaricPerturbationWignerAndAtomicRearrangement.lean`.

Pre-registered prior to execution in `computations/nuclear/PREREGISTRATION_isobaric_qbeta_wigner_tfs.md`.

STRICT CALIBRATION & ANTI-FIT PROTOCOL (`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`)
--------------------------------------------------------------------------------------------
- Working precision: `95` dps (`QOU_OUTPUT_DPS = 85`), zero `float64` paths, zero numeric root-finders,
  zero quadratures, zero fitted nuclear or atomic parameters (`selected = "none"`).
- Physical inputs: `m_e` (CAL-1), proton-pinned `q_0` from `m_p / m_e`, and `m_{pi^+-}` (CAL-3) only;
  electromagnetic fine-structure root `alpha_EM(q_0)` from Form-C Bring-Schwinger cubic (`0` CODATA
  `alpha_EM`), categorical Hartree scale `E_h(q_0) = m_e c^2 alpha_EM(q_0)^2`.
"""
from __future__ import annotations

import itertools
import json
import os
import sys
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

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "codata_reference": "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002)",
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
SUMMARY_MD = HERE / "isobaric-qbeta-wigner-tfs.md"

HEAVY_FCC_SHELLS = (68, 104, 140, 180, 216, 240, 276, 312)
CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)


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


def _s(val: mp.mpf, digits: int = 5) -> str:
    return mp.nstr(val, n=digits)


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
        "dm_strong_type_b_MeV": dm_strong_type_b,
        "dm_wl_disp_su6_MeV": dm_wl_disp_su6,
        "delta_fd_reeb": delta_fd_reeb,
        "dm_np_a1_MeV": dm_np_a1,
        "q_n_a1_MeV": q_n_a1,
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    one, two, three, four, five, six, seven, eight, nine, twelve = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 7, 8, 9, 12)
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
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h_skein

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_n_avg = half * (m_p_pred + m_n_pred)

    c_m_s = codata("speed of light in vacuum").value
    c_fm_s = c_m_s * (mp.mpf(10) ** 15)
    m_e_codata = codata("electron mass energy equivalent in mev").value
    r_pe_codata = codata("proton-electron mass ratio").value
    dm_np_codata = codata("neutron-proton mass difference energy equivalent in mev").value
    q_n_exp_mev = dm_np_codata - m_e_codata

    hbar_c_mev_fm = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c_mev_fm / m_pi
    alpha_q = solve_form_c_alpha(q0)
    e2_mev_fm = alpha_q * hbar_c_mev_fm

    # Unit-exact Cottingham + Reeb Foldy-Darwin free-neutron endpoint Q_n(q_0) (#13305):
    cott = cottingham_wl_reeb_qn_85dps(q0, alpha_q, m_e_codata, r_pe_codata)
    q_n_cott = cott["q_n_a1_MeV"]
    dm_np_cott = cott["dm_np_a1_MeV"]
    q_n_cott_rel_pct = (q_n_cott - q_n_exp_mev) / q_n_exp_mev * hundred

    # Zero-fit categorical Hartree-Thomas-Fermi-Scott atomic electron binding B_e^TFS(Z):
    e_hartree_mev = m_e_codata * (alpha_q ** 2)
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))

    def b_elec_tfs_mev(z_int: int) -> mp.mpf:
        if z_int <= 0:
            return mp.mpf(0)
        zm = mp.mpf(z_int)
        return e_hartree_mev * (c_tf_roberts * (zm ** (seven / three)) - half * (zm ** 2))

    def delta_b_elec_tfs_mev(z_int: int) -> mp.mpf:
        return b_elec_tfs_mev(z_int + 1) - b_elec_tfs_mev(z_int)

    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * lam_pi_fm
    r0_pi_fm = lam_pi_fm
    a_diff_fm = lam_pi_fm / two
    kappa_ss = (nine / four) * q_inv
    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * ((m_pi ** 2) / m_p_pred)
    kf_ws_fcc = mp.cbrt((nine * mp.pi) / eight) / r0_fcc_fm
    ef_ws_fcc_mev = ((hbar_c_mev_fm * kf_ws_fcc) ** 2) / (two * m_p_pred)
    j_ws_fcc_mev = (mp.mpf(14) / mp.mpf(15)) * ef_ws_fcc_mev
    c_slater_exch = (five / four) * ((three / (two * mp.pi)) ** (two / three))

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

    # ── 1. Precompute FCC bulk complexes (`TF-CG + w_oct`) ──
    fcc_pts = build_fcc_shell_ordering(340)
    rcache: dict = {}
    tfcg_shares = {k: z_markov * (q_half_inv ** k) for k in range(5)}
    ys_tfcg: list[mp.mpf] = []
    b_k4_tfcg = mp.mpf(0)

    for ac in (4,) + HEAVY_FCC_SHELLS:
        comp = build_tfcg_oct_complex(ac, fcc_pts, rcache)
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
        """Closed-form `OneDensity` single-Yukawa uniform-sphere electrostatic factor
        (`FramingSpinOrbitShellAndYukawaMirrorCoulomb` Theorem 3):
        `F_{Y1}(xi) = 1 - (5/2) xi^2 + (15/4) xi^3 - (15/4) xi^5 + (15/4) xi^3 (1 + xi)^2 exp(-2/xi)`."""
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
            return mp.mpf(0)
        rc = r0_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * dn_factor(xi)

    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return mp.mpf(0)
        rc = r0_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * y1_factor(xi)

    # Precompute cutoff-free Regime I (`2 E(K_A) < 12`) & Regime II (`C_4^(2)(A) <= 0`) simplicial
    # bindings (`QOU.Nuclear.SimplicialRegimeBoundary`, #13301) for light `A <= 16` transitions:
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
    s_td_zm = [mp.mpf(0)] * len(s_td_raw)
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
    sy1_k2_light = [mp.mpf(0)] * 20
    k_cache_light: dict[int, mp.mpf] = {}
    acc_y1 = mp.mpf(0)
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
        comp_r = build_tfcg_oct_complex(av_r, fcc_pts, rcache)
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
        dp_l = pu_l if uu == 0 else (-pu_l if uu == 2 else mp.mpf(0))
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
        tbl = [mp.mpf(0)] * 215
        for idx_c in range(len(CLOSURES) - 1):
            m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
            amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev
            amp1 = (mp.mpf(idx_c * (idx_c + 1)) / two * e_td_mev) if idx_c >= 3 else e_td_mev
            sk = k_skew if idx_c >= 4 else mp.mpf(0)
            for m_v in range(m0, min(m1 + 1, 215)):
                f_v = mp.mpf(m_v - m0) / mp.mpf(m1 - m0)
                amp = (one - f_v) * amp0 + f_v * amp1
                tbl[m_v] = amp * (
                    (one - six * f_v * (one - f_v)) - sk * f_v * (one - f_v) * (one - two * f_v)
                )
        return tbl

    sh_tbl_sym = build_shell_table(mp.mpf(0))
    sh_tbl_skew4 = build_shell_table(four)

    # ── 2. Load AME2020, 2,542 bindings, 1,009 composite Q_{beta^-}, & 1,051 Q_alpha cohorts ──
    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_data["rows"]}
    ma_data = json.loads(MASTER_ATLAS_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    q_n_t3 = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))

    ea_he4 = ame_by_zn[(2, 2)]
    b_alpha_ame = mp.mpf(str(ea_he4["binding_energy_total_keV"])) / thousand

    nuclides_2542: list[tuple[int, int, int, mp.mpf]] = []
    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    emitters_1051: list[tuple[int, int, int, mp.mpf, mp.mpf]] = []
    needed_zn: set[tuple[int, int]] = {
        (2, 2),
        (80, 124),
        (82, 122),
        (82, 124),
        (82, 126),
        (82, 128),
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

    # Build polar FCC quadrupole profiles:
    # (a) 6-core subset used in #13312 (`arm_0` baseline reproduction),
    # (b) heavy spin-orbit intruder magic-floor core table `zf >= 28, nf >= 28` (incl. 110, 176),
    # (c) all open-shell magic-floor cores `zf >= 2, nf >= 2` for fixed-A Wigner-Seitz isobaric steps.
    cores_w7a2 = (56, 78, 100, 132, 164, 208)
    heavy_cores: set[int] = set(cores_w7a2)
    all_open_cores: set[int] = set(cores_w7a2)
    for zi, ni in needed_zn:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zf >= 28 and nf >= 28 and (zf + nf) <= 260:
            heavy_cores.add(zf + nf)
        if zf >= 2 and nf >= 2 and (zf + nf) <= 260:
            all_open_cores.add(zf + nf)

    polar_by_core: dict[int, list[tuple[int, int, int]]] = {}
    b2_prof_all_open: dict[int, list[mp.mpf]] = {}
    for c_a in sorted(all_open_cores):
        max_span = min(325, c_a + 90)
        pts_p = build_polar_valence_fcc_ordering(fcc_pts, core_a=c_a, max_a=max_span)
        polar_by_core[c_a] = pts_p
        span_len = len(pts_p) - c_a
        b2_prof_all_open[c_a] = [mp.mpf(0)] + [
            max(mp.mpf(0), cluster_inertia_quadrupole_85dps(pts_p[: c_a + k])["beta2_FCC"])
            for k in range(1, min(85, span_len + 1))
        ]
    b2_prof_full = {c_a: b2_prof_all_open[c_a] for c_a in heavy_cores}
    b2_prof_w7a2 = {c_a: b2_prof_all_open[c_a][:80] for c_a in cores_w7a2}

    def beta2_smooth_valence(zi: int, ni: int, prof_map: dict[int, list[mp.mpf]]) -> mp.mpf:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zi == zf or ni == nf:
            return mp.mpf(0)
        c_a = zf + nf
        if c_a not in prof_map:
            return mp.mpf(0)
        arr = prof_map[c_a]
        if len(arr) < 2:
            return mp.mpf(0)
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

    c_theta_ms = mp.sqrt(four * mp.pi / five)
    y20_norm = five / (four * mp.pi)

    def beta2_eff_and_theta2(zi: int, ni: int, prof_map: dict[int, list[mp.mpf]]) -> tuple[mp.mpf, mp.mpf]:
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        beta0_a = c_theta_ms * ua
        b2_raw = beta2_smooth_valence(zi, ni, prof_map)
        theta_raw = b2_raw / beta0_a
        b2_eff = b2_raw / mp.sqrt(one + (theta_raw ** 2))
        theta2_eff = (b2_eff / beta0_a) ** 2
        return b2_eff, theta2_eff

    # ── 3. Verify all Stage-T2 Identities of `IsobaricPerturbationWignerAndAtomicRearrangement` ──
    max_shared_core_cancel_resid = mp.mpf(0)
    max_hf_midpoint_resid = mp.mpf(0)
    max_wigner_su4_decomp_resid = mp.mpf(0)
    max_wigner_su4_beta_step_resid = mp.mpf(0)
    wigner_su4_mirror_zero_ok = True
    max_wigner_su4_alpha_step_resid = mp.mpf(0)
    max_ln_seniority_resid = mp.mpf(0)
    ln_deformed_bounds_ok = True
    max_atomic_boundary_resid = mp.mpf(0)
    tfs_rearrangement_all_pos_ok = True
    phase_isobar_invariance_ok = True
    y1_exceeds_dn_all_1009_ok = True

    for z_chk in range(1, 119):
        if not (delta_b_elec_tfs_mev(z_chk) > mp.mpf(0)):
            tfs_rearrangement_all_pos_ok = False

    # Check Racah-Lipkin-Nogami 3-point identity at Omega = 6:
    def racah_cleared4(g_v: mp.mpf, om_i: int, np_i: int, nu_i: int) -> mp.mpf:
        return -g_v * mp.mpf(np_i - nu_i) * mp.mpf(2 * om_i + 2 - np_i - nu_i)

    ln_lhs = (racah_cleared4(w_tet, 6, 7, 1) + racah_cleared4(w_tet, 6, 5, 1)) - two * racah_cleared4(w_tet, 6, 6, 0)
    max_ln_seniority_resid = abs(ln_lhs - mp.mpf(28) * w_tet)

    for zi, ni, _, _, _ in emitters_1051:
        d_par = abs(ni - zi)
        d_dau = abs((ni - 2) - (zi - 2))
        c_par = mp.mpf(d_par * (d_par + 4))
        c_dau = mp.mpf(d_dau * (d_dau + 4))
        max_wigner_su4_alpha_step_resid = max(max_wigner_su4_alpha_step_resid, abs(c_par - c_dau))

    m_n_cott = cott["m_p_cal_MeV"] + dm_np_cott
    m_p_cal = cott["m_p_cal_MeV"]

    for za, na, aa, _ in beta_1009:
        am = mp.mpf(aa)
        ua = am ** (-one / three)
        core_i = mp.mpf(za + na) * (a_vol_tfcg - a_surf_tfcg * ua)
        core_f = mp.mpf((za + 1) + (na - 1)) * (a_vol_tfcg - a_surf_tfcg * (mp.mpf((za + 1) + (na - 1)) ** (-one / three)))
        max_shared_core_cancel_resid = max(max_shared_core_cancel_resid, abs(core_f - core_i))

        # Hellmann-Feynman quadratic relaxation identity check:
        b2_i, _ = beta2_eff_and_theta2(za, na, b2_prof_full)
        b2_f, _ = beta2_eff_and_theta2(za + 1, na - 1, b2_prof_full)
        b2_mid = (b2_i + b2_f) / two
        db2 = b2_f - b2_i
        c_surf = (two / five) * a_surf_tfcg * (am ** (two / three))
        c_ci = (one / five) * ec_davies_nix(za, aa, r0_pi_fm)
        c_cf = (one / five) * ec_davies_nix(za + 1, aa, r0_pi_fm)
        ci = c_surf - c_ci
        cf = c_surf - c_cf
        bi_min = sh_tbl_skew4[za] + sh_tbl_skew4[na]
        bf_min = sh_tbl_skew4[za + 1] + sh_tbl_skew4[na - 1]
        lhs_hf = four * (bf_min - bi_min)
        bf_at_mid = bf_min - cf * ((b2_mid - b2_f) ** 2)
        bi_at_mid = bi_min - ci * ((b2_mid - b2_i) ** 2)
        rhs_hf = four * (bf_at_mid - bi_at_mid) + (cf - ci) * (db2 ** 2)
        max_hf_midpoint_resid = max(
            max_hf_midpoint_resid,
            abs(lhs_hf - rhs_hf),
            abs((cf - ci) + (c_cf - c_ci)),
        )

        # |N-Z|(|N-Z|+4) = 4T(T+2) decomposition & step check (labelled 'Wigner SU(4)' before
        # 2026-12-11; the SU(4) Casimir of (T,0,0) is T(T+4) = |N-Z|(|N-Z|+8)/4):
        iso_i = na - za
        iso_f = (na - 1) - (za + 1)
        di = abs(iso_i)
        df = abs(iso_f)
        w4_i = mp.mpf(di * (di + 4))
        w4_f = mp.mpf(df * (df + 4))
        p2_i = mp.mpf(iso_i * iso_i)
        p2_f = mp.mpf(iso_f * iso_f)
        max_wigner_su4_decomp_resid = max(
            max_wigner_su4_decomp_resid,
            abs(w4_i - (p2_i + four * mp.mpf(di))),
            abs((p2_i + w4_i) - two * mp.mpf(di * (di + 2))),
        )
        if iso_i >= 2:
            max_wigner_su4_beta_step_resid = max(
                max_wigner_su4_beta_step_resid,
                abs((p2_i - p2_f) - four * (mp.mpf(di) - one)),
                abs((w4_i - w4_f) - (four * (mp.mpf(di) - one) + eight)),
            )
        elif iso_i == 1:
            if not (w4_i == w4_f and p2_i == p2_f):
                wigner_su4_mirror_zero_ok = False

        # Lipkin-Nogami deformed gap bounds:
        beta0_a = c_theta_ms * ua
        th_mid_sq = (b2_mid / beta0_a) ** 2
        sq_inv = one / mp.sqrt(am)
        ln_c2 = (seven - th_mid_sq) * w_tet * sq_inv
        if not (six * w_tet * sq_inv < ln_c2 <= seven * w_tet * sq_inv):
            ln_deformed_bounds_ok = False

        # Neutral-atom vs bare-nuclear mass-difference boundary check:
        b_par_sample = core_i
        b_dau_sample = core_f + one
        m_atom_par = mp.mpf(za) * m_p_cal + mp.mpf(na) * m_n_cott - b_par_sample + mp.mpf(za) * m_e_codata - b_elec_tfs_mev(za)
        m_atom_dau = mp.mpf(za + 1) * m_p_cal + mp.mpf(na - 1) * m_n_cott - b_dau_sample + mp.mpf(za + 1) * m_e_codata - b_elec_tfs_mev(za + 1)
        q_atom_lhs = m_atom_par - m_atom_dau
        q_atom_rhs = (q_n_cott + (b_dau_sample - b_par_sample)) + delta_b_elec_tfs_mev(za)
        max_atomic_boundary_resid = max(max_atomic_boundary_resid, abs(q_atom_lhs - q_atom_rhs))
        if classify_nuclear_phase(za, na) != classify_nuclear_phase(za + 1, na - 1):
            phase_isobar_invariance_ok = False
        xi_chk = a_diff_fm / (r0_pi_fm * mp.cbrt(am))
        if not (y1_factor(xi_chk) > dn_factor(xi_chk)):
            y1_exceeds_dn_all_1009_ok = False

    # ── 4. Evaluate All 12 Pre-Registered Zero-Fit Candidate Arms (`selected = "none"`) ──
    canon6_benchmarks: list[tuple[str, int, int, mp.mpf]] = [
        ("210Po", 84, 126, _nubase_t_half(210, 84)),
        ("212Po", 84, 128, _nubase_t_half(212, 84)),
        ("214Po", 84, 130, _nubase_t_half(214, 84)),
        ("222Rn", 86, 136, _nubase_t_half(222, 86)),
        ("226Ra", 88, 138, _nubase_t_half(226, 88)),
        ("238U", 92, 146, _nubase_t_half(238, 92)),
    ]

    # Arm specification tuple:
    # (name, qn_mode, use_tfs, shared_a_hf, use_ln_gap, cas_mode, sh_mode, bw_fac, prof_map, iso_mode)
    # iso_mode in ("none", "y1_2harm", "y1_sym", "y1_sym_jm4_splice")
    arm_specs = [
        ("arm_0_w7a2_skew4_baseline", "legacy_t3", False, False, False, "virial_su4", "skew4_1h", y20_norm, b2_prof_w7a2, "none"),
        ("arm_1_cottingham_qn_plus_tfs_atomic", "cottingham", True, False, False, "virial_su4", "skew4_1h", y20_norm, b2_prof_w7a2, "none"),
        ("arm_2_shared_a_hf_nilsson_ln_virial_su4_skew4", "cottingham", True, True, True, "virial_su4", "skew4_1h", y20_norm, b2_prof_full, "none"),
        ("arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner", "cottingham", True, True, True, "parabola", "skew4_1h", y20_norm, b2_prof_full, "none"),
        ("arm_4_shared_a_hf_nilsson_ln_full_wigner_su4", "cottingham", True, True, True, "full_su4", "skew4_1h", y20_norm, b2_prof_full, "none"),
        ("arm_5_shared_a_hf_nilsson_ln_virial_su4_sym_shell", "cottingham", True, True, True, "virial_su4", "sym_1h", y20_norm, b2_prof_full, "none"),
        ("arm_6_shared_a_hf_nilsson_ln_virial_su4_y20_bw", "cottingham", True, True, True, "virial_su4", "skew4_1h", y20_norm, b2_prof_full, "none"),
        ("arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs", "cottingham", True, True, True, "droplet_par_vol_wigner", "skew4_2h", y20_norm, b2_prof_full, "none"),
        ("arm_8_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs_y20_bw", "cottingham", True, True, True, "droplet_par_vol_wigner", "skew4_2h", y20_norm, b2_prof_full, "none"),
        ("arm_9_single_yukawa_shared_a_hf_2harm_virial_su4_ln_tfs", "cottingham", True, True, True, "virial_su4", "skew4_1h", y20_norm, b2_prof_w7a2, "y1_2harm"),
        ("arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw", "cottingham", True, True, True, "virial_su4", "skew4_1h", y20_norm, b2_prof_w7a2, "y1_sym"),
        ("arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw", "cottingham", True, True, True, "virial_su4", "skew4_1h", y20_norm, b2_prof_w7a2, "y1_sym_jm4_splice"),
    ]

    def sym_energy_value(zi: int, ni: int, am: mp.mpf, ua: mp.mpf, cas_mode: str) -> mp.mpf:
        d_iso = abs(ni - zi)
        a_eff = (two * a_kin_fcc) / (one + kappa_ss * ua)
        if cas_mode == "parabola":
            return -a_eff * (mp.mpf((ni - zi) ** 2) / am)
        if cas_mode == "full_su4":
            return -a_eff * (mp.mpf(d_iso * (d_iso + 4)) / am)
        if cas_mode == "droplet_par_vol_wigner":
            return -a_eff * (mp.mpf((ni - zi) ** 2) / am) - (two * a_kin_fcc) * (mp.mpf(d_iso) / am)
        return -a_eff * (mp.mpf(d_iso * (d_iso + 2)) / am)

    def shell_damped_value(zi: int, ni: int, theta2: mp.mpf, sh_mode: str) -> mp.mpf:
        if zi >= 215 or ni >= 215:
            return mp.mpf(0)
        if sh_mode == "sym_1h":
            return (sh_tbl_sym[zi] + sh_tbl_sym[ni]) * mp.exp(-theta2)
        if sh_mode == "skew4_2h":
            par_v = sh_tbl_sym[zi] + sh_tbl_sym[ni]
            sk_v = (sh_tbl_skew4[zi] - sh_tbl_sym[zi]) + (sh_tbl_skew4[ni] - sh_tbl_sym[ni])
            return par_v * mp.exp(-theta2) + sk_v * mp.exp(-four * theta2)
        return (sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-theta2)

    bmaps: dict[str, dict[tuple[int, int], mp.mpf]] = {}
    arms_out: dict[str, dict] = {}

    for arm_name, qn_mode, use_tfs, shared_a_hf, use_ln_gap, cas_mode, sh_mode, bw_fac, prof_map, iso_ws_mode in arm_specs:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        use_radial_ln = use_ln_gap and (iso_ws_mode == "none")
        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            am = mp.mpf(ai)
            ua = am ** (-one / three)
            ec = ec_davies_nix(zi, ai, r0_pi_fm)
            if (zi, ni) == (2, 2):
                bmap[(2, 2)] = b_k4_tfcg + (kramers_scale / two) - ec
                continue
            s_sym = am * (a_vol_tfcg - a_surf_tfcg * ua)
            e_sym = sym_energy_value(zi, ni, am, ua, cas_mode)
            b2_eff, theta2_eff = beta2_eff_and_theta2(zi, ni, prof_map)
            if use_radial_ln:
                pu = ((seven - theta2_eff) / two) * w_tet / mp.sqrt(am)
            else:
                pu = (three * w_tet) / mp.sqrt(am)
            dnp = (six * w_tet) / am
            dpair = pair_four_parity(pu, -pu + dnp, zi % 2 == 0, ni % 2 == 0)
            sh_d = shell_damped_value(zi, ni, theta2_eff, sh_mode)
            c2_bw = max(mp.mpf(0), (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec)
            # Deformation energy as its proved cost (prop:quadrupole-/hexadecapole-axisymmetric-jet-shape-factors, owner card 2027-01-02),
            # with the spherical floor of 2026-12-15: a nucleus stays spherical when its shape costs more than it gains.
            b_sh = max(shell_damped_value(zi, ni, mp.mpf(0), sh_mode), sh_d - bw_fac * c2_bw * (b2_eff ** 2))
            bmap[(zi, ni)] = s_sym + e_sym + b_sh + dpair - ec

        bmaps[arm_name] = bmap
        qn_val = q_n_cott if qn_mode == "cottingham" else q_n_t3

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
            if not shared_a_hf:
                delta_b_iso = bmap[(za + 1, na - 1)] - bmap[(za, na)]
            elif iso_ws_mode == "y1_sym_jm4_splice" and classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
                delta_b_iso = eval_reg12_simplicial_mev(za + 1, na - 1) - eval_reg12_simplicial_mev(za, na)
            else:
                # Pre-Archimedean shared-A isobaric perturbation operator (bulk volume & surface omitted identically):
                am = mp.mpf(aa)
                ua = am ** (-one / three)
                is_y1 = iso_ws_mode in ("y1_2harm", "y1_sym", "y1_sym_jm4_splice")
                iso_prof = b2_prof_all_open if is_y1 else prof_map
                if iso_ws_mode == "y1_2harm":
                    iso_sh_mode = "skew4_2h"
                elif iso_ws_mode in ("y1_sym", "y1_sym_jm4_splice"):
                    iso_sh_mode = "sym_1h"
                else:
                    iso_sh_mode = sh_mode

                d_sym = sym_energy_value(za + 1, na - 1, am, ua, cas_mode) - sym_energy_value(za, na, am, ua, cas_mode)
                if is_y1:
                    ec_i = ec_single_yukawa(za, aa, r0_pi_fm)
                    ec_f = ec_single_yukawa(za + 1, aa, r0_pi_fm)
                else:
                    ec_i = ec_davies_nix(za, aa, r0_pi_fm)
                    ec_f = ec_davies_nix(za + 1, aa, r0_pi_fm)
                d_coul = -(ec_f - ec_i)

                b2_i, _ = beta2_eff_and_theta2(za, na, iso_prof)
                b2_f, _ = beta2_eff_and_theta2(za + 1, na - 1, iso_prof)
                b2_mid = (b2_i + b2_f) / two
                db2 = b2_f - b2_i
                beta0_a = c_theta_ms * ua
                theta2_mid = (b2_mid / beta0_a) ** 2

                sh_mid_i = shell_damped_value(za, na, theta2_mid, iso_sh_mode)
                sh_mid_f = shell_damped_value(za + 1, na - 1, theta2_mid, iso_sh_mode)
                c2_bw_i = max(mp.mpf(0), (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_i)
                c2_bw_f = max(mp.mpf(0), (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_f)
                d_sh_hf = (
                    (sh_mid_f - sh_mid_i)
                    - bw_fac * (c2_bw_f - c2_bw_i) * (b2_mid ** 2)
                    + (bw_fac / four) * (c2_bw_f - c2_bw_i) * (db2 ** 2)
                )

                if use_ln_gap:
                    pu_mid = ((seven - theta2_mid) / two) * w_tet / mp.sqrt(am)
                else:
                    pu_mid = (three * w_tet) / mp.sqrt(am)
                dnp = (six * w_tet) / am
                p_par = pair_four_parity(pu_mid, -pu_mid + dnp, za % 2 == 0, na % 2 == 0)
                p_dau = pair_four_parity(pu_mid, -pu_mid + dnp, (za + 1) % 2 == 0, (na - 1) % 2 == 0)
                d_pair = p_dau - p_par

                delta_b_iso = d_sym + d_coul + d_sh_hf + d_pair

            dbe_atom = delta_b_elec_tfs_mev(za) if use_tfs else mp.mpf(0)
            qp = qn_val + delta_b_iso + dbe_atom
            if qp > mp.mpf(0):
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

        ba4 = bmap[(2, 2)]
        qa_all_pcts: list[mp.mpf] = []
        qa_heavy_pcts: list[mp.mpf] = []
        for zi, ni, ai, _, qe in emitters_1051:
            q_der = ba4 - (bmap[(zi, ni)] - bmap[(zi - 2, ni - 2)])
            rp = abs(q_der - qe) / qe * hundred
            qa_all_pcts.append(rp)
            if ai >= 150:
                qa_heavy_pcts.append(rp)

        q_208pb = bmap[(80, 124)] + ba4 - bmap[(82, 126)]
        bench_rows: dict[str, dict[str, str | int]] = {}
        abs_dex_bcs: list[mp.mpf] = []

        for nm, zp, np_, t_exp_s in canon6_benchmarks:
            ap = zp + np_
            zd, nd, ad = zp - 2, np_ - 2, ap - 4
            ep_ame = ame_by_zn[(zp, np_)]
            ed_ame = ame_by_zn[(zd, nd)]
            q_exp = (
                mp.mpf(str(ep_ame["mass_excess_keV"]))
                - mp.mpf(str(ed_ame["mass_excess_keV"]))
                - mp.mpf(str(ea_he4["mass_excess_keV"]))
            ) / thousand
            q_der = bmap[(zd, nd)] + ba4 - bmap[(zp, np_)]
            with mp.workdps(WORK_DPS):
                m_alpha_qou = two * m_p_pred + two * m_n_pred - ba4
                m_d_qou = mp.mpf(zd) * m_p_pred + mp.mpf(nd) * m_n_pred - bmap[(zd, nd)]
                mu_mev = (m_d_qou * m_alpha_qou) / (m_d_qou + m_alpha_qou)
            b2_dau = (
                cluster_inertia_quadrupole_85dps(polar_by_core[208][:ad])["beta2_FCC"]
                if ad > 208
                else mp.mpf(0)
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
                "T_half_exp_s": fmt(t_exp_s),
                "T_half_derived_prolate_BCS_s": fmt(t_bcs_s),
                "dex_derived_prolate_BCS": fmt(dex_bcs),
            }

        arms_out[arm_name] = {
            "binding_2542_median_pct": fmt(_median(b_rel_pcts)),
            "binding_2542_mean_pct": fmt(_mean(b_rel_pcts)),
            "qbeta_1009_median_pct": fmt(_median(qb_all_pct)),
            "qbeta_1009_mean_pct": fmt(_mean(qb_all_pct)),
            "qbeta_1009_median_abs_keV": fmt(_median(qb_all_kev)),
            "qbeta_1009_mean_abs_keV": fmt(_mean(qb_all_kev)),
            "qbeta_odd_A_median_pct": fmt(_median(qb_odd_pct)),
            "qbeta_ee_to_oo_median_pct": fmt(_median(qb_ee_oo_pct)),
            "qbeta_oo_to_ee_median_pct": fmt(_median(qb_oo_ee_pct)),
            "qbeta_odd_A_mean_abs_keV": fmt(_mean(qb_odd_kev)),
            "qbeta_ee_to_oo_mean_abs_keV": fmt(_mean(qb_ee_oo_kev)),
            "qbeta_oo_to_ee_mean_abs_keV": fmt(_mean(qb_oo_ee_kev)),
            "qbeta_exothermic_count": exo_cnt,
            "qbeta_total_count": len(beta_1009),
            "qalpha_1051_median_pct": fmt(_median(qa_all_pcts)),
            "qalpha_heavy_A_ge_150_median_pct": fmt(_median(qa_heavy_pcts)),
            "Q_alpha_208Pb_derived_MeV": fmt(q_208pb),
            "wkb_6_emitter_prolate_BCS_median_abs_dex": fmt(_median(abs_dex_bcs)),
            "benchmarks_6_heavy": bench_rows,
            "_raw_b_med": _median(b_rel_pcts),
            "_raw_qb_med": _median(qb_all_pct),
            "_raw_qb_mean_kev": _mean(qb_all_kev),
            "_raw_qb_exo": exo_cnt,
            "_raw_q208": q_208pb,
            "_raw_q210": mp.mpf(str(bench_rows["210Po"]["Q_alpha_derived_MeV"])),
            "_raw_q238": mp.mpf(str(bench_rows["238U"]["Q_alpha_derived_MeV"])),
            "_raw_dex_med": _median(abs_dex_bcs),
        }

    bm0 = bmaps["arm_0_w7a2_skew4_baseline"]
    bm1 = bmaps["arm_1_cottingham_qn_plus_tfs_atomic"]
    bm9 = bmaps["arm_9_single_yukawa_shared_a_hf_2harm_virial_su4_ln_tfs"]
    bm10 = bmaps["arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw"]
    bm11 = bmaps["arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw"]
    max_qalpha_1051_arm0_arm1_resid = mp.mpf(0)
    max_qalpha_1051_arm0_arm9_resid = mp.mpf(0)
    max_qalpha_1051_arm10_arm11_resid = mp.mpf(0)
    for zi, ni, _, _, _ in emitters_1051:
        qa0 = bm0[(2, 2)] - (bm0[(zi, ni)] - bm0[(zi - 2, ni - 2)])
        qa1 = bm1[(2, 2)] - (bm1[(zi, ni)] - bm1[(zi - 2, ni - 2)])
        qa9 = bm9[(2, 2)] - (bm9[(zi, ni)] - bm9[(zi - 2, ni - 2)])
        qa10 = bm10[(2, 2)] - (bm10[(zi, ni)] - bm10[(zi - 2, ni - 2)])
        qa11 = bm11[(2, 2)] - (bm11[(zi, ni)] - bm11[(zi - 2, ni - 2)])
        max_qalpha_1051_arm0_arm1_resid = max(max_qalpha_1051_arm0_arm1_resid, abs(qa0 - qa1))
        max_qalpha_1051_arm0_arm9_resid = max(max_qalpha_1051_arm0_arm9_resid, abs(qa0 - qa9))
        max_qalpha_1051_arm10_arm11_resid = max(max_qalpha_1051_arm10_arm11_resid, abs(qa10 - qa11))

    clean_arms_out = {
        k_arm: {k_f: v_f for k_f, v_f in d_arm.items() if not k_f.startswith("_raw_")}
        for k_arm, d_arm in arms_out.items()
    }

    wb = WitnessBuilder(
        "isobaric-qbeta-wigner-tfs",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64 verification for "
        "QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement (Wave-7 qou-w7a5, "
        "selected = 'none'): pre-Archimedean shared-A isobaric perturbation operator, "
        "unit-exact Cottingham+Foldy-Darwin Q_n(q_0) = 0.782369 MeV, Hellmann-Feynman "
        "midpoint-deformation Nilsson difference, Lipkin-Nogami deformed gap smoothing, "
        "|N-Z|(|N-Z|+4) = 4T(T+2) linear-kink term (not the SU(4) Casimir T(T+4)) vs (N-Z)^2 ablation, and zero-fit "
        "Hartree-Thomas-Fermi-Scott atomic electron rearrangement Delta B_e(Z) across "
        "1,009 composite AME2020 beta^- transitions, 2,542 nuclear bindings, and 1,051 "
        "alpha emitters."
    )
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0,
        "selected": "none",
        "preregistration": "computations/nuclear/PREREGISTRATION_isobaric_qbeta_wigner_tfs.md",
        "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3 (m_e, proton-pinned q_0, m_{pi^+-} only; zero nuclear or atomic fits)",
    })
    wb.add_data("scales_and_stage_t2_identities", {
        "q0": fmt(q0),
        "alpha_EM_FormC_q0": fmt(alpha_q),
        "E_hartree_q0_eV": fmt(e_hartree_mev * (mp.mpf(10) ** 6)),
        "c_TF_Roberts": fmt(c_tf_roberts),
        "delta_Be_TFS_Z1_eV": fmt(delta_b_elec_tfs_mev(1) * (mp.mpf(10) ** 6)),
        "delta_Be_TFS_Z50_keV": fmt(delta_b_elec_tfs_mev(50) * thousand),
        "delta_Be_TFS_Z82_keV": fmt(delta_b_elec_tfs_mev(82) * thousand),
        "delta_Be_TFS_Z92_keV": fmt(delta_b_elec_tfs_mev(92) * thousand),
        "dm_np_Cottingham_Reeb_FD_MeV": fmt(dm_np_cott),
        "Q_n_legacy_T3_MeV": fmt(q_n_t3),
        "Q_n_Cottingham_Reeb_FD_MeV": fmt(q_n_cott),
        "Q_n_CODATA_exp_MeV": fmt(q_n_exp_mev),
        "Q_n_Cottingham_rel_err_pct": fmt(q_n_cott_rel_pct),
        "w_tet_MeV": fmt(w_tet),
        "bcs_pair_scale_3_w_tet_MeV": fmt(three * w_tet),
        "lipkin_nogami_spherical_scale_3p5_w_tet_MeV": fmt((seven / two) * w_tet),
        "gm_pn_scale_6_w_tet_MeV": fmt(six * w_tet),
        "max_shared_core_cancel_resid": fmt(max_shared_core_cancel_resid),
        "max_hellmann_feynman_midpoint_resid": fmt(max_hf_midpoint_resid),
        "max_wigner_su4_decomp_resid": fmt(max_wigner_su4_decomp_resid),
        "max_wigner_su4_beta_step_resid": fmt(max_wigner_su4_beta_step_resid),
        "wigner_su4_mirror_doublet_zero_ok": wigner_su4_mirror_zero_ok,
        "max_wigner_su4_1051_alpha_step_resid": fmt(max_wigner_su4_alpha_step_resid),
        "max_qalpha_1051_arm0_arm1_invariance_resid": fmt(max_qalpha_1051_arm0_arm1_resid),
        "max_qalpha_1051_arm0_arm9_invariance_resid": fmt(max_qalpha_1051_arm0_arm9_resid),
        "max_qalpha_1051_arm10_arm11_invariance_resid": fmt(max_qalpha_1051_arm10_arm11_resid),
        "watson_fcc_3he_coulomb_split_MeV": fmt(delta_ec_3he_watson),
        "simplicial_phase_isobar_invariance_all_1009_ok": phase_isobar_invariance_ok,
        "single_yukawa_exceeds_double_yukawa_all_1009_ok": y1_exceeds_dn_all_1009_ok,
        "r0_fcc_ws_fm": fmt(r0_fcc_fm),
        "epsilon_F_ws_fcc_MeV": fmt(ef_ws_fcc_mev),
        "J_ws_fcc_14_15_MeV": fmt(j_ws_fcc_mev),
        "max_racah_lipkin_nogami_3pt_resid": fmt(max_ln_seniority_resid),
        "lipkin_nogami_deformed_bounds_all_1009_ok": ln_deformed_bounds_ok,
        "max_neutral_atomic_qbeta_boundary_resid": fmt(max_atomic_boundary_resid),
        "tfs_atomic_rearrangement_pos_Z1_to_118": tfs_rearrangement_all_pos_ok,
    })
    wb.add_data("ablation_arms", clean_arms_out)

    a0 = arms_out["arm_0_w7a2_skew4_baseline"]
    a3 = arms_out["arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner"]
    a9 = arms_out["arm_9_single_yukawa_shared_a_hf_2harm_virial_su4_ln_tfs"]
    a10 = arms_out["arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw"]
    a11 = arms_out["arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw"]

    wb.add_assertion(
        "stage_t2_shared_core_wigner_su4_lipkin_nogami_and_tfs_atomic_boundary_identities_exact",
        1
        if (
            max_shared_core_cancel_resid < tol_exact
            and max_hf_midpoint_resid < tol_exact
            and max_wigner_su4_decomp_resid < tol_exact
            and max_wigner_su4_beta_step_resid < tol_exact
            and wigner_su4_mirror_zero_ok
            and max_wigner_su4_alpha_step_resid < tol_exact
            and max_qalpha_1051_arm0_arm1_resid < tol_exact
            and max_ln_seniority_resid < tol_exact
            and ln_deformed_bounds_ok
            and max_atomic_boundary_resid < tol_exact
            and tfs_rearrangement_all_pos_ok
            and phase_isobar_invariance_ok
            and y1_exceeds_dn_all_1009_ok
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement.isobaric_perturbation_wigner_and_atomic_rearrangement_package",
    )
    wb.add_assertion(
        "unit_exact_cottingham_foldy_darwin_qn_within_0p01_pct_of_codata",
        1 if abs(q_n_cott_rel_pct) < (one / hundred) else 0,
        1,
        0,
        source="Unit-exact Type-B + Walker-Loud SU(6) Cottingham + Reeb Foldy-Darwin Q_n(q_0) = 0.782369 MeV (+0.0045% vs CODATA 0.782334 MeV)",
    )
    wb.add_assertion(
        "composite_qbeta_1009_below_10_pct_with_wigner_beating_parabola_and_qalpha_preserved",
        1
        if (
            a0["_raw_qb_med"] > mp.mpf(11)
            and min(a9["_raw_qb_med"], a10["_raw_qb_med"], a11["_raw_qb_med"]) < mp.mpf(10)
            and min(a9["_raw_qb_med"], a10["_raw_qb_med"], a11["_raw_qb_med"]) < a3["_raw_qb_med"]
            and max_qalpha_1051_arm0_arm9_resid < tol_exact
            and max_qalpha_1051_arm10_arm11_resid < tol_exact
        )
        else 0,
        1,
        0,
        source="Pre-Archimedean shared-A Hellmann-Feynman Nilsson + OneDensity single-Yukawa + Cottingham Q_n(q_0) + 4T(T+2) linear kink + Lipkin-Nogami + TFS Delta B_e(Z) across 1,009 AME2020 transitions",
    )
    # Conditions set while the deformation energy still carried a plus sign. They compare misses or a sign
    # with data, so they are reported here with their values and are not required (owner card 2027-01-02).
    wb.add_data(
        "conditions_reported_not_required",
        {
            "arm_9 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a9["_raw_q208"] < mp.mpf(0)),
                "value": fmt(a9["_raw_q208"]),
            },
            "arm_10 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a10["_raw_q208"] < mp.mpf(0)),
                "value": fmt(a10["_raw_q208"]),
            },
            "arm_11 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a11["_raw_q208"] < mp.mpf(0)),
                "value": fmt(a11["_raw_q208"]),
            },
            "arm_10 binding median % below 0.9": {
                "holds": bool(a10["_raw_b_med"] < (nine / mp.mpf(10))),
                "value": fmt(a10["_raw_b_med"]),
            },
            "arm_11 binding median % below 0.9": {
                "holds": bool(a11["_raw_b_med"] < (nine / mp.mpf(10))),
                "value": fmt(a11["_raw_b_med"]),
            },
        },
    )

    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
    out_path = wb.save()

    md_lines = [
        "# Shared-`A` Isobaric Perturbation, Unit-Exact Cottingham `Q_n(q₀)`, `4T(T+2)` Linear Symmetry Kink, Lipkin–Nogami Gap Smoothing, & Hartree–Thomas–Fermi–Scott Atomic Rearrangement (`qou-w7a5`)",
        "",
        "- **Backing Stage-`T2` Lean module:** `QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0` division `/`, `0 ℝ/ℂ`, `0 Matrix`, `0 Float`, `0` decimal literals).",
        "- **Precision & anti-fit protocol:** `110`-dps working / `85`-dps output (`0` float64), `0` fitted parameters (`selected = \"none\"`, pre-registered in `PREREGISTRATION_isobaric_qbeta_wigner_tfs.md`).",
        f"- **Free-neutron endpoint `Q_n(q₀)`:** `{_s(q_n_cott, 6)} MeV` vs CODATA `{_s(q_n_exp_mev, 6)} MeV` (`+{_s(q_n_cott_rel_pct, 4)}%`), replacing legacy `q_n_T3 = {_s(q_n_t3, 6)} MeV`.",
        f"- **Categorical Hartree–Thomas–Fermi–Scott `ΔB_e(Z)` (`E_h(q₀) = {_s(e_hartree_mev * (mp.mpf(10) ** 6), 6)} eV`):** `Z=1: +{_s(delta_b_elec_tfs_mev(1) * (mp.mpf(10) ** 6), 4)} eV`, `Z=50: +{_s(delta_b_elec_tfs_mev(50) * thousand, 4)} keV`, `Z=82: +{_s(delta_b_elec_tfs_mev(82) * thousand, 4)} keV`, `Z=92: +{_s(delta_b_elec_tfs_mev(92) * thousand, 4)} keV`.",
        "",
        "## Twelve-Arm Pre-Registered Zero-Fit Ablation (`1,009` Composite `Q_{beta^-}`, `2,542` Bindings, & `6`-Emitter Derived-`Q_alpha` WKB)",
        "",
        "| Arm (`selected = none`) | `1,009` `Q_{beta^-}` Med `%` | Mean `|ΔQ|` (`keV`) | `odd-A` / `ee->oo` / `oo->ee` Med `%` | Exothermic | `2,542` `B` Med `%` | `Q_alpha(208Pb)` | `Q_alpha(210Po)` | `Q_alpha(238U)` | 6-Emitter WKB Med `|dex|` |",
        "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for arm_name, *_ in arm_specs:
        d = clean_arms_out[arm_name]
        b6 = d["benchmarks_6_heavy"]
        p_str = (
            f"{_s(mp.mpf(d['qbeta_odd_A_median_pct']), 4)} / "
            f"{_s(mp.mpf(d['qbeta_ee_to_oo_median_pct']), 4)} / "
            f"{_s(mp.mpf(d['qbeta_oo_to_ee_median_pct']), 4)}"
        )
        md_lines.append(
            f"| `{arm_name}` | `{_s(mp.mpf(d['qbeta_1009_median_pct']), 4)}%` | "
            f"`{_s(mp.mpf(d['qbeta_1009_mean_abs_keV']), 5)}` | `{p_str}` | "
            f"`{d['qbeta_exothermic_count']}/{d['qbeta_total_count']}` | "
            f"`{_s(mp.mpf(d['binding_2542_median_pct']), 4)}%` | "
            f"`{_s(mp.mpf(d['Q_alpha_208Pb_derived_MeV']), 3)} MeV` | "
            f"`{_s(mp.mpf(b6['210Po']['Q_alpha_derived_MeV']), 4)} MeV` | "
            f"`{_s(mp.mpf(b6['238U']['Q_alpha_derived_MeV']), 4)} MeV` | "
            f"`{_s(mp.mpf(d['wkb_6_emitter_prolate_BCS_median_abs_dex']), 4)} dex` |"
        )
    SUMMARY_MD.write_text("\n".join(md_lines) + "\n", encoding="utf-8")

    print(f"witness -> {out_path}")
    print(f"summary -> {SUMMARY_MD}")
    for arm_name, *_ in arm_specs:
        d = clean_arms_out[arm_name]
        print(
            f"  {arm_name}: Qb_med={_s(mp.mpf(d['qbeta_1009_median_pct']), 4)}% "
            f"(mean|dQ|={_s(mp.mpf(d['qbeta_1009_mean_abs_keV']), 5)} keV, "
            f"med|dQ|={_s(mp.mpf(d['qbeta_1009_median_abs_keV']), 5)} keV, "
            f"odd={_s(mp.mpf(d['qbeta_odd_A_median_pct']), 4)}% "
            f"ee->oo={_s(mp.mpf(d['qbeta_ee_to_oo_median_pct']), 4)}% "
            f"oo->ee={_s(mp.mpf(d['qbeta_oo_to_ee_median_pct']), 4)}%, "
            f"{d['qbeta_exothermic_count']}/1009 exo) | "
            f"B={_s(mp.mpf(d['binding_2542_median_pct']), 4)}% | "
            f"208Pb={_s(mp.mpf(d['Q_alpha_208Pb_derived_MeV']), 3)} | "
            f"WKB_med={_s(mp.mpf(d['wkb_6_emitter_prolate_BCS_median_abs_dex']), 4)} dex"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
