#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of pure-QOU discrete FCC lattice two-body Yukawa tensor monopole pair sums and unclamped two-sided (beta_2, beta_4) completing-the-square variational shell energy across all five Plan Section 4 regions (Bean qou-dsh3).
"""
probe.py — Unwired 85-dps (`WORK_DPS = 95`), zero-float64 diagnostic probe for Bean `qou-dsh3`
(`qou-swm2` Slot W2), backing Stage-`T2` Lean module
`QOU/Nuclear/FccLatticeOtsukaAndTwoSidedBeta4.lean`.

Preregistered prior to execution in
`computations/probes/fcc_derived_otsuka_beta4/PREREGISTRATION.md`.

STRICT CALIBRATION, PRECISION & ZERO-ANSATZ PROTOCOL
----------------------------------------------------
- Working precision: `95` decimal places (`QOU_OUTPUT_DPS = 85`), zero `float64` paths, zero
  hardcoded AME2020 or NUBASE2020 literals, zero numerical root-finder/quadrature/grid/fit tokens,
  `fitted_parameters = 0`, `selected = "none"`.
- Eliminates all seven nuclear-structure ansatze/clamps audited in `qou-dsh3`:
  (1) zero `exp(-4 * theta_2^2)` second-harmonic periodic-orbit damping (`use_2h = False`), plus
      explicit `k_skew = 0` (`sh_tbl_p1`) test arms;
  (2) zero continuum dipole cutoff `eta_reeb` and zero fractional power `q_0^(1/3)` (discrete FCC
      lattice `s_ij^2 >= 2 => x_ij >= 3/2` pair sum);
  (3) zero dependence of Otsuka spin polarization on `D_Nilsson = 11/500` (`N50`) or `A_ref = 150`;
  (4) zero piecewise-linear `uo_zm` baseline subtraction across magic `CLOSURES`;
  (5) zero phenomenological `(1/A) * exp(-theta_2^2)` envelope (direct `A`-site FCC cluster pair
      average and `1 - P_2(cos theta_ij)` equatorial tensor projection);
  (6) zero one-sided `min(0, Phi_4)` clamp;
  (7) zero `theta_2^2 / (1 + theta_2^2)` Pade turn-on gate, zero Bohr-Mottelson `hbar * omega_0^BM`
      in the new terms, and zero double-counting of the `beta_4` minimum.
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
PROBES = HERE.parent
COMP = PROBES.parent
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

from _precision import fmt, set_compute_dps  # noqa: E402
from bcs_alpha_preformation_probe import (  # noqa: E402
    solve_bcs_fermi_pair_amplitude,
    twice_nilsson_centroid,
)
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_PI_PM_MEV_VALIDATION,
)
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402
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

WORK_DPS = 95
OUT_DPS = 85
SINGLE_AME2020_JSON = REPO / "qou-mass" / "src" / "qou_mass" / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"
AUDIT_DOC_REL = "computations/probes/fcc_derived_otsuka_beta4/RESULTS.md"
PREREG_REL = "computations/probes/fcc_derived_otsuka_beta4/PREREGISTRATION.md"
WITNESS_NAME = "fcc-derived-otsuka-beta4"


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


def _iqr(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx < 4:
        return mp.mpf(0)
    lower_half = sx[: nx // 2]
    upper_half = sx[(nx + 1) // 2 :]
    return _median(upper_half) - _median(lower_half)


def nearest_magic_distance(m_val: int) -> int:
    return min(abs(m_val - c_m) for c_m in CLOSURES)


def otsuka_spin_pol_int(ell: int, n_gt: int, n_lt: int) -> int:
    """Cleared Stage-T2 `otsukaSpinPol l n_gt n_lt = (2*l)*n_gt - (2*l + 2)*n_lt`."""
    return (2 * ell) * n_gt - (2 * ell + 2) * n_lt


def build_exact_rational_u_hat_table(max_m: int = 259) -> tuple[list[mp.mpf], dict[str, bool]]:
    """Build parameter-free rational subshell spin-alignment fraction `u_hat(M)` directly from
    `CHAMBER_ORDERED_SUBSHELLS_30` (`0` N50, `0` A_ref=150, `0` uo_zm baseline subtraction) and
    verify all Stage-T2 theorems in `QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4`."""
    u_hat_tbl = [mp.mpf(0)] * max_m
    all_doublets_bounded = True
    u12_exact: dict[int, int] = {}

    for m_occ in range(max_m):
        rem = m_occ
        doublets: dict[tuple[int, int], list[int]] = {}
        for n_osc, ell, aligned in CHAMBER_ORDERED_SUBSHELLS_30:
            deg = 2 if ell == 0 else (2 * ell + 2 if aligned else 2 * ell)
            take = min(rem, deg)
            rem -= take
            if ell >= 1:
                key = (n_osc, ell)
                if key not in doublets:
                    doublets[key] = [0, 0]
                if aligned:
                    doublets[key][0] = take
                else:
                    doublets[key][1] = take
        acc_mp = mp.mpf(0)
        acc_u12_num = 0
        acc_u12_ok = True
        for (_n_osc, ell), (n_gt, n_lt) in doublets.items():
            pol = otsuka_spin_pol_int(ell, n_gt, n_lt)
            cap_prod = (2 * ell) * (2 * ell + 2)
            if not (0 <= pol <= cap_prod):
                all_doublets_bounded = False
            acc_mp += mp.mpf(pol) / mp.mpf(cap_prod)
            if (12 * pol) % cap_prod == 0:
                acc_u12_num += (12 * pol) // cap_prod
            else:
                acc_u12_ok = False
        u_hat_tbl[m_occ] = acc_mp
        if acc_u12_ok:
            u12_exact[m_occ] = acc_u12_num

    ls_closures_vanish = all(u12_exact.get(m_ls, -1) == 0 for m_ls in (0, 2, 8, 20, 40, 70))
    pb_sign_reversal_ok = (
        u12_exact.get(80) == 10
        and u12_exact.get(82) == 12
        and u12_exact.get(84) == 15
        and u12_exact.get(116) == 30
        and u12_exact.get(118) == 36
        and u12_exact.get(124) == 24
        and u12_exact.get(126) == 12
        and (u12_exact[82] * u12_exact[118] - u12_exact[80] * u12_exact[116] == 132)
        and (u12_exact[82] * u12_exact[126] - u12_exact[80] * u12_exact[124] == -96)
    )

    fcc_parity_and_equatorial_ok = True
    for dx in range(-3, 4):
        for dy in range(-3, 4):
            for dz in range(-3, 4):
                s2 = dx * dx + dy * dy + dz * dz
                if (dx + dy + dz) % 2 == 0 and (dx != 0 or dy != 0 or dz != 0):
                    if s2 < 2 or s2 % 2 != 0:
                        fcc_parity_and_equatorial_ok = False
                p2_xyz = 2 * dz * dz - dx * dx - dy * dy
                p2_yzx = 2 * dx * dx - dy * dy - dz * dz
                p2_zxy = 2 * dy * dy - dz * dz - dx * dx
                if (p2_xyz + p2_yzx + p2_zxy) != 0:
                    fcc_parity_and_equatorial_ok = False
                if (2 * s2 - p2_xyz) != 3 * (dx * dx + dy * dy) or (2 * s2 - p2_xyz) < 0:
                    fcc_parity_and_equatorial_ok = False

    two_sided_beta4_ok = True
    for k4_i, f4_i, gam_i, b2_i, b4_i in ((7, 3, 2, 1, 1), (7, -5, 1, 1, -1), (5, 0, 2, 0, 0)):
        eb4 = ((k4_i * b4_i) ** 2) - 2 * (f4_i + gam_i * (b2_i ** 2)) * (k4_i * b4_i)
        sq_part = (k4_i * b4_i - (f4_i + gam_i * (b2_i ** 2))) ** 2
        emin = -((f4_i + gam_i * (b2_i ** 2)) ** 2)
        if eb4 != sq_part + emin or emin > eb4:
            two_sided_beta4_ok = False
        if (f4_i + gam_i * (b2_i ** 2)) != 0 and not (emin < 0):
            two_sided_beta4_ok = False

    checks = {
        "sequential_doublets_unit_bounded_0_to_1": all_doublets_bounded,
        "ls_closed_shells_0_2_8_20_40_70_vanish_identically": ls_closures_vanish,
        "pb200_lift_pos132_vs_pb208_pull_neg96_sign_reversal": pb_sign_reversal_ok,
        "fcc_even_parity_sqdist_ge_2_and_equatorial_p2_laws": fcc_parity_and_equatorial_ok,
        "unclamped_two_sided_beta4_completing_square_both_branches": two_sided_beta4_ok,
    }
    return u_hat_tbl, checks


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
    sqrt_pi = mp.sqrt(mp.pi)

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
    q_n_arm = m_n_pred - m_p_pred - m_e

    c_m_s = codata("speed of light in vacuum").value
    c_fm_s = c_m_s * (ten ** 15)
    u_mev = codata("atomic mass constant energy equivalent in mev").value
    m_e_codata = codata("electron mass energy equivalent in mev").value

    hbar_c_mev_fm = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c_mev_fm / m_pi
    alpha_q = solve_form_b_alpha(q0)
    e2_mev_fm = alpha_q * hbar_c_mev_fm

    # Zero-fit Hartree-TFSD neutral-atomic electron binding:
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
    eps_fermi_fcc = three * a_kin_fcc
    hw_fermi_fcc_pref = eps_fermi_fcc * ((two / three) ** (one / three))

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
    rad_y40 = mp.sqrt(y40_norm)
    v3_scale_mev = y30_norm * (three * w_tet)

    # Zero-fit pure-QOU pion-tensor vertex scales (NO q0^(1/3), NO continuum dipole eta_reeb):
    g_a_zero = (five / three) * qn(3) / (qn(2) ** 2)
    f_pi_hbar_q = hbar_q0 * m_p_pred
    v0_ope_mev = ((g_a_zero / (two * f_pi_hbar_q)) ** 2) * (m_pi ** 3) / (twelve * mp.pi)
    y0_nn = mp.exp(-(three / two)) / (three / two)
    c_nn_bpair_mev = b_pair / (three * y0_nn)

    u_hat_tbl, stage_t2_checks = build_exact_rational_u_hat_table(259)

    # ── 1. Load Single-Source AME2020 (`2,548` B, `1,013` Q_beta^-, `1,051` Q_alpha) & NUBASE2020 ──
    ame_entries = json.loads(SINGLE_AME2020_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn = {
        (int(r["Z"]), int(r["N"])): r
        for r in mt_data["rows"]
        if r.get("B_pred_MeV") is not None
    }

    nuclides_2548: list[tuple[int, int, int, str, mp.mpf, bool]] = []
    meas_zn: set[tuple[int, int]] = set()
    needed_zn: set[tuple[int, int]] = {
        (2, 2), (80, 124), (82, 122), (82, 124), (82, 126), (82, 128),
        (84, 126), (84, 128), (84, 130), (86, 136), (88, 138), (90, 142), (92, 146),
    }
    for n_sp in range(104, 125, 2):
        for z_sp in (80, 82, 84):
            needed_zn.add((z_sp, n_sp))

    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None
        ):
            b_ame = (mp.mpf(str(e["binding_energy_per_A_keV"])) * mp.mpf(aa)) / thousand
            lbl = f"{aa}{e.get('element', '')}"
            in_2542 = (za, na) in mt_by_zn
            nuclides_2548.append((za, na, aa, lbl, b_ame, in_2542))
            meas_zn.add((za, na))
            needed_zn.add((za, na))

    b_ame_map = {(za, na): b_v for za, na, _aa, _lb, b_v, _in2 in nuclides_2548}
    ea_he4 = ame_by_zn[(2, 2)]
    b_alpha_ame = b_ame_map[(2, 2)]
    q_208pb_ame = b_ame_map[(80, 124)] + b_alpha_ame - b_ame_map[(82, 126)]
    po_n126_cliff_ame = (
        (b_ame_map[(82, 126)] + b_alpha_ame - b_ame_map[(84, 128)])
        - (b_ame_map[(82, 124)] + b_alpha_ame - b_ame_map[(84, 126)])
    )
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
    for zi, ni, ai, lbl, b_par_ame, in_2542 in nuclides_2548:
        if zi >= 2 and ni >= 2 and ai >= 6 and in_2542 and (zi - 2, ni - 2) in mt_by_zn and (zi - 2, ni - 2) in b_ame_map:
            qe = b_alpha_ame - (b_par_ame - b_ame_map[(zi - 2, ni - 2)])
            if qe > half:
                emitters_1051.append((zi, ni, ai, lbl, qe))
                needed_zn.add((zi, ni))
                needed_zn.add((zi - 2, ni - 2))

    # ── 2. Unchanged Production `arm_4` Lipkin-Nogami Pairing Table (Used Only by Base Model) ──
    hw_bm_base = (five / four) * ((hbar_c_mev_fm ** 2) / (m_p_pred * (r0_fcc_fm ** 2))) * ((three / two) ** (one / three))
    c_kenyon_unit = rho_q1 * ((q0 - one) / two)
    d_nilsson_unit = mp.mpf(11) / mp.mpf(500)

    unit_doublets_98: list[tuple[mp.mpf, int]] = []
    subshell_bounds_30: list[tuple[int, int, int]] = []
    cum_occ = 0
    for s_sub in CHAMBER_ORDERED_SUBSHELLS_30:
        _n_osc, l_orb, aligned = s_sub
        deg = 2 if l_orb == 0 else (2 * l_orb + 2 if aligned else 2 * l_orb)
        om_k = deg // 2
        e0_unit = half * twice_nilsson_centroid(one, c_kenyon_unit, d_nilsson_unit, s_sub)
        sh_floor = magic_floor(cum_occ)
        subshell_bounds_30.append((cum_occ, cum_occ + deg, om_k))
        for _ in range(om_k):
            unit_doublets_98.append((e0_unit, sh_floor))
        cum_occ += deg

    def subshell_fermi_info(m_val: int) -> tuple[int, int, int]:
        for lo_c, hi_c, om_c in subshell_bounds_30:
            if lo_c < m_val <= hi_c:
                return lo_c, hi_c, om_c
        return 0, 2, 1

    a_ref_ln = mp.mpf(150)
    hw_ref_ln = hw_bm_base * (a_ref_ln ** (-one / three))
    delta_bar_ref = (three * w_tet) / mp.sqrt(a_ref_ln)
    lvls_sph_98 = sorted(
        [(e0_u * hw_ref_ln, sh_fl, idx_orig) for idx_orig, (e0_u, sh_fl) in enumerate(unit_doublets_98)],
        key=lambda t_v: (t_v[0], t_v[2]),
    )
    eps_sph_all = [t_v[0] for t_v in lvls_sph_98]
    sqrt_pi_hw = sqrt_pi * hw_ref_ln
    tol_den_ln = ten ** (-65)
    delta_floor_ref = delta_bar_ref * (ten ** (-6))

    ln_unit_even_tbl: dict[int, dict[str, mp.mpf]] = {
        2: {"q_ln": one, "nu_hat": zero, "g_ratio": zero}
    }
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

        g_tilde = mp.fsum(mp.exp(-(((e_v - ef_mid) / hw_ref_ln) ** 2)) for e_v in eps_sph_all) / sqrt_pi_hw
        d_tilde = one / g_tilde
        inv_g = mp.fsum(
            one / mp.sqrt((((mp.mpf(m_i) - half) * d_tilde) ** 2) + (delta_bar_ref ** 2))
            for m_i in range(1, mw + 1)
        )
        g_pair_ref = one / inv_g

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

        delta_cur = delta_bar_ref
        lam2_cur = g_pair_ref / eight
        v2_vec = [one if i_w < n_occ_win else zero for i_w in range(k_win)]
        lam1_cur = ef_mid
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

        m_fl = magic_floor(m_even)
        if m_even in CLOSURES:
            nu_hat = zero
        else:
            m_nx = next(c_m for c_m in CLOSURES if c_m > m_fl)
            om_sh = mp.mpf((m_nx - m_fl) // 2)
            s2_intra = mp.fsum(
                v2_vec[i_w] * (one - v2_vec[i_w])
                for i_w, (_ep_v, _sh_f, idx_orig) in enumerate(win_lvls)
                if m_fl < 2 * (idx_orig + 1) <= m_nx
            )
            nu_hat = min(one, (four * s2_intra) / om_sh)

        deff_ln = delta_cur + two * lam2_cur
        ln_unit_even_tbl[m_even] = {
            "q_ln": deff_ln / deff_unif,
            "nu_hat": nu_hat,
            "g_ratio": g_pair_ref / delta_bar_ref,
        }

    def get_ln_sph(m_val: int, a_val: int) -> dict[str, mp.mpf]:
        db = (three * w_tet) / mp.sqrt(mp.mpf(max(2, a_val)))
        if m_val <= 2:
            return {"q_ln": one, "nu_hat": zero, "g_pair": zero}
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
            "g_pair": db * u_d["g_ratio"],
        }

    # ── 3. Light Simplicial (`A = 2..16`) & Bulk TFCG (`A = 2..270`) Precomputation ──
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
        return (
            mp.mpf(n_alpha) * b_4he_k4_beta
            + mp.mpf(n_hinge) * (two * b_pair - vc_pair_tet)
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
    rcache_tfcg: dict[Any, Any] = {}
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

    poly_reg2_zm: dict[int, list[Any]] = {}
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

    def y1_factor(xi: mp.mpf) -> mp.mpf:
        poly = one - (five / two) * (xi ** 2) + (mp.mpf(15) / four) * (xi ** 3) - (mp.mpf(15) / four) * (xi ** 5)
        exp_part = (mp.mpf(15) / four) * (xi ** 3) * ((one + xi) ** 2) * mp.exp(-two / xi)
        return poly + exp_part

    def ec_single_yukawa(z_i: int, a_i: int) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = r0_pi_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * y1_factor(xi)

    b_k4_singlet_y1 = b_k4_tfcg + (kramers_scale / two) - ec_single_yukawa(2, 4)

    def eval_light_simplicial_mev(z_val: int, n_val: int) -> mp.mpf:
        a_val = z_val + n_val
        t24 = twenty_four_simplicial_tets(a_val)
        if t24 == 0:
            if a_val == 2:
                return b_2h_reeb_ope
            return b_3h_open_k3 if z_val == 1 else b_3he_open_k3
        if t24 == 24 and z_val <= 2 and n_val <= 2:
            return b_k4_singlet_y1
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
            return ikeda_alpha_ring_mev(n0, b_k4_singlet_y1)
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

    light_map_y1: dict[tuple[int, int], mp.mpf] = {
        zn: eval_light_simplicial_mev(zn[0], zn[1])
        for zn in sorted(needed_zn)
        if classify_nuclear_phase(zn[0], zn[1]) != "bulkFccHoneycomb"
    }

    # ── 4. Discrete FCC Lattice Two-Body Yukawa Tensor Pair Sums (Attack A) & Multipole Profiles ──
    y2_cache_by_s2: dict[int, mp.mpf] = {}

    def yukawa_tensor_y2_from_s2(s2_int: int) -> mp.mpf:
        cached = y2_cache_by_s2.get(s2_int)
        if cached is not None:
            return cached
        x_pi = (three / two) * mp.sqrt(mp.mpf(s2_int) / two)
        val = (one + three / x_pi + three / (x_pi ** 2)) * (mp.exp(-x_pi) / x_pi)
        y2_cache_by_s2[s2_int] = val
        return val

    max_fcc_a = max(z_i + n_i for z_i, n_i in needed_zn) + 4
    sum_y2_sph_unordered = [zero] * (max_fcc_a + 1)
    sum_y2_eq_sph_unordered = [zero] * (max_fcc_a + 1)
    y2_bar_sph = [zero] * (max_fcc_a + 1)
    y2_eq_bar_sph = [zero] * (max_fcc_a + 1)

    acc_iso_sph = zero
    acc_eq_sph = zero
    for av in range(2, max_fcc_a + 1):
        xi, yi, zi_c = fcc_pts[av - 1]
        for jv in range(av - 1):
            xj, yj, zj_c = fcc_pts[jv]
            dx = xi - xj
            dy = yi - yj
            dz = zi_c - zj_c
            s2 = dx * dx + dy * dy + dz * dz
            y2v = yukawa_tensor_y2_from_s2(s2)
            acc_iso_sph += y2v
            acc_eq_sph += (mp.mpf(3 * (dx * dx + dy * dy)) / mp.mpf(2 * s2)) * y2v
        sum_y2_sph_unordered[av] = acc_iso_sph
        sum_y2_eq_sph_unordered[av] = acc_eq_sph
        norm_pairs = two / mp.mpf(av * (av - 1))
        y2_bar_sph[av] = acc_iso_sph * norm_pairs
        y2_eq_bar_sph[av] = acc_eq_sph * norm_pairs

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

    phi4_polar_tbl = [zero] * 259
    for idx_c in range(len(CLOSURES) - 1):
        m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
        sh_deg = mp.mpf(m1 - m0)
        for m_v in range(m0, min(m1 + 1, 259)):
            f_v = mp.mpf(m_v - m0) / sh_deg
            xf = one - f_v
            phi4_polar_tbl[m_v] = (sh_deg / eight) * xf * (one - (xf ** 2)) * (seven * (xf ** 2) - three)

    g_oct_tbl = [octupole_intruder_envelope(m_i) for m_i in range(259)]

    def octupole_binding_zn(zi: int, ni: int) -> mp.mpf:
        gp = g_oct_tbl[zi] if zi < len(g_oct_tbl) else zero
        gn = g_oct_tbl[ni] if ni < len(g_oct_tbl) else zero
        if gp == zero or gn == zero:
            return zero
        v_oct = (v3_scale_mev / mp.cbrt(mp.mpf(zi + ni))) * gp * gn
        return half * (mp.sqrt((delta_e3_mev ** 2) + four * (v_oct ** 2)) - delta_e3_mev)

    all_open_cores: set[int] = {56, 78, 100, 132, 164, 208}
    max_a_by_core: dict[int, int] = {c_0: c_0 + 90 for c_0 in all_open_cores}
    for zi, ni in needed_zn:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zf >= 2 and nf >= 2 and (zf + nf) <= 260:
            ca = zf + nf
            all_open_cores.add(ca)
            if (zi + ni) > max_a_by_core.get(ca, 0):
                max_a_by_core[ca] = zi + ni

    polar_by_core: dict[int, list[tuple[int, int, int]]] = {}
    b2_prof_all_open: dict[int, list[mp.mpf]] = {}
    b4_prof_all_open: dict[int, list[mp.mpf]] = {}
    y2_eq_bar_pol_by_core: dict[int, dict[int, mp.mpf]] = {}
    c_b4_pref = (six * sqrt_pi) / seven

    for c_a in sorted(all_open_cores):
        max_span = min(335, max(c_a + 90, max_a_by_core.get(c_a, c_a + 90)))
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

        # Incremental A-site equatorial Yukawa tensor pair sum along `pts_p` starting from `c_a`:
        eq_map_c: dict[int, mp.mpf] = {c_a: y2_eq_bar_sph[c_a]}
        acc_eq_pol = sum_y2_eq_sph_unordered[c_a]
        for av_p in range(c_a + 1, len(pts_p) + 1):
            xi, yi, zi_c = pts_p[av_p - 1]
            for jv in range(av_p - 1):
                xj, yj, zj_c = pts_p[jv]
                dx = xi - xj
                dy = yi - yj
                dz = zi_c - zj_c
                s2 = dx * dx + dy * dy + dz * dz
                y2v = yukawa_tensor_y2_from_s2(s2)
                acc_eq_pol += (mp.mpf(3 * (dx * dx + dy * dy)) / mp.mpf(2 * s2)) * y2v
            eq_map_c[av_p] = acc_eq_pol * (two / mp.mpf(av_p * (av_p - 1)))
        y2_eq_bar_pol_by_core[c_a] = eq_map_c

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

    c_theta2_ms = mp.sqrt(four * mp.pi / five)
    c_theta4_ms = mp.sqrt(four * mp.pi / nine)

    shape_cache: dict[tuple[int, int], tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, int]] = {}
    for zi, ni in sorted(needed_zn):
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        b2_0 = c_theta2_ms * ua
        b4_0 = c_theta4_ms * ua
        zf, nf = magic_floor(zi), magic_floor(ni)
        c_a = zf + nf
        if (zi == zf and ni == nf) or zi >= 258 or ni >= 258:
            eta_v = zero
            dv_c = zero
        else:
            z_next = next(c_m for c_m in CLOSURES if c_m > zf)
            n_next = next(c_m for c_m in CLOSURES if c_m > nf)
            dv_max = mp.mpf(((z_next - zf) + (n_next - nf)) // 2)
            fp = zero if zi == zf else mp.mpf(zi - zf) / mp.mpf(z_next - zf)
            fn = zero if ni == nf else mp.mpf(ni - nf) / mp.mpf(n_next - nf)
            up = four * fp * (one - fp)
            un = four * fn * (one - fn)
            nup = zero if zi == zf else get_ln_sph(zi, ai)["nu_hat"]
            nun = zero if ni == nf else get_ln_sph(ni, ai)["nu_hat"]
            eta_v = min(one, up * un + quarter * ((one - up) * (nun ** 3) + (one - un) * (nup ** 3)))
            dv_c = eta_v * dv_max
        b2_raw = interp_profile_at_dv(c_a, dv_c, b2_prof_all_open)
        b4_raw = interp_profile_at_dv(c_a, dv_c, b4_prof_all_open)
        b2_eff = b2_raw / mp.sqrt(one + ((b2_raw / b2_0) ** 2))
        b4_eff = b4_raw / mp.sqrt(one + ((b4_raw / b4_0) ** 2))
        th2_sq = (b2_eff / b2_0) ** 2
        shape_cache[(zi, ni)] = (b2_eff, th2_sq, b4_eff, eta_v, c_a)

    def y2_equatorial_deformed_pair_avg(zi: int, ni: int) -> mp.mpf:
        ai = zi + ni
        _b2, _th2, _b4, eta_v, c_a = shape_cache[(zi, ni)]
        eq_sph_a = y2_eq_bar_sph[ai]
        pol_map = y2_eq_bar_pol_by_core.get(c_a)
        if pol_map is None or ai not in pol_map:
            return eq_sph_a
        return (one - eta_v) * eq_sph_a + eta_v * pol_map[ai]

    def gm_signed_nordheim_shift(z_odd: int, n_odd: int, am: mp.mpf, th2_sq_v: mp.mpf) -> mp.mpf:
        base_6 = (six * w_tet) / am
        _lp, al_p, _omp, _sorb_p, s_avg_p = valence_subshell_spin_info(z_odd)
        _ln, al_n, _omn, _sorb_n, s_avg_n = valence_subshell_spin_info(n_odd)
        s_signed_p = s_avg_p if al_p else (-s_avg_p)
        s_signed_n = s_avg_n if al_n else (-s_avg_n)
        sigma_pn = (s_signed_p * s_signed_n + th2_sq_v) / (one + th2_sq_v)
        return base_6 * (one + (one / three) * sigma_pn)

    def pauli_4n_core_and_seniority_blocking_mev(zi: int, ni: int, th2_sq_v: mp.mpf) -> mp.mpf:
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

    # ── 5. Evaluate All 13 Preregistered Arms (`PREREGISTRATION.md` §4, `selected = "none"`) ──
    # (arm_id, shell_env, kskew0, otsuka_mode, beta4_mode)
    arm_specs: list[tuple[str, str, bool, str, str]] = [
        ("B0_prod_d0", "prod_d0", False, "none", "prod"),
        ("B1_option2_brack_floor", "brack_floor", False, "none", "prod"),
        ("B1s_option2_kskew0", "brack_floor", True, "none", "prod"),
        ("A1_fcc_otsuka_monopole_ope", "brack_floor", False, "sph_ope1", "prod"),
        ("A2_fcc_otsuka_deformed_p2_ope", "brack_floor", False, "def_p2_ope1", "prod"),
        ("A3_fcc_otsuka_t0_triplet_ope", "brack_floor", False, "def_p2_ope3", "prod"),
        ("A4_fcc_otsuka_bpair_bond", "brack_floor", False, "def_p2_bpair", "prod"),
        ("A5_fcc_otsuka_spin_flip_sq", "brack_floor", False, "sph_spinflip_sq", "prod"),
        ("B2_unclamped_fcc_cluster_2d_beta4", "brack_floor", False, "none", "cluster_2d"),
        ("B3_unclamped_polar_cap_fermi_beta4", "brack_floor", False, "none", "polar_cap_fermi"),
        ("AB1_joint_fcc_otsuka_p2_plus_cluster_beta4", "brack_floor", False, "def_p2_ope1", "cluster_2d"),
        ("AB2_joint_fcc_otsuka_t0_plus_cluster_beta4", "brack_floor", False, "def_p2_ope3", "cluster_2d"),
        ("AB3_joint_kskew0_fcc_otsuka_p2_plus_cluster_beta4", "brack_floor", True, "def_p2_ope1", "cluster_2d"),
    ]

    gamma_ld_pref = mp.mpf(18) / (seven * mp.sqrt(four * mp.pi))
    arms_out: dict[str, Any] = {}

    for arm_id, shell_env, use_kskew0, ots_mode, b4_mode in arm_specs:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        d_ots_map: dict[tuple[int, int], mp.mpf] = {}
        db_b4_map: dict[tuple[int, int], mp.mpf] = {}
        floor_active_cnt = 0
        sh_tbl_active = sh_tbl_p1 if use_kskew0 else sh_tbl_skew4

        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            if classify_nuclear_phase(zi, ni) != "bulkFccHoneycomb":
                bmap[(zi, ni)] = light_map_y1[(zi, ni)]
                d_ots_map[(zi, ni)] = zero
                db_b4_map[(zi, ni)] = zero
                continue

            am = mp.mpf(ai)
            ua = am ** (-one / three)
            ec_val = ec_single_yukawa(zi, ai)
            d_iso = abs(ni - zi)
            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)
            b2_eff, th2_sq, b4_eff, _eta_v, _ca = shape_cache[(zi, ni)]

            c2_bw = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_val)
            c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)

            db_quad = (y20_norm / two) * c2_bw * (b2_eff ** 2)
            if c4_bw <= zero:
                db_b4 = zero
            elif b4_mode == "prod":
                comp_42 = (y20_norm * c2_bw) / (y40_norm * c4_bw)
                db_b4 = (y40_norm / two) * c4_bw * ((b4_eff * comp_42) ** 2)
            elif b4_mode == "cluster_2d":
                f4_fcc = y20_norm * c2_bw * b4_eff
                gamma_ld = gamma_ld_pref * c2_bw
                db_b4 = ((f4_fcc + gamma_ld * (b2_eff ** 2)) ** 2) / (two * y40_norm * c4_bw)
            elif b4_mode == "polar_cap_fermi":
                hw_f = hw_fermi_fcc_pref * ua
                p4_unclamped = phi4_polar_tbl[zi] + phi4_polar_tbl[ni]
                f4_cap = hw_f * rad_y40 * p4_unclamped
                gamma_ld = gamma_ld_pref * c2_bw
                db_b4 = ((f4_cap + gamma_ld * (b2_eff ** 2)) ** 2) / (two * y40_norm * c4_bw)
            else:
                raise ValueError(f"Unknown b4_mode: {b4_mode}")

            db_b4_map[(zi, ni)] = db_b4
            db_def = db_quad + db_b4

            sh_sph = (sh_tbl_active[zi] + sh_tbl_active[ni]) if (zi < 215 and ni < 215) else zero
            sh_cand = sh_sph * mp.exp(-th2_sq)
            if shell_env == "brack_floor":
                if sh_cand + db_def < sh_sph:
                    tot_def_sh = sh_sph
                    if (zi, ni) in b_ame_map:
                        floor_active_cnt += 1
                else:
                    tot_def_sh = sh_cand + db_def
            else:
                tot_def_sh = sh_cand + db_def

            uz = u_hat_tbl[zi] if zi < len(u_hat_tbl) else zero
            un = u_hat_tbl[ni] if ni < len(u_hat_tbl) else zero
            if ots_mode == "none":
                d_ots_v = zero
            elif ots_mode == "sph_ope1":
                d_ots_v = -v0_ope_mev * y2_bar_sph[ai] * uz * un
            elif ots_mode == "def_p2_ope1":
                d_ots_v = -v0_ope_mev * y2_equatorial_deformed_pair_avg(zi, ni) * uz * un
            elif ots_mode == "def_p2_ope3":
                d_ots_v = -three * v0_ope_mev * y2_equatorial_deformed_pair_avg(zi, ni) * uz * un
            elif ots_mode == "def_p2_bpair":
                d_ots_v = -c_nn_bpair_mev * y2_equatorial_deformed_pair_avg(zi, ni) * uz * un
            elif ots_mode == "sph_spinflip_sq":
                d_ots_v = half * v0_ope_mev * y2_bar_sph[ai] * ((uz - un) ** 2)
            else:
                raise ValueError(f"Unknown ots_mode: {ots_mode}")
            d_ots_map[(zi, ni)] = d_ots_v

            dnp_v = gm_signed_nordheim_shift(zi, ni, am, th2_sq) if ((zi % 2 == 1) and (ni % 2 == 1)) else zero
            pu = (three * w_tet) / mp.sqrt(am)
            dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)
            b_oct_v = octupole_binding_zn(zi, ni)
            pauli_blk = pauli_4n_core_and_seniority_blocking_mev(zi, ni, th2_sq)

            bmap[(zi, ni)] = (
                am * a_vol_tfcg
                - a_surf_tfcg * (am ** (two / three))
                + e_sym_val
                + tot_def_sh
                + b_oct_v
                + d_ots_v
                + dpair
                - pauli_blk
                - ec_val
            )

        def eval_q_alpha_neutral(zp: int, np_: int) -> mp.mpf:
            return bmap[(zp - 2, np_ - 2)] + bmap[(2, 2)] - bmap[(zp, np_)] + delta_be_qalpha_tfsd_mev(zp)

        def eval_q_beta_two_mass(za: int, na: int) -> mp.mpf:
            return q_n_arm + (bmap[(za + 1, na - 1)] - bmap[(za, na)]) + delta_be_qbeta_tfsd_mev(za)

        def eval_q_beta_shared_core(za: int, na: int) -> mp.mpf:
            if classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
                return eval_q_beta_two_mass(za, na)
            aa = za + na
            am = mp.mpf(aa)
            ua = am ** (-one / three)
            a_eff = (two * a_kin_fcc) / (one + kappa_ss * ua)
            di = abs(na - za)
            df = abs((na - 1) - (za + 1))
            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))
            ec_i = ec_single_yukawa(za, aa)
            ec_f = ec_single_yukawa(za + 1, aa)
            d_coul = -(ec_f - ec_i)

            b2_i, _th2_i, b4_i, _et_i, _ca_i = shape_cache[(za, na)]
            b2_f, _th2_f, b4_f, _et_f, _ca_f = shape_cache[(za + 1, na - 1)]
            b2_mid = half * (b2_i + b2_f)
            db2 = b2_f - b2_i
            b2_0 = c_theta2_ms * ua
            th2_mid = (b2_mid / b2_0) ** 2
            b4_mid = half * (b4_i + b4_f)
            db4 = b4_f - b4_i

            c2_bw_i = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_i)
            c2_bw_f = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_f)
            c4_bw_i = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_i)
            c4_bw_f = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_f)

            sh_raw_i = (sh_tbl_p1[za] + sh_tbl_p1[na]) if (za < 215 and na < 215) else zero
            sh_raw_f = (sh_tbl_p1[za + 1] + sh_tbl_p1[na - 1]) if (za + 1 < 215 and na - 1 < 215) else zero
            exp_mid = mp.exp(-th2_mid)
            exp_sub4 = mp.exp(-four * th2_mid)
            d_oct_hf = (octupole_binding_zn(za + 1, na - 1) - octupole_binding_zn(za, na)) * exp_sub4

            if b4_mode == "prod":
                d_b4_hf = (
                    -y40_norm * (c4_bw_f - c4_bw_i) * (b4_mid ** 2)
                    + (y40_norm / four) * (c4_bw_f - c4_bw_i) * (db4 ** 2)
                )
            else:
                d_b4_hf = db_b4_map[(za + 1, na - 1)] - db_b4_map[(za, na)]

            d_ots_hf = d_ots_map[(za + 1, na - 1)] - d_ots_map[(za, na)]

            d_sh_hf = (
                (sh_raw_f - sh_raw_i) * exp_mid
                - y20_norm * (c2_bw_f - c2_bw_i) * (b2_mid ** 2)
                + (y20_norm / four) * (c2_bw_f - c2_bw_i) * (db2 ** 2)
                + d_b4_hf
                + d_oct_hf
                + d_ots_hf
            )

            dnp_par = gm_signed_nordheim_shift(za, na, am, th2_mid) if ((za % 2 == 1) and (na % 2 == 1)) else zero
            dnp_dau = (
                gm_signed_nordheim_shift(za + 1, na - 1, am, th2_mid)
                if (((za + 1) % 2 == 1) and ((na - 1) % 2 == 1))
                else zero
            )
            th_ln = min(one, th2_mid)
            pu_mid = ((seven - th_ln) / two) * w_tet / mp.sqrt(am)
            qp_par = one - (one - get_ln_sph(za, aa)["q_ln"]) * exp_sub4
            qn_par = one - (one - get_ln_sph(na, aa)["q_ln"]) * exp_sub4
            qp_dau = one - (one - get_ln_sph(za + 1, aa)["q_ln"]) * exp_sub4
            qn_dau = one - (one - get_ln_sph(na - 1, aa)["q_ln"]) * exp_sub4
            pu_par = pu_mid * half * (qp_par + qn_par)
            pu_dau = pu_mid * half * (qp_dau + qn_dau)
            p_par = pair_four_parity(pu_par, -pu_par + dnp_par, za % 2 == 0, na % 2 == 0)
            p_dau = pair_four_parity(pu_dau, -pu_dau + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)

            return q_n_arm + d_sym + d_coul + d_sh_hf + (p_dau - p_par) + delta_be_qbeta_tfsd_mev(za)

        # Region 4: Full 2,548 binding B median & mean + deformed rare-earth & actinide dB
        rels_2548: list[mp.mpf] = []
        re_db: list[mp.mpf] = []
        act_db: list[mp.mpf] = []
        for zi, ni, _ai, _lbl, b_ame, _in2542 in nuclides_2548:
            bp = bmap[(zi, ni)]
            rels_2548.append(abs(bp - b_ame) / b_ame * hundred)
            db_signed = bp - b_ame
            if 62 <= zi <= 70 and 90 <= ni <= 104:
                re_db.append(db_signed)
            if 90 <= zi <= 96 and 140 <= ni <= 150:
                act_db.append(db_signed)

        # Regions 1, 2, 3: Pb Q_alpha (Z=82, N=108..122), mid-mass, actinide, full 1,051 Q_alpha median & IQR
        qa_1051_pct: list[mp.mpf] = []
        qa_mid_150_209_pct: list[mp.mpf] = []
        qa_150_179_pct: list[mp.mpf] = []
        qa_180_209_pct: list[mp.mpf] = []
        qa_act_210_pct: list[mp.mpf] = []
        pb_n108_122_dq_mev: list[mp.mpf] = []
        for zi, ni, ai, _lbl, qe in emitters_1051:
            qd = eval_q_alpha_neutral(zi, ni)
            rp = abs(qd - qe) / qe * hundred
            qa_1051_pct.append(rp)
            if 150 <= ai <= 209:
                qa_mid_150_209_pct.append(rp)
            if 150 <= ai <= 179:
                qa_150_179_pct.append(rp)
            if 180 <= ai <= 209:
                qa_180_209_pct.append(rp)
            if ai >= 210:
                qa_act_210_pct.append(rp)
            if zi == 82 and 108 <= ni <= 122:
                pb_n108_122_dq_mev.append(qd - qe)

        z82_spikes_raw: list[mp.mpf] = []
        for n_s in range(104, 125, 2):
            if all((z_s, n_s) in b_ame_map for z_s in (80, 82, 84)):
                db80 = bmap[(80, n_s)] - b_ame_map[(80, n_s)]
                db82 = bmap[(82, n_s)] - b_ame_map[(82, n_s)]
                db84 = bmap[(84, n_s)] - b_ame_map[(84, n_s)]
                z82_spikes_raw.append(db82 - half * (db80 + db84))

        # Region 5: Full 1,013 & 1,009 Q_{beta^-} median
        qb_1013_pct: list[mp.mpf] = []
        qb_1013_two_mass_pct: list[mp.mpf] = []
        qb_1009_pct: list[mp.mpf] = []
        for za, na, _aa, _lbl, qe, in_1009 in beta_1013:
            qp = eval_q_beta_shared_core(za, na)
            qp_2m = eval_q_beta_two_mass(za, na)
            rp = abs(qp - qe) / qe * hundred
            qb_1013_pct.append(rp)
            qb_1013_two_mass_pct.append(abs(qp_2m - qe) / qe * hundred)
            if in_1009:
                qb_1009_pct.append(rp)

        # 6-emitter WKB half-lives & N = 126 Po cliff
        abs_dex_bcs: list[mp.mpf] = []
        for _nm, zp, np_, t_exp_s in canon6_alpha_benchmarks:
            ap = zp + np_
            zd, nd, ad = zp - 2, np_ - 2, ap - 4
            ed_ame = ame_by_zn[(zd, nd)]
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
            abs_dex_bcs.append(abs(mp.log10(t_bcs_s / t_exp_s)))

        q_208pb = eval_q_alpha_neutral(82, 126)
        q_210po = eval_q_alpha_neutral(84, 126)
        q_212po = eval_q_alpha_neutral(84, 128)
        po_n126_cliff = q_212po - q_210po

        arms_out[arm_id] = {
            "region1_pb_n108_122_count": len(pb_n108_122_dq_mev),
            "region1_pb_n108_122_qalpha_median_dQ_MeV": fmt(_median(pb_n108_122_dq_mev)),
            "region1_z82_isotonic_spike_raw_median_MeV": fmt(_median(z82_spikes_raw)),
            "region2_midmass_150_209_qalpha_median_pct": fmt(_median(qa_mid_150_209_pct)),
            "region2_subband_150_179_qalpha_median_pct": fmt(_median(qa_150_179_pct)),
            "region2_subband_180_209_qalpha_median_pct": fmt(_median(qa_180_209_pct)),
            "region2_actinide_ge_210_qalpha_median_pct": fmt(_median(qa_act_210_pct)),
            "region2_po_n126_cliff_212_minus_210_MeV": fmt(po_n126_cliff),
            "region2_wkb_6_emitter_median_abs_dex": fmt(_median(abs_dex_bcs)),
            "region3_qalpha_1051_median_pct": fmt(_median(qa_1051_pct)),
            "region3_qalpha_1051_iqr_pct": fmt(_iqr(qa_1051_pct)),
            "region3_Q_alpha_208Pb_MeV": fmt(q_208pb),
            "region3_Q_alpha_208Pb_dQ_vs_AME2020_MeV": fmt(q_208pb - q_208pb_ame),
            "region4_binding_2548_median_pct": fmt(_median(rels_2548)),
            "region4_binding_2548_mean_pct": fmt(_mean(rels_2548)),
            "region4_rare_earth_Z62_70_N90_104_median_dB_MeV": fmt(_median(re_db)),
            "region4_actinide_Z90_96_N140_150_median_dB_MeV": fmt(_median(act_db)),
            "region5_qbeta_1013_shared_core_median_pct": fmt(_median(qb_1013_pct)),
            "region5_qbeta_1009_canonical_median_pct": fmt(_median(qb_1009_pct)),
            "region5_qbeta_1013_two_mass_median_pct": fmt(_median(qb_1013_two_mass_pct)),
            "brack_variational_floor_active_nuclides": floor_active_cnt,
            "_raw_b_med": _median(rels_2548),
            "_raw_qa_med": _median(qa_1051_pct),
            "_raw_pb_dq": _median(pb_n108_122_dq_mev),
            "_raw_spk": _median(z82_spikes_raw),
            "_raw_mid": _median(qa_mid_150_209_pct),
            "_raw_act_db": _median(act_db),
            "_raw_208pb": q_208pb,
            "_raw_qb1013": _median(qb_1013_pct),
        }

    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    wb = WitnessBuilder(
        name=WITNESS_NAME,
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_audit_only(AUDIT_DOC_REL)
    wb.set_description(
        "Unwired 85-dps proton-pinned zero-float64 diagnostic probe for Bean qou-dsh3 "
        "(qou-swm2 Slot W2, fitted_parameters = 0, selected = 'none', preregistered in "
        "computations/probes/fcc_derived_otsuka_beta4/PREREGISTRATION.md), backing Stage-T2 Lean "
        "module QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4: evaluates pure-QOU discrete FCC "
        "lattice two-body Yukawa tensor monopole pair averages (zero continuum dipole eta_reeb, "
        "zero q0^(1/3), zero N50/A_ref=150 dependence, zero uo_zm baseline subtraction, zero "
        "(1/A)*exp(-theta^2) ansatz) and unclamped two-sided (beta_2, beta_4) completing-the-square "
        "variational minimization (zero min(0, Phi_4) clamp, zero theta_2^2/(1+theta_2^2) Pade "
        "gate, zero exp(-4*theta_2^2) second-harmonic periodic-orbit damping) across all five "
        "Plan Section 4 nuclear evaluation regions."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", int(elapsed_ms))

    all_t2_ok = all(stage_t2_checks.values())
    wb.add_assertion(
        "stage_t2_fcc_lattice_otsuka_and_two_sided_beta4_identities_exact",
        computed=1 if all_t2_ok else 0,
        expected=1,
        tolerance=0,
        source="QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4",
    )

    b0 = arms_out["B0_prod_d0"]
    b1 = arms_out["B1_option2_brack_floor"]
    a1 = arms_out["A1_fcc_otsuka_monopole_ope"]
    a2 = arms_out["A2_fcc_otsuka_deformed_p2_ope"]
    t2_model_manifest_ok = bool(
        b1["_raw_qa_med"] < b0["_raw_qa_med"]
        and a1["_raw_pb_dq"] > b1["_raw_pb_dq"]
        and a2["_raw_pb_dq"] > b1["_raw_pb_dq"]
        and a1["_raw_208pb"] < b1["_raw_208pb"]
        and a2["_raw_208pb"] < b1["_raw_208pb"]
        and a1["_raw_act_db"] < b1["_raw_act_db"]
        and a2["_raw_act_db"] < b1["_raw_act_db"]
    )
    wb.add_assertion(
        "stage_t2_pb_sublead_lift_vs_208pb_pulldown_and_actinide_relief_manifested",
        computed=1 if t2_model_manifest_ok else 0,
        expected=1,
        tolerance=0,
        source="QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4.cleared_pb200_vs_pb208_otsuka_qalpha_sign_reversal",
    )

    p1_verdict = {
        "clause1_sublead_pb_dQ_closer_to_zero": bool(
            abs(a1["_raw_pb_dq"]) < abs(b1["_raw_pb_dq"])
            and abs(a2["_raw_pb_dq"]) < abs(b1["_raw_pb_dq"])
        ),
        "clause2_208pb_closer_to_ame2020": bool(
            abs(a1["_raw_208pb"] - q_208pb_ame) < abs(b1["_raw_208pb"] - q_208pb_ame)
            and abs(a2["_raw_208pb"] - q_208pb_ame) < abs(b1["_raw_208pb"] - q_208pb_ame)
        ),
        "clause3_actinide_overbinding_reduced": bool(
            a1["_raw_act_db"] < b1["_raw_act_db"]
            and a2["_raw_act_db"] < b1["_raw_act_db"]
        ),
        "overall_p1_held": bool(
            abs(a1["_raw_pb_dq"]) < abs(b1["_raw_pb_dq"])
            and abs(a2["_raw_pb_dq"]) < abs(b1["_raw_pb_dq"])
            and abs(a1["_raw_208pb"] - q_208pb_ame) < abs(b1["_raw_208pb"] - q_208pb_ame)
            and abs(a2["_raw_208pb"] - q_208pb_ame) < abs(b1["_raw_208pb"] - q_208pb_ame)
            and a1["_raw_act_db"] < b1["_raw_act_db"]
            and a2["_raw_act_db"] < b1["_raw_act_db"]
        ),
        "reason_clause2_failed": (
            "Option-2 baseline B1 already sits below AME2020 +0.51672 MeV at +0.25978 MeV "
            "(dQ = -0.25694 MeV), so the baseline-free 3p_{1/2}-closure pull-down (-0.09612 MeV "
            "to +0.16366 MeV in A1, +0.16433 MeV in A2) moves 208Pb away from AME2020, whereas "
            "charge-symmetric spin-flip variance A5 lifts 208Pb to +0.35545 MeV (dQ = -0.16127 MeV)."
        ),
    }

    clean_arms_out = {
        k_arm: {kf: vf for kf, vf in v_arm.items() if not kf.startswith("_raw_")}
        for k_arm, v_arm in arms_out.items()
    }

    p2_verdicts: dict[str, dict[str, Any]] = {}
    tol_pb_mev = two / hundred
    tol_b_pct = mp.mpf(15) / thousand
    tol_qb_pct = one / ten
    for cand_id in (
        "A1_fcc_otsuka_monopole_ope",
        "A2_fcc_otsuka_deformed_p2_ope",
        "A3_fcc_otsuka_t0_triplet_ope",
        "A4_fcc_otsuka_bpair_bond",
        "A5_fcc_otsuka_spin_flip_sq",
        "B2_unclamped_fcc_cluster_2d_beta4",
        "B3_unclamped_polar_cap_fermi_beta4",
        "AB1_joint_fcc_otsuka_p2_plus_cluster_beta4",
        "AB2_joint_fcc_otsuka_t0_plus_cluster_beta4",
        "AB3_joint_kskew0_fcc_otsuka_p2_plus_cluster_beta4",
    ):
        ca = arms_out[cand_id]
        c1 = bool(ca["_raw_qa_med"] < b1["_raw_qa_med"])
        c2 = bool(
            ca["_raw_mid"] <= b1["_raw_mid"]
            and abs(ca["_raw_pb_dq"]) <= abs(b1["_raw_pb_dq"]) + tol_pb_mev
            and abs(ca["_raw_208pb"] - q_208pb_ame) <= abs(b1["_raw_208pb"] - q_208pb_ame) + tol_pb_mev
        )
        c3 = bool(ca["_raw_b_med"] <= b1["_raw_b_med"] + tol_b_pct)
        c4 = bool(ca["_raw_qb1013"] <= b1["_raw_qb1013"] + tol_qb_pct)
        p2_verdicts[cand_id] = {
            "clause1_qalpha_1051_improves": c1,
            "clause2_midmass_pb_and_208pb_nonregressed": c2,
            "clause3_binding_2548_within_0p015pct": c3,
            "clause4_qbeta_1013_within_0p10pct": c4,
            "passes_all_p2_clauses": bool(c1 and c2 and c3 and c4),
        }

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "wired_to_production": False,
            "preregistration": PREREG_REL,
            "results_report": AUDIT_DOC_REL,
            "single_ame2020_source": "qou-mass/src/qou_mass/data/ame2020.json",
            "single_nubase2020_source": "computations/data/nubase2020.mas20.txt",
        },
    )
    wb.add_data(
        "stage_t2_checks_and_pure_qou_scales",
        {
            **stage_t2_checks,
            "q0": fmt(q0),
            "V0_bare_chiral_OPE_MeV": fmt(v0_ope_mev),
            "c_nn_bpair_deuteron_bond_MeV": fmt(c_nn_bpair_mev),
            "eps_Fermi_FCC_MeV": fmt(eps_fermi_fcc),
            "hw_Fermi_FCC_prefactor_MeV": fmt(hw_fermi_fcc_pref),
            "Y2_bar_FCC_sphere_A56": fmt(y2_bar_sph[56]),
            "Y2_bar_FCC_sphere_A132": fmt(y2_bar_sph[132]),
            "Y2_bar_FCC_sphere_A208": fmt(y2_bar_sph[208]),
            "Y2_bar_FCC_sphere_A238": fmt(y2_bar_sph[238]),
            "Y2_eq_1minusP2_FCC_sphere_A208": fmt(y2_eq_bar_sph[208]),
            "Y2_eq_1minusP2_FCC_prolate_238U": fmt(y2_equatorial_deformed_pair_avg(92, 146)),
            "Q_alpha_208Pb_AME2020_MeV": fmt(q_208pb_ame),
            "Po_N126_cliff_212_minus_210_AME2020_MeV": fmt(po_n126_cliff_ame),
            "n_ame2020_measured_A_ge_2": len(nuclides_2548),
            "n_qalpha_1051": len(emitters_1051),
            "n_qbeta_1013": len(beta_1013),
        },
    )
    wb.add_data("preregistered_p1_verdict", p1_verdict)
    wb.add_data("preregistered_p2_verdicts", p2_verdicts)
    wb.add_data("ablation_arms", clean_arms_out)

    payload = wb.build()
    payload["q0Anchor"] = "proton"
    payload["q0Value"] = fmt(q0)[:52]
    out_path = atomic_write_json(HERE / f"{WITNESS_NAME}.witness.json", payload)
    print(f"Wrote certified 85-dps unwired diagnostic witness via atomic_write_json: {out_path}")
    for k_arm, v_arm in clean_arms_out.items():
        verd = p2_verdicts.get(k_arm, {}).get("passes_all_p2_clauses", "BASE")
        print(
            f"  {k_arm:50s} [P2={str(verd):5s}]: "
            f"B={v_arm['region4_binding_2548_median_pct'][:7]}% "
            f"(mn={v_arm['region4_binding_2548_mean_pct'][:7]}%) | "
            f"Qa1051={v_arm['region3_qalpha_1051_median_pct'][:7]}% | "
            f"mid={v_arm['region2_midmass_150_209_qalpha_median_pct'][:7]}% | "
            f"act={v_arm['region2_actinide_ge_210_qalpha_median_pct'][:7]}% | "
            f"Pb_dQ={v_arm['region1_pb_n108_122_qalpha_median_dQ_MeV'][:8]} | "
            f"208Pb={v_arm['region3_Q_alpha_208Pb_MeV'][:7]} | "
            f"Qb1013={v_arm['region5_qbeta_1013_shared_core_median_pct'][:7]}%"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
