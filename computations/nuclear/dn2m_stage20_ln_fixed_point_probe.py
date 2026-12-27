#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit dn2m stage-2 arm (qou-dn2m): C1's derived deformation energy E_def(beta2, beta4, gamma) with the shell correction taken from the converged full deformed oscillator (kappa = 1, Delta N <= 2 hexadecapole, N_max = 24, Strutinsky order 6 width 1.2), on top of production arm_4.
# float64_declared: only the single-particle spectrum (binary64 eigenvalues, bound <= 1e-10 hw0) and the binary64 LN pairing correction on it, converted exactly into the 95-digit pipeline (PREREGISTRATION_dn2m_stage2_qalpha_converged_shell.md section 3).
# measured_inputs_declared: only the three calibrations of three-calibration-discipline.md enter a predicted number: Cal_e (CODATA m_e, M_E_MEV), Cal_q (the q_0 pin on CODATA m_p/m_e, in the Cottingham call) and Cal_pi (PDG m_pi+-, M_PI_PM_MEV_VALIDATION, CAL-3 despite its name). AME2020 masses and Q values are comparison targets only; the scope is chosen by (Z, N) labels alone.
"""
dn2m_stage8_species_d_scored_probe.py: bean qou-dn2m, stage 8 (c1bP with D = 11/500, D_Thomas, or the corpus well's D_p, D_n).
Preregistered in PREREGISTRATION_dn2m_stage8_species_d_scored.md. Phases: DN2M_S8_PHASE=prep writes inputs;
dn2m_stage8_level_sets.py builds per-D tables; default phase scores.

Preregistered before its first run in
`computations/nuclear/PREREGISTRATION_dn2m_stage4_deformed_pairing.md`: stage 3' (N_max = 26) plus the
Strutinsky pairing correction delta P = -(E_corr - E_corr~) from production arm_4's own LN rule, applied
on the deformed oscillator levels at every grid point (arms c1bP primary, c1aP diagnostic).

A copy of C1's producer (`c1_qalpha_b2b4gamma_energy_min_probe.py`, PR #13422). Sections 1-5 are
unchanged. In section 6 the Strutinsky table de(M; g) is built with `deformed_oscillator_dn2.py`
(stage 1' spectrum) in place of the single-j library. E_def, grid, scope, arms and scoring are C1's.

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
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

WORK_DPS = 95
OUT_DPS = 85
# Stage 20 LN arm (PREREGISTRATION_dn2m_stage20_ln_fixed_point.md): DN2M_LN_FP=1 iterates to the fixed point
# (change below 1e-40 dbar, cap 20000); DN2M_LN_MW is the window half-width (10 on main).
LN_FP = os.environ.get("DN2M_LN_FP", "") == "1"
LN_MW = int(os.environ.get("DN2M_LN_MW", "10"))
LN_CAP = 20000
# Stage 22 (PREREGISTRATION_dn2m_stage22_ln_smooth_reference.md): DN2M_LN_REF=quantile uses the quantiles of the
# smoothed doublet-counting function as the LN reference spectrum and renormalises G on it.
LN_REF_Q = os.environ.get("DN2M_LN_REF", "") == "quantile"
LN_ARM = ("fp" if LN_FP else "p10") + ("" if LN_MW == 10 else f"-mw{LN_MW}") + ("-q" if LN_REF_Q else "") + ("-gs" if os.environ.get("DN2M_GAP", "") == "surface" else "")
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
    # Stage 20 (PREREGISTRATION_dn2m_stage20_ln_fixed_point.md): same damped steps to the fixed point.
    ln_tol = mp.mpf(10) ** (-40)
    ln_cap_hits: list[tuple[str, int]] = []
    ln_last_resid: dict[int, mp.mpf] = {}
    ln_steps: dict[int, int] = {}
    q_lvls: list = []
    if LN_REF_Q:
        # e_j with N(e_j) = j + 1/2, N(e) = sum_k (1 + erf((e - eps_k)/hw_ref_ln))/2 (same Gaussian as g_tilde)
        e_lo_q = min(eps_sph_all) - mp.mpf(40) * hw_ref_ln
        e_hi_q = max(eps_sph_all) + mp.mpf(40) * hw_ref_ln
        for j_q in range(len(eps_sph_all)):
            tgt_q = mp.mpf(j_q) + half
            lo_q, hi_q = e_lo_q, e_hi_q
            for _ in range(330):  # bisection: the bracket shrinks below 10^-95 of its start
                mid_q = half * (lo_q + hi_q)
                if mp.fsum(half * (one + mp.erf((mid_q - e_v) / hw_ref_ln)) for e_v in eps_sph_all) < tgt_q:
                    lo_q = mid_q
                else:
                    hi_q = mid_q
            q_v = half * (lo_q + hi_q)
            q_lvls.append(q_v)
            e_lo_q = q_v
    for m_even in range(4, 192, 2):
        jf = m_even // 2
        mw = LN_MW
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
        if LN_REF_Q:
            lam_q = half * (q_lvls[jf - 1] + q_lvls[jf])
            eps_unif = [q_lvls[lo_idx + i_w] - lam_q for i_w in range(k_win)]
            g_pair_ref = one / (half * mp.fsum(one / mp.sqrt(x_q ** 2 + delta_bar_ref ** 2) for x_q in eps_unif))
        dc_u = delta_bar_ref
        l2_u = g_pair_ref / eight
        v2_u = [one if i_w < n_occ_win else zero for i_w in range(k_win)]
        for _ in range(LN_CAP if LN_FP else 8):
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
            dc_un = g_pair_ref * uvs_u
            if LN_FP and abs(l2_un - l2_u) < ln_tol * delta_bar_ref and abs(dc_un - dc_u) < ln_tol * delta_bar_ref:
                break
            l2_u = half * (l2_u + l2_un)
            dc_u = half * (dc_u + dc_un)
        else:
            if LN_FP:
                ln_cap_hits.append(("uniform", m_even))
        deff_unif = dc_u + two * l2_u

        # Actual discrete Mayer-Jensen Kramers spectrum LN solution:
        delta_cur = delta_bar_ref
        lam2_cur = g_pair_ref / eight
        v2_vec = [one if i_w < n_occ_win else zero for i_w in range(k_win)]
        lam1_cur = ef_mid
        s2_m = zero
        for step_outer in range(LN_CAP if LN_FP else 10):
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
            ln_last_resid[m_even] = max(abs(delta_new - delta_cur), abs(lam2_new - lam2_cur)) / delta_bar_ref
            delta_cur = half * (delta_cur + delta_new)
            lam2_cur = half * (lam2_cur + lam2_new)
            if LN_FP and ln_last_resid[m_even] < ln_tol:
                ln_steps[m_even] = step_outer + 1
                break
        else:
            if LN_FP:
                ln_cap_hits.append(("discrete", m_even))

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
        ("arm_4_combined_ln_shared_hf_pauli_y1", True, True, True, "y1"),
    ]
    parts_arm4: dict[tuple[int, int], tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]] = {}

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
            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)
            b2_eff, th2_sq, b4_eff = beta2_beta4_eff(zi, ni, use_ln)

            dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2_sq) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
            pu = (three * w_tet) / mp.sqrt(am)
            dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)

            sh_sph = (sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) if (zi < 215 and ni < 215) else zero
            sh_d = ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq)) if (zi < 215 and ni < 215) else zero
            c2_bw = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_val)
            db_def = (y20_norm / two) * c2_bw * (b2_eff ** 2)
            c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)
            comp_42 = ((y20_norm * c2_bw) / (y40_norm * c4_bw)) if c4_bw > zero else zero
            db_def += (y40_norm / two) * c4_bw * ((b4_eff * comp_42) ** 2)
            # main's spherical variational floor (owner ruling 2026-12-15, betastar_min):
            tot_def_sh = max(sh_sph, sh_d + db_def) if use_hf_relax else (sh_d + db_def)
            b_oct_v = octupole_binding_zn(zi, ni)
            pauli_blk = pauli_4n_core_and_seniority_blocking_mev(zi, ni, th2_sq) if use_pauli_blk else zero

            # Stage 8 / A1: c1bP removes main's whole spherical+deformed shell term tot_def_sh (db_def slot 0).
            parts_arm4[(zi, ni)] = (tot_def_sh, zero, pauli_blk, dpair, ec_val, th2_sq)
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

    # ── 6. C1: derived deformation energy minimised over (beta2, beta4, gamma) (qou-9t44) ──
    import deformed_oscillator_dn2 as dho  # noqa: E402
    import numpy as np  # noqa: E402

    prod_w = json.loads(
        (HERE / "lipkin-nogami-shared-core-qbeta-qalpha.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]["ablation_arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]

    # Scope S_full (prereg section 1) is chosen by (Z, N) labels only; the measured Q_alpha is a comparison target.
    emitter_zn = [(int(t[0]), int(t[1])) for t in emitters_1051]
    band_parents = [
        (zi, ni) for zi, ni in emitter_zn
        if classify_nuclear_phase(zi, ni) == "bulkFccHoneycomb"
        and classify_nuclear_phase(zi - 2, ni - 2) == "bulkFccHoneycomb"
        and (zi, ni) in parts_arm4 and (zi - 2, ni - 2) in parts_arm4
    ]
    s_set: set[tuple[int, int]] = set()
    for zi, ni in band_parents:
        s_set.add((zi, ni))
        s_set.add((zi - 2, ni - 2))
    s19_qb_pairs = 0
    for za, na, _aa, _lbl, _qe, _in1009 in beta_1013:
        if (
            classify_nuclear_phase(za, na) == "bulkFccHoneycomb"
            and classify_nuclear_phase(za + 1, na - 1) == "bulkFccHoneycomb"
            and (za, na) in parts_arm4 and (za + 1, na - 1) in parts_arm4
        ):
            s_set.add((za, na))
            s_set.add((za + 1, na - 1))
            s19_qb_pairs += 1
    for zn in s_set:
        assert classify_nuclear_phase(*zn) == "bulkFccHoneycomb", zn
    m_needed = sorted({z for z, _n in s_set} | {n for _z, n in s_set})

    b2_grid = [mp.mpf(k) / 20 for k in range(8)]
    g_grid = [mp.mpf(0), mp.mpf(20), mp.mpf(40), mp.mpf(60)]
    b4_grid = [mp.mpf(k) / 100 for k in (-8, -4, 0, 4, 8, 12)]
    grid: list[tuple[mp.mpf, mp.mpf, mp.mpf]] = []
    for b2v in b2_grid:
        for gv in (g_grid if b2v > zero else [mp.mpf(0)]):
            for b4v in b4_grid:
                grid.append((b2v, gv, b4v))
    assert len(grid) == 174
    i_sph = grid.index((zero, zero, zero))

    # Stage-1' spectrum (prereg section 0): kappa = 1, P_2(rho^2 Y40), N_max = 24, order 6, width 1.2
    N_MAX_DN2, GS_DN2, ORD_DN2 = 26, 1.20, 6  # stage 3-prime: certified for M = 49..160
    ck_f = float(mp.nstr(c_kenyon_unit, 20))
    d_f = float(mp.nstr(d_nilsson_unit, 20))

    # ── Stage 8 (PREREGISTRATION_dn2m_stage8_species_d_scored.md): per-D level sets ──
    s8_dir = Path(os.environ.get("QOU_DN2M_S8_DIR", "/tmp/s19"))
    s8_dir.mkdir(parents=True, exist_ok=True)
    phase = os.environ.get("DN2M_S8_PHASE", "score")
    pair_keys: set[tuple[int, int]] = set()
    for zi, ni in s_set:
        for mv in (zi, ni):
            for me in ((mv,) if mv % 2 == 0 else (mv - 1, mv + 1)):
                pair_keys.add((me, zi + ni))
    pair_list = sorted(pair_keys)
    # Stage 26 (PREREGISTRATION_dn2m_stage26_surface_gap.md): DN2M_GAP=surface replaces the LN gap 3 w_tet/sqrt(A) by
    # Moller-Nix's r_mac/M^(1/3) (B_s = 1), r_mac = 4.80 MeV a LABELLED MEASURED INPUT (fitted to odd-even mass
    # differences, Nucl. Phys. A536 (1992) 20); exploratory sensitivity arm only, never a derived gap.
    gap_surface = os.environ.get("DN2M_GAP", "") == "surface"
    r_mac_mev = mp.mpf("4.80")
    pk_db = [
        float(mp.nstr(((r_mac_mev / mp.cbrt(mp.mpf(_m))) if gap_surface else ((three * w_tet) / mp.sqrt(mp.mpf(a_))))
                      / (hw_bm_pref * (mp.mpf(a_) ** (-one / three))), 20))
        for _m, a_ in pair_list
    ]
    d_thomas = (q0 - one) / (four * q0 * q0)
    tab_path = HERE / "dn2m-stage8-bin-d-table.result.json"
    bin_tab = json.loads(tab_path.read_text(encoding="utf-8")) if tab_path.exists() else {"bins": [], "rows": []}
    if phase != "prep":
        assert tab_path.exists(), "bin D table missing"
    d_sets = {"d11_500": float(mp.nstr(mp.mpf(11) / mp.mpf(500), 20)), "thomas": float(mp.nstr(d_thomas, 20))}
    bins = [tuple(b_) for b_ in bin_tab["bins"]]
    for row_b in bin_tab["rows"]:
        d_sets[f"well_{row_b['bin'][0]}_{row_b['species']}"] = float(row_b["D_F"])
    if phase == "prep":
        (s8_dir / "inputs.json").write_text(json.dumps({
            "ck_f": ck_f, "m_needed": m_needed, "pair_list": pair_list, "pk_db": pk_db, "d_sets": d_sets,
            "grid": [[float(mp.nstr(x, 20)) for x in g_] for g_ in grid], "N_MAX": N_MAX_DN2, "GS": GS_DN2, "ORD": ORD_DN2,
        }, default=_mpf_strict_json_default))
        print("prep written", s8_dir / "inputs.json", d_sets)
        return 0

    de_sets: dict[str, list[dict[int, mp.mpf]]] = {}
    dp_sets: dict[str, list[dict[tuple[int, int], mp.mpf]]] = {}
    nmax_gap_sets: dict[str, mp.mpf] = {}
    resid_sets: dict[str, float] = {}
    c1bp_set_arm: dict[str, Any] = {}
    bound_sets: dict[str, float] = {}
    only_keys = os.environ.get("DN2M_S8_SCORE_ONLY")
    if only_keys:
        d_sets = {k_: v_ for k_, v_ in d_sets.items() if k_ in only_keys.split(",")}
    s19_mmin = int(os.environ.get("DN2M_S19_MMIN", "0"))
    if s19_mmin:
        s_set = {zn for zn in s_set if min(zn) >= s19_mmin}  # amendment A1: certified particle numbers only
    m_cert = [m_ for m_ in m_needed if m_ >= s19_mmin]
    for key in d_sets:
        sd = json.loads((s8_dir / f"set-{key}.json").read_text(encoding="utf-8"))
        assert abs(sd["D"] - d_sets[key]) == 0.0, key
        de_l, dp_l = [], []
        tmax = zero
        for ig in range(len(grid)):
            r26 = {int(k_): mp.mpf(v_) for k_, v_ in sd["de26"][ig].items()}
            r25 = {int(k_): mp.mpf(v_) for k_, v_ in sd["de25"][ig].items()}
            tmax = max(tmax, max(abs(r26[m_] - r25[m_]) for m_ in m_cert))
            de_l.append(r26)
            dpv = [mp.mpf(v_) for v_ in sd["dP"][ig]]
            row_p: dict[tuple[int, int], mp.mpf] = {}
            pidx = {p_: i_ for i_, p_ in enumerate(pair_list)}
            for zi, ni in s_set:
                for mv in (zi, ni):
                    if mv % 2 == 0:
                        val = dpv[pidx[(mv, zi + ni)]]
                    else:
                        val = half * (dpv[pidx[(mv - 1, zi + ni)]] + dpv[pidx[(mv + 1, zi + ni)]])
                    row_p[(mv, zi + ni)] = val
            dp_l.append(row_p)
        de_sets[key], dp_sets[key] = de_l, dp_l
        nmax_gap_sets[key] = tmax
        resid_sets[key] = sd["ln_resid_max"]
        c1bp_set_arm[key] = sd.get("ln_arm", {"fp": False, "mw": 10})
        if LN_ARM != "p10":
            want_arm = {"fp": LN_FP, "mw": LN_MW, **({"ref": "quantile"} if LN_REF_Q else {})}
            assert c1bp_set_arm[key] == want_arm, (key, c1bp_set_arm[key])
        bound_sets[key] = sd["eig_bound_max"]
    a_min_s = min(z + n for z, n in s_set)
    hw176 = hw_bm_pref * (mp.mpf(a_min_s) ** (-one / three))
    nmax_gap_kev = {k_: v_ * hw176 * thousand for k_, v_ in nmax_gap_sets.items()}

    def bin_of(a_: int) -> int:
        return next(b_[0] for b_ in bins if b_[0] <= a_ < b_[1])

    def sets_for(arm: str, zi: int, ni: int) -> tuple[str, str]:
        if arm == "d11_500":
            return "d11_500", "d11_500"
        if arm == "thomas":
            return "thomas", "thomas"
        b0 = bin_of(zi + ni)
        return f"well_{b0}_Z", f"well_{b0}_N"

    i_sph = grid.index((zero, zero, zero))
    c_alpha2 = five / (four * mp.pi)
    c_alpha4 = nine / (four * mp.pi)
    tie_tol = mp.mpf(10) ** (-60)

    def sh_at(ig: int, zi: int, ni: int, kp: str, kn: str) -> mp.mpf:
        a_ = zi + ni
        return de_sets[kp][ig][zi] + dp_sets[kp][ig][(zi, a_)] + de_sets[kn][ig][ni] + dp_sets[kn][ig][(ni, a_)]

    def minimise(arm: str) -> dict[tuple[int, int], dict[str, Any]]:
        per: dict[tuple[int, int], dict[str, Any]] = {}
        for zi, ni in sorted(s_set):
            kp, kn = sets_for(arm, zi, ni)
            am = mp.mpf(zi + ni)
            hw_a = hw_bm_pref * (am ** (-one / three))
            _sh_d, _db, _pb, _dp, ec_val, _th2 = parts_arm4[(zi, ni)]
            es = a_surf_tfcg * (am ** (two / three))
            c2 = max(zero, (two / five) * es - (one / five) * ec_val)
            c4 = max(zero, es - (five / mp.mpf(27)) * ec_val)
            de0 = sh_at(i_sph, zi, ni, kp, kn)
            best_i, best_e = i_sph, zero
            for ig, (b2v, gv, b4v) in enumerate(grid):
                e_ld = c2 * c_alpha2 * (b2v ** 2) + c4 * c_alpha4 * (b4v ** 2)
                e_v = e_ld + hw_a * (sh_at(ig, zi, ni, kp, kn) - de0)
                if e_v < best_e - tie_tol:
                    best_i, best_e = ig, e_v
                elif abs(e_v - best_e) <= tie_tol:
                    cb, cg, c4b = grid[best_i]
                    if (b2v, abs(b4v), gv) < (cb, abs(c4b), cg):
                        best_i, best_e = ig, e_v
            b2s, _gs, b4s = grid[best_i]
            per[(zi, ni)] = {
                "best_i": best_i, "E_def": best_e,
                "E_LD": c2 * c_alpha2 * (b2s ** 2) + c4 * c_alpha4 * (b4s ** 2),
                "shell_star": hw_a * sh_at(best_i, zi, ni, kp, kn), "shell_sph": hw_a * de0, "hw": hw_a,
            }
        return per

    arms = tuple(a_ for a_ in ("d11_500", "thomas", "well") if a_ in d_sets or (a_ == "well" and any(k_.startswith("well_") for k_ in d_sets)))
    per_arm = {arm: minimise(arm) for arm in arms}


    def binding_c1(zi: int, ni: int, mode: str) -> mp.mpf:
        b_base = bmap[(zi, ni)]
        if (zi, ni) not in s_set:
            return b_base
        sh_d, db_def_v, pauli_old, dpair_old, _ec, _th2 = parts_arm4[(zi, ni)]
        pn = per_arm[mode][(zi, ni)]
        am = mp.mpf(zi + ni)
        b2s = grid[pn["best_i"]][0]
        th2s = (b2s / (c_theta2_ms * (am ** (-one / three)))) ** 2
        pauli_new = pauli_4n_core_and_seniority_blocking_mev(zi, ni, th2s)
        dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2s) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
        pu = (three * w_tet) / mp.sqrt(am)
        dpair_new = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)
        b_core = b_base - sh_d - db_def_v + pauli_old - pauli_new - dpair_old + dpair_new
        return b_core - pn["shell_star"] - pn["E_LD"]

    if os.environ.get("DN2M_S9_DIAG") and "thomas" in per_arm:
        # Stage 9 diagnostic (PREREGISTRATION_dn2m_stage9_heavy_qalpha_diagnostic.md): per-term decomposition.
        def parts_c1(zi: int, ni: int) -> dict[str, mp.mpf]:
            sh_d, _dbz, pauli_old, dpair_old, _ec, th2_old = parts_arm4[(zi, ni)]
            pn = per_arm["thomas"][(zi, ni)]
            am = mp.mpf(zi + ni)
            b2s = grid[pn["best_i"]][0]
            th2s = (b2s / (c_theta2_ms * (am ** (-one / three)))) ** 2
            pauli_new = pauli_4n_core_and_seniority_blocking_mev(zi, ni, th2s)
            dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2s) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
            pu = (three * w_tet) / mp.sqrt(am)
            dpair_new = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)
            return {
                "shell_old": sh_d, "shell_new": -pn["shell_star"] - pn["E_LD"], "shell_new_only": -pn["shell_star"],
                "eld_new": -pn["E_LD"], "pauli": -(pauli_new - pauli_old), "pair": dpair_new - dpair_old,
                "th2_old": th2_old, "th2_new": th2s, "gi": pn["best_i"],
            }
        rows_d = []
        for zi, ni, ai, lbl, qe in emitters_1051:
            if ai < 210 or (zi, ni) not in s_set or (zi - 2, ni - 2) not in s_set:
                continue
            pp, dd = parts_c1(zi, ni), parts_c1(zi - 2, ni - 2)
            q4 = bmap[(zi - 2, ni - 2)] + bmap[(2, 2)] - bmap[(zi, ni)] + delta_be_qalpha_tfsd_mev(zi)
            qc = binding_c1(zi - 2, ni - 2, "thomas") + bmap[(2, 2)] - binding_c1(zi, ni, "thomas") + delta_be_qalpha_tfsd_mev(zi)
            # Q = B_d - B_p + ...: a term t contributes (t_d - t_p) to Q; arm difference uses (new - old).
            con = {
                "shell_spherical_and_def": (dd["shell_new_only"] - dd["shell_old"]) - (pp["shell_new_only"] - pp["shell_old"]),
                "E_LD": dd["eld_new"] - pp["eld_new"],
                "pauli": dd["pauli"] - pp["pauli"],
                "pair": dd["pair"] - pp["pair"],
            }
            rows_d.append({
                "Z": zi, "N": ni, "A": ai, "nuclide": lbl, "Q_AME": float(qe), "err_arm4": float(q4 - qe), "err_c1": float(qc - qe),
                "dQ": float(qc - q4), **{k_: float(v_) for k_, v_ in con.items()},
                "grid_parent": [float(x_) for x_ in grid[pp["gi"]]], "grid_daughter": [float(x_) for x_ in grid[dd["gi"]]],
                "th2_old_parent": float(pp["th2_old"]), "th2_old_daughter": float(dd["th2_old"]),
                "shape_change": pp["gi"] != dd["gi"],
            })
        (s8_dir / "stage9-diag.json").write_text(json.dumps(rows_d, default=_mpf_strict_json_default))
        print("stage9 diag rows", len(rows_d))
        return 0

    s19_dump: dict[str, list] = {}

    def score(mode: str) -> tuple[dict[str, Any], dict[str, mp.mpf]]:
        bfun = (lambda z, n: bmap[(z, n)]) if mode == "arm4" else (lambda z, n: binding_c1(z, n, mode))
        rel_b = [abs(bfun(z, n) - b_ame) / b_ame * hundred for z, n, _a, _l, b_ame, _m, _i in nuclides_2548]
        rel_b_s = [abs(bfun(z, n) - b_ame) / b_ame * hundred for z, n, _a, _l, b_ame, _m, _i in nuclides_2548 if (z, n) in s_set]
        q_lt150: list[mp.mpf] = []
        q_all, q150, q150_209, q180 = [], [], [], []
        s180, s150_209 = [], []
        cls: dict[str, list[mp.mpf]] = {"ee": [], "oddA": [], "oo": []}
        for zi, ni, ai, _lbl, qe in emitters_1051:
            qd = bfun(zi - 2, ni - 2) + bmap[(2, 2)] - bfun(zi, ni) + delta_be_qalpha_tfsd_mev(zi)
            rp = abs(qd - qe) / qe * hundred
            q_all.append(rp)
            if ai >= 150:
                q150.append(rp)
            else:
                q_lt150.append(rp)
            if 150 <= ai < 210:
                q150_209.append(rp)
                s150_209.append(qd - qe)
            if 180 <= ai <= 209:
                q180.append(rp)
                s180.append(qd - qe)
                key = "oddA" if ai % 2 == 1 else ("ee" if zi % 2 == 0 else "oo")
                cls[key].append(rp)
        qb13, qb09, qb13k, qb09k, qbdom, qbdom09 = [], [], [], [], [], []
        n_dom = 0
        for za, na, _aa, _lbl, qe, in1009 in beta_1013:
            in_dom = (za, na) in s_set and (za + 1, na - 1) in s_set
            bf = bfun if in_dom else (lambda z, n: bmap[(z, n)])
            qp = q_n_arm + (bf(za + 1, na - 1) - bf(za, na)) + delta_be_qbeta_tfsd_mev(za)
            rp = abs(qp - qe) / qe * hundred
            qb13.append(rp)
            qb13k.append(abs(qp - qe) * thousand)
            if in_dom:
                n_dom += 1
                qbdom.append(rp)
            if os.environ.get("DN2M_S19_DUMP"):
                s19_dump.setdefault(mode, []).append([za, na, bool(in1009), bool(in_dom), str(qe), str(qp)])
            if in1009:
                qb09.append(rp)
                qb09k.append(abs(qp - qe) * thousand)
                if in_dom:
                    qbdom09.append(rp)
        raw = {
            "qb13": _median(qb13), "qb09": _median(qb09),
            "b": _median(rel_b), "qa": _median(q_all), "q150": _median(q150),
            "q150_209": _median(q150_209), "q180": _median(q180), "s180": _median(s180),
        }
        out = {
            "binding_2548_median_pct": fmt(raw["b"]),
            "binding_S_full_median_pct": fmt(_median(rel_b_s)),
            "binding_S_full_count": len(rel_b_s),
            "qalpha_A_lt_150_median_pct": fmt(_median(q_lt150)),
            "qalpha_1051_median_pct": fmt(raw["qa"]),
            "qalpha_A_ge_150_median_pct": fmt(raw["q150"]),
            "qalpha_150_to_209_median_pct": fmt(raw["q150_209"]),
            "qalpha_180_to_209_median_pct": fmt(raw["q180"]),
            "qalpha_180_to_209_count": len(q180),
            "qalpha_180_to_209_signed_median_MeV": fmt(raw["s180"]),
            "qalpha_150_to_209_signed_median_MeV": fmt(_median(s150_209)),
            "qalpha_180_to_209_by_parent_class_median_pct": {k: fmt(_median(v)) for k, v in cls.items()},
            "qalpha_180_to_209_by_parent_class_count": {k: len(v) for k, v in cls.items()},
            "qbeta_1013_two_mass_median_pct": fmt(raw["qb13"]),
            "qbeta_1013_two_mass_median_abs_keV": fmt(_median(qb13k)),
            "qbeta_1009_two_mass_median_pct": fmt(raw["qb09"]),
            "qbeta_1009_two_mass_median_abs_keV": fmt(_median(qb09k)),
            "qbeta_c1bp_domain_count_1013": n_dom,
            "qbeta_c1bp_domain_median_pct_1013": fmt(_median(qbdom)),
            "qbeta_c1bp_domain_count_1009": len(qbdom09),
            "qbeta_c1bp_domain_median_pct_1009": fmt(_median(qbdom09)),
        }
        return out, raw

    arm4_out, arm4_raw = score("arm4")
    outs = {}
    raws = {}
    for arm in arms:
        outs[arm], raws[arm] = score(arm)
    if os.environ.get("DN2M_S19_DUMP"):
        Path(os.environ["DN2M_S19_DUMP"]).write_text(json.dumps(s19_dump, default=_mpf_strict_json_default))
    ref_resid = max(
        abs(arm4_raw["qa"] - mp.mpf(prod_w["qalpha_1051_median_pct"])),
        abs(arm4_raw["b"] - mp.mpf(prod_w["binding_2548_median_pct"])),
        abs(arm4_raw["q150_209"] - mp.mpf(prod_w["qalpha_midheavy_150_to_209_median_pct"])),
        abs(arm4_raw["qb13"] - mp.mpf(prod_w["qbeta_1013_two_mass_subtraction_median_pct"])),
        abs(arm4_raw["qb09"] - mp.mpf(prod_w["qbeta_1009_two_mass_subtraction_median_pct"])),
    )


    def boundary_counts(pnd: dict[tuple[int, int], dict[str, Any]]) -> tuple[int, int]:
        dfm = onb = 0
        for pn_v in pnd.values():
            b2s_v, _g_v, b4s_v = grid[pn_v["best_i"]]
            if pn_v["best_i"] != i_sph:
                dfm += 1
                if b2s_v == b2_grid[-1] or b4s_v in (b4_grid[0], b4_grid[-1]):
                    onb += 1
        return dfm, onb

    bcounts = {arm: boundary_counts(per_arm[arm]) for arm in arms}
    edef_bands = {}
    for arm in arms:
        edef_bands[arm] = {}
        for lo_b, hi_b in bins:
            e_v = [v_["E_def"] for k_, v_ in per_arm[arm].items() if lo_b <= sum(k_) < hi_b]
            edef_bands[arm][f"{lo_b}_{hi_b}"] = fmt(_median(e_v))
    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)
    wb = WitnessBuilder(f"dn2m-stage20-ln-{LN_ARM}", engine="mpmath", output_dir=HERE)
    wb.set_description(
        f"dn2m stage 20 (qou-11j1), preregistered in PREREGISTRATION_dn2m_stage20_ln_fixed_point.md, LN arm {LN_ARM} "
        "(P10 = the fixed 10/8 damped steps of main; FP = the same steps to the fixed point; mw = LN window half-width), "
        "on the stage-19 scorer (two-mass Q_beta, amendment A1 Z, N >= 49). Stage 8: c1bP (stage 4) with "
        "the l^2 strength D = 11/500, D_Thomas = (q0-1)/(4 q0^2) (#15352), or D_p, D_n from the corpus well per A bin. "
        "fitted_parameters = 0, selected = 'none'."
    )
    wb.set_content_block("thm:lipkin-nogami-shared-core-qbeta-qalpha")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0, "selected": "none",
        "preregistration": "computations/nuclear/PREREGISTRATION_dn2m_stage20_ln_fixed_point.md",
        "stage19_preregistration": "computations/nuclear/PREREGISTRATION_dn2m_stage19_c1bp_qbeta.md",
        "stage8_preregistration": "computations/nuclear/PREREGISTRATION_dn2m_stage8_species_d_scored.md",
        "built_on_stage4": "computations/nuclear/PREREGISTRATION_dn2m_stage4_deformed_pairing.md",
        "bin_d_table": "computations/nuclear/dn2m-stage8-bin-d-table.result.json",
        "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3",
    })
    wb.add_data("d_sets", {k_: repr(v_) for k_, v_ in d_sets.items()})
    wb.add_data("diagnostics", {
        "convergence_keV_at_A_min_S_per_set": {k_: mp.nstr(v_, 6) for k_, v_ in nmax_gap_kev.items()},
        "ln_final_gap_residual_over_dbar_max_per_set": {k_: repr(v_) for k_, v_ in resid_sets.items()},
        "eigenvalue_bound_hw_max_per_set": {k_: repr(v_) for k_, v_ in bound_sets.items()},
        "arm4_reference_vs_production_witness_resid": fmt(ref_resid),
        "ln_arm": {"fixed_point": LN_FP, "window_half_width": LN_MW},
        "arm4_ln_cap_hits": [list(h_) for h_ in ln_cap_hits],
        "arm4_ln_last_step_resid_over_dbar_max": fmt(max(ln_last_resid.values())),
        "arm4_ln_steps_max": max(ln_steps.values()) if ln_steps else None,
        "c1bp_ln_set_arm": {k_: sd_arm for k_, sd_arm in c1bp_set_arm.items()},
        "deformed_and_boundary_counts": {arm: list(v_) for arm, v_ in bcounts.items()},
        "median_E_def_per_bin_MeV": edef_bands,
    })
    wb.add_data("arms", {"arm_4_production_reference": arm4_out, **{f"c1bP_{arm}": outs[arm] for arm in arms}})
    if LN_ARM == "p10":
        wb.add_assertion(
            "arm4_reference_reproduces_production_witness",
            1 if ref_resid < mp.mpf(10) ** (-60) else 0, 1, 0, source="lipkin-nogami-shared-core-qbeta-qalpha.witness.json arm_4",
        )
    if LN_FP:
        wb.add_assertion("arm4_ln_every_entry_reaches_fixed_point", len(ln_cap_hits), 0, 0, source="stage 20 FP arm")
    if "well" in raws:
        w_raw = raws["well"]
        dfm_w, onb_w = bcounts["well"]
        wb.add_data("preregistered_outcome", {
            "refutation_i_well_qalpha_1051_above_arm4": bool(w_raw["qa"] > arm4_raw["qa"]),
            "refutation_ii_well_binding_2548_above_arm4": bool(w_raw["b"] > arm4_raw["b"]),
            "refutation_iii_well_boundary_more_than_half": bool(dfm_w > 0 and 2 * onb_w > dfm_w),
            "void_iv_any_set_certificate_ge_1_keV": bool(any(v_ >= one for v_ in nmax_gap_kev.values())),
        })
    out_path = wb.save({"q0Anchor": "proton"})
    print(f"witness -> {out_path} ({duration_ms} ms)")
    for nm, d in (("arm4", arm4_out), *((a_, outs[a_]) for a_ in arms)):
        print(f"  {nm}: B2548={d['binding_2548_median_pct'][:6]}% Qa1051={d['qalpha_1051_median_pct'][:6]}% "
              f"<150={d['qalpha_A_lt_150_median_pct'][:6]}% >=150={d['qalpha_A_ge_150_median_pct'][:6]}% "
              f"150-209={d['qalpha_150_to_209_median_pct'][:6]}%")
    for nm, d in (("arm4", arm4_out), *((a_, outs[a_]) for a_ in arms)):
        print(f"  {nm}: Qb1013={d['qbeta_1013_two_mass_median_pct'][:6]}% Qb1009={d['qbeta_1009_two_mass_median_pct'][:6]}% "
              f"dom1009 n={d['qbeta_c1bp_domain_count_1009']} {d['qbeta_c1bp_domain_median_pct_1009'][:6]}%")
    print("  s19 qbeta pairs added:", s19_qb_pairs, "domain size", len(s_set))
    print("  cert keV:", {k_: mp.nstr(v_, 4) for k_, v_ in nmax_gap_kev.items()}, "bounds:", bcounts)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
