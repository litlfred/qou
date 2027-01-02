#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of the FCC two-channel symmetry-skin partition (Danielewicz isobaric slope), Fock-Slater proton Coulomb exchange and Myers-Swiatecki neutron-skin compression, Strutinsky k^2 = 4 harmonic stationary peel, and 4-body K_4 quantum star-mesh surface quartet across 2,548 nuclides, 1,013 Q_beta^-, 1,051 Q_alpha, and 36 mirror doublets.
"""
surface_symmetry_skin_and_alpha_quartet_probe.py — Certified 85-dps (95-dps working precision),
zero-float64 evaluator for Wave-9 Accuracy Slice B (`w9a2`), backing Stage-`T2` Lean module
`QOU/Nuclear/SurfaceSymmetrySkinAndAlphaQuartet.lean`.

Pre-registered prior to authoring in
`computations/nuclear/PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md`.

STRICT CALIBRATION & ANTI-FIT PROTOCOL (`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`)
--------------------------------------------------------------------------------------------
- Working precision: `95` decimal places (`QOU_OUTPUT_DPS = 85`), zero `float64` paths, zero fitted
  parameters (`fitted_parameters = 0`, `selected = "none"`), zero numerical root-finders,
  quadratures, or parameter grids.
- Evaluates all seven preregistered zero-fit ablation arms (`arm_0` through `arm_6`) across:
  (1) all `2,548` measured non-estimated `A >= 2` AME2020 nuclear bindings and rest masses;
  (2) all `1,013` measured `A >= 2` `Q_{beta^-} > 10 keV` transitions (plus the `1,009` canonical
      subset, mass-band and isospin-band signed biases, and `corr(Delta Q_beta, 1/A)`);
  (3) all `1,051` measured `Q_alpha > 0.5 MeV` emitters (plus all `1,119` exothermic `Q_alpha > 0`
      emitters, the `544` mid-mass `150 <= A < 210` emitters, the `337` heavy `A >= 210` emitters,
      `208Pb`, and the `6` canonical prolate-BCS WKB alpha half-life benchmarks);
  (4) all `37` measured `T = 1/2` mirror doublets (`A = 2 Z + 1`, `36` in the legacy `2,542` chart
      plus restored `3H / 3He`) auditing the Fock-Slater and neutron-skin Coulomb displacement
      energy.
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


def _pearson_corr(xs: list[mp.mpf], ys: list[mp.mpf]) -> mp.mpf:
    if len(xs) != len(ys) or len(xs) < 2:
        return mp.mpf(0)
    mx = _mean(xs)
    my = _mean(ys)
    num = mp.fsum((xv - mx) * (yv - my) for xv, yv in zip(xs, ys))
    dx = mp.fsum((xv - mx) ** 2 for xv in xs)
    dy = mp.fsum((yv - my) ** 2 for yv in ys)
    den = mp.sqrt(dx * dy)
    if den == mp.mpf(0):
        return mp.mpf(0)
    return num / den


def classify_simplicial_atlas(z_val: int, n_val: int) -> str:
    t24 = twenty_four_simplicial_tets(z_val + n_val)
    if t24 == 0:
        return "subTetrahedralK2K3"
    if t24 == 24:
        return "singleTetrahedronK4"
    return "multiSimplexComplex"


def verify_stage_t2_identities() -> dict[str, bool]:
    """Exact integer verification of all Stage-`T2` identities formalized in
    `QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet`."""
    m1_steps_ok = True
    for d_int in range(-12, 85):
        kin_step = (d_int ** 2) - ((d_int - 2) ** 2)
        wig_step = d_int * (d_int + 2) - (d_int - 2) * ((d_int - 2) + 2)
        lump_step = 2 * d_int * (d_int + 2) - 2 * (d_int - 2) * ((d_int - 2) + 2)
        scrub_step = (2 * (d_int ** 2) + 2 * d_int) - (2 * ((d_int - 2) ** 2) + 2 * (d_int - 2))
        if (
            kin_step != 4 * d_int - 4
            or wig_step != 4 * d_int
            or lump_step != 8 * d_int
            or scrub_step != 8 * d_int - 4
            or (lump_step - scrub_step) != 4
        ):
            m1_steps_ok = False

    m1_alpha_skin_ok = True
    for z_i in range(4, 100, 7):
        for n_i in range(z_i + 1, z_i + 45, 5):
            a_i = z_i + n_i
            s_prev = (a_i - 4) ** 2
            s_curr = a_i ** 2
            if ((n_i - 2) - (z_i - 2)) != (n_i - z_i):
                m1_alpha_skin_ok = False
            if (a_i + s_curr) - ((a_i - 4) + s_prev) <= 4:
                m1_alpha_skin_ok = False

    m2_fock_and_skin_ok = ((0 ** 4 - 0 ** 3) == 0) and ((1 ** 4 - 1 ** 3) == 0)
    for z_c in range(2, 50):
        exc = (z_c ** 4) - (z_c ** 3)
        if exc != (z_c ** 3) * (z_c - 1) or exc <= 0:
            m2_fock_and_skin_ok = False
    for a_v in range(5, 250, 11):
        for d_v in range(1, a_v, 6):
            r0_v = 1000
            d_sk = 3
            lhs = (a_v - d_v) * (r0_v - (a_v + d_v) * d_sk) + (a_v + d_v) * (r0_v + (a_v - d_v) * d_sk)
            if lhs != 2 * a_v * r0_v or not ((r0_v - (a_v + d_v) * d_v * d_sk) < r0_v):
                m2_fock_and_skin_ok = False

    def p1_poly(f_v: int) -> int:
        return 1 - 6 * f_v * (1 - f_v)

    def p2_poly(f_v: int) -> int:
        return -4 * f_v * (1 - f_v) * (1 - 2 * f_v)

    def f1_anti(f_v: int) -> int:
        return f_v - 3 * (f_v ** 2) + 2 * (f_v ** 3)

    def f2_anti(f_v: int) -> int:
        return -2 * (f_v ** 2) + 4 * (f_v ** 3) - 2 * (f_v ** 4)

    def f12_anti(f_v: int) -> int:
        return -2 * (f_v ** 2) + 12 * (f_v ** 3) - 26 * (f_v ** 4) + 24 * (f_v ** 5) - 8 * (f_v ** 6)

    m3_orth_and_hf_ok = (
        p1_poly(0) == 1
        and p1_poly(1) == 1
        and p2_poly(0) == 0
        and p2_poly(1) == 0
        and (f1_anti(1) - f1_anti(0)) == 0
        and (f2_anti(1) - f2_anti(0)) == 0
        and (f12_anti(1) - f12_anti(0)) == 0
    )
    for fv in range(-4, 6):
        for hv in range(-3, 4):
            r1 = (f1_anti(fv + hv) - f1_anti(fv)) - hv * p1_poly(fv)
            e1 = (hv ** 2) * (-3 + 6 * fv + 2 * hv)
            r2 = (f2_anti(fv + hv) - f2_anti(fv)) - hv * p2_poly(fv)
            e2 = (hv ** 2) * (-2 + 12 * fv - 12 * (fv ** 2) + (4 - 8 * fv) * hv - 2 * (hv ** 2))
            r12 = (f12_anti(fv + hv) - f12_anti(fv)) - hv * (p1_poly(fv) * p2_poly(fv))
            e12 = (hv ** 2) * (
                (-2 + 36 * fv - 156 * (fv ** 2) + 240 * (fv ** 3) - 120 * (fv ** 4))
                + (12 - 104 * fv + 240 * (fv ** 2) - 160 * (fv ** 3)) * hv
                + (-26 + 120 * fv - 120 * (fv ** 2)) * (hv ** 2)
                + (24 - 48 * fv) * (hv ** 3)
                - 8 * (hv ** 4)
            )
            if r1 != e1 or r2 != e2 or r12 != e12:
                m3_orth_and_hf_ok = False

    for si, sf, ci, cf, bm, dl in ((7, 11, 5, 9, 4, 3), (-2, 6, 8, 8, 5, -2)):
        bi = bm - dl
        bf = bm + dl
        eq_diff = (sf + cf * (bf ** 2)) - (si + ci * (bi ** 2))
        mid_diff = (sf + 2 * cf * bf * bm - cf * (bm ** 2)) - (si + 2 * ci * bi * bm - ci * (bm ** 2))
        if (eq_diff - mid_diff) != (cf - ci) * (dl ** 2):
            m3_orth_and_hf_ok = False

    m4_k4_quartet_ok = True
    denom_q = 44
    for num_f in range(0, denom_q + 1):
        # Cleared by denom_q^2: U(k) = 4 k (D - k), D^2 - U(k) = (D - 2 k)^2
        u_val = 4 * num_f * (denom_q - num_f)
        u_sym = 4 * (denom_q - num_f) * num_f
        if u_val != u_sym or (denom_q ** 2 - u_val) != ((denom_q - 2 * num_f) ** 2):
            m4_k4_quartet_ok = False
        if not (0 <= u_val <= denom_q ** 2):
            m4_k4_quartet_ok = False
    if (4 * 0 * denom_q) != 0 or (4 * denom_q * 0) != 0:
        m4_k4_quartet_ok = False
    for k_hi in range(denom_q // 2 + 3, denom_q):
        k_lo = k_hi - 2
        if k_hi + k_lo > denom_q:
            u_lo = 4 * k_lo * (denom_q - k_lo)
            u_hi = 4 * k_hi * (denom_q - k_hi)
            if not (u_lo - u_hi > 0):
                m4_k4_quartet_ok = False
    for k_hi in range(2, denom_q // 2 - 1):
        k_lo = k_hi - 2
        if k_hi + k_lo < denom_q:
            u_lo = 4 * k_lo * (denom_q - k_lo)
            u_hi = 4 * k_hi * (denom_q - k_hi)
            if not (u_lo - u_hi < 0):
                m4_k4_quartet_ok = False

    return {
        "m1_isobaric_kinetic_vs_wigner_steps_ok": m1_steps_ok,
        "m1_alpha_peel_isospin_and_skin_softening_ok": m1_alpha_skin_ok,
        "m2_fock_slater_zero_self_and_neutron_skin_balance_ok": m2_fock_and_skin_ok,
        "m3_strutinsky_2h_orthogonality_and_hf_midpoint_ok": m3_orth_and_hf_ok,
        "m4_k4_quartet_closure_bounds_and_peel_dichotomy_ok": m4_k4_quartet_ok,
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
    c_fock_slater = (five / four) * ((three / (two * mp.pi)) ** (two / three))

    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    # Derived Wigner coefficient (prop:wigner-coefficient-from-channel-split): kappa_W = (2z/3)(w_pn - w_like), z = 12.
    kappa_w_derived = (mp.mpf(2) * mp.mpf(12) / mp.mpf(3)) * (b_pair - b_like)
    # PREREGISTRATION_wigner_kappa_w_corrected_coefficient.md: the corrected statement
    # 36 kappa_W = 32 z (w_pn - w_like), so kappa_W = (8z/9)(w_pn - w_like) = (32/3)(...) at z = 12.
    # kappa_w_derived above is kept unchanged so arms 7-9 reproduce their preregistered run.
    kappa_w_corrected = (mp.mpf(8) * mp.mpf(12) / mp.mpf(9)) * (b_pair - b_like)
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

    # ── 1. Load All `2,548` Nuclides, `1,013` Beta, `1,119` (`1,051`) Alpha, & `36` Mirror Doublets ──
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

    mirror_36: list[tuple[int, int, str, str, mp.mpf]] = []
    for z_m in range(1, 60):
        if (z_m, z_m + 1) in meas_zn and (z_m + 1, z_m) in meas_zn:
            en_lo = ame_by_zn[(z_m, z_m + 1)]
            en_hi = ame_by_zn[(z_m + 1, z_m)]
            b_lo = mp.mpf(str(en_lo["binding_energy_total_keV"])) / thousand
            b_hi = mp.mpf(str(en_hi["binding_energy_total_keV"])) / thousand
            a_m = 2 * z_m + 1
            mirror_36.append(
                (
                    z_m,
                    a_m,
                    f"{a_m}{en_lo.get('element', '')}",
                    f"{a_m}{en_hi.get('element', '')}",
                    b_lo - b_hi,
                )
            )
            needed_zn.add((z_m, z_m + 1))
            needed_zn.add((z_m + 1, z_m))

    stage_t2_checks = verify_stage_t2_identities()

    # ── 2. Precompute Light Simplicial Regimes (`A = 2..16`) & Bulk FCC Scales ──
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
    kappa_pot = kappa_ss * (a_surf_tfcg / a_vol_tfcg)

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

    # ── 3. Precompute Bulk M1, M2, M3, and M4 Evaluators ──
    def y1_factor(xi: mp.mpf) -> mp.mpf:
        poly = (
            one
            - (five / two) * (xi ** 2)
            + (mp.mpf(15) / four) * (xi ** 3)
            - (mp.mpf(15) / four) * (xi ** 5)
        )
        exp_part = (mp.mpf(15) / four) * (xi ** 3) * ((one + xi) ** 2) * mp.exp(-two / xi)
        return poly + exp_part

    def ec_classical_y1(z_i: int, a_i: int) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = r0_pi_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * y1_factor(xi)

    def ec_fock_slater_skin_y1(z_i: int, n_i: int) -> mp.mpf:
        a_i = z_i + n_i
        if z_i < 2 or a_i < 1:
            return zero
        zm = mp.mpf(z_i)
        nm = mp.mpf(n_i)
        am = mp.mpf(a_i)
        z_hf = zm * (zm - one) - c_fock_slater * ((zm ** (four / three)) - zm)
        ua = am ** (-one / three)
        f_skin = (kappa_ss * ua) / (one + kappa_ss * ua)
        iso_i = (nm - zm) / am
        r0_base = r0_pi_fm * mp.cbrt(am)
        r_p = r0_base * (one - (one / three) * f_skin * iso_i * (one + iso_i))
        xi = a_diff_fm / r_p
        return (three / five) * (z_hf * e2_mev_fm / r_p) * y1_factor(xi)

    def eval_coulomb(z_i: int, n_i: int, coul_mode: str) -> mp.mpf:
        if coul_mode == "y1_hf_skin":
            return ec_fock_slater_skin_y1(z_i, n_i)
        return ec_classical_y1(z_i, z_i + n_i)

    def eval_symmetry_energy(z_i: int, n_i: int, sym_mode: str) -> mp.mpf:
        a_i = z_i + n_i
        am = mp.mpf(a_i)
        ua = am ** (-one / three)
        d_iso = abs(n_i - z_i)
        if sym_mode == "m1a":
            a_half = a_kin_fcc / (one + kappa_ss * ua)
            return -a_half * (mp.mpf(2 * (d_iso ** 2) + 2 * d_iso) / am)
        if sym_mode in ("kw_t1", "kw_4t2", "kw_t4", "kwc_t1", "kwc_4t2", "kwc_t4"):
            # PREREGISTRATION_wigner_kappa_w_three_arms.md: kinetic half of w8a5 kept,
            # linear-kink half replaced by kappa_W f(T)/A, kappa_W = 8 (b_pair - b_like) (derived).
            t2 = mp.mpf(d_iso)  # 2T
            base_mode = sym_mode.replace("kwc_", "kw_")
            kappa_w = kappa_w_corrected if sym_mode.startswith("kwc_") else kappa_w_derived
            if base_mode == "kw_t1":
                f_t = t2 * (t2 + two) / four          # T(T+1)
            elif base_mode == "kw_4t2":
                f_t = t2 * (t2 + four)                 # 4T(T+2) = D(D+4)
            else:
                f_t = t2 * (t2 + mp.mpf(8)) / four     # T(T+4)
            e_kin_half = -(a_kin_fcc / (one + kappa_ss * ua)) * (mp.mpf(d_iso ** 2) / am)
            return e_kin_half - kappa_w * (f_t / am)
        if sym_mode == "m1b":
            e_kin = -a_kin_k2 * (mp.mpf(d_iso ** 2) / am)
            e_pot = -(a_vol_tfcg / (one + kappa_pot * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)
            return e_kin + e_pot
        return -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)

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

    sh_tbl_p1 = build_shell_table(zero)
    sh_tbl_skew4 = build_shell_table(four)
    sh_tbl_p2 = [sh_tbl_skew4[idx] - sh_tbl_p1[idx] for idx in range(215)]

    def eval_shell_damped(zi: int, ni: int, th2_sq: mp.mpf, harmonic_mode: str) -> mp.mpf:
        if zi >= 215 or ni >= 215:
            return zero
        if harmonic_mode == "sym_1h":
            return (sh_tbl_p1[zi] + sh_tbl_p1[ni]) * mp.exp(-th2_sq)
        if harmonic_mode == "skew4_2h":
            return (sh_tbl_p1[zi] + sh_tbl_p1[ni]) * mp.exp(-th2_sq) + (
                sh_tbl_p2[zi] + sh_tbl_p2[ni]
            ) * mp.exp(-four * th2_sq)
        return (sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq)

    u_valence_tbl = [zero] * 259
    for idx_c in range(len(CLOSURES) - 1):
        m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
        for m_v in range(m0, min(m1 + 1, 259)):
            f_v = mp.mpf(m_v - m0) / mp.mpf(m1 - m0)
            u_valence_tbl[m_v] = four * f_v * (one - f_v)

    def surface_k4_quartet_zn(zi: int, ni: int) -> mp.mpf:
        up = u_valence_tbl[zi] if zi < len(u_valence_tbl) else zero
        un = u_valence_tbl[ni] if ni < len(u_valence_tbl) else zero
        if up == zero or un == zero:
            return zero
        return ((three * w_tet) / mp.cbrt(mp.mpf(zi + ni))) * up * un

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

    b24_cache: dict[tuple[int, int], tuple[mp.mpf, mp.mpf, mp.mpf]] = {}
    for zi, ni in sorted(needed_zn):
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        b2_0 = c_theta2_ms * ua
        b4_0 = c_theta4_ms * ua
        b2_raw = smooth_valence_interp(zi, ni, b2_prof_all_open)
        b4_raw = smooth_valence_interp(zi, ni, b4_prof_all_open)
        b2_eff = b2_raw / mp.sqrt(one + ((b2_raw / b2_0) ** 2))
        b4_eff = b4_raw / mp.sqrt(one + ((b4_raw / b4_0) ** 2))
        th2_sq = (b2_eff / b2_0) ** 2
        b24_cache[(zi, ni)] = (b2_eff, th2_sq, b4_eff)

    def gm_signed_nordheim_shift(z_odd: int, n_odd: int, am: mp.mpf, th2_sq_v: mp.mpf) -> mp.mpf:
        base_6 = (six * w_tet) / am
        _lp, al_p, _omp, _sorb_p, s_avg_p = valence_subshell_spin_info(z_odd)
        _ln, al_n, _omn, _sorb_n, s_avg_n = valence_subshell_spin_info(n_odd)
        s_signed_p = s_avg_p if al_p else (-s_avg_p)
        s_signed_n = s_avg_n if al_n else (-s_avg_n)
        sigma_pn = (s_signed_p * s_signed_n + th2_sq_v) / (one + th2_sq_v)
        return base_6 * (one + (one / three) * sigma_pn)

    def eval_bulk_res_part(
        zi: int,
        ni: int,
        sym_mode: str,
        coul_mode: str,
        harmonic_mode: str,
        use_k4_quartet: bool,
    ) -> mp.mpf:
        ai = zi + ni
        am = mp.mpf(ai)
        ec_val = eval_coulomb(zi, ni, coul_mode)
        if (zi, ni) == (2, 2):
            return b_k4_tfcg + (kramers_scale / two) - ec_val
        e_sym_val = eval_symmetry_energy(zi, ni, sym_mode)
        b2_eff, th2_sq, b4_eff = b24_cache[(zi, ni)]
        pu = (three * w_tet) / mp.sqrt(am)
        dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2_sq) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
        dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)
        sh_d = eval_shell_damped(zi, ni, th2_sq, harmonic_mode)
        c2_bw = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_val)
        # Deformation energy as its proved cost (prop:quadrupole-/hexadecapole-axisymmetric-jet-shape-factors, owner card 2027-01-02), floored at the spherical shape
        db_def = -y20_norm * c2_bw * (b2_eff ** 2)
        c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)
        comp_42 = ((y20_norm * c2_bw) / (y40_norm * c4_bw)) if c4_bw > zero else zero
        db_def -= y40_norm * c4_bw * ((b4_eff * comp_42) ** 2)
        b_oct_v = octupole_binding_zn(zi, ni)
        b_k4_v = surface_k4_quartet_zn(zi, ni) if use_k4_quartet else zero
        return (
            -a_surf_tfcg * (am ** (two / three))
            + e_sym_val
            + max(eval_shell_damped(zi, ni, zero, harmonic_mode), sh_d + db_def)
            + b_oct_v
            + b_k4_v
            + dpair
            - ec_val
        )

    def eval_bulk_isobaric_qbeta(
        za: int,
        na: int,
        sym_mode: str,
        coul_mode: str,
        beta_sh_mode: str,
        use_k4_quartet: bool,
    ) -> mp.mpf:
        aa = za + na
        am = mp.mpf(aa)
        ua = am ** (-one / three)
        d_sym = eval_symmetry_energy(za + 1, na - 1, sym_mode) - eval_symmetry_energy(za, na, sym_mode)
        ec_i = eval_coulomb(za, na, coul_mode)
        ec_f = eval_coulomb(za + 1, na - 1, coul_mode)
        d_coul = -(ec_f - ec_i)
        b2_i, _, b4_i = b24_cache[(za, na)]
        b2_f, _, b4_f = b24_cache[(za + 1, na - 1)]
        b2_mid = (b2_i + b2_f) / two
        db2 = b2_f - b2_i
        th2_mid = (b2_mid / (c_theta2_ms * ua)) ** 2
        sh_mid_i = eval_shell_damped(za, na, th2_mid, beta_sh_mode)
        sh_mid_f = eval_shell_damped(za + 1, na - 1, th2_mid, beta_sh_mode)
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
        dnp_dau = (
            gm_signed_nordheim_shift(za + 1, na - 1, am, th2_mid)
            if (((za + 1) % 2 == 1) and ((na - 1) % 2 == 1))
            else zero
        )
        p_par = pair_four_parity(pu_mid, -pu_mid + dnp_par, za % 2 == 0, na % 2 == 0)
        p_dau = pair_four_parity(pu_mid, -pu_mid + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)
        d_k4 = (
            (surface_k4_quartet_zn(za + 1, na - 1) - surface_k4_quartet_zn(za, na))
            if use_k4_quartet
            else zero
        )
        delta_b_iso = d_sym + d_coul + d_sh_hf + (p_dau - p_par) + d_k4
        return q_n_cott + delta_b_iso + delta_b_elec_tfs_mev(za)

    def eval_bulk_hf_midpoint_qalpha(
        zp: int,
        np_: int,
        b_he4_val: mp.mpf,
        sym_mode: str,
        coul_mode: str,
        harmonic_mode: str,
        use_k4_quartet: bool,
    ) -> mp.mpf:
        zd, nd = zp - 2, np_ - 2
        ap, ad = zp + np_, zd + nd
        am_p, am_d = mp.mpf(ap), mp.mpf(ad)
        ec_p = eval_coulomb(zp, np_, coul_mode)
        ec_d = eval_coulomb(zd, nd, coul_mode)
        es_p = eval_symmetry_energy(zp, np_, sym_mode)
        es_d = eval_symmetry_energy(zd, nd, sym_mode)

        b2_p, th2_p, b4_p = b24_cache[(zp, np_)]
        b2_d, th2_d, b4_d = b24_cache[(zd, nd)]
        b2_mid = (b2_p + b2_d) / two
        b4_mid = (b4_p + b4_d) / two
        th2_mid = (th2_p + th2_d) / two

        c2_p = max(zero, (two / five) * a_surf_tfcg * (am_p ** (two / three)) - (one / five) * ec_p)
        c2_d = max(zero, (two / five) * a_surf_tfcg * (am_d ** (two / three)) - (one / five) * ec_d)
        c4_p = max(zero, a_surf_tfcg * (am_p ** (two / three)) - (five / mp.mpf(27)) * ec_p)
        c4_d = max(zero, a_surf_tfcg * (am_d ** (two / three)) - (five / mp.mpf(27)) * ec_d)
        comp_p = ((y20_norm * c2_p) / (y40_norm * c4_p)) if c4_p > zero else zero
        comp_d = ((y20_norm * c2_d) / (y40_norm * c4_d)) if c4_d > zero else zero
        comp_mid = (comp_p + comp_d) / two

        delta_sh_def_hf = (
            (eval_shell_damped(zp, np_, th2_mid, harmonic_mode) - eval_shell_damped(zd, nd, th2_mid, harmonic_mode))
            - y20_norm * (c2_p - c2_d) * (b2_mid ** 2)
            - y40_norm * (c4_p - c4_d) * ((b4_mid * comp_mid) ** 2)
        )

        pu_p = (three * w_tet) / mp.sqrt(am_p)
        pu_d = (three * w_tet) / mp.sqrt(am_d)
        dnp_p = gm_signed_nordheim_shift(zp, np_, am_p, th2_p) if ((zp % 2 == 1) and (np_ % 2 == 1)) else zero
        dnp_d = gm_signed_nordheim_shift(zd, nd, am_d, th2_d) if ((zd % 2 == 1) and (nd % 2 == 1)) else zero
        dpair_p = pair_four_parity(pu_p, -pu_p + dnp_p, zp % 2 == 0, np_ % 2 == 0)
        dpair_d = pair_four_parity(pu_d, -pu_d + dnp_d, zd % 2 == 0, nd % 2 == 0)

        boct_p = octupole_binding_zn(zp, np_)
        boct_d = octupole_binding_zn(zd, nd)
        bk4_p = surface_k4_quartet_zn(zp, np_) if use_k4_quartet else zero
        bk4_d = surface_k4_quartet_zn(zd, nd) if use_k4_quartet else zero

        delta_b_peel = (
            four * a_vol_tfcg
            - a_surf_tfcg * ((am_p ** (two / three)) - (am_d ** (two / three)))
            + (es_p - es_d)
            + delta_sh_def_hf
            + (boct_p - boct_d)
            + (bk4_p - bk4_d)
            + (dpair_p - dpair_d)
            - (ec_p - ec_d)
        )
        return b_he4_val - delta_b_peel

    # ── 4. Evaluate All 7 Pre-Registered Zero-Fit Ablation Arms (`selected = "none"`) ──
    canon6_alpha_benchmarks: list[tuple[str, int, int, mp.mpf]] = [
        ("210Po", 84, 126, _nubase_t_half(210, 84)),
        ("212Po", 84, 128, _nubase_t_half(212, 84)),
        ("214Po", 84, 130, _nubase_t_half(214, 84)),
        ("222Rn", 86, 136, _nubase_t_half(222, 86)),
        ("226Ra", 88, 138, _nubase_t_half(226, 88)),
        ("238U", 92, 146, _nubase_t_half(238, 92)),
    ]

    # (arm_name, sym_mode, coul_mode, table_sh_mode, beta_sh_mode, use_hf_alpha_peel, use_k4_quartet)
    arm_specs = [
        ("arm_0_w8a5_unified_baseline", "w8a5", "y1_classical", "skew4_1h", "sym_1h", False, False),
        ("arm_1_danielewicz_kinetic_wigner_scrub", "m1a", "y1_classical", "skew4_1h", "sym_1h", False, False),
        ("arm_2_fock_slater_and_neutron_skin_coulomb", "m1a", "y1_hf_skin", "skew4_1h", "sym_1h", False, False),
        ("arm_3_danielewicz_unscreened_kin_skin_pot", "m1b", "y1_hf_skin", "skew4_1h", "sym_1h", False, False),
        ("arm_4_strutinsky_2h_table_and_k4_quartet", "w8a5", "y1_classical", "skew4_2h", "sym_1h", False, True),
        ("arm_5_matched_skin_fock_hf2h_k4_quartet", "m1a", "y1_hf_skin", "skew4_2h", "skew4_2h", True, True),
        ("arm_6_unscreened_kin_fock_hf2h_k4_quartet", "m1b", "y1_hf_skin", "skew4_2h", "skew4_2h", True, True),
        ("arm_7_kappa_w_t_t_plus_1", "kw_t1", "y1_classical", "skew4_2h", "sym_1h", False, True),
        ("arm_8_kappa_w_4t_t_plus_2", "kw_4t2", "y1_classical", "skew4_2h", "sym_1h", False, True),
        ("arm_9_kappa_w_t_t_plus_4", "kw_t4", "y1_classical", "skew4_2h", "sym_1h", False, True),
        ("arm_10_kappa_w_corr_t_t_plus_1", "kwc_t1", "y1_classical", "skew4_2h", "sym_1h", False, True),
        ("arm_11_kappa_w_corr_4t_t_plus_2", "kwc_4t2", "y1_classical", "skew4_2h", "sym_1h", False, True),
        ("arm_12_kappa_w_corr_t_t_plus_4", "kwc_t4", "y1_classical", "skew4_2h", "sym_1h", False, True),
    ]

    b_he4_classical = eval_bulk_res_part(2, 2, "w8a5", "y1_classical", "skew4_1h", False)
    b_he4_hf_skin = eval_bulk_res_part(2, 2, "m1a", "y1_hf_skin", "skew4_1h", False)
    light_cache_classical: dict[tuple[int, int], mp.mpf] = {}
    light_cache_hf_skin: dict[tuple[int, int], mp.mpf] = {}
    for zi, ni in sorted(needed_zn):
        if classify_nuclear_phase(zi, ni) != "bulkFccHoneycomb":
            light_cache_classical[(zi, ni)] = eval_light_simplicial_mev(zi, ni, b_he4_classical)
            light_cache_hf_skin[(zi, ni)] = eval_light_simplicial_mev(zi, ni, b_he4_hf_skin)

    arms_out: dict[str, dict] = {}
    spherical_210po_hf_vs_table_resid = zero

    for arm_name, sym_m, coul_m, tbl_sh_m, beta_sh_m, use_hf_peel, use_k4 in arm_specs:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        light_src = light_cache_hf_skin if coul_m == "y1_hf_skin" else light_cache_classical

        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            if classify_nuclear_phase(zi, ni) != "bulkFccHoneycomb":
                bmap[(zi, ni)] = light_src[(zi, ni)]
            else:
                bmap[(zi, ni)] = mp.mpf(ai) * a_vol_tfcg + eval_bulk_res_part(
                    zi, ni, sym_m, coul_m, tbl_sh_m, use_k4
                )

        def arm_q_alpha(zp: int, np_: int) -> mp.mpf:
            if (
                use_hf_peel
                and classify_nuclear_phase(zp, np_) == "bulkFccHoneycomb"
                and classify_nuclear_phase(zp - 2, np_ - 2) == "bulkFccHoneycomb"
            ):
                return eval_bulk_hf_midpoint_qalpha(
                    zp, np_, bmap[(2, 2)], sym_m, coul_m, tbl_sh_m, use_k4
                )
            return bmap[(zp - 2, np_ - 2)] + bmap[(2, 2)] - bmap[(zp, np_)]

        if use_hf_peel:
            qa_210_tbl = bmap[(82, 124)] + bmap[(2, 2)] - bmap[(84, 126)]
            qa_210_hf = arm_q_alpha(84, 126)
            spherical_210po_hf_vs_table_resid = max(
                spherical_210po_hf_vs_table_resid, abs(qa_210_hf - qa_210_tbl)
            )

        def arm_q_beta(za: int, na: int) -> mp.mpf:
            if classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
                return q_n_cott + (bmap[(za + 1, na - 1)] - bmap[(za, na)]) + delta_b_elec_tfs_mev(za)
            return eval_bulk_isobaric_qbeta(za, na, sym_m, coul_m, beta_sh_m, use_k4)

        rels_2548: list[mp.mpf] = []
        abs_2548: list[mp.mpf] = []
        mass_rels_2548: list[mp.mpf] = []
        b_ame_sum_2548 = zero
        for zi, ni, _ai, _lbl, b_ame, m_ame, _in2542 in nuclides_2548:
            bp = bmap[(zi, ni)]
            rels_2548.append(abs(bp - b_ame) / b_ame * hundred)
            abs_2548.append(abs(bp - b_ame))
            b_ame_sum_2548 += b_ame
            m_pred = mp.mpf(zi) * m_p_pred + mp.mpf(ni) * m_n_pred - bp
            mass_rels_2548.append(abs(m_pred - m_ame) / m_ame * hundred)

        qa_1051_pct: list[mp.mpf] = []
        qa_1051_abs_mev: list[mp.mpf] = []
        qa_1119_pct: list[mp.mpf] = []
        qa_heavy_150_pct: list[mp.mpf] = []
        qa_mid_544_pct: list[mp.mpf] = []
        qa_mid_544_signed: list[mp.mpf] = []
        qa_150_180_pct: list[mp.mpf] = []
        qa_150_180_signed: list[mp.mpf] = []
        qa_180_210_pct: list[mp.mpf] = []
        qa_180_210_signed: list[mp.mpf] = []
        qa_ge210_pct: list[mp.mpf] = []
        qa_ge210_signed: list[mp.mpf] = []

        for zi, ni, ai, _lbl, qe, is_gt_half in emitters_1119:
            qd = arm_q_alpha(zi, ni)
            dq = qd - qe
            rp = abs(dq) / qe * hundred
            qa_1119_pct.append(rp)
            if is_gt_half:
                qa_1051_pct.append(rp)
                qa_1051_abs_mev.append(abs(dq))
                if ai >= 150:
                    qa_heavy_150_pct.append(rp)
                if 150 <= ai < 210:
                    qa_mid_544_pct.append(rp)
                    qa_mid_544_signed.append(dq)
                    if ai < 180:
                        qa_150_180_pct.append(rp)
                        qa_150_180_signed.append(dq)
                    else:
                        qa_180_210_pct.append(rp)
                        qa_180_210_signed.append(dq)
                elif ai >= 210:
                    qa_ge210_pct.append(rp)
                    qa_ge210_signed.append(dq)

        qb_1013_pct: list[mp.mpf] = []
        qb_1013_kev: list[mp.mpf] = []
        qb_1013_exo = 0
        qb_cls: dict[str, list[mp.mpf]] = {"odd_A": [], "ee_to_oo": [], "oo_to_ee": []}
        qb_1009_pct: list[mp.mpf] = []
        qb_1009_kev: list[mp.mpf] = []
        qb_bulk_resids: list[mp.mpf] = []
        qb_bulk_inv_a: list[mp.mpf] = []
        qb_light_17_60_signed: list[mp.mpf] = []
        qb_high_iso_signed: list[mp.mpf] = []

        for za, na, aa, _lbl, qe, in_1009 in beta_1013:
            qp = arm_q_beta(za, na)
            dq_b = qp - qe
            rp = abs(dq_b) / qe * hundred
            ek = abs(dq_b) * thousand
            qb_1013_pct.append(rp)
            qb_1013_kev.append(ek)
            # Per-class Q_beta (PREREGISTRATION_wigner_kappa_w_three_arms.md outputs): parent (za, na).
            if aa % 2 == 1:
                qb_cls["odd_A"].append(rp)
            elif za % 2 == 0:
                qb_cls["ee_to_oo"].append(rp)
            else:
                qb_cls["oo_to_ee"].append(rp)
            if qp > zero:
                qb_1013_exo += 1
            if in_1009:
                qb_1009_pct.append(rp)
                qb_1009_kev.append(ek)
            if aa >= 17:
                qb_bulk_resids.append(dq_b)
                qb_bulk_inv_a.append(one / mp.mpf(aa))
                if aa < 60:
                    qb_light_17_60_signed.append(dq_b)
                if mp.mpf(na - za) / mp.mpf(aa) >= (one / five):
                    qb_high_iso_signed.append(dq_b)

        abs_dex_bcs: list[mp.mpf] = []
        for _nm, zp, np_, t_exp_s in canon6_alpha_benchmarks:
            ap = zp + np_
            zd, nd, ad = zp - 2, np_ - 2, ap - 4
            ed_ame = ame_by_zn[(zd, nd)]
            q_der = arm_q_alpha(zp, np_)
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

        mirror_abs_err_mev: list[mp.mpf] = []
        mirror_signed_err_mev: list[mp.mpf] = []
        for z_m, _a_m, _l_lo, _l_hi, db_exp in mirror_36:
            db_pred = bmap[(z_m, z_m + 1)] - bmap[(z_m + 1, z_m)]
            mirror_abs_err_mev.append(abs(db_pred - db_exp))
            mirror_signed_err_mev.append(db_pred - db_exp)

        q_alpha_208pb = arm_q_alpha(82, 126)
        corr_qb_inva = _pearson_corr(qb_bulk_resids, qb_bulk_inv_a)

        arms_out[arm_name] = {
            "binding_2548_median_pct": fmt(_median(rels_2548)),
            "binding_2548_mean_pct": fmt(_mean(rels_2548)),
            "binding_2548_energy_weighted_pct": fmt(mp.fsum(abs_2548) / b_ame_sum_2548 * hundred),
            "rest_mass_2548_median_pct": fmt(_median(mass_rels_2548)),
            "qbeta_1013_unified_median_pct": fmt(_median(qb_1013_pct)),
            "qbeta_1013_unified_mean_abs_keV": fmt(_mean(qb_1013_kev)),
            "qbeta_1013_exothermic_count": qb_1013_exo,
            "qbeta_1013_odd_A_median_pct": fmt(_median(qb_cls["odd_A"])),
            "qbeta_1013_ee_to_oo_median_pct": fmt(_median(qb_cls["ee_to_oo"])),
            "qbeta_1013_oo_to_ee_median_pct": fmt(_median(qb_cls["oo_to_ee"])),
            "qbeta_1009_canonical_median_pct": fmt(_median(qb_1009_pct)),
            "qbeta_1009_canonical_mean_abs_keV": fmt(_mean(qb_1009_kev)),
            "qbeta_bulk_corr_inv_A": fmt(corr_qb_inva),
            "qbeta_light_A17_to_59_median_signed_MeV": fmt(_median(qb_light_17_60_signed)),
            "qbeta_high_isospin_I_ge_020_median_signed_MeV": fmt(_median(qb_high_iso_signed)),
            "qalpha_1051_median_pct": fmt(_median(qa_1051_pct)),
            "qalpha_1051_mean_abs_MeV": fmt(_mean(qa_1051_abs_mev)),
            "qalpha_1119_all_exothermic_median_pct": fmt(_median(qa_1119_pct)),
            "qalpha_heavy_A_ge_150_median_pct": fmt(_median(qa_heavy_150_pct)),
            "qalpha_mid_544_A150_to_209_median_pct": fmt(_median(qa_mid_544_pct)),
            "qalpha_mid_544_A150_to_209_median_signed_MeV": fmt(_median(qa_mid_544_signed)),
            "qalpha_band_A150_to_179_median_pct": fmt(_median(qa_150_180_pct)),
            "qalpha_band_A150_to_179_median_signed_MeV": fmt(_median(qa_150_180_signed)),
            "qalpha_band_A180_to_209_median_pct": fmt(_median(qa_180_210_pct)),
            "qalpha_band_A180_to_209_median_signed_MeV": fmt(_median(qa_180_210_signed)),
            "qalpha_band_A_ge_210_median_pct": fmt(_median(qa_ge210_pct)),
            "qalpha_band_A_ge_210_median_signed_MeV": fmt(_median(qa_ge210_signed)),
            "Q_alpha_208Pb_derived_MeV": fmt(q_alpha_208pb),
            "wkb_6_emitter_prolate_BCS_median_abs_dex": fmt(_median(abs_dex_bcs)),
            "mirror_37_T_half_median_abs_err_MeV": fmt(_median(mirror_abs_err_mev)),
            "mirror_37_T_half_median_signed_err_MeV": fmt(_median(mirror_signed_err_mev)),
            "_raw_qb1013_med": _median(qb_1013_pct),
            "_raw_qb1013_kev": _mean(qb_1013_kev),
            "_raw_qb_exo": qb_1013_exo,
            "_raw_qb_corr_inva": corr_qb_inva,
            "_raw_qb_light_bias": _median(qb_light_17_60_signed),
            "_raw_qa1051_med": _median(qa_1051_pct),
            "_raw_qa_mid544_med": _median(qa_mid_544_pct),
            "_raw_qa_mid544_bias": _median(qa_mid_544_signed),
            "_raw_qa_ge210_med": _median(qa_ge210_pct),
            "_raw_q208": q_alpha_208pb,
            "_raw_wkb_dex": _median(abs_dex_bcs),
            "_raw_mir36_med": _median(mirror_abs_err_mev),
        }

    # Detailed mirror-doublet Nolen-Schiffer / Fock-Slater sample rows:
    mirror_audit_rows: list[dict] = []
    for z_m, a_m, lbl_lo, lbl_hi, db_exp in mirror_36:
        if z_m in (1, 7, 8, 14, 20, 27, 28, 35):
            dc_cl = ec_classical_y1(z_m + 1, a_m) - ec_classical_y1(z_m, a_m)
            dc_hf = ec_fock_slater_skin_y1(z_m + 1, z_m) - ec_fock_slater_skin_y1(z_m, z_m + 1)
            mirror_audit_rows.append(
                {
                    "Z_low": z_m,
                    "A": a_m,
                    "pair": f"{lbl_lo} / {lbl_hi}",
                    "Delta_B_AME2020_MeV": fmt(db_exp),
                    "Delta_EC_classical_Y1_MeV": fmt(dc_cl),
                    "Delta_EC_Fock_Slater_skin_Y1_MeV": fmt(dc_hf),
                    "nolen_schiffer_residual_after_Fock_MeV": fmt(db_exp - dc_hf),
                }
            )

    clean_arms_out: dict[str, dict] = {
        k_a: {k_f: v_f for k_f, v_f in d_a.items() if not k_f.startswith("_raw_")}
        for k_a, d_a in arms_out.items()
    }

    a0 = arms_out["arm_0_w8a5_unified_baseline"]
    a2 = arms_out["arm_2_fock_slater_and_neutron_skin_coulomb"]
    a3 = arms_out["arm_3_danielewicz_unscreened_kin_skin_pot"]
    a4 = arms_out["arm_4_strutinsky_2h_table_and_k4_quartet"]
    a5 = arms_out["arm_5_matched_skin_fock_hf2h_k4_quartet"]

    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "surface-symmetry-skin-and-alpha-quartet",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64 verification for "
        "QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet (Wave-9 Accuracy Slice B / w9a2, "
        "fitted_parameters = 0, selected = 'none', preregistered in "
        "PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md): "
        "(1) Two-channel kinetic-vs-potential symmetry partition and Danielewicz skin-capacitor "
        "isobaric slope removing the unphysical kinetic Wigner linear cusp across 1,013 Q_{beta^-} "
        "transitions; (2) Self-interaction-free Fock-Slater proton exchange and Myers-Swiatecki "
        "neutron-skin proton core compression across Q_{beta^-}, Q_alpha, and 37 T = 1/2 mirror "
        "doublets (36 + restored 3H/3He); (3) Orthogonal k = 1, 2 Strutinsky periodic-orbit k^2 = 4 harmonic damping and "
        "discrete Hellmann-Feynman stationary-midpoint (2, 2) alpha-peel across the 544 mid-mass "
        "150 <= A < 210 emitters; and (4) Zero-fit 4-body surface K_4 quantum star-mesh quartet "
        "correlation (Row 32 . K[3; A_3]) across all 2,548 nuclear bindings and 1,051 Q_alpha "
        "emitters."
    )
    wb.set_content_block("thm:surface-symmetry-skin-and-alpha-quartet")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "preregistration": "computations/nuclear/PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md",
            "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3 (m_e, proton-pinned q_0, m_{pi^+-}; 0 nuclear fits)",
        },
    )
    wb.add_data(
        "derived_zero_fit_scales_and_stage_t2_checks",
        {
            "q0": fmt(q0),
            "kappa_SV_q0": fmt(kappa_ss),
            "kappa_pot_q0": fmt(kappa_pot),
            "a_kin_fcc_MeV": fmt(a_kin_fcc),
            "a_kin_K2_unscreened_MeV": fmt(a_kin_k2),
            "a_vol_TFCG_MeV": fmt(a_vol_tfcg),
            "a_surf_TFCG_MeV": fmt(a_surf_tfcg),
            "c_Fock_Slater": fmt(c_fock_slater),
            "w_tet_K4_MeV": fmt(w_tet),
            "three_w_tet_K4_MeV": fmt(three * w_tet),
            "Q_n_cottingham_MeV": fmt(q_n_cott),
            "n_ame2020_measured_A_ge_2": len(nuclides_2548),
            "n_qbeta_1013": len(beta_1013),
            "n_qalpha_1051": sum(1 for r in emitters_1119 if r[5]),
            "n_qalpha_mid_150_to_209": sum(1 for r in emitters_1119 if r[5] and 150 <= r[2] < 210),
            "n_qalpha_heavy_ge_210": sum(1 for r in emitters_1119 if r[5] and r[2] >= 210),
            "n_mirror_doublets_T_half": len(mirror_36),
            "spherical_210Po_hf_vs_table_resid_MeV": fmt(spherical_210po_hf_vs_table_resid),
            **stage_t2_checks,
        },
    )
    wb.add_data("mirror_doublet_nolen_schiffer_sample", mirror_audit_rows)
    wb.add_data("ablation_arms", clean_arms_out)
    wb.add_data("kappa_w_derived_MeV", fmt(kappa_w_derived))
    wb.add_data("kappa_w_corrected_MeV", fmt(kappa_w_corrected))
    # PREREGISTRATION_wigner_kappa_w_corrected_coefficient.md: kappa_W^corr / kappa_W = 4/3 exactly.
    wb.add_assertion(
        "kappa_w_corrected_is_four_thirds_of_preregistered_2026_12_11",
        1 if mp.fabs(three * kappa_w_corrected - four * kappa_w_derived) < mp.mpf(10) ** (-80) else 0,
        1,
        0,
        source="prop:wigner-coefficient-from-channel-split (QOU.Nuclear.WignerCoefficientFromChannelSplit.kappa_W_from_edge_weights)",
    )

    tol_sph = mp.mpf(10) ** (-80)
    wb.add_assertion(
        "stage_t2_symmetry_skin_fock_slater_strutinsky_2h_and_k4_quartet_identities_exact",
        1
        if (
            all(stage_t2_checks.values())
            and len(nuclides_2548) == 2548
            and len(beta_1013) == 1013
            and sum(1 for r in emitters_1119 if r[5]) == 1051
            and sum(1 for r in emitters_1119 if r[5] and 150 <= r[2] < 210) == 544
            and len(mirror_36) == 37
            and spherical_210po_hf_vs_table_resid < tol_sph
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet.surface_symmetry_skin_and_alpha_quartet_package",
    )
    wb.add_assertion(
        "strutinsky_2h_table_and_k4_quartet_arm4_improves_1051_and_mid544_qalpha_and_bulk_qbeta_slope",
        1
        if (
            a4["_raw_qa1051_med"] < a0["_raw_qa1051_med"]
            and a4["_raw_qa_mid544_med"] < a0["_raw_qa_mid544_med"]
            and abs(a4["_raw_qa_mid544_bias"]) < abs(a0["_raw_qa_mid544_bias"])
            and a4["_raw_qa1051_med"] < a5["_raw_qa1051_med"]
            and abs(a4["_raw_qb_corr_inva"]) < abs(a0["_raw_qb_corr_inva"])
            and abs(a4["_raw_qb_light_bias"]) < abs(a0["_raw_qb_light_bias"])
        )
        else 0,
        1,
        0,
        source="M3a + M4 exact table-difference Strutinsky k^2 = 4 harmonic damping and K_4 surface quartet across 1,051 Q_alpha and 544 mid-mass emitters",
    )
    wb.add_assertion(
        "fock_slater_and_symmetry_skin_improve_heavy_qalpha_light_qbeta_and_expose_nolen_schiffer_gap",
        1
        if (
            abs(a2["_raw_qb_light_bias"]) < abs(a0["_raw_qb_light_bias"])
            and a2["_raw_qb_exo"] > a0["_raw_qb_exo"]
            and a2["_raw_qa_ge210_med"] < a0["_raw_qa_ge210_med"]
            and a3["_raw_qa_ge210_med"] < a0["_raw_qa_ge210_med"]
            and a2["_raw_mir36_med"] > a0["_raw_mir36_med"]
        )
        else 0,
        1,
        0,
        source="M1 + M2 two-channel symmetry-skin, Fock-Slater proton exchange, and Nolen-Schiffer 36-mirror-doublet audit",
    )
    # Conditions set while the deformation energy still carried a plus sign. They compare misses or a sign
    # with data, so they are reported here with their values and are not required (owner card 2027-01-02).
    wb.add_data(
        "conditions_reported_not_required",
        {
            "arm_4 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a4["_raw_q208"] < zero),
                "value": fmt(a4["_raw_q208"]),
            },
            "arm_2 half-life median dex below arm_0": {
                "holds": bool(a2["_raw_wkb_dex"] < a0["_raw_wkb_dex"]),
                "value": fmt(a2["_raw_wkb_dex"]),
            },
            "arm_3 half-life median dex below arm_0": {
                "holds": bool(a3["_raw_wkb_dex"] < a0["_raw_wkb_dex"]),
                "value": fmt(a3["_raw_wkb_dex"]),
            },
            "arm_2 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a2["_raw_q208"] < zero),
                "value": fmt(a2["_raw_q208"]),
            },
            "arm_3 Q_alpha(208Pb) MeV below 0": {
                "holds": bool(a3["_raw_q208"] < zero),
                "value": fmt(a3["_raw_q208"]),
            },
        },
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "AME2020_2548_binding_and_rest_masses": {
                    "count": 2548,
                    "qbeta_pairs": 1013,
                    "qalpha_emitters": 1051,
                    "mirror_doublets": 37,
                    "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 2021)",
                },
                "NUBASE2020_alpha_half_lives": {
                    "count": 6,
                    "citation": "NUBASE2020 (Kondev et al., Chin. Phys. C 45, 2021) & ENSDF",
                },
                "PREX2_208Pb_neutron_skin_fm": {
                    "value": "0.283",
                    "uncertainty": "0.071",
                    "unit": "fm",
                    "citation": "PREX-2 Collaboration (Adhikari et al., PRL 126, 2021)",
                },
                "CREX_48Ca_neutron_skin_fm": {
                    "value": "0.121",
                    "uncertainty": "0.035",
                    "unit": "fm",
                    "citation": "CREX Collaboration (Adhikari et al., PRL 129, 2022)",
                },
                "nuclear_charge_radii": {
                    "citation": "Angeli & Marinova (ADNDT 99, 2013)",
                },
            },
        },
    )

    out_path = wb.save()
    print(f"witness -> {out_path} ({duration_ms} ms)")
    for arm_name, *_ in arm_specs:
        d = clean_arms_out[arm_name]
        print(
            f"  {arm_name}:\n"
            f"    B2548={d['binding_2548_median_pct'][:8]}% (mean={d['binding_2548_mean_pct'][:8]}%) | "
            f"Qb1013={d['qbeta_1013_unified_median_pct'][:8]}% ({d['qbeta_1013_unified_mean_abs_keV'][:7]} keV, "
            f"exo={d['qbeta_1013_exothermic_count']}/1013, corr_1/A={d['qbeta_bulk_corr_inv_A'][:7]}, "
            f"A17..59={d['qbeta_light_A17_to_59_median_signed_MeV'][:7]} MeV, "
            f"I>=0.20={d['qbeta_high_isospin_I_ge_020_median_signed_MeV'][:7]} MeV)\n"
            f"    Qa1051={d['qalpha_1051_median_pct'][:8]}% ({d['qalpha_1051_mean_abs_MeV'][:7]} MeV) | "
            f"mid544={d['qalpha_mid_544_A150_to_209_median_pct'][:8]}% (bias={d['qalpha_mid_544_A150_to_209_median_signed_MeV'][:8]} MeV: "
            f"150..179={d['qalpha_band_A150_to_179_median_pct'][:7]}%, 180..209={d['qalpha_band_A180_to_209_median_pct'][:7]}%) | "
            f"A>=210={d['qalpha_band_A_ge_210_median_pct'][:7]}% | "
            f"208Pb={d['Q_alpha_208Pb_derived_MeV'][:8]} | WKB={d['wkb_6_emitter_prolate_BCS_median_abs_dex'][:7]} dex | "
            f"Mir37={d['mirror_37_T_half_median_abs_err_MeV'][:7]} MeV"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
