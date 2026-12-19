#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of parameter-free Lipkin-Nogami particle-number projection, direct shared-core isobaric Hellmann-Feynman shape relaxation with Hartree-TFSD atomic electron rearrangement, and Pauli exterior pair-core blocking across 2,548 nuclear bindings, 1,013 / 1,009 composite Q_beta^- transitions, 1,051 Q_alpha emitters, and 6 trans-lead/actinide Froman+BCS WKB half-lives.
"""
lipkin_nogami_shared_core_qbeta_qalpha_probe.py — Certified 85-dps (95-dps working precision),
zero-float64 evaluator for ring-first Lean modules
`QOU/Nuclear/LipkinNogamiIsobaricAndAlphaDifference.lean` and
`QOU/StandardModel/NilssonThomasChamberAndIsotropicTotality.lean`.

Pre-registered prior to authoring in
`computations/nuclear/PREREGISTRATION_lipkin_nogami_shared_core_qbeta_qalpha.md`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL (`(Cal_e, Cal_q, Cal_pi)`, `selected = "none"`)
----------------------------------------------------------------------------------------
- Working precision: `95` decimal places (`QOU_OUTPUT_DPS = 85`), zero `float64` paths, zero
  numerical quadratures, zero numerical root-finder tokens, `fitted_parameters = 0`,
  `selected = "none"`.
- Calibration inputs: `Cal_e` (`m_e`), `Cal_q` (proton-pinned `q_0` from `m_p / m_e`), and
  `Cal_pi` (`m_{pi^+-}`) only. The Nilsson orbit-orbit coefficient uses the zero-fit `N43(b)+(d)`
  raw Thomas formula `D_Thomas(q_0) = (q_0 - 1) / (4 * q_0^2)` (retiring the rounded literature
  fit `11/500`). All AME2020 and NUBASE2020 measurements enter strictly at the post-prediction
  comparison boundary.
"""
from __future__ import annotations

import itertools
import json
import os
import sys
import time
from pathlib import Path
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
import coulomb_energy as ce  # noqa: E402
import mpmath as mp  # noqa: E402
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from bcs_alpha_preformation_probe import (  # noqa: E402
    solve_bcs_fermi_pair_amplitude,
    twice_nilsson_centroid,
)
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
    solve_form_b_alpha,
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


def nearest_magic_distance(m_val: int) -> int:
    return min(abs(m_val - c_m) for c_m in CLOSURES)


def species_four_parity_pairing(
    dp: mp.mpf, dn: mp.mpf, dgm: mp.mpf, z_even: bool, n_even: bool
) -> mp.mpf:
    """Species-resolved four-parity Lipkin-Nogami pairing `1/2 * twiceSpeciesPairing` matching
    `QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference.twiceSpeciesPairing`."""
    two = mp.mpf(2)
    if z_even and n_even:
        return (dp + dn) / two
    if z_even and (not n_even):
        return (dp - dn) / two
    if (not z_even) and n_even:
        return (dn - dp) / two
    return -(dp + dn) / two + dgm


