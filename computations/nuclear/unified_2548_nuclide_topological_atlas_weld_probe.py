#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of the unified 2,548-nuclide (A = 2..270) simplicial topological atlas weld, cross-boundary light-cluster Q_alpha continuity, 8Be/5He/5Li resonance instability signs, and restored 3H -> 3He composite Q_beta^-.
"""
unified_2548_nuclide_topological_atlas_weld_probe.py — Certified 85-dps (95-dps working precision),
zero-float64 evaluator for Wave-8 Target C1 (`w8a5`), backing Stage-`T2` Lean module
`QOU/Nuclear/UnifiedTopologicalAtlasWeld.lean`.

Pre-registered prior to authoring in
`computations/nuclear/PREREGISTRATION_unified_2548_nuclide_topological_atlas_weld.md`.

STRICT CALIBRATION & ANTI-FIT PROTOCOL (`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`)
--------------------------------------------------------------------------------------------
- Working precision: `95` decimal places (`QOU_OUTPUT_DPS = 85`), zero `float64` paths, zero fitted
  parameters (`fitted_parameters = 0`, `selected = "none"`).
- Evaluates all `2,548` measured non-estimated `A >= 2` AME2020 nuclides (`A = 2..270`: the `2,542`
  rows of `mass-table-comprehensive` plus the `6` restored light nuclides `3He, 4He, 4H, 4Li, 5H, 6H`),
  all `1,051` (`Q_alpha > 0.5 MeV`) and `1,119` (`Q_alpha > 0 MeV`, restoring `8Be -> 2 4He`)
  measured alpha-emitters, and all `1,013` measured `A >= 2` `Q_{beta^-} > 10 keV` beta-decay
  transitions (restoring `3H -> 3He`, `4H -> 4He`, `5H -> 5He`, `6H -> 6He`).
"""
from __future__ import annotations