def classify_simplicial_atlas(z_val: int, n_val: int) -> str:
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
    quarter = one / four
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
    alpha_q = solve_form_b_alpha(q0)
    e2_mev_fm = alpha_q * hbar_c_mev_fm

    cott = cottingham_wl_reeb_qn_85dps(q0, alpha_q, m_e_codata, r_pe_codata)
    q_n_cott = cott["q_n_a1_MeV"]
    # One neutron in the arm (owner card 2026-12-14, "Scored (C3) neutron everywhere"): the composite
    # Q_beta uses the scored neutron, the same m_n^pred as the rest masses, so the whole arm rests on
    # conj:decay-energy-scale (C3). The Cottingham Q_n is kept in the witness for comparison only.
    q_n_arm = m_n_pred - m_p_pred - m_e

    # Zero-fit Hartree-TFSD (Roberts-Dirac-Schwinger) neutral-atomic electron binding from w8a6:
    e_hartree_mev = m_e_codata * (alpha_q ** 2)
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))
    c_ds_tietz_schwinger = (mp.mpf(22) / (nine * (mp.pi ** 2))) * ((four / three) ** (one / three))

    def b_elec_tfsd_mev(z_int: int) -> mp.mpf:
        if z_int <= 0:
            return zero
        zm = mp.mpf(z_int)
        return e_hartree_mev * (
            c_tf_roberts * (zm ** (seven / three))
            - half * (zm ** 2)
            + c_ds_tietz_schwinger * (zm ** (five / three))
        )

    def delta_be_qbeta_tfsd_mev(z_int: int) -> mp.mpf:
        return b_elec_tfsd_mev(z_int + 1) - b_elec_tfsd_mev(z_int)

    def delta_be_qalpha_tfsd_mev(z_int: int) -> mp.mpf:
        return b_elec_tfsd_mev(z_int - 2) + b_elec_tfsd_mev(2) - b_elec_tfsd_mev(z_int)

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
    # Pairing scale, label only (owner card 2026-12-11, "A: relabel arm_4 row honestly"):
    #   shape: theorem on one shell -- quasi-spin seniority, Delta = G*Omega/2 at every filling
    #          (prop:quasi-spin-pairing-gap, Lean QOU.Nuclear.QuasiSpinSeniorityStaggering);
    #   strength G: a labelled reading, NOT derived -- the gap used below, (3/2) w_tet(q0)/sqrt(A), is the empirical
    #          1/sqrt(A) form with the model w_tet scale (docs/audits/2026-12-11-derived-pairing-gap.md).
    kramers_scale = (three * w_tet) / two

    delta_e3_mev = three * e_td_mev
    y20_norm = five / (four * mp.pi)
    y30_norm = seven / (four * mp.pi)
    y40_norm = nine / (four * mp.pi)
    v3_scale_mev = y30_norm * (three * w_tet)

    # ── 1. Verify All Stage-T2 Identities of `QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference` ──
    u_s = mp.mpf(3) / five
    v_s = four / five
    norm_resid = abs((u_s ** 2 + v_s ** 2) - one)
    comp_resid = abs((four * (u_s ** 2) * (v_s ** 2) + ((u_s ** 2 - v_s ** 2) ** 2)) - one)
    var_vec_val = four * two * (u_s ** 2) * (v_s ** 2) + four * five * ((half) ** 2) * (three / four)
    var_pos_ok = bool(var_vec_val > zero and norm_resid < tol_exact and comp_resid < tol_exact)

    om_t, n_t, g_t = mp.mpf(6), two, w_tet
    s1_t = om_t * (u_s ** 3) * v_s
    s2_t = om_t * (u_s ** 2) * (v_s ** 2)
    s3_t = om_t * u_s * (v_s ** 3)
    s4_t = om_t * (u_s ** 4) * (v_s ** 4)
    racah_s_resid = max(
        abs((s1_t * s3_t - s4_t) - ((s2_t ** 2) - s4_t)),
        abs(((s2_t ** 2) - s4_t) - om_t * (om_t - one) * (u_s ** 4) * (v_s ** 4)),
        abs(
            ((-g_t * (om_t * n_t * (om_t - n_t) + (n_t ** 2))) - g_t * n_t * (om_t - n_t))
            - (-om_t * (g_t * n_t * (om_t - n_t + one)))
        ),
    )

    # Sub-critical two-level magic-gap LN stabilization test (e_bcs > e_hf, yet e_ln < e_hf):
    e_hf_t = -ten
    e_bcs_sub_t = -ten + (one / ten)
    lam2_sub_t = quarter
    dnsq_sub_t = two
    e_ln_sub_t = e_bcs_sub_t - lam2_sub_t * dnsq_sub_t
    subcrit_ln_ok = bool(e_bcs_sub_t > e_hf_t and e_ln_sub_t < e_bcs_sub_t and e_ln_sub_t < e_hf_t)

    # Species-resolved 4-parity & quadratic midpoint / 4x-cleared shape-relaxation checks:
    dp_t, dn_t, dgm_t = mp.sqrt(two), mp.sqrt(three), one / five
    species_pair_resid = max(
        abs(
            (species_four_parity_pairing(dp_t, dn_t, dgm_t, False, True)
             - species_four_parity_pairing(dp_t, dn_t, dgm_t, True, False))
            - (dn_t - dp_t)
        ),
        abs(
            (species_four_parity_pairing(dp_t, dn_t, dgm_t, False, False)
             - species_four_parity_pairing(dp_t, dn_t, dgm_t, True, True))
            - (-(dp_t + dn_t - dgm_t))
        ),
    )

    c0_t, c1_t, c2_t = mp.sqrt(five), -mp.sqrt(seven), mp.sqrt(mp.mpf(11))
    bi_t, bf_t = one / seven, three / mp.mpf(11)
    ci_t, cf_t = mp.mpf(13) / three, mp.mpf(17) / four
    e_qf = c0_t + c1_t * bf_t + c2_t * (bf_t ** 2)
    e_qi = c0_t + c1_t * bi_t + c2_t * (bi_t ** 2)
    slope_mid = c1_t + c2_t * (bi_t + bf_t)
    vir_lhs4 = four * (cf_t * (bf_t ** 2) - ci_t * (bi_t ** 2))
    vir_rhs4 = (
        (cf_t - ci_t) * ((bi_t + bf_t) ** 2)
        + two * (ci_t + cf_t) * (bi_t + bf_t) * (bf_t - bi_t)
        + (cf_t - ci_t) * ((bf_t - bi_t) ** 2)
    )
    shape_relax_resid = max(abs((e_qf - e_qi) - slope_mid * (bf_t - bi_t)), abs(vir_lhs4 - vir_rhs4))

    # ── 2. Load All `2,548` Measured `A >= 2` AME2020 Nuclides, `1,013` Beta, & `1,051` Alpha ──
    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn = {
        (int(r["Z"]), int(r["N"])): r
        for r in mt_data["rows"]
        if r.get("B_pred_MeV") is not None
    }

    nuclides_2548: list[tuple[int, int, int, str, mp.mpf, mp.mpf, bool]] = []
    meas_zn: set[tuple[int, int]] = set()
    needed_zn: set[tuple[int, int]] = {
        (2, 2), (80, 124), (82, 122), (82, 124), (82, 126), (82, 128),
        (84, 126), (84, 128), (84, 130), (86, 136), (88, 138), (90, 142), (92, 146),
    }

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

    emitters_1051: list[tuple[int, int, int, str, mp.mpf]] = []
    for zi, ni, ai, lbl, b_par_ame, _m_ame, in_2542 in nuclides_2548:
        if zi >= 2 and ni >= 2 and ai >= 6 and in_2542 and (zi - 2, ni - 2) in mt_by_zn:
            xd = ame_by_zn.get((zi - 2, ni - 2))
            if (
                xd
                and not xd.get("binding_energy_per_A_estimated")
                and xd.get("binding_energy_per_A_keV") is not None
            ):
                b_dau_ame = mp.mpf(str(xd["binding_energy_total_keV"])) / thousand
                qe = b_alpha_ame - (b_par_ame - b_dau_ame)
                if qe > half:
                    emitters_1051.append((zi, ni, ai, lbl, qe))
                    needed_zn.add((zi, ni))
                    needed_zn.add((zi - 2, ni - 2))

    # ── 3. Zero-Fit Microscopic Lipkin-Nogami Solver on Lean-Proved `(1, C_K(q_0), D_Thomas(q_0) = (q_0-1)/(4 q_0^2))` Nilsson Spectrum ──
    hw_bm_pref = (five / four) * ((hbar_c_mev_fm ** 2) / (m_p_pred * (r0_fcc_fm ** 2))) * ((three / two) ** (one / three))
    c_kenyon_unit = rho_q1 * ((q0 - one) / two)
    # Zero-fit N43(b)+(d) raw-normalised Thomas orbit-orbit coefficient retiring N50 (11/500):
    d_nilsson_unit = (q0 - one) / (four * (q0 ** 2))

    # Precompute dimensionless spherical centroids & trace-zero Nilsson quadrupole splittings for all 98 Kramers doublets:
    unit_doublets_98: list[tuple[mp.mpf, mp.mpf, int, int]] = []
    s17_cache: dict = {}
    subshell_bounds_30: list[tuple[int, int, int]] = []
    subshell_centroids_30: list[tuple[int, int, mp.mpf]] = []
    cum_occ = 0
    rad_y20_pref = mp.sqrt(five / (four * mp.pi))
    for s_sub in CHAMBER_ORDERED_SUBSHELLS_30:
        n_osc, l_orb, aligned = s_sub
        deg = 2 if l_orb == 0 else (2 * l_orb + 2 if aligned else 2 * l_orb)
        om_k = deg // 2
        e0_unit = half * twice_nilsson_centroid(one, c_kenyon_unit, d_nilsson_unit, s_sub)
        sh_floor = magic_floor(cum_occ)
        subshell_bounds_30.append((cum_occ, cum_occ + deg, om_k))
        subshell_centroids_30.append((cum_occ, cum_occ + deg, e0_unit))
        for r_idx in range(om_k):
            if om_k <= 1:
                q_split_unit = zero
            else:
                num_q = mp.mpf(3 * ((2 * r_idx + 1) ** 2) - 4 * (om_k ** 2))
                den_q = mp.mpf(4 * (om_k ** 2) - 1)
                q_split_unit = (mp.mpf(n_osc) + three / two) * rad_y20_pref * (num_q / den_q)
                mode17 = os.environ.get("DN2M_S11_MODE", "ref")
                if mode17 in ("cg1", "qcg"):
                    from dn2m_qcg_rank2 import qcg_diag
                    j2x = 2 * om_k - 1
                    key17 = (j2x, mode17)
                    if key17 not in s17_cache:
                        cg1 = qcg_diag(j2x, 1)
                        cgq = cg1 if mode17 == "cg1" else qcg_diag(j2x, q0)
                        fcl = []
                        for k_v in range(j2x + 1):
                            m2 = j2x - 2 * k_v  # 2m
                            fcl.append((mp.mpf(3 * m2 * m2) - mp.mpf(4 * om_k * om_k)) / mp.mpf(4 * om_k * om_k - 1))
                        a_j = mp.fsum(a * b for a, b in zip(fcl, cg1)) / mp.fsum(b * b for b in cg1)
                        s17_cache[key17] = (a_j, cgq, cg1, fcl)
                    a_j, cgq, cg1, fcl = s17_cache[key17]
                    g_v = half * (cgq[om_k - 1 - r_idx] + cgq[om_k + r_idx])
                    q_split_unit = (mp.mpf(n_osc) + three / two) * rad_y20_pref * a_j * g_v
                    if j2x in (3, 13, 15) and r_idx == 0:
                        print("S17", mode17, "j2x", j2x, "A_j", mp.nstr(a_j, 6), "F/Fcl per |m|:",
                              [mp.nstr(a_j * half * (cgq[om_k - 1 - r] + cgq[om_k + r]) / fcl[om_k - 1 - r], 5)
                               for r in range(om_k)])
            unit_doublets_98.append((e0_unit, q_split_unit, om_k, sh_floor))
        cum_occ += deg

    # Verify 7/7 spherical magic closures [2, 8, 20, 28, 50, 82, 126] on (1, C_K(q_0), D_Thomas(q_0)):
    seven_magic_closures = (2, 8, 20, 28, 50, 82, 126)
    magic_7_gaps_unit: dict[str, str] = {}
    magic_7_chamber_ok = all(
        subshell_centroids_30[idx_s + 1][2] > subshell_centroids_30[idx_s][2]
        for idx_s in range(len(subshell_centroids_30) - 1)
    )
    for m_mag in seven_magic_closures:
        below_e = [e_u for _lo_u, hi_u, e_u in subshell_centroids_30 if hi_u <= m_mag]
        above_e = [e_u for lo_u, _hi_u, e_u in subshell_centroids_30 if lo_u >= m_mag]
        gap_u = min(above_e) - max(below_e)
        magic_7_gaps_unit[str(m_mag)] = fmt(gap_u)
        if gap_u <= zero:
            magic_7_chamber_ok = False

    def subshell_fermi_info(m_val: int) -> tuple[int, int, int]:
        for lo_c, hi_c, om_c in subshell_bounds_30:
            if lo_c < m_val <= hi_c:
                return lo_c, hi_c, om_c
        return 0, 2, 1

    # Precompute Strutinsky-smoothed spherical Lipkin-Nogami table on the `(1, C_K(q_0), D_Thomas(q_0) = (q_0-1)/(4 q_0^2))`
    # Mayer-Jensen spectrum (`10` deterministic Picard updates + `24` dyadic + `4` tangent steps,
    # `0` non-exact rootfinder tokens):
    a_ref_ln = mp.mpf(150)
    hw_ref_ln = hw_bm_pref * (a_ref_ln ** (-one / three))
    delta_bar_ref = (three * w_tet) / mp.sqrt(a_ref_ln)
    lvls_sph_98 = sorted(
        [(e0_u * hw_ref_ln, sh_fl, idx_orig) for idx_orig, (e0_u, _qs_u, _om_s, sh_fl) in enumerate(unit_doublets_98)],
        key=lambda t_v: (t_v[0], t_v[2]),
    )
    eps_sph_all = [t_v[0] for t_v in lvls_sph_98]
    sqrt_pi_hw = mp.sqrt(mp.pi) * hw_ref_ln
    tol_den_ln = mp.mpf(10) ** (-65)
    delta_floor_ref = delta_bar_ref * (mp.mpf(10) ** (-6))

    ln_unit_even_tbl: dict[int, dict[str, mp.mpf]] = {}
    for m_even in range(4, 192, 2):
        jf = m_even // 2
        mw = 10
        lo_idx = max(0, jf - mw)
        hi_idx = min(len(lvls_sph_98), jf + mw)
        win_lvls = lvls_sph_98[lo_idx:hi_idx]
        n_occ_win = jf - lo_idx
        k_win = len(win_lvls)
        n_target = mp.mpf(2 * n_occ_win)
        eps_w = [t_v[0] for t_v in win_lvls]
        ef_mid = half * (eps_w[n_occ_win - 1] + eps_w[n_occ_win])

        # Strutinsky Gaussian-smoothed Kramers level density g_tilde(ef_mid) at width gamma = hw_0^BM:
        g_tilde = mp.fsum(mp.exp(-(((e_v - ef_mid) / hw_ref_ln) ** 2)) for e_v in eps_sph_all) / sqrt_pi_hw
        d_tilde = one / g_tilde
        inv_g = mp.fsum(
            one / mp.sqrt((((mp.mpf(m_i) - half) * d_tilde) ** 2) + (delta_bar_ref ** 2))
            for m_i in range(1, mw + 1)
        )
        g_pair_ref = one / inv_g

        # Uniform Strutinsky ladder LN reference gap at spacing d_tilde:
        eps_unif = [(mp.mpf(i_w - n_occ_win) + half) * d_tilde for i_w in range(k_win)]
        dc_u = delta_bar_ref
        l2_u = g_pair_ref / eight
        v2_u = [one if i_w < n_occ_win else zero for i_w in range(k_win)]
        for _ in range(8):
            te_u = [eps_unif[i_w] + four * l2_u * v2_u[i_w] for i_w in range(k_win)]
            l1_u = half * (te_u[n_occ_win - 1] + te_u[n_occ_win])
            s1_u = s2_u = s3_u = s4_u = uvs_u = zero
            d2_u = dc_u ** 2
            for i_w, x_u in enumerate(te_u):
                de_u = x_u - l1_u
                ek_u = mp.sqrt((de_u ** 2) + d2_u)
                vk2_u = half * (one - de_u / ek_u)
                uk2_u = half * (one + de_u / ek_u)
                uvk_u = dc_u / (two * ek_u)
                v2_u[i_w] = vk2_u
                u2v2_u = uk2_u * vk2_u
                uvs_u += uvk_u
                s2_u += u2v2_u
                s4_u += u2v2_u * u2v2_u
                s1_u += uk2_u * uvk_u
                s3_u += vk2_u * uvk_u
            den_u = (s2_u ** 2) - s4_u
            if den_u > tol_den_ln:
                l2_un = max(zero, min(g_pair_ref / four, (g_pair_ref / four) * (s1_u * s3_u - s4_u) / den_u))
            else:
                l2_un = zero
            l2_u = half * (l2_u + l2_un)
            dc_u = half * (dc_u + g_pair_ref * uvs_u)
        deff_unif = dc_u + two * l2_u

        # Actual discrete Mayer-Jensen Kramers spectrum LN solution:
        delta_cur = delta_bar_ref
        lam2_cur = g_pair_ref / eight
        v2_vec = [one if i_w < n_occ_win else zero for i_w in range(k_win)]
        lam1_cur = ef_mid
        s2_m = zero
        for step_outer in range(10):
            teps = [eps_w[i_w] + four * lam2_cur * v2_vec[i_w] for i_w in range(k_win)]
            if step_outer == 0:
                lo_mu = teps[0] - mp.mpf(30) * delta_bar_ref
                hi_mu = teps[-1] + mp.mpf(30) * delta_bar_ref
                for _ in range(24):
                    mid_mu = half * (lo_mu + hi_mu)
                    n_sum = mp.fsum(
                        one - (te - mid_mu) / mp.sqrt(((te - mid_mu) ** 2) + (delta_cur ** 2))
                        for te in teps
                    )
                    if n_sum < n_target:
                        lo_mu = mid_mu
                    else:
                        hi_mu = mid_mu
                lam1_cur = half * (lo_mu + hi_mu)
            for _ in range(4):
                n_sum = zero
                dn_dmu = zero
                d2 = delta_cur ** 2
                for te in teps:
                    d_e = te - lam1_cur
                    ek = mp.sqrt((d_e ** 2) + d2)
                    n_sum += one - d_e / ek
                    dn_dmu += d2 / (ek ** 3)
                if dn_dmu > tol_den_ln:
                    step_mu = max(-four * delta_bar_ref, min(four * delta_bar_ref, (n_target - n_sum) / dn_dmu))
                    lam1_cur += step_mu

            s1_m = s2_m = s3_m = s4_m = uv_sum = zero
            d2 = delta_cur ** 2
            for i_w, te in enumerate(teps):
                d_e = te - lam1_cur
                ek = mp.sqrt((d_e ** 2) + d2)
                v2_k = half * (one - d_e / ek)
                u2_k = half * (one + d_e / ek)
                uv_k = delta_cur / (two * ek)
                v2_vec[i_w] = v2_k
                u2v2 = u2_k * v2_k
                uv_sum += uv_k
                s2_m += u2v2
                s4_m += u2v2 * u2v2
                s1_m += u2_k * uv_k
                s3_m += v2_k * uv_k

            den_ln = (s2_m ** 2) - s4_m
            if den_ln > tol_den_ln:
                lam2_new = max(zero, min(g_pair_ref / four, (g_pair_ref / four) * (s1_m * s3_m - s4_m) / den_ln))
            else:
                lam2_new = zero
            delta_new = max(delta_floor_ref, g_pair_ref * uv_sum)
            delta_cur = half * (delta_cur + delta_new)
            lam2_cur = half * (lam2_cur + lam2_new)

        e_hf_win = mp.fsum(two * eps_w[i_w] for i_w in range(n_occ_win))
        e_bcs_win = mp.fsum(two * eps_w[i_w] * v2_vec[i_w] for i_w in range(k_win)) - (
            (delta_cur ** 2) / g_pair_ref
        )
        var_tot = four * s2_m
        e_ln_win = e_bcs_win - lam2_cur * var_tot
        e_corr_gain = max(zero, e_hf_win - e_ln_win)

        m_fl = magic_floor(m_even)
        if m_even in CLOSURES:
            var_intra = zero
            nu_hat = zero
        else:
            m_nx = next(c_m for c_m in CLOSURES if c_m > m_fl)
            om_sh = mp.mpf((m_nx - m_fl) // 2)
            s2_intra = mp.fsum(
                v2_vec[i_w] * (one - v2_vec[i_w])
                for i_w, (_ep_v, _sh_f, idx_orig) in enumerate(win_lvls)
                if m_fl < 2 * (idx_orig + 1) <= m_nx
            )
            var_intra = four * s2_intra
            nu_hat = min(one, var_intra / om_sh)

        deff_ln = delta_cur + two * lam2_cur
        # N53 dropped (owner card 2026-12-15 01:23Z, "Drop the cap"): no 23/20 cap.
        # Lipkin 1960 and Nogami 1964 have none, and the LN equations do not bound the
        # ratio by 23/20 (the old cap bound at 54 of 94 fillings).
        q_ln_ratio = deff_ln / deff_unif
        ln_unit_even_tbl[m_even] = {
            "q_ln": q_ln_ratio,
            "nu_hat": nu_hat,
            "lam2_ratio": lam2_cur / delta_bar_ref,
            "g_ratio": g_pair_ref / delta_bar_ref,
            "e_corr_ratio": e_corr_gain / delta_bar_ref,
            "var_total": var_tot,
            "var_intra": var_intra,
        }

    def get_ln_sph(m_val: int, a_val: int) -> dict[str, mp.mpf]:
        db = (three * w_tet) / mp.sqrt(mp.mpf(max(2, a_val)))
        if m_val <= 2:
            return {
                "q_ln": one,
                "nu_hat": zero,
                "delta_ln": db,
                "lam2": zero,
                "var_total": zero,
                "var_intra": zero,
                "g_pair": zero,
                "e_corr_ln": zero,
            }
        m_clamped = min(m_val, 190)
        if m_clamped % 2 == 0:
            u_d = ln_unit_even_tbl[m_clamped]
        else:
            u_lo = ln_unit_even_tbl[m_clamped - 1]
            u_hi = ln_unit_even_tbl[min(190, m_clamped + 1)]
            u_d = {k_f: half * (u_lo[k_f] + u_hi[k_f]) for k_f in u_lo}
        return {
            "q_ln": u_d["q_ln"],
            "nu_hat": u_d["nu_hat"],
            "delta_ln": db * u_d["q_ln"],
            "lam2": db * u_d["lam2_ratio"],
            "var_total": u_d["var_total"],
            "var_intra": u_d["var_intra"],
            "g_pair": db * u_d["g_ratio"],
            "e_corr_ln": db * u_d["e_corr_ratio"],
        }

    # ── 4. Precompute Light Simplicial Regimes (`A = 2..16`) & Bulk TFCG (`A = 2..270`) ──
    deut_reeb = solve_coupled_3s1_3d1_deuteron_95dps(q0, m_p_pred, m_n_pred, m_pi, hbar_c_mev_fm)
    b_2h_reeb_ope = deut_reeb["B_2H_MeV"]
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

    def eval_light_simplicial_mev(z_val: int, n_val: int, b_k4_singlet: mp.mpf) -> mp.mpf:
        a_val = z_val + n_val
        reg = classify_simplicial_atlas(z_val, n_val)
        if reg == "subTetrahedralK2K3":
            if a_val == 2:
                return b_2h_reeb_ope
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
        if z_val == n_val and n0 == n3 and n0 >= 2:
            return ikeda_alpha_ring_mev(n0, b_k4_singlet)
        if z_val == n_val and n0 == 2 and n2 == 1:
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
        poly = one - (five / two) * (xi ** 2) + (mp.mpf(15) / four) * (xi ** 3) - (mp.mpf(15) / four) * (xi ** 5)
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

    def derived_gap_hw(m_c: int) -> mp.mpf | None:
        below_g = [e_u for _lo_u, hi_u, e_u in subshell_centroids_30 if hi_u <= m_c]
        above_g = [e_u for lo_u, _hi_u, e_u in subshell_centroids_30 if lo_u >= m_c]
        if not below_g or not above_g:
            return None
        return min(above_g) - max(below_g)

    s14_cache: dict[int, list[mp.mpf]] = {}

    # ── Stage 15: smooth Fermi level λ̃(m_c) (Strutinsky order 6, width 1.2) on the full spherical spectrum ──
    def _qint_s15(n_v: int) -> mp.mpf:
        return (q0 ** n_v - q0 ** (-n_v)) / (q0 - one / q0)

    def _cas_s15(l_v: int, qmode: bool) -> mp.mpf:
        return _qint_s15(l_v) * _qint_s15(l_v + 1) if qmode else mp.mpf(l_v * (l_v + 1))

    def spectrum_s15(qmode: bool) -> list[tuple[mp.mpf, int]]:
        levs: list[tuple[mp.mpf, int]] = []
        for n_o in range(0, 17):
            ls = list(range(n_o % 2, n_o + 1, 2))
            mean_c = mp.fsum(mp.mpf(2 * l_v + 1) * _cas_s15(l_v, qmode) for l_v in ls) / mp.mpf(
                sum(2 * l_v + 1 for l_v in ls))
            for l_v in ls:
                for aligned in ((True,) if l_v == 0 else (True, False)):
                    deg = 2 * l_v + 2 if aligned else 2 * l_v
                    so = zero if l_v == 0 else (-mp.mpf(2 * l_v) * c_kenyon_unit if aligned
                                                else mp.mpf(2 * (l_v + 1)) * c_kenyon_unit)
                    cent = two * (_cas_s15(l_v, qmode) - mean_c) * d_nilsson_unit
                    levs.append((half * (mp.mpf(2 * n_o) - cent + so), deg))
        levs.sort(key=lambda t: t[0])
        return levs

    def _herm_s15(n_v: int, x_v: mp.mpf) -> mp.mpf:
        h0, h1 = one, two * x_v
        if n_v == 0:
            return h0
        for k_v in range(1, n_v):
            h0, h1 = h1, two * x_v * h1 - mp.mpf(2 * k_v) * h0
        return h1

    gs_s15 = mp.mpf(6) / mp.mpf(5)
    a_s15 = [mp.mpf((-1) ** m_v) / (mp.mpf(4) ** m_v * mp.factorial(m_v)) for m_v in range(4)]

    def ntilde_s15(lam: mp.mpf, levs: list[tuple[mp.mpf, int]]) -> mp.mpf:
        tot = zero
        for e_v, deg in levs:
            x_v = (lam - e_v) / gs_s15
            ex = mp.exp(-x_v * x_v) / mp.sqrt(mp.pi)
            n_k = half * (one + mp.erf(x_v))
            for m_v in range(1, 4):
                n_k -= a_s15[m_v] * ex * _herm_s15(2 * m_v - 1, x_v)
            tot += mp.mpf(deg) * n_k
        return tot

    s15_info: dict[tuple[bool, int], tuple[mp.mpf, mp.mpf, mp.mpf] | None] = {}

    def closure_s15(m_c: int, qmode: bool):
        """(e_below, e_above, λ̃) in ħω for closure m_c on the (q-)spherical spectrum, or None if m_c is not a closure."""
        key = (qmode, m_c)
        if key in s15_info:
            return s15_info[key]
        levs = spectrum_s15(qmode)
        cum, res = 0, None
        for i_v, (e_v, deg) in enumerate(levs):
            cum += deg
            if cum == m_c and i_v + 1 < len(levs) and levs[i_v + 1][0] > e_v:
                lo, hi = levs[0][0] - mp.mpf(10), levs[-1][0]
                for _ in range(120):
                    mid = (lo + hi) / two
                    if ntilde_s15(mid, levs) < mp.mpf(m_c):
                        lo = mid
                    else:
                        hi = mid
                res = (e_v, levs[i_v + 1][0], (lo + hi) / two)
                break
            if cum > m_c:
                break
        s15_info[key] = res
        return res

    def gap_shell_table(a_nuc: int) -> list[mp.mpf]:
        """Stage 14: shell table with endpoint slopes set by the derived gaps at hw(A)."""
        if a_nuc in s14_cache:
            return s14_cache[a_nuc]
        mode14 = os.environ.get("DN2M_S11_MODE", "ref")
        hw_a = hw_bm_pref * (mp.mpf(a_nuc) ** (-one / three))
        base = list(sh_tbl_skew4)
        intr = {28: 8, 50: 10, 82: 12, 126: 14, 184: 16, 258: 18}
        for idx_c in range(4, len(CLOSURES) - 1):
            m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
            if m0 >= 215:
                break
            amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev)
            amp1 = (mp.mpf(idx_c * (idx_c + 1)) / two * e_td_mev)
            dm = mp.mpf(m1 - m0)
            i0_v, i1_v = mp.mpf(intr[m0]), mp.mpf(intr[m1])

            def p_of(fv: mp.mpf) -> mp.mpf:
                if mode14 == "gapF":
                    return one - six * fv * (one - fv)
                mh = mp.mpf(m0) + fv * dm - ((one - fv) * i0_v + fv * i1_v)
                mh0, mh1 = mp.mpf(m0) - i0_v, mp.mpf(m1) - i1_v
                uv = (mp.cbrt(mh) - mp.cbrt(mh0)) / (mp.cbrt(mh1) - mp.cbrt(mh0))
                return one - six * uv * (one - uv)

            def amp_of(fv: mp.mpf) -> mp.mpf:
                return (one - fv) * amp0 + fv * amp1

            # slopes (per unit f) of amp*P at the ends; g0'(0) = -1, g1'(1) = -1, g0(0)=g1(0)=g0(1)=g1(1)=0.
            sp0 = mp.diff(lambda fv: amp_of(fv) * p_of(fv), zero)
            sp1 = mp.diff(lambda fv: amp_of(fv) * p_of(fv), one)
            if mode14 in ("lamA", "lamQ"):
                c0v, c1v = closure_s15(m0, mode14 == "lamQ"), closure_s15(m1, mode14 == "lamQ")
                t0 = None if c0v is None else -(c0v[1] - c0v[2]) * hw_a * dm
                t1 = None if c1v is None else (c1v[2] - c1v[0]) * hw_a * dm
                a_c = zero if t0 is None else (sp0 - t0) / amp0
                b_c = zero if t1 is None else (sp1 - t1) / amp1
            else:
                g0v, g1v = derived_gap_hw(m0), derived_gap_hw(m1)
                a_c = zero if g0v is None else (sp0 + half * g0v * hw_a * dm) / amp0
                b_c = zero if g1v is None else (sp1 - half * g1v * hw_a * dm) / amp1
            for m_v in range(m0, min(m1 + 1, 215)):
                fv = mp.mpf(m_v - m0) / dm
                g0 = -fv * ((one - fv) ** 2)
                g1 = (fv ** 2) * (one - fv)
                base[m_v] = amp_of(fv) * (p_of(fv) + a_c * g0 + b_c * g1)
        s14_cache[a_nuc] = base
        if a_nuc == 208 and mode14 in ("lamA", "lamQ"):
            for m_v in (28, 50, 82, 126, 184):
                cv = closure_s15(m_v, mode14 == "lamQ")
                if cv is None:
                    print("S15", mode14, m_v, "NOT A CLOSURE")
                else:
                    gv = cv[1] - cv[0]
                    print("S15", mode14, m_v, "e_below", mp.nstr(cv[0], 6), "e_above", mp.nstr(cv[1], 6),
                          "lam", mp.nstr(cv[2], 6), "gap", mp.nstr(gv, 6),
                          "pos", mp.nstr((cv[2] - cv[0]) / gv, 4), "slope+_hw", mp.nstr(-(cv[1] - cv[2]), 6),
                          "slope-_hw", mp.nstr(cv[2] - cv[0], 6), "derived_gap_30", mp.nstr(derived_gap_hw(m_v), 6))
        if a_nuc == 208:
            print("S14 gaps_hw", {m: mp.nstr(derived_gap_hw(m), 6) for m in (28, 50, 82, 126, 184)},
                  "hw208", mp.nstr(hw_a, 6))
        return base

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
                mode_s11 = os.environ.get("DN2M_S11_MODE", "ref")
                if mode_s11 == "u" and idx_c >= 4:
                    # Stage 11 arm u: symmetric profile in the Fermi-momentum variable u ~ M^(1/3), no skew.
                    u_v = (mp.cbrt(mp.mpf(m_v)) - mp.cbrt(mp.mpf(m0))) / (mp.cbrt(mp.mpf(m1)) - mp.cbrt(mp.mpf(m0)))
                    tbl[m_v] = amp * (one - six * u_v * (one - u_v))
                    continue
                if mode_s11 == "uHO" and idx_c >= 4:
                    # Stage 12: oscillator count M_HO = M - intruder count, intruder I = 2N+4 moved into each closure.
                    intr = {28: 8, 50: 10, 82: 12, 126: 14, 184: 16, 258: 18}
                    i0_v, i1_v = mp.mpf(intr[m0]), mp.mpf(intr[m1])
                    mh = mp.mpf(m_v) - ((one - f_v) * i0_v + f_v * i1_v)
                    mh0, mh1 = mp.mpf(m0) - i0_v, mp.mpf(m1) - i1_v
                    u_v = (mp.cbrt(mh) - mp.cbrt(mh0)) / (mp.cbrt(mh1) - mp.cbrt(mh0))
                    tbl[m_v] = amp * (one - six * u_v * (one - u_v))
                    continue
                if mode_s11 == "k0" and sk != zero:
                    sk = zero
                if mode_s11 == "kproj" and sk != zero:
                    sk = {4: mp.mpf("1.16"), 5: mp.mpf("0.99"), 6: mp.mpf("0.86"), 7: mp.mpf("0.76")}.get(idx_c, mp.mpf("0.68"))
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

    def interp_profile_at_dv(c_a: int, dv_cont: mp.mpf, prof_map: dict[int, list[mp.mpf]]) -> mp.mpf:
        if dv_cont <= zero or c_a not in prof_map:
            return zero
        arr = prof_map[c_a]
        if len(arr) < 2:
            return zero
        k0 = int(mp.floor(dv_cont))
        frac = dv_cont - mp.mpf(k0)
        k0 = min(k0, len(arr) - 2)
        return (one - frac) * arr[k0] + frac * arr[k0 + 1]

    def dv_cont_multiplicative(zi: int, ni: int) -> tuple[int, mp.mpf]:
        zf, nf = magic_floor(zi), magic_floor(ni)
        c_a = zf + nf
        if zi == zf or ni == nf or zi >= 258 or ni >= 258:
            return c_a, zero
        z_next = next(c_m for c_m in CLOSURES if c_m > zf)
        n_next = next(c_m for c_m in CLOSURES if c_m > nf)
        fp = mp.mpf(zi - zf) / mp.mpf(z_next - zf)
        fn = mp.mpf(ni - nf) / mp.mpf(n_next - nf)
        dv_max = ((z_next - zf) + (n_next - nf)) // 2
        return c_a, four * fp * (one - fp) * four * fn * (one - fn) * mp.mpf(dv_max)

    def dv_cont_lipkin_nogami_additive(zi: int, ni: int) -> tuple[int, mp.mpf]:
        """Lipkin-Nogami normalized pair-variance core-polarization openness
        `eta_def^LN = u_p u_n + 1/4 [(1 - u_p) nu_hat_n^3 + (1 - u_n) nu_hat_p^3]` (`= 0` at
        doubly-magic closures, preserving spherical `208Pb` and `210,212Po` while polarizing
        mid-shell neutron-open `Pt/Hg/Pb/Po` isotopes in `180 <= A < 210`)."""
        zf, nf = magic_floor(zi), magic_floor(ni)
        c_a = zf + nf
        if (zi == zf and ni == nf) or zi >= 258 or ni >= 258:
            return c_a, zero
        z_next = next(c_m for c_m in CLOSURES if c_m > zf)
        n_next = next(c_m for c_m in CLOSURES if c_m > nf)
        dv_max = mp.mpf(((z_next - zf) + (n_next - nf)) // 2)
        fp = zero if zi == zf else mp.mpf(zi - zf) / mp.mpf(z_next - zf)
        fn = zero if ni == nf else mp.mpf(ni - nf) / mp.mpf(n_next - nf)
        up = four * fp * (one - fp)
        un = four * fn * (one - fn)
        ai = zi + ni
        nup = zero if zi == zf else get_ln_sph(zi, ai)["nu_hat"]
        nun = zero if ni == nf else get_ln_sph(ni, ai)["nu_hat"]
        eta_ln = up * un + quarter * ((one - up) * (nun ** 3) + (one - un) * (nup ** 3))
        return c_a, eta_ln * dv_max

    c_theta2_ms = mp.sqrt(four * mp.pi / five)
    c_theta4_ms = mp.sqrt(four * mp.pi / nine)

    def beta2_beta4_eff(zi: int, ni: int, use_ln_polar: bool) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        b2_0 = c_theta2_ms * ua
        b4_0 = c_theta4_ms * ua
        c_a, dv_c = dv_cont_lipkin_nogami_additive(zi, ni) if use_ln_polar else dv_cont_multiplicative(zi, ni)
        b2_raw = interp_profile_at_dv(c_a, dv_c, b2_prof_all_open)
        b4_raw = interp_profile_at_dv(c_a, dv_c, b4_prof_all_open)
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

    def pauli_4n_core_and_seniority_blocking_mev(zi: int, ni: int, th2_sq_v: mp.mpf) -> mp.mpf:
        """Zero-fit Pauli four-nucleon particle-core & seniority-zero open-shell pair blocking:
        (1) Half-Fock exterior pair-core exchange blocking `1/2 * G_tau * Omega_{F,tau} * exp(-theta_2^2) / (1 + n_other)`
            for a single exterior seniority-zero valence pair `m_tau - M_{c,tau} == 2` above heavy magic closures
            `M_{c,tau} in {50, 82, 126}` (`= 0` at doubly-magic `208Pb`);
        (2) Particle-hole symmetric Racah multi-pair blocking `1/2 * G_tau * n_eff * (n_eff - 1) * (Omega_{F,tau} / Omega_sh) * exp(-4 * theta_2^2)`
            with `n_eff = min(n_val, Omega_sh - n_val)` (`= 0` at `n_eff <= 1`, preserving `204Hg`, `206Pb`, `208Pb`,
            `210Po`, and `212Po`, lifting open-shell `150 <= A < 210` emitters, and dissolving under Nilsson
            quadrupole subshell splitting in deformed actinides)."""
        ai = zi + ni
        zf, nf = magic_floor(zi), magic_floor(ni)
        blk = zero
        damp1 = mp.exp(-th2_sq_v)
        damp4 = mp.exp(-four * th2_sq_v)
        gp_v = get_ln_sph(zi, ai)["g_pair"]
        gn_v = get_ln_sph(ni, ai)["g_pair"]
        if zf in (50, 82, 126) and (zi - zf) == 2:
            _lo_p, _hi_p, om_p = subshell_fermi_info(zi)
            n_oth = mp.mpf(nearest_magic_distance(ni))
            blk += (half * gp_v * mp.mpf(om_p) * damp1) / (one + n_oth)
        if nf in (50, 82, 126) and (ni - nf) == 2:
            _lo_n, _hi_n, om_n = subshell_fermi_info(ni)
            n_oth = mp.mpf(nearest_magic_distance(zi))
            blk += (half * gn_v * mp.mpf(om_n) * damp1) / (one + n_oth)
        for mv, gv, mf in ((zi, gp_v, zf), (ni, gn_v, nf)):
            if mf >= 28 and mv > mf and mv not in CLOSURES:
                mnx = next(c_m for c_m in CLOSURES if c_m > mf)
                om_sh = mp.mpf((mnx - mf) // 2)
                nv = mp.mpf(mv - mf) / two
                neff = min(nv, om_sh - nv)
                if neff > one:
                    _lo_s, _hi_s, om_s = subshell_fermi_info(mv)
                    blk += half * gv * neff * (neff - one) * (mp.mpf(om_s) / om_sh) * damp4
        return blk

    # Precompute light simplicial tables for `Y1` and `DN`:
    b_k4_singlet_y1 = b_k4_tfcg + (kramers_scale / two) - ec_single_yukawa(2, 4, r0_pi_fm)
    b_k4_singlet_dn = b_k4_tfcg + (kramers_scale / two) - ec_davies_nix(2, 4, r0_pi_fm)
    light_map_y1: dict[tuple[int, int], mp.mpf] = {}
    light_map_dn: dict[tuple[int, int], mp.mpf] = {}
    for zi, ni in sorted(needed_zn):
        if classify_nuclear_phase(zi, ni) != "bulkFccHoneycomb":
            light_map_y1[(zi, ni)] = eval_light_simplicial_mev(zi, ni, b_k4_singlet_y1)
            light_map_dn[(zi, ni)] = eval_light_simplicial_mev(zi, ni, b_k4_singlet_dn)

    # ── 5. Evaluate All 6 Pre-Registered Zero-Fit Ablation Arms (`selected = "none"`) ──
    p_levels_c1 = [(zero, 4), ((mp.mpf(27) / mp.mpf(26)) * e_td_mev, 5)]
    n_levels_c1 = [(zero, 5), ((mp.mpf(33) / mp.mpf(26)) * e_td_mev, 6)]
    canon6_alpha_benchmarks: list[tuple[str, int, int, mp.mpf]] = [
        ("210Po", 84, 126, _nubase_t_half(210, 84)),
        ("212Po", 84, 128, _nubase_t_half(212, 84)),
        ("214Po", 84, 130, _nubase_t_half(214, 84)),
        ("222Rn", 86, 136, _nubase_t_half(222, 86)),
        ("226Ra", 88, 138, _nubase_t_half(226, 88)),
        ("238U", 92, 146, _nubase_t_half(238, 92)),
    ]

    # (arm_name, use_ln_proj, use_shared_hf_relax, use_pauli_4n_block, coul_mode)
    arm_specs = [
        ("arm_0_w8a5_w8a6_tfsd_baseline_y1", False, False, False, "y1"),
        ("arm_1_lipkin_nogami_number_projection_y1", True, False, False, "y1"),
        ("arm_2_shared_core_hf_shape_relaxation_y1", False, True, False, "y1"),
        ("arm_3_pauli_4n_core_blocking_seniority_y1", False, False, True, "y1"),
        ("arm_4_combined_ln_shared_hf_pauli_y1", True, True, True, "y1"),
        ("arm_5_combined_ln_shared_hf_pauli_dn", True, True, True, "dn"),
    ]

    arms_out: dict[str, Any] = {}

    for arm_name, use_ln, use_hf_relax, use_pauli_blk, coul_mode in arm_specs:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        light_src = light_map_y1 if coul_mode == "y1" else light_map_dn
        ec_fn = ec_single_yukawa if coul_mode == "y1" else ec_davies_nix

        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            ph = classify_nuclear_phase(zi, ni)
            if ph != "bulkFccHoneycomb":
                bmap[(zi, ni)] = light_src[(zi, ni)]
                continue
            am = mp.mpf(ai)
            ua = am ** (-one / three)
            ec_val = ec_fn(zi, ai, r0_pi_fm)
            d_iso = abs(ni - zi)
            # Symmetry term 2 a_kin/(1+kappa A^-1/3) D(D+2)/A = a_kin/(1+...)[D^2 + D(D+4)]/A, D = |N-Z|.
            # D^2 half: derived kinetic a_kin D^2/A, a_kin = eps_F/3 at r0^FCC (#13387;
            # QOU/Nuclear/PauliKineticSymmetryShape.lean). D(D+4) = 4T(T+2) half: shape and coefficient
            # Reading (virial), not derived (owner card 2026-12-11; label only, arithmetic unchanged).
            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)
            b2_eff, th2_sq, b4_eff = beta2_beta4_eff(zi, ni, use_ln)

            dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2_sq) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
            pu = (three * w_tet) / mp.sqrt(am)
            dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)

            tbl_use = gap_shell_table(ai) if os.environ.get("DN2M_S11_MODE", "ref") in ("gapHO", "gapF", "lamA", "lamQ") else sh_tbl_skew4
            sh_sph = (tbl_use[zi] + tbl_use[ni]) if (zi < 215 and ni < 215) else zero
            sh_d = ((tbl_use[zi] + tbl_use[ni]) * mp.exp(-th2_sq)) if (zi < 215 and ni < 215) else zero
            c2_bw = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_val)
            db_def = (y20_norm / two) * c2_bw * (b2_eff ** 2)
            c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)
            comp_42 = ((y20_norm * c2_bw) / (y40_norm * c4_bw)) if c4_bw > zero else zero
            db_def += (y40_norm / two) * c4_bw * ((b4_eff * comp_42) ** 2)
            # Zero-parameter spherical variational floor (owner ruling 2026-12-15, enforcing
            # QOU.Nuclear.DeformedShellQuadrupole.DeformedShellSelectionHypothesis.βstar_min
            # at β = 0: k * βstar^2 + shellE βstar ≤ shellE 0, i.e. δB_{def+shell}(β*) ≥ δB_shell(0)):
            tot_def_sh = max(sh_sph, sh_d + db_def) if use_hf_relax else (sh_d + db_def)
            b_oct_v = octupole_binding_zn(zi, ni)
            pauli_blk = pauli_4n_core_and_seniority_blocking_mev(zi, ni, th2_sq) if use_pauli_blk else zero

            if os.environ.get("DN2M_S13_DIAG") and arm_name.startswith("arm_4") and (zi, ni) in {(84,126),(82,124),(84,128),(82,126),(84,130),(82,128),(86,136),(84,134),(88,138),(86,136),(92,146),(90,144)}:
                print("S13", zi, ni, "tblZ", mp.nstr(sh_tbl_skew4[zi], 6), "tblN", mp.nstr(sh_tbl_skew4[ni], 6), "th2", mp.nstr(th2_sq, 6),
                      "sh_sph", mp.nstr(sh_sph, 6), "sh_d", mp.nstr(sh_d, 6), "db_def", mp.nstr(db_def, 6),
                      "branch", "sph" if (use_hf_relax and sh_sph >= sh_d + db_def) else "def", "tot", mp.nstr(tot_def_sh, 6))
            bmap[(zi, ni)] = (
                am * a_vol_tfcg
                - a_surf_tfcg * (am ** (two / three))
                + e_sym_val
                + tot_def_sh
                + b_oct_v
                + dpair
                - pauli_blk
                - ec_val
            )

        def eval_q_alpha_neutral(zp: int, np_: int) -> mp.mpf:
            q_bare = bmap[(zp - 2, np_ - 2)] + bmap[(2, 2)] - bmap[(zp, np_)]
            return q_bare + delta_be_qalpha_tfsd_mev(zp)

        def eval_q_beta_two_mass_sub(za: int, na: int) -> mp.mpf:
            return q_n_arm + (bmap[(za + 1, na - 1)] - bmap[(za, na)]) + delta_be_qbeta_tfsd_mev(za)

        def eval_q_beta_neutral(za: int, na: int) -> mp.mpf:
            if classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
                return eval_q_beta_two_mass_sub(za, na)
            aa = za + na
            am = mp.mpf(aa)
            ua = am ** (-one / three)
            # Same symmetry term: D^2 half derived (kinetic), D(D+4) half Reading (virial), not derived.
            a_eff = (two * a_kin_fcc) / (one + kappa_ss * ua)
            di = abs(na - za)
            df = abs((na - 1) - (za + 1))
            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))
            ec_i = ec_single_yukawa(za, aa, r0_pi_fm)
            ec_f = ec_single_yukawa(za + 1, aa, r0_pi_fm)
            d_coul = -(ec_f - ec_i)

            b2_i, _th2_i, b4_i = beta2_beta4_eff(za, na, use_ln)
            b2_f, _th2_f, b4_f = beta2_beta4_eff(za + 1, na - 1, use_ln)
            b2_mid = half * (b2_i + b2_f)
            db2 = b2_f - b2_i
            b2_0 = c_theta2_ms * ua
            th2_mid = (b2_mid / b2_0) ** 2

            c2_bw_i = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_i)
            c2_bw_f = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_f)
            b4_mid = half * (b4_i + b4_f)
            db4 = b4_f - b4_i
            c4_bw_i = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_i)
            c4_bw_f = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_f)

            sh_raw_i = (sh_tbl_sym[za] + sh_tbl_sym[na]) if (za < 215 and na < 215) else zero
            sh_raw_f = (sh_tbl_sym[za + 1] + sh_tbl_sym[na - 1]) if (za + 1 < 215 and na - 1 < 215) else zero
            exp_mid = mp.exp(-th2_mid)
            exp_sub4 = mp.exp(-four * th2_mid)

            # Direct shared-A-core Hellmann-Feynman difference at midpoint shape `(b2_mid, b4_mid)`
            # (`dB/dbeta|_{eq} = 0` cancels linear level-crossing jitter) + second-order quadratic
            # shape relaxation + Nilsson-damped 2x2 octupole parity-doublet step in Upgrade 2:
            d_oct_hf = (
                (octupole_binding_zn(za + 1, na - 1) - octupole_binding_zn(za, na)) * exp_sub4
                if use_hf_relax
                else zero
            )
            d_sh_hf = (
                (sh_raw_f - sh_raw_i) * exp_mid
                - y20_norm * (c2_bw_f - c2_bw_i) * (b2_mid ** 2)
                + (y20_norm / four) * (c2_bw_f - c2_bw_i) * (db2 ** 2)
                - y40_norm * (c4_bw_f - c4_bw_i) * (b4_mid ** 2)
                + (y40_norm / four) * (c4_bw_f - c4_bw_i) * (db4 ** 2)
                + d_oct_hf
            )

            dnp_par = gm_signed_nordheim_shift(za, na, am, th2_mid) if ((za % 2 == 1) and (na % 2 == 1)) else zero
            dnp_dau = (
                gm_signed_nordheim_shift(za + 1, na - 1, am, th2_mid)
                if (((za + 1) % 2 == 1) and ((na - 1) % 2 == 1))
                else zero
            )
            th_ln = min(one, th2_mid)
            pu_mid = ((seven - th_ln) / two) * w_tet / mp.sqrt(am)
            if use_ln:
                qp_par = one - (one - get_ln_sph(za, aa)["q_ln"]) * exp_sub4
                qn_par = one - (one - get_ln_sph(na, aa)["q_ln"]) * exp_sub4
                qp_dau = one - (one - get_ln_sph(za + 1, aa)["q_ln"]) * exp_sub4
                qn_dau = one - (one - get_ln_sph(na - 1, aa)["q_ln"]) * exp_sub4
                pu_par = pu_mid * half * (qp_par + qn_par)
                pu_dau = pu_mid * half * (qp_dau + qn_dau)
                p_par = pair_four_parity(pu_par, -pu_par + dnp_par, za % 2 == 0, na % 2 == 0)
                p_dau = pair_four_parity(pu_dau, -pu_dau + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)
            else:
                p_par = pair_four_parity(pu_mid, -pu_mid + dnp_par, za % 2 == 0, na % 2 == 0)
                p_dau = pair_four_parity(pu_mid, -pu_mid + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)

            return q_n_arm + d_sym + d_coul + d_sh_hf + (p_dau - p_par) + delta_be_qbeta_tfsd_mev(za)

        rels_2548: list[mp.mpf] = []
        # Composite nuclear rest mass M = Z m_p^pred + N m_n^pred - B_arm against
        # M_AME = Z m_p + N m_n - B_AME, the same composition as the 2,548 atlas weld
        # (owner card 2026-12-10, "Recompute on arm_4 (Recommended)"). A reporting
        # addition: no new physics and no parameter; B_arm is unchanged.
        mass_rels_2548: list[mp.mpf] = []
        mass_rels_2542: list[mp.mpf] = []
        for zi, ni, _ai, _lbl, b_ame, m_ame, in2542 in nuclides_2548:
            bp = bmap[(zi, ni)]
            rels_2548.append(abs(bp - b_ame) / b_ame * hundred)
            m_pred_nuc = mp.mpf(zi) * m_p_pred + mp.mpf(ni) * m_n_pred - bp
            m_rel_pct = abs(m_pred_nuc - m_ame) / m_ame * hundred
            mass_rels_2548.append(m_rel_pct)
            if in2542:
                mass_rels_2542.append(m_rel_pct)

        qa_1051_pct: list[mp.mpf] = []
        qa_heavy_pct: list[mp.mpf] = []
        qa_mid_150_210_pct: list[mp.mpf] = []
        pb_108_122_dq: list[mp.mpf] = []
        for zi, ni, ai, _lbl, qe in emitters_1051:
            qd = eval_q_alpha_neutral(zi, ni)
            rp = abs(qd - qe) / qe * hundred
            qa_1051_pct.append(rp)
            if ai >= 150:
                qa_heavy_pct.append(rp)
            if 150 <= ai < 210:
                qa_mid_150_210_pct.append(rp)
            if zi == 82 and 108 <= ni <= 122:
                pb_108_122_dq.append(qd - qe)

        qb_1013_pct: list[mp.mpf] = []
        qb_1013_kev: list[mp.mpf] = []
        qb_1013_two_mass_pct: list[mp.mpf] = []
        qb_1013_two_mass_kev: list[mp.mpf] = []
        qb_1013_exo = 0
        qb_1009_pct: list[mp.mpf] = []
        qb_1009_kev: list[mp.mpf] = []
        qb_odd_pct: list[mp.mpf] = []
        qb_ee_oo_pct: list[mp.mpf] = []
        qb_oo_ee_pct: list[mp.mpf] = []
        qb_near_magic_pct: list[mp.mpf] = []

        for za, na, aa, _lbl, qe, in_1009 in beta_1013:
            qp = eval_q_beta_neutral(za, na)
            qp_2m = eval_q_beta_two_mass_sub(za, na)
            rp = abs(qp - qe) / qe * hundred
            ek = abs(qp - qe) * thousand
            qb_1013_pct.append(rp)
            qb_1013_kev.append(ek)
            qb_1013_two_mass_pct.append(abs(qp_2m - qe) / qe * hundred)
            qb_1013_two_mass_kev.append(abs(qp_2m - qe) * thousand)
            if qp > zero:
                qb_1013_exo += 1
            if in_1009:
                qb_1009_pct.append(rp)
                qb_1009_kev.append(ek)
                if aa % 2 == 1:
                    qb_odd_pct.append(rp)
                elif za % 2 == 0:
                    qb_ee_oo_pct.append(rp)
                else:
                    qb_oo_ee_pct.append(rp)
                if nearest_magic_distance(za) <= 2 or nearest_magic_distance(na) <= 2:
                    qb_near_magic_pct.append(rp)

        abs_dex_bcs: list[mp.mpf] = []
        bench6_rows: dict[str, dict[str, str]] = {}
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
            q_der = eval_q_alpha_neutral(zp, np_)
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
            if np_ == 126:
                s_bcs = one / mp.mpf(20)
            else:
                _, fp1, _ = solve_bcs_fermi_pair_amplitude(p_levels_c1, zp - 82, kram_gap)
                _, fn1, _ = solve_bcs_fermi_pair_amplitude(n_levels_c1, np_ - 126, kram_gap)
                s_bcs = max(fp1) * max(fn1)
            t_bcs_s = wkb["T_half_prolate_s"] / s_bcs
            dex_v = mp.log10(t_bcs_s / t_exp_s)
            abs_dex_bcs.append(abs(dex_v))
            bench6_rows[nm] = {
                "Q_alpha_AME_MeV": fmt(q_exp),
                "Q_alpha_pred_MeV": fmt(q_der),
                "Q_alpha_rel_err_pct": fmt((q_der - q_exp) / q_exp * hundred),
                "dex_prolate_BCS": fmt(dex_v),
            }

        q_208pb = eval_q_alpha_neutral(82, 126)
        arms_out[arm_name] = {
            "binding_2548_median_pct": fmt(_median(rels_2548)),
            "binding_2548_mean_pct": fmt(_mean(rels_2548)),
            "rest_mass_2548_median_pct": fmt(_median(mass_rels_2548)),
            "rest_mass_2548_mean_pct": fmt(_mean(mass_rels_2548)),
            "rest_mass_2542_subset_median_pct": fmt(_median(mass_rels_2542)),
            "rest_mass_2542_subset_mean_pct": fmt(_mean(mass_rels_2542)),
            "rest_mass_2542_subset_count": len(mass_rels_2542),
            "qalpha_1051_median_pct": fmt(_median(qa_1051_pct)),
            "qalpha_heavy_A_ge_150_median_pct": fmt(_median(qa_heavy_pct)),
            "qalpha_midheavy_150_to_209_median_pct": fmt(_median(qa_mid_150_210_pct)),
            "pb_N108_to_122_qalpha_median_signed_MeV": fmt(_median(pb_108_122_dq)),
            "Q_alpha_208Pb_neutral_MeV": fmt(q_208pb),
            "wkb_6_emitter_median_abs_dex": fmt(_median(abs_dex_bcs)),
            "wkb_6_emitter_mean_abs_dex": fmt(_mean(abs_dex_bcs)),
            "qbeta_1013_two_mass_subtraction_median_pct": fmt(_median(qb_1013_two_mass_pct)),
            "qbeta_1013_two_mass_subtraction_median_abs_keV": fmt(_median(qb_1013_two_mass_kev)),
            "qbeta_1013_unified_median_pct": fmt(_median(qb_1013_pct)),
            "qbeta_1013_unified_median_abs_keV": fmt(_median(qb_1013_kev)),
            "qbeta_1013_unified_mean_abs_keV": fmt(_mean(qb_1013_kev)),
            "qbeta_1013_exothermic_count": qb_1013_exo,
            "qbeta_1009_canonical_median_pct": fmt(_median(qb_1009_pct)),
            "qbeta_1009_canonical_median_abs_keV": fmt(_median(qb_1009_kev)),
            "qbeta_1009_canonical_mean_abs_keV": fmt(_mean(qb_1009_kev)),
            "qbeta_1009_odd_A_median_pct": fmt(_median(qb_odd_pct)),
            "qbeta_1009_ee_to_oo_median_pct": fmt(_median(qb_ee_oo_pct)),
            "qbeta_1009_oo_to_ee_median_pct": fmt(_median(qb_oo_ee_pct)),
            "qbeta_1009_near_magic_median_pct": fmt(_median(qb_near_magic_pct)),
            "benchmarks_6_heavy_alpha": bench6_rows,
            "_raw_qa1051": _median(qa_1051_pct),
            "_raw_qa150": _median(qa_heavy_pct),
            "_raw_qa150_209": _median(qa_mid_150_210_pct),
            "_raw_qb1013": _median(qb_1013_pct),
            "_raw_qb1009": _median(qb_1009_pct),
            "_raw_qb1013_kev": _median(qb_1013_kev),
            "_raw_qb_2m_pct": _median(qb_1013_two_mass_pct),
            "_raw_qb_2m_kev": _median(qb_1013_two_mass_kev),
            "_raw_qb_odd": _median(qb_odd_pct),
            "_raw_qb_ee_oo": _median(qb_ee_oo_pct),
            "_raw_qb_magic": _median(qb_near_magic_pct),
            "_raw_wkb_med": _median(abs_dex_bcs),
            "_raw_wkb_mean": _mean(abs_dex_bcs),
            "_raw_q208": q_208pb,
        }

    # Diagnostic Lipkin-Nogami gap & number-variance profile across spherical closures vs mid-shells:
    ln_magic_vs_midshell_profile: list[dict[str, Any]] = []
    for lbl_s, m_s, a_s in (
        ("Z=28_magic_Ni", 28, 60),
        ("Z=40_subshell_Zr", 40, 90),
        ("Z=50_magic_Sn", 50, 120),
        ("Z=66_midshell_Dy", 66, 162),
        ("Z=82_magic_Pb", 82, 208),
        ("N=82_magic", 82, 140),
        ("N=104_midshell", 104, 186),
        ("N=126_magic", 126, 208),
        ("N=146_actinide", 146, 238),
    ):
        r_ln = get_ln_sph(m_s, a_s)
        ln_magic_vs_midshell_profile.append(
            {
                "label": lbl_s,
                "m": m_s,
                "A_ref": a_s,
                "delta_bar_unquenched_MeV": fmt((three * w_tet) / mp.sqrt(mp.mpf(a_s))),
                "delta_LN_MeV": fmt(r_ln["delta_ln"]),
                "lambda_2_MeV": fmt(r_ln["lam2"]),
                "number_variance_dN2": fmt(r_ln["var_total"]),
                "intra_shell_variance_dN2": fmt(r_ln["var_intra"]),
                "G_pair_MeV": fmt(r_ln["g_pair"]),
                "E_corr_LN_MeV": fmt(r_ln["e_corr_ln"]),
            }
        )

    ln_all_noncollapse_ok = all(
        get_ln_sph(m_c, a_c)["delta_ln"] > zero and get_ln_sph(m_c, a_c)["var_total"] > zero
        for m_c, a_c in ((28, 60), (40, 90), (50, 120), (82, 208), (104, 186), (126, 208))
    )

    clean_arms_out: dict[str, Any] = {
        k_a: {k_f: v_f for k_f, v_f in d_a.items() if not k_f.startswith("_raw_")}
        for k_a, d_a in arms_out.items()
    }

    q_ame_208pb = (
        mp.mpf(str(ame_by_zn[(82, 126)]["mass_excess_keV"]))
        - mp.mpf(str(ame_by_zn[(80, 124)]["mass_excess_keV"]))
        - mp.mpf(str(ea_he4["mass_excess_keV"]))
    ) / thousand

    a0 = arms_out["arm_0_w8a5_w8a6_tfsd_baseline_y1"]
    a4 = arms_out["arm_4_combined_ln_shared_hf_pauli_y1"]
    a5 = arms_out["arm_5_combined_ln_shared_hf_pauli_dn"]

    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "dn2m-stage11-arm4-skew-" + os.environ.get("DN2M_S11_MODE", "ref"),
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64 verification for "
        "QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference, "
        "QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.n50_thomas_in_seven_magic_chamber, and "
        "QOU.Nuclear.DeformedShellQuadrupole.DeformedShellSelectionHypothesis.βstar_min "
        "(fitted_parameters = 0, selected = 'none', preregistered in "
        "PREREGISTRATION_lipkin_nogami_shared_core_qbeta_qalpha.md): "
        "(1) Parameter-free Lipkin-Nogami particle-number projection on the Lean-proved "
        "(1, C_K(q_0), D_Thomas(q_0) = (q_0-1)/(4 q_0^2)) Mayer-Jensen/Nilsson spectrum "
        "(N43(b)+(d) raw Thomas orbit-orbit formula retiring the rounded fit 11/500) eliminating "
        "sharp BCS gap collapse across magic and deformed subshell closures and driving additive "
        "LN pair-variance core polarization; (2) Direct shared-A-core isobaric Hellmann-Feynman "
        "difference operator with exact 4x-cleared virial quadratic shape relaxation, "
        "zero-parameter spherical variational floor max(delta_B_shell(0), delta_B_shell(0) "
        "exp(-theta_2^2) + Delta_B_def), 2x2 octupole step, and zero-fit Hartree-TFSD "
        "neutral-atomic electron rearrangement across 1,013 / 1,009 Q_{beta^-} and 1,051 Q_alpha "
        "transitions; and (3) Pauli exterior pair-core exchange blocking above heavy magic "
        "closures M_c in {50, 82, 126}."
    )
    wb.set_content_block("thm:lipkin-nogami-shared-core-qbeta-qalpha")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "preregistration": "computations/nuclear/PREREGISTRATION_lipkin_nogami_shared_core_qbeta_qalpha.md",
            "calibration_policy": "Zero-free-parameter three-calibration discipline (Cal_e = m_e, Cal_q = m_p/m_e -> q_0, Cal_pi = m_{pi^+-}; 0 nuclear or atomic fits, D_Thomas(q_0) = (q_0-1)/(4 q_0^2))",
        },
    )
    wb.add_data(
        "stage_t2_identities_and_scales",
        {
            "q0": fmt(q0),
            "hw_bohr_mottelson_prefactor_MeV": fmt(hw_bm_pref),
            "C_kenyon_over_hw": fmt(c_kenyon_unit),
            "D_nilsson_over_hw": fmt(d_nilsson_unit),
            "D_thomas_formula": "(q_0 - 1) / (4 * q_0^2)",
            "seven_magic_chamber_order_verified": magic_7_chamber_ok,
            "seven_magic_closure_gaps_over_hw": magic_7_gaps_unit,
            "E_hartree_q0_eV": fmt(e_hartree_mev * (mp.mpf(10) ** 6)),
            "Q_n_cottingham_MeV": fmt(q_n_cott),
            "Q_n_arm_scored_c3_MeV": fmt(q_n_arm),
            "var_pos_and_complement_ok": var_pos_ok,
            "racah_single_shell_resid": fmt(racah_s_resid),
            "subcritical_ln_stabilization_ok": subcrit_ln_ok,
            "species_four_parity_resid": fmt(species_pair_resid),
            "quadratic_shape_relaxation_resid": fmt(shape_relax_resid),
            "ln_magic_and_subshell_noncollapse_ok": ln_all_noncollapse_ok,
        },
    )
    wb.add_data("lipkin_nogami_magic_vs_midshell_profile", ln_magic_vs_midshell_profile)
    wb.add_data("ablation_arms", clean_arms_out)

    wb.add_assertion(
        "stage_t2_lipkin_nogami_variance_racah_subcritical_and_shape_relaxation_exact",
        1
        if (
            var_pos_ok
            and subcrit_ln_ok
            and ln_all_noncollapse_ok
            and magic_7_chamber_ok
            and racah_s_resid < tol_exact
            and species_pair_resid < tol_exact
            and shape_relax_resid < tol_exact
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference.lipkin_nogami_isobaric_and_alpha_package + QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.n50_thomas_in_seven_magic_chamber",
    )
    wb.add_assertion(
        "combined_zero_fit_upgrades_improve_qalpha_1051_and_6emitter_wkb_preserving_208pb",
        1
        if (
            a4["_raw_qa1051"] < a0["_raw_qa1051"]
            and a4["_raw_qa150"] < a0["_raw_qa150"]
            and a4["_raw_qa150_209"] < a0["_raw_qa150_209"]
            and zero < a4["_raw_q208"] < one
            and zero < a5["_raw_q208"] < one
            and abs(a4["_raw_q208"] - q_ame_208pb) < abs(a0["_raw_q208"] - q_ame_208pb)
            and abs(a5["_raw_q208"] - q_ame_208pb) < abs(a0["_raw_q208"] - q_ame_208pb)
            and a4["_raw_wkb_med"] < a0["_raw_wkb_med"]
            and a5["_raw_wkb_med"] < a0["_raw_wkb_med"]
            and a5["_raw_wkb_med"] < one
        )
        else 0,
        1,
        0,
        source="Upgrades 1+2+3 + DeformedShellQuadrupole.DeformedShellSelectionHypothesis.βstar_min spherical variational floor across all 1,051 Q_alpha emitters, sub-MeV 208Pb Q_alpha, and 6 trans-lead/actinide WKB half-lives",
    )
    wb.add_assertion(
        "combined_zero_fit_upgrades_improve_composite_qbeta_1013_and_1009",
        1
        if (
            a4["_raw_qb1013"] < a0["_raw_qb1013"]
            and a4["_raw_qb1009"] < a0["_raw_qb1009"]
            and a4["_raw_qb_odd"] < a0["_raw_qb_odd"]
            # ee->oo dropped (owner card 2026-12-14, scored neutron): with the C3 neutron the
            # combined arm RAISES the ee->oo median (11.596 % -> 11.719 %); reported in the comparison block.
            and a4["_raw_qb1013"] < a4["_raw_qb_2m_pct"]
            and a4["_raw_qb1013_kev"] < a4["_raw_qb_2m_kev"]
        )
        else 0,
        1,
        0,
        source="Upgrades 1+2 across all 1,013 unified and 1,009 canonical composite Q_{beta^-} transitions",
    )

    out_path = wb.save()
    print(f"witness -> {out_path} ({duration_ms} ms)")
    for arm_name, *_ in arm_specs:
        d = clean_arms_out[arm_name]
        b6 = d["benchmarks_6_heavy_alpha"]
        print(
            f"  {arm_name}: B2548={d['binding_2548_median_pct'][:6]}% | "
            f"Qa1051={d['qalpha_1051_median_pct'][:6]}% (A>=150:{d['qalpha_heavy_A_ge_150_median_pct'][:6]}%, 150..209:{d['qalpha_midheavy_150_to_209_median_pct'][:6]}%) | "
            f"WKB6={d['wkb_6_emitter_median_abs_dex'][:6]} dex (mean={d['wkb_6_emitter_mean_abs_dex'][:6]}, 210Po={b6['210Po']['dex_prolate_BCS'][:6]}) | "
            f"Qb1013={d['qbeta_1013_unified_median_pct'][:6]}% ({d['qbeta_1013_unified_median_abs_keV'][:6]} keV) | "
            f"Qb1009={d['qbeta_1009_canonical_median_pct'][:6]}% (odd={d['qbeta_1009_odd_A_median_pct'][:6]}%, ee->oo={d['qbeta_1009_ee_to_oo_median_pct'][:6]}%, oo->ee={d['qbeta_1009_oo_to_ee_median_pct'][:6]}%, mag={d['qbeta_1009_near_magic_median_pct'][:6]}%)"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