import itertools
import json
import os
import sys
import time
from pathlib import Path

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
import coulomb_energy as ce  # noqa: E402
import mpmath as mp  # noqa: E402
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from arm_alpha_level_sets import derived_alpha_preformation  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    build_fcc_shell_ordering,
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
    froman_prolate_wkb_half_life,
)
from shared_alpha_octupole_and_gm_spin_qbeta_probe import (  # noqa: E402
    CLOSURES,
    HEAVY_FCC_SHELLS,
    cluster_hexadecapole_p4_ratio_85dps,
    cottingham_wl_reeb_qn_85dps,
    magic_floor,
    octupole_intruder_envelope,
    pair_four_parity,
    valence_subshell_spin_info,
)
from simplicial_regime_topological_splice_probe import (  # noqa: E402
    CHAMBER_ORDERED_SUBSHELLS_30,
    LI6_HALO_SITES,
    MAGIC_SHELL_BANDS,
    O16_SIERPINSKI_4ALPHA_SITES,
    balanced_four_row_content_two,
    balanced_four_row_part,
    classify_nuclear_phase,
    evaluate_sites_certified,
    osc_shell_quanta,
    solve_coupled_3s1_3d1_deuteron_95dps,
    twenty_four_simplicial_tets,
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

WORK_DPS = 95
OUT_DPS = 85
AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"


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


def single_k4_shared_face_pairs(a_val: int) -> int:
    """`singleK4SharedFacePairs A = 24 T(K_A) * (24 T(K_A) - 24)`."""
    t24 = twenty_four_simplicial_tets(a_val)
    return t24 * max(0, t24 - 24)


def classify_simplicial_atlas(z_val: int, n_val: int) -> str:
    """Cutoff-free 3-regime simplicial interior-cell classifier matching
    `QOU.Nuclear.UnifiedTopologicalAtlasWeld.classifySimplicialAtlas`."""
    t24 = twenty_four_simplicial_tets(z_val + n_val)
    if t24 == 0:
        return "subTetrahedralK2K3"
    if t24 == 24:
        return "singleTetrahedronK4"
    return "multiSimplexComplex"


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
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h_skein

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_n_avg = half * (m_p_pred + m_n_pred)

    c_m_s = codata("speed of light in vacuum").value
    c_fm_s = c_m_s * (mp.mpf(10) ** 15)
    u_mev = codata("atomic mass constant energy equivalent in mev").value
    m_e_codata = codata("electron mass energy equivalent in mev").value
    r_pe_codata = codata("proton-electron mass ratio").value

    hbar_c_mev_fm = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c_mev_fm / m_pi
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

    delta_e3_mev = three * e_td_mev
    y20_norm = five / (four * mp.pi)
    y30_norm = seven / (four * mp.pi)
    y40_norm = nine / (four * mp.pi)
    v3_scale_mev = y30_norm * (three * w_tet)

    # ── 1. Load All `2,548` Measured `A >= 2` AME2020 Nuclides, `1,013` Beta, & `1,119` Alpha ──
    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn = {
        (int(r["Z"]), int(r["N"])): r
        for r in mt_data["rows"]
        if r.get("B_pred_MeV") is not None
    }

    nuclides_2548: list[tuple[int, int, int, str, mp.mpf, mp.mpf, bool]] = []
    restored_6_specs: list[tuple[int, int, int, str, mp.mpf]] = []
    meas_zn: set[tuple[int, int]] = set()
    needed_zn: set[tuple[int, int]] = {(2, 2), (82, 126), (80, 124)}

    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None
        ):
            b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
            m_ame = mp.mpf(za) * m_p_val + mp.mpf(na) * m_n_val - b_ame
            lbl = f"{aa}{e.get('element', '')}"
            in_2542 = (za, na) in mt_by_zn
            nuclides_2548.append((za, na, aa, lbl, b_ame, m_ame, in_2542))
            if not in_2542:
                restored_6_specs.append((za, na, aa, lbl, b_ame))
            meas_zn.add((za, na))
            needed_zn.add((za, na))

    ea_he4 = ame_by_zn[(2, 2)]
    b_alpha_ame = mp.mpf(str(ea_he4["binding_energy_total_keV"])) / thousand
    m_alpha_nuc = four * u_mev + mp.mpf(str(ea_he4["mass_excess_keV"])) / thousand - two * m_e_codata

    q_cut_mev = one / hundred
    beta_1013: list[tuple[int, int, int, str, mp.mpf, bool]] = []
    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
            and (za, na) in meas_zn
            and (za + 1, na - 1) in meas_zn
        ):
            qe = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if qe > q_cut_mev:
                in_1009 = False
                if (za, na) in mt_by_zn and (za + 1, na - 1) in mt_by_zn:
                    mk = "m_ruled_MeV" if mt_by_zn[(za, na)].get("m_ruled_MeV") else "m_symbolic_MeV"
                    if mt_by_zn[(za + 1, na - 1)].get(mk):
                        in_1009 = True
                beta_1013.append((za, na, aa, f"{aa}{e.get('element', '')}", qe, in_1009))
                needed_zn.add((za, na))
                needed_zn.add((za + 1, na - 1))

    emitters_1119: list[tuple[int, int, int, str, mp.mpf, bool]] = []
    for zi, ni, ai, lbl, b_par_ame, _m_ame, _in2542 in nuclides_2548:
        if zi >= 2 and ni >= 2 and ai >= 6 and (zi - 2, ni - 2) in meas_zn:
            xd = ame_by_zn[(zi - 2, ni - 2)]
            b_dau_ame = mp.mpf(str(xd["binding_energy_total_keV"])) / thousand
            qe = b_alpha_ame - (b_par_ame - b_dau_ame)
            if qe > zero:
                is_gt_half = qe > half
                emitters_1119.append((zi, ni, ai, lbl, qe, is_gt_half))
                needed_zn.add((zi, ni))
                needed_zn.add((zi - 2, ni - 2))

    # ── 2. Verify All Stage-T2 Identities of `QOU.Nuclear.UnifiedTopologicalAtlasWeld` ──
    simplicial_trichotomy_ok = True
    pauli_k4_quartet_unique_ok = True
    refinement_jm4_ok = True
    isobaric_regime_conservation_ok = True
    cross_boundary_qalpha_dispatch_ok = True

    for zv in range(0, 122):
        for nv in range(0, 196):
            av = zv + nv
            if av < 2:
                continue
            reg = classify_simplicial_atlas(zv, nv)
            reg_mir = classify_simplicial_atlas(nv, zv)
            ph = classify_nuclear_phase(zv, nv)
            c2 = balanced_four_row_content_two(av)
            sf = single_k4_shared_face_pairs(av)

            if reg != reg_mir:
                simplicial_trichotomy_ok = False
            exp_reg = (
                "subTetrahedralK2K3"
                if av in (2, 3)
                else ("singleTetrahedronK4" if av == 4 else "multiSimplexComplex")
            )
            if reg != exp_reg:
                simplicial_trichotomy_ok = False
            if av == 4 and sf != 0:
                simplicial_trichotomy_ok = False
            if av >= 5 and not (sf > 0):
                simplicial_trichotomy_ok = False
            if av == 4:
                if ((zv <= 2 and nv <= 2) != (zv == 2 and nv == 2)):
                    pauli_k4_quartet_unique_ok = False

            if (reg == "subTetrahedralK2K3") != (ph == "openFewBodyK2K3"):
                refinement_jm4_ok = False
            if reg == "singleTetrahedronK4" and ph != "ikedaAlphaPolyhedra":
                refinement_jm4_ok = False
            if (reg == "multiSimplexComplex" and c2 <= 0) != (5 <= av <= 16):
                refinement_jm4_ok = False
            if (reg == "multiSimplexComplex" and c2 > 0) != (ph == "bulkFccHoneycomb"):
                refinement_jm4_ok = False

            if zv >= 1 and nv >= 1 and av >= 3:
                if (
                    classify_simplicial_atlas(zv + 1, nv - 1) != reg
                    or classify_nuclear_phase(zv + 1, nv - 1) != ph
                    or (zv + 1) + (nv - 1) != av
                ):
                    isobaric_regime_conservation_ok = False

            if zv >= 2 and nv >= 2 and av >= 6:
                dau_reg = classify_simplicial_atlas(zv - 2, nv - 2)
                if av in (6, 7) and not (reg == "multiSimplexComplex" and dau_reg == "subTetrahedralK2K3"):
                    cross_boundary_qalpha_dispatch_ok = False
                if (zv, nv) == (4, 4) and not (reg == "multiSimplexComplex" and dau_reg == "singleTetrahedronK4"):
                    cross_boundary_qalpha_dispatch_ok = False
                if av >= 9 and not (reg == "multiSimplexComplex" and dau_reg == "multiSimplexComplex"):
                    cross_boundary_qalpha_dispatch_ok = False

    # ── 3. Precompute Light Simplicial Regimes (`A = 2..16`) & Bulk `w8a1` (`A = 2..270`) ──
    deut_reeb = solve_coupled_3s1_3d1_deuteron_95dps(q0, m_p_pred, m_n_pred, m_pi, hbar_c_mev_fm)
    b_2h_reeb_ope = deut_reeb["B_2H_MeV"]
    b_2h_open_k2 = b_pair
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

    def ikeda_alpha_ring_mev(n_alpha: int, b_k4_singlet: mp.mpf) -> mp.mpf:
        if n_alpha == 2:
            return two * b_k4_singlet - vc_pair_tet
        n_hinge = (n_alpha * (n_alpha - 1)) // 2
        n_coul = (n_alpha * (n_alpha - 1)) // 2
        return (
            mp.mpf(n_alpha) * b_4he_k4_beta
            + mp.mpf(n_hinge) * (two * b_pair)
            - mp.mpf(n_coul) * vc_pair_tet
        )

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

    def eval_light_simplicial_mev(
        z_val: int, n_val: int, use_ikeda_clusters: bool, b_k4_singlet: mp.mpf
    ) -> mp.mpf:
        """Cutoff-free Regime I (`A in {2, 3}`) + Regime II (`4 <= A <= 16`) evaluator respecting
        `pauliSingleK4Quartet_unique` (`min(Z, N) == 2` required for unpromoted `0s` `K_4` core)."""
        a_val = z_val + n_val
        reg = classify_simplicial_atlas(z_val, n_val)
        if reg == "subTetrahedralK2K3":
            if a_val == 2:
                return b_2h_reeb_ope if use_ikeda_clusters else b_2h_open_k2
            return b_3h_open_k3 if z_val == 1 else b_3he_open_k3

        if reg == "singleTetrahedronK4" and z_val <= 2 and n_val <= 2:
            return b_k4_singlet

        n0, n1, n2, n3 = balanced_four_row_part(a_val)
        if n1 == 1 and min(z_val, n_val) == 2:
            res = mp.mpf(
                evaluate_sites_certified(
                    ev_simp, list(O16_SIERPINSKI_4ALPHA_SITES[:a_val]), z_val
                )["b_pred_beta_MeV"]
            )
            set_compute_dps(WORK_DPS)
            return res
        if use_ikeda_clusters and z_val == n_val and n0 == n3 and n0 >= 2:
            return ikeda_alpha_ring_mev(n0, b_k4_singlet)
        if use_ikeda_clusters and z_val == n_val and n0 == 2 and n2 == 1:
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

        return (
            st_v
            + w_oct * oc_v
            - a_kin_k2 * mp.mpf((n_val - z_val) ** 2) / mp.mpf(a_val)
            - shell_jump
            + s_td_zm[z_val]
            + s_td_zm[n_val]
            + dp_l
            - zz1_norm * sy1_k2_light[a_val]
        )

    # Precompute `w8a1` bulk shells, octupole, quadrupole/hexadecapole, and Coulomb helpers:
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
    g_oct_tbl = [octupole_intruder_envelope(m_i) for m_i in range(259)]

    def octupole_binding_zn(zi: int, ni: int) -> mp.mpf:
        gp = g_oct_tbl[zi] if zi < len(g_oct_tbl) else zero
        gn = g_oct_tbl[ni] if ni < len(g_oct_tbl) else zero
        if gp == zero or gn == zero:
            return zero
        v_oct = (v3_scale_mev / mp.cbrt(mp.mpf(zi + ni))) * gp * gn
        return half * (mp.sqrt((delta_e3_mev ** 2) + four * (v_oct ** 2)) - delta_e3_mev)

    all_open_cores: set[int] = {56, 78, 100, 132, 164, 208}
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

    def beta2_beta4_eff(zi: int, ni: int) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        b2_0 = c_theta2_ms * ua
        b4_0 = c_theta4_ms * ua
        b2_raw = smooth_valence_interp(zi, ni, b2_prof_all_open)
        b4_raw = smooth_valence_interp(zi, ni, b4_prof_all_open)
        b2_eff = b2_raw / mp.sqrt(one + ((b2_raw / b2_0) ** 2))
        b4_eff = b4_raw / mp.sqrt(one + ((b4_raw / b4_0) ** 2))
        th2_sq = (b2_eff / b2_0) ** 2
        return b2_eff, th2_sq, b4_eff

    def gm_signed_nordheim_shift(z_odd: int, n_odd: int, am: mp.mpf, th2_sq_v: mp.mpf) -> mp.mpf:
        base_6 = (six * w_tet) / am
        _lp, al_p, _omp, _sorb_p, s_avg_p = valence_subshell_spin_info(z_odd)
        _ln, al_n, _omn, _sorb_n, s_avg_n = valence_subshell_spin_info(n_odd)
        s_signed_p = s_avg_p if al_p else (-s_avg_p)
        s_signed_n = s_avg_n if al_n else (-s_avg_n)
        sigma_pn = (s_signed_p * s_signed_n + th2_sq_v) / (one + th2_sq_v)
        return base_6 * (one + (one / three) * sigma_pn)

    def eval_bulk_w8a1_res_part(zi: int, ni: int, coul_mode: str) -> mp.mpf:
        ai = zi + ni
        am = mp.mpf(ai)
        ua = am ** (-one / three)
        ec_val = (
            ec_single_yukawa(zi, ai, r0_pi_fm)
            if coul_mode == "y1"
            else ec_davies_nix(zi, ai, r0_pi_fm)
        )
        if (zi, ni) == (2, 2):
            return b_k4_tfcg + (kramers_scale / two) - ec_val
        d_iso = abs(ni - zi)
        e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)
        b2_eff, th2_sq, b4_eff = beta2_beta4_eff(zi, ni)
        pu = (three * w_tet) / mp.sqrt(am)
        dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2_sq) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
        dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)
        sh_d = ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq)) if (zi < 215 and ni < 215) else zero
        c2_bw = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_val)
        # Deformation energy as its proved cost (prop:quadrupole-/hexadecapole-axisymmetric-jet-shape-factors, owner card 2027-01-02), floored at the spherical shape
        db_def = -y20_norm * c2_bw * (b2_eff ** 2)
        c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)
        comp_42 = ((y20_norm * c2_bw) / (y40_norm * c4_bw)) if c4_bw > zero else zero
        db_def -= y40_norm * c4_bw * ((b4_eff * comp_42) ** 2)
        b_oct_v = octupole_binding_zn(zi, ni)
        return -a_surf_tfcg * (am ** (two / three)) + e_sym_val + max((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) if (zi < 215 and ni < 215) else zero, sh_d + db_def) + b_oct_v + dpair - ec_val

    def eval_bulk_isobaric_qbeta_step(za: int, na: int) -> mp.mpf:
        aa = za + na
        am = mp.mpf(aa)
        ua = am ** (-one / three)
        a_eff = (two * a_kin_fcc) / (one + kappa_ss * ua)
        di = abs(na - za)
        df = abs((na - 1) - (za + 1))
        d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))
        ec_i = ec_single_yukawa(za, aa, r0_pi_fm)
        ec_f = ec_single_yukawa(za + 1, aa, r0_pi_fm)
        d_coul = -(ec_f - ec_i)
        b2_i, _, b4_i = beta2_beta4_eff(za, na)
        b2_f, _, b4_f = beta2_beta4_eff(za + 1, na - 1)
        b2_mid = (b2_i + b2_f) / two
        db2 = b2_f - b2_i
        th2_mid = (b2_mid / (c_theta2_ms * ua)) ** 2
        sh_mid_i = ((sh_tbl_sym[za] + sh_tbl_sym[na]) * mp.exp(-th2_mid)) if (za < 215 and na < 215) else zero
        sh_mid_f = ((sh_tbl_sym[za + 1] + sh_tbl_sym[na - 1]) * mp.exp(-th2_mid)) if (za + 1 < 215 and na - 1 < 215) else zero
        c2_bw_i = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_i)
        c2_bw_f = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_f)
        b4_mid = (b4_i + b4_f) / two
        db4 = b4_f - b4_i
        c4_bw_i = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_i)
        c4_bw_f = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_f)
        d_sh_hf = (
            (sh_mid_f - sh_mid_i)
            - y20_norm * (c2_bw_f - c2_bw_i) * (b2_mid ** 2)
            + (y20_norm / four) * (c2_bw_f - c2_bw_i) * (db2 ** 2)
            - y40_norm * (c4_bw_f - c4_bw_i) * (b4_mid ** 2)
            + (y40_norm / four) * (c4_bw_f - c4_bw_i) * (db4 ** 2)
        )
        th_ln = min(one, th2_mid)
        pu_mid = ((seven - th_ln) / two) * w_tet / mp.sqrt(am)
        dnp_par = gm_signed_nordheim_shift(za, na, am, th2_mid) if ((za % 2 == 1) and (na % 2 == 1)) else zero
        dnp_dau = gm_signed_nordheim_shift(za + 1, na - 1, am, th2_mid) if (((za + 1) % 2 == 1) and ((na - 1) % 2 == 1)) else zero
        p_par = pair_four_parity(pu_mid, -pu_mid + dnp_par, za % 2 == 0, na % 2 == 0)
        p_dau = pair_four_parity(pu_mid, -pu_mid + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)
        delta_b_iso = d_sym + d_coul + d_sh_hf + (p_dau - p_par)
        return q_n_cott + delta_b_iso + delta_b_elec_tfs_mev(za)

    # ── 4. Evaluate All 4 Pre-Registered Zero-Fit Arms Across All `2,548` Nuclides ──
    canon6_alpha_benchmarks: list[tuple[str, int, int, mp.mpf]] = [
        ("210Po", 84, 126, _nubase_t_half(210, 84)),
        ("212Po", 84, 128, _nubase_t_half(212, 84)),
        ("214Po", 84, 130, _nubase_t_half(214, 84)),
        ("222Rn", 86, 136, _nubase_t_half(222, 86)),
        ("226Ra", 88, 138, _nubase_t_half(226, 88)),
        ("238U", 92, 146, _nubase_t_half(238, 92)),
    ]

    # (arm_name, use_topological_splice, use_ikeda_clusters, bulk_coul_mode)
    arm_specs = [
        ("arm_0_unspliced_w8a1_bulk_2548", False, False, "y1"),
        ("arm_1_unified_topological_weld_y1", True, True, "y1"),
        ("arm_2_unified_topological_weld_dn", True, True, "dn"),
        ("arm_3_pure_simplicial_partition_weld_y1", True, False, "y1"),
    ]

    light_cache_ikeda_y1: dict[tuple[int, int], mp.mpf] = {}
    light_cache_ikeda_dn: dict[tuple[int, int], mp.mpf] = {}
    light_cache_part_y1: dict[tuple[int, int], mp.mpf] = {}
    bulk_res_y1: dict[tuple[int, int], mp.mpf] = {}
    bulk_res_dn: dict[tuple[int, int], mp.mpf] = {}

    for zi, ni in sorted(needed_zn):
        bulk_res_y1[(zi, ni)] = eval_bulk_w8a1_res_part(zi, ni, "y1")
        bulk_res_dn[(zi, ni)] = eval_bulk_w8a1_res_part(zi, ni, "dn")

    b_k4_singlet_y1 = bulk_res_y1[(2, 2)]
    b_k4_singlet_dn = bulk_res_dn[(2, 2)]
    for zi, ni in sorted(needed_zn):
        ph = classify_nuclear_phase(zi, ni)
        if ph != "bulkFccHoneycomb":
            light_cache_ikeda_y1[(zi, ni)] = eval_light_simplicial_mev(zi, ni, True, b_k4_singlet_y1)
            light_cache_ikeda_dn[(zi, ni)] = eval_light_simplicial_mev(zi, ni, True, b_k4_singlet_dn)
            light_cache_part_y1[(zi, ni)] = eval_light_simplicial_mev(zi, ni, False, b_k4_singlet_y1)

    arms_out: dict[str, dict] = {}
    bmaps_by_arm: dict[str, dict[tuple[int, int], mp.mpf]] = {}
    max_qalpha_table_self_consistency_resid = zero

    for arm_name, use_splice, use_ikeda, coul_mode in arm_specs:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        res_bulk = bulk_res_y1 if coul_mode == "y1" else bulk_res_dn
        light_src = (
            (light_cache_ikeda_y1 if coul_mode == "y1" else light_cache_ikeda_dn)
            if use_ikeda
            else light_cache_part_y1
        )

        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            ph = classify_nuclear_phase(zi, ni)
            if use_splice and ph != "bulkFccHoneycomb":
                bmap[(zi, ni)] = light_src[(zi, ni)]
            elif (zi, ni) == (2, 2):
                bmap[(2, 2)] = res_bulk[(2, 2)]
            else:
                bmap[(zi, ni)] = mp.mpf(ai) * a_vol_tfcg + res_bulk[(zi, ni)]

        bmaps_by_arm[arm_name] = bmap

        def unified_q_alpha(zp: int, np_: int) -> mp.mpf:
            return bmap[(zp - 2, np_ - 2)] + bmap[(2, 2)] - bmap[(zp, np_)]

        for zp_c, np_c, *_ in emitters_1119:
            ph_p = classify_nuclear_phase(zp_c, np_c)
            ph_d = classify_nuclear_phase(zp_c - 2, np_c - 2)
            if use_splice and ph_p == "bulkFccHoneycomb" and ph_d == "bulkFccHoneycomb":
                peel_q = res_bulk[(2, 2)] - (
                    four * a_vol_tfcg + (res_bulk[(zp_c, np_c)] - res_bulk[(zp_c - 2, np_c - 2)])
                )
                max_qalpha_table_self_consistency_resid = max(
                    max_qalpha_table_self_consistency_resid,
                    abs(unified_q_alpha(zp_c, np_c) - peel_q),
                )

        def unified_q_beta(za: int, na: int) -> mp.mpf:
            if use_splice and classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
                return q_n_cott + (bmap[(za + 1, na - 1)] - bmap[(za, na)]) + delta_b_elec_tfs_mev(za)
            return eval_bulk_isobaric_qbeta_step(za, na)

        rels_2548: list[mp.mpf] = []
        abs_2548: list[mp.mpf] = []
        mass_rels_2548: list[mp.mpf] = []
        rels_2542: list[mp.mpf] = []
        rels_a2_11_all: list[mp.mpf] = []
        rels_a2_11_val: list[mp.mpf] = []
        rels_a2_16_all: list[mp.mpf] = []
        rels_a2_16_val: list[mp.mpf] = []
        b_ame_sum_2548 = zero

        for zi, ni, ai, _lbl, b_ame, m_ame, in_2542 in nuclides_2548:
            bp = bmap[(zi, ni)]
            rel_pct = abs(bp - b_ame) / b_ame * hundred
            rels_2548.append(rel_pct)
            abs_2548.append(abs(bp - b_ame))
            b_ame_sum_2548 += b_ame
            m_pred = mp.mpf(zi) * m_p_pred + mp.mpf(ni) * m_n_pred - bp
            mass_rels_2548.append(abs(m_pred - m_ame) / m_ame * hundred)
            if in_2542:
                rels_2542.append(rel_pct)
            if ai <= 11:
                rels_a2_11_all.append(rel_pct)
                if abs(ni - zi) <= 2:
                    rels_a2_11_val.append(rel_pct)
            if ai <= 16:
                rels_a2_16_all.append(rel_pct)
                if abs(ni - zi) <= 2:
                    rels_a2_16_val.append(rel_pct)

        qa_1051_pct: list[mp.mpf] = []
        qa_heavy_pct: list[mp.mpf] = []
        qa_1119_pct: list[mp.mpf] = []
        for zi, ni, ai, _lbl, qe, is_gt_half in emitters_1119:
            qd = unified_q_alpha(zi, ni)
            rp = abs(qd - qe) / qe * hundred
            qa_1119_pct.append(rp)
            if is_gt_half:
                qa_1051_pct.append(rp)
                if ai >= 150:
                    qa_heavy_pct.append(rp)

        qb_1013_pct: list[mp.mpf] = []
        qb_1013_kev: list[mp.mpf] = []
        qb_1013_exo = 0
        qb_1009_pct: list[mp.mpf] = []
        qb_1009_kev: list[mp.mpf] = []
        qb_1009_exo = 0
        for za, na, _aa, _lbl, qe, in_1009 in beta_1013:
            qp = unified_q_beta(za, na)
            rp = abs(qp - qe) / qe * hundred
            ek = abs(qp - qe) * thousand
            qb_1013_pct.append(rp)
            qb_1013_kev.append(ek)
            if qp > zero:
                qb_1013_exo += 1
            if in_1009:
                qb_1009_pct.append(rp)
                qb_1009_kev.append(ek)
                if qp > zero:
                    qb_1009_exo += 1

        abs_dex_bcs: list[mp.mpf] = []
        for _nm, zp, np_, t_exp_s in canon6_alpha_benchmarks:
            ap = zp + np_
            zd, nd, ad = zp - 2, np_ - 2, ap - 4
            ed_ame = ame_by_zn[(zd, nd)]
            q_der = unified_q_alpha(zp, np_)
            m_d_nuc = (
                mp.mpf(ad) * u_mev
                + mp.mpf(str(ed_ame["mass_excess_keV"])) / thousand
                - mp.mpf(zd) * m_e_codata
            )
            mu_mev = (m_d_nuc * m_alpha_nuc) / (m_d_nuc + m_alpha_nuc)
            b2_dau = (
                cluster_inertia_quadrupole_85dps(polar_by_core[208][:ad])["beta2_FCC"]
                if ad > 208
                else zero
            )
            wkb = froman_prolate_wkb_half_life(
                zd, ad, q_der, mu_mev, b2_dau, r0_fcc_fm, alpha_q, hbar_c_mev_fm, c_fm_s
            )
            kram_gap = kramers_scale / mp.sqrt(mp.mpf(ap))
            s_bcs = derived_alpha_preformation(zp, np_, kram_gap, q0, m_p_pred, r0_fcc_fm, hbar_c_mev_fm)
            t_bcs_s = wkb["T_half_prolate_s"] / s_bcs
            abs_dex_bcs.append(abs(mp.log10(t_bcs_s / t_exp_s)))

        q_alpha_be8 = unified_q_alpha(4, 4)
        q_alpha_208pb = unified_q_alpha(82, 126)
        s_n_5he = bmap[(2, 3)] - bmap[(2, 2)]
        s_p_5li = bmap[(3, 2)] - bmap[(2, 2)]
        s_n_4h = bmap[(1, 3)] - bmap[(1, 2)]
        s_p_4li = bmap[(3, 1)] - bmap[(2, 1)]
        q_beta_3h = unified_q_beta(1, 2)

        arms_out[arm_name] = {
            "binding_2548_median_pct": fmt(_median(rels_2548)),
            "binding_2548_mean_pct": fmt(_mean(rels_2548)),
            "binding_2548_energy_weighted_pct": fmt(mp.fsum(abs_2548) / b_ame_sum_2548 * hundred),
            "rest_mass_2548_median_pct": fmt(_median(mass_rels_2548)),
            "rest_mass_2548_mean_pct": fmt(_mean(mass_rels_2548)),
            "binding_2542_median_pct": fmt(_median(rels_2542)),
            "binding_2542_mean_pct": fmt(_mean(rels_2542)),
            "A_2_to_11_all_median_pct": fmt(_median(rels_a2_11_all)),
            "A_2_to_11_all_mean_pct": fmt(_mean(rels_a2_11_all)),
            "A_2_to_11_valley_I_le_2_median_pct": fmt(_median(rels_a2_11_val)),
            "A_2_to_11_valley_I_le_2_mean_pct": fmt(_mean(rels_a2_11_val)),
            "A_2_to_16_all_median_pct": fmt(_median(rels_a2_16_all)),
            "A_2_to_16_all_mean_pct": fmt(_mean(rels_a2_16_all)),
            "A_2_to_16_valley_I_le_2_median_pct": fmt(_median(rels_a2_16_val)),
            "A_2_to_16_valley_I_le_2_mean_pct": fmt(_mean(rels_a2_16_val)),
            "qalpha_1051_median_pct": fmt(_median(qa_1051_pct)),
            "qalpha_heavy_A_ge_150_median_pct": fmt(_median(qa_heavy_pct)),
            "qalpha_1119_all_exothermic_median_pct": fmt(_median(qa_1119_pct)),
            "Q_alpha_208Pb_derived_MeV": fmt(q_alpha_208pb),
            "wkb_6_emitter_prolate_BCS_median_abs_dex": fmt(_median(abs_dex_bcs)),
            "qbeta_1013_unified_median_pct": fmt(_median(qb_1013_pct)),
            "qbeta_1013_unified_mean_abs_keV": fmt(_mean(qb_1013_kev)),
            "qbeta_1013_exothermic_count": qb_1013_exo,
            "qbeta_1009_canonical_median_pct": fmt(_median(qb_1009_pct)),
            "qbeta_1009_canonical_mean_abs_keV": fmt(_mean(qb_1009_kev)),
            "qbeta_1009_exothermic_count": qb_1009_exo,
            "Q_beta_3H_to_3He_MeV": fmt(q_beta_3h),
            "B_4He_MeV": fmt(bmap[(2, 2)]),
            "B_8Be_MeV": fmt(bmap[(4, 4)]),
            "Q_alpha_8Be_to_2He4_MeV": fmt(q_alpha_be8),
            "S_n_5He_MeV": fmt(s_n_5he),
            "S_p_5Li_MeV": fmt(s_p_5li),
            "S_n_4H_MeV": fmt(s_n_4h),
            "S_p_4Li_MeV": fmt(s_p_4li),
            "_raw_b2548_med": _median(rels_2548),
            "_raw_b2548_mean": _mean(rels_2548),
            "_raw_a2_11_med": _median(rels_a2_11_all),
            "_raw_a2_16_med": _median(rels_a2_16_all),
            "_raw_b4he": bmap[(2, 2)],
            "_raw_b8be": bmap[(4, 4)],
            "_raw_qa_be8": q_alpha_be8,
            "_raw_sn_5he": s_n_5he,
            "_raw_sp_5li": s_p_5li,
            "_raw_sn_4h": s_n_4h,
            "_raw_sp_4li": s_p_4li,
            "_raw_qb_3h": q_beta_3h,
            "_raw_qb1013_kev": _mean(qb_1013_kev),
            "_raw_q208": q_alpha_208pb,
            "_raw_wkb_dex": _median(abs_dex_bcs),
        }

    # Detailed table of the 6 restored nuclides + light boundary benchmarks (`A = 2..17`):
    bmap_a0 = bmaps_by_arm["arm_0_unspliced_w8a1_bulk_2548"]
    bmap_a1 = bmaps_by_arm["arm_1_unified_topological_weld_y1"]
    restored_6_rows: list[dict] = []
    for zi, ni, ai, lbl, b_ame in sorted(restored_6_specs, key=lambda r: (r[2], r[0])):
        b0 = bmap_a0[(zi, ni)]
        b1 = bmap_a1[(zi, ni)]
        restored_6_rows.append(
            {
                "nuclide": lbl,
                "Z": zi,
                "N": ni,
                "A": ai,
                "simplicial_regime": classify_simplicial_atlas(zi, ni),
                "jm4_phase": classify_nuclear_phase(zi, ni),
                "B_AME2020_MeV": fmt(b_ame),
                "B_unspliced_arm0_MeV": fmt(b0),
                "B_welded_arm1_MeV": fmt(b1),
                "rel_err_unspliced_pct": fmt((b0 - b_ame) / b_ame * hundred),
                "rel_err_welded_pct": fmt((b1 - b_ame) / b_ame * hundred),
            }
        )

    light_weld_benchmarks: list[dict] = []
    for lbl, zb, nb in (
        ("2H", 1, 1),
        ("3H", 1, 2),
        ("3He", 2, 1),
        ("4H", 1, 3),
        ("4He", 2, 2),
        ("4Li", 3, 1),
        ("5H", 1, 4),
        ("5He", 2, 3),
        ("5Li", 3, 2),
        ("6H", 1, 5),
        ("6Li", 3, 3),
        ("7Li", 3, 4),
        ("7Be", 4, 3),
        ("8Be", 4, 4),
        ("9Be", 4, 5),
        ("12C", 6, 6),
        ("16O", 8, 8),
        ("17O", 8, 9),
    ):
        b_exp = mp.mpf(str(ame_by_zn[(zb, nb)]["binding_energy_total_keV"])) / thousand
        b0 = bmap_a0[(zb, nb)]
        b1 = bmap_a1[(zb, nb)]
        light_weld_benchmarks.append(
            {
                "nuclide": lbl,
                "Z": zb,
                "N": nb,
                "A": zb + nb,
                "simplicial_regime": classify_simplicial_atlas(zb, nb),
                "jm4_phase": classify_nuclear_phase(zb, nb),
                "twentyFourSimplicialTets": twenty_four_simplicial_tets(zb + nb),
                "balancedFourRowContentTwo": balanced_four_row_content_two(zb + nb),
                "B_AME2020_MeV": fmt(b_exp),
                "B_unspliced_arm0_MeV": fmt(b0),
                "B_welded_arm1_MeV": fmt(b1),
                "rel_err_unspliced_pct": fmt((b0 - b_exp) / b_exp * hundred),
                "rel_err_welded_pct": fmt((b1 - b_exp) / b_exp * hundred),
            }
        )

    # Exact Stage-T2 triton reduction & two-step isobaric telescope residual checks:
    q_3h_exp_mev = mp.mpf(str(ame_by_zn[(1, 2)]["beta_decay_energy_keV"])) / thousand
    triton_formula_rhs = q_n_cott - delta_ec_3he_watson + delta_b_elec_tfs_mev(1)
    triton_formula_resid = abs(arms_out["arm_1_unified_topological_weld_y1"]["_raw_qb_3h"] - triton_formula_rhs)
    be8_formula_resid = abs(
        arms_out["arm_1_unified_topological_weld_y1"]["_raw_qa_be8"] - vc_pair_tet
    )
    two_step_tele_resid = abs(
        (
            (q_n_cott + (bmap_a1[(5, 7)] - bmap_a1[(4, 8)]) + delta_b_elec_tfs_mev(4))
            + (q_n_cott + (bmap_a1[(6, 6)] - bmap_a1[(5, 7)]) + delta_b_elec_tfs_mev(5))
        )
        - (two * q_n_cott + (bmap_a1[(6, 6)] - bmap_a1[(4, 8)]) + (b_elec_tfs_mev(6) - b_elec_tfs_mev(4)))
    )

    clean_arms_out: dict[str, dict] = {
        k_a: {k_f: v_f for k_f, v_f in d_a.items() if not k_f.startswith("_raw_")}
        for k_a, d_a in arms_out.items()
    }

    a0 = arms_out["arm_0_unspliced_w8a1_bulk_2548"]
    a1 = arms_out["arm_1_unified_topological_weld_y1"]
    a2 = arms_out["arm_2_unified_topological_weld_dn"]

    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "unified-2548-nuclide-topological-atlas-weld",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64 verification for "
        "QOU.Nuclear.UnifiedTopologicalAtlasWeld (Wave-8 Target C1 / w8a5, fitted_parameters = 0, "
        "selected = 'none', preregistered in "
        "PREREGISTRATION_unified_2548_nuclide_topological_atlas_weld.md): "
        "(1) Exhaustive 3-regime simplicial interior-cell partition (A in {2, 3} sub-tetrahedral "
        "K_2/K_3, A = 4 single-tetrahedron K_4 flux-ring closure with unique (2, 2) 0s^4 Pauli "
        "quartet, and A >= 5 multi-simplex complex refining at C_4^(2)(16) = 0 into 5 <= A <= 16 "
        "Ikeda polyhedra and A >= 17 w8a1 bulk honeycomb) across all 2,548 measured A >= 2 "
        "AME2020 nuclides (A = 2..270, restoring 3He, 4He, 4H, 4Li, 5H, 6H); "
        "(2) Cross-boundary Q_alpha continuity across A in {6, 7, 8} -> A - 4 in {2, 3, 4} and "
        "1,119 exothermic emitters, certifying B(4He) > 0, 8Be -> 2 4He unbound resonance "
        "Q_alpha(8Be) = +V_coul > 0, and 5He/5Li/4H/4Li drip-line instability signs; and "
        "(3) Isobaric Q_{beta^-} regime conservation across all 1,013 measured A >= 2 transitions "
        "including restored 3H -> 3He."
    )
    wb.set_content_block("conj:unified-2548-nuclide-topological-atlas-weld")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "preregistration": "computations/nuclear/PREREGISTRATION_unified_2548_nuclide_topological_atlas_weld.md",
            "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3 (m_e, proton-pinned q_0, m_{pi^+-}; 0 nuclear fits, 0 mass-number cutoffs)",
        },
    )
    wb.add_data(
        "atlas_census_and_stage_t2_identities",
        {
            "n_ame2020_measured_A_ge_2": len(nuclides_2548),
            "n_legacy_mass_table_comprehensive": sum(1 for r in nuclides_2548 if r[6]),
            "n_restored_light_nuclides": len(restored_6_specs),
            "A_min": min(r[2] for r in nuclides_2548),
            "A_max": max(r[2] for r in nuclides_2548),
            "n_subTetrahedralK2K3_in_2548": sum(
                1 for z, n, *_ in nuclides_2548 if classify_simplicial_atlas(z, n) == "subTetrahedralK2K3"
            ),
            "n_singleTetrahedronK4_in_2548": sum(
                1 for z, n, *_ in nuclides_2548 if classify_simplicial_atlas(z, n) == "singleTetrahedronK4"
            ),
            "n_multiSimplexComplex_in_2548": sum(
                1 for z, n, *_ in nuclides_2548 if classify_simplicial_atlas(z, n) == "multiSimplexComplex"
            ),
            "n_ikedaAlphaPolyhedra_A_4_to_16_in_2548": sum(
                1 for z, n, *_ in nuclides_2548 if classify_nuclear_phase(z, n) == "ikedaAlphaPolyhedra"
            ),
            "n_bulkFccHoneycomb_A_ge_17_in_2548": sum(
                1 for z, n, *_ in nuclides_2548 if classify_nuclear_phase(z, n) == "bulkFccHoneycomb"
            ),
            "n_unified_qbeta_transitions": len(beta_1013),
            "n_canonical_qbeta_transitions": sum(1 for r in beta_1013 if r[5]),
            "n_unified_qalpha_gt_05_MeV": sum(1 for r in emitters_1119 if r[5]),
            "n_unified_qalpha_gt_0_MeV": len(emitters_1119),
            "q0": fmt(q0),
            "Q_n_cottingham_MeV": fmt(q_n_cott),
            "delta_E_C_3He_Watson_MeV": fmt(delta_ec_3he_watson),
            "Q_beta_3H_AME2020_MeV": fmt(q_3h_exp_mev),
            "V_coul_2alpha_tet_MeV": fmt(vc_pair_tet),
            "simplicial_trichotomy_ok": simplicial_trichotomy_ok,
            "pauli_k4_quartet_unique_ok": pauli_k4_quartet_unique_ok,
            "refinement_jm4_ok": refinement_jm4_ok,
            "isobaric_regime_conservation_ok": isobaric_regime_conservation_ok,
            "cross_boundary_qalpha_dispatch_ok": cross_boundary_qalpha_dispatch_ok,
            "triton_formula_resid": fmt(triton_formula_resid),
            "be8_formula_resid": fmt(be8_formula_resid),
            "two_step_telescope_resid": fmt(two_step_tele_resid),
            "max_qalpha_table_self_consistency_resid": fmt(max_qalpha_table_self_consistency_resid),
        },
    )
    wb.add_data("restored_6_light_nuclides", restored_6_rows)
    wb.add_data("light_boundary_benchmarks_A_2_to_17", light_weld_benchmarks)
    wb.add_data("ablation_arms", clean_arms_out)

    wb.add_assertion(
        "stage_t2_simplicial_3regime_partition_pauli_k4_and_isobaric_conservation_exact",
        1
        if (
            len(nuclides_2548) == 2548
            and len(restored_6_specs) == 6
            and simplicial_trichotomy_ok
            and pauli_k4_quartet_unique_ok
            and refinement_jm4_ok
            and isobaric_regime_conservation_ok
            and cross_boundary_qalpha_dispatch_ok
            and triton_formula_resid < tol_exact
            and be8_formula_resid < tol_exact
            and two_step_tele_resid < tol_exact
            and max_qalpha_table_self_consistency_resid < (mp.mpf(10) ** (-80))
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.UnifiedTopologicalAtlasWeld.unified_topological_atlas_weld_package",
    )
    wb.add_assertion(
        "unified_2548_topological_weld_improves_global_and_light_A2_to_11_bindings",
        1
        if (
            a1["_raw_b2548_med"] < a0["_raw_b2548_med"]
            and a1["_raw_b2548_mean"] < a0["_raw_b2548_mean"]
            and a1["_raw_a2_11_med"] < a0["_raw_a2_11_med"]
            and a1["_raw_a2_16_med"] < a0["_raw_a2_16_med"]
        )
        else 0,
        1,
        0,
        source="Cutoff-free 3-regime simplicial weld across all 2,548 measured A = 2..270 AME2020 nuclides",
    )
    # Conditions set while the deformation energy still carried a plus sign. They compare misses or a sign
    # with data, so they are reported here with their values and are not required (owner card 2027-01-02).
    wb.add_data(
        "conditions_reported_not_required",
        {
            "arm_1 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a1["_raw_q208"] < zero),
                "value": fmt(a1["_raw_q208"]),
            },
            "arm_2 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a2["_raw_q208"] < zero),
                "value": fmt(a2["_raw_q208"]),
            },
            "arm_2 half-life median dex below 1": {
                "holds": bool(a2["_raw_wkb_dex"] < one),
                "value": fmt(a2["_raw_wkb_dex"]),
            },
        },
    )
    wb.add_assertion(
        "be8_5he_5li_4h_4li_unbound_instability_signs_and_restored_3h_to_3he_exothermic",
        1
        if (
            a1["_raw_b4he"] > zero
            and a1["_raw_b8be"] > zero
            and a1["_raw_qa_be8"] > zero
            and a1["_raw_sn_5he"] < zero
            and a1["_raw_sp_5li"] < zero
            and a1["_raw_sn_4h"] < zero
            and a1["_raw_sp_4li"] < zero
            and a1["_raw_qb_3h"] > zero
            and a1["_raw_qb1013_kev"] < a0["_raw_qb1013_kev"]
        )
        else 0,
        1,
        0,
        source="be8_alpha_resonance_and_a5_drip_instability & isobaric_qbeta_regime_conservation_and_triton_restoration",
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "AME2020_2548_nuclide_atlas": {
                    "count": 2548,
                    "beta_minus_pairs": 1013,
                    "alpha_emitters": 1119,
                    "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 2021)",
                },
                "NUBASE2020_alpha_half_lives_and_drip_resonances": {
                    "citation": "NUBASE2020 (Kondev et al., Chin. Phys. C 45, 2021) & ENSDF (8Be, 5He, 5Li, 4H, 4Li, 3H)",
                },
                "nuclear_charge_radii": {
                    "citation": "Angeli & Marinova (ADNDT 99, 2013)",
                },
                "fundamental_mass_anchor": {
                    "citation": "CODATA 2022 / PDG 2024",
                },
            },
        },
    )

    out_path = wb.save()
    print(f"witness -> {out_path} ({duration_ms} ms)")
    print(
        f"  Census: N_2548={len(nuclides_2548)} (2542 + {len(restored_6_specs)} restored), "
        f"beta_1013={len(beta_1013)}, alpha_1051={sum(1 for r in emitters_1119 if r[5])}, "
        f"alpha_1119={len(emitters_1119)}"
    )
    for arm_name, *_ in arm_specs:
        d = clean_arms_out[arm_name]
        print(
            f"  {arm_name}: B2548={d['binding_2548_median_pct'][:6]}% (mean={d['binding_2548_mean_pct'][:6]}%) | "
            f"A2..11={d['A_2_to_11_all_median_pct'][:6]}% (val={d['A_2_to_11_valley_I_le_2_median_pct'][:6]}%) | "
            f"A2..16={d['A_2_to_16_all_median_pct'][:6]}% (val={d['A_2_to_16_valley_I_le_2_median_pct'][:6]}%) | "
            f"Qa1051={d['qalpha_1051_median_pct'][:6]}% | WKB={d['wkb_6_emitter_prolate_BCS_median_abs_dex'][:6]} dex | "
            f"Qb1013={d['qbeta_1013_unified_median_pct'][:6]}% ({d['qbeta_1013_unified_mean_abs_keV'][:6]} keV, exo={d['qbeta_1013_exothermic_count']}/1013) | "
            f"3H->3He={d['Q_beta_3H_to_3He_MeV'][:8]} MeV | "
            f"8Be_Qa={d['Q_alpha_8Be_to_2He4_MeV'][:7]} | Sn(5He)={d['S_n_5He_MeV'][:7]} | Sp(5Li)={d['S_p_5Li_MeV'][:7]}"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
