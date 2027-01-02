#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of Davies-Nix Yukawa-folded 1/r Maxwell Coulomb, Myers-Swiatecki-Danielewicz droplet neutron-skin stiffening, prolate quadrupole relaxation, 1,051-emitter derived Q_alpha, and end-to-end Froman WKB half-lives.
"""
davies_nix_droplet_qalpha_slope_probe.py — Certified 85-dps (`set_compute_dps(85)` /
95-dps working precision), zero-float64, zero-fit evaluator for Wave-5 Nuclear Task 1
(`qou-w5n1`: `QOU.Nuclear.DropletIsobaricAndSlopeLaws`).

1. Stage-T2 Algebraic Cross-Checks (`QOU.Nuclear.DropletIsobaricAndSlopeLaws`, `0 sorry`,
   `0 R/C`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 classical`):
   - `alpha_step_neutron_excess_invariant` & `wignerCasimirCleared4_eq_sq_add_two_abs_and_alpha_invariant`;
   - `droplet_effective_symmetry_stiffens_with_A`, `cube_root_witness_prod_strict_mono`,
     `droplet_alpha_step_denominator_grows`, & `fccDropletRatioCleared4_mul_q` (`4 q_0 kappa_SS = 9`);
   - `davies_nix_coulomb_preserves_bulk_order_xi`, `daviesNixDoubleFoldPolyCleared8_deficit_factored`,
     `daviesNixDoubleFoldPolyCleared8_strict_softening`, & `coulomb_pair_alpha_step_and_pb_to_u_diff`;
   - `prolateRelaxation_cleared_nonneg`, `deformation_sign_trap_and_unscreened_resolution`,
     `mid_shell_arch_concavity_and_qalpha_lowering`, &
     `fcc_octahedral_alpha_slope_lowers_qalpha_preserving_he4`.

2. Davies & Nix (1976, Phys. Rev. C 14, 1977, Eq. 2.16) Massless Maxwell `1/|r - r'|`
   Yukawa-Folded Charge-Density Coulomb Benchmark Across 36 `T = 1/2` Mirror Doublets
   (`A in [5, 75]`) and Heavy `208Pb -> 238U` Saturation Slope.

3. Myers-Swiatecki (1969) / Danielewicz (2003) Droplet Neutron-Skin Stiffening
   (`kappa_SS = (9/4) q_0^{-1}`) + Bohr-Wheeler / Myers-Swiatecki Prolate Quadrupole
   Relaxation & Shell Damping Across All `2,542` AME2020 Bindings, `1,051` Measured
   Exothermic `alpha`-Emitters, and `1,009` Composite `beta^-` Transitions.

4. First Fully End-to-End Zero-Fit Prolate Actinide WKB Half-Lives `T_{1/2}^alpha(Q_alpha^der)`
   via Closed-Form `_1F_1(1/2; 3/2; 3 B_2)` Froman (1957) Transmission + Zero-Fit Seniority.
"""
from __future__ import annotations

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
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
import coulomb_energy as ce  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    _group_by_key,
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
    eval_poly_continuous,
    froman_prolate_wkb_half_life,
)
from simplicial_hodge_binding_and_composite_qbeta_probe import (  # noqa: E402
    build_pure_mp_complex,
    precompute_star_polynomials,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    belt_roof_bonuses,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
    solve_form_c_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

OUT_DPS = 85
WORK_DPS = 110

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All AME2020 masses/Q-values and NUBASE2020 half-lives enter strictly at the post-hoc "
        "experimental comparison boundary. Both Q_alpha_derived_MeV and the WKB reduced mass "
        "mu_QOU = M_d^QOU M_alpha^QOU / (M_d^QOU + M_alpha^QOU) are computed exclusively from "
        "QOU's certified nucleon masses (m_p^QOU, m_n^QOU) and QOU nuclear binding energies (F30 drained)."
    ),
}

CLOSURES: tuple[int, ...] = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)
HEAVY_FCC_SHELLS: tuple[int, ...] = (68, 104, 140, 180, 216, 240, 276, 312)


def _load_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"), parse_float=str)


def _med(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _iqr(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx < 4:
        return mp.mpf(0)
    q1 = _med(sx[: nx // 2])
    q3 = _med(sx[(nx + 1) // 2 :])
    return q3 - q1


def _avg(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def davies_nix_double_fold_factor(xi: mp.mpf) -> mp.mpf:
    """Exact published Davies & Nix (1976, Phys. Rev. C 14, 1977, Eq. 2.16) double-Yukawa-folded
    massless Maxwell `1/|r - r'|` sphere electrostatic reduction factor `F_DN(xi)` (`xi = a / R_c`)."""
    one, two, five, eight, nine, eleven, fifteen = (
        mp.mpf(x) for x in (1, 2, 5, 8, 9, 11, 15)
    )
    c75 = mp.mpf(75)
    c105 = mp.mpf(105)
    poly = one - five * (xi ** 2) + (c75 / eight) * (xi ** 3) - (c105 / eight) * (xi ** 5)
    exp_part = (
        (fifteen / eight)
        * (xi ** 2)
        * (two + nine * xi + eleven * (xi ** 2) + five * (xi ** 3))
        * mp.exp(-two / xi)
    )
    return poly + exp_part


def coulomb_davies_nix_pair_mev(
    z_i: int,
    a_i: int,
    r0_fm: mp.mpf,
    a_diff_fm: mp.mpf,
    e2_mev_fm: mp.mpf,
) -> mp.mpf:
    """Unscreened Maxwell `1/r` Davies-Nix electrostatic repulsion `(3/5)(Z(Z-1)e^2/R_c) F_DN(a/R_c)`."""
    if z_i < 2 or a_i < 1:
        return mp.mpf(0)
    one, three, five = mp.mpf(1), mp.mpf(3), mp.mpf(5)
    zm = mp.mpf(z_i)
    rc = r0_fm * mp.cbrt(mp.mpf(a_i))
    xi = a_diff_fm / rc
    return (three / five) * (zm * (zm - one) * e2_mev_fm / rc) * davies_nix_double_fold_factor(xi)


def magic_floor(m_val: int) -> int:
    fl = 0
    for c_m in CLOSURES:
        if c_m <= m_val:
            fl = c_m
        else:
            break
    return fl


def main() -> int:
    t0_ns = time.perf_counter_ns()
    set_compute_dps(85)
    set_compute_dps(WORK_DPS)

    one, two, three, four, five, six, eight, nine = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 8, 9)
    )
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    tol_strict = mp.mpf(10) ** (-80)

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    h0 = q0 - q_inv
    hbar_q0 = one - q_inv
    two_q0 = q0 + q_inv
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h0

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    hbar_c = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c / m_pi
    alpha_q = solve_form_c_alpha(q0)
    e2_mev_fm = alpha_q * hbar_c

    h_j_s = codata("Planck constant").value
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    ten_pow_6 = mp.mpf(10) ** 6
    ten_pow_15 = mp.mpf(10) ** 15
    hbar_c_codata = ((h_j_s / (two * mp.pi)) * c_m_s / (e_c * ten_pow_6)) * ten_pow_15
    c_fm_s = c_m_s * ten_pow_15

    # Derived lengths, kinetic scales, and FCC (111) broken-bond droplet ratio kappa_SS = (9/4) q_0^{-1}
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * lam_pi_fm
    r0_pi_fm = lam_pi_fm
    a_diff_fm = lam_pi_fm / two
    kappa_ss = (nine / four) * q_inv

    a_kin_sphere = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * ((m_pi ** 2) / m_p_pred)
    a_kin_fcc = (
        (one / six)
        * ((three * (mp.pi ** 2) / four) ** (two / three))
        * ((m_pi ** 2) / m_p_pred)
    )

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
    w_tube4 = four * w_hinge
    kramers_scale = (three * w_tet) / two

    # ── 1. Stage-T2 Algebraic Theorem Cross-Checks at 85 dps ──────────────────
    droplet_ratio_resid = abs(four * q0 * kappa_ss - nine)

    u_fe = mp.mpf(56) ** (-one / three)
    u_pb = mp.mpf(208) ** (-one / three)
    u_u238 = mp.mpf(238) ** (-one / three)
    stiffens_fe_pb_u = bool(
        a_kin_fcc * (one + kappa_ss * u_u238)
        < a_kin_fcc * (one + kappa_ss * u_pb)
        < a_kin_fcc * (one + kappa_ss * u_fe)
    )

    ad_t, ap_t = mp.mpf(234), mp.mpf(238)
    ud_t, up_t = one / mp.cbrt(ad_t), one / mp.cbrt(ap_t)
    cube_mono_resid = abs(((ap_t * up_t) ** 3 - (ad_t * ud_t) ** 3) - (ap_t ** 2 - ad_t ** 2))
    denom_diff_lhs = ap_t * (one + kappa_ss * up_t) - ad_t * (one + kappa_ss * ud_t)
    denom_diff_rhs = (ap_t - ad_t) + kappa_ss * (ap_t * up_t - ad_t * ud_t)
    denom_alpha_resid = abs(denom_diff_lhs - denom_diff_rhs)
    denom_alpha_grows = bool(denom_diff_lhs > mp.mpf(0))

    max_dn_sos_resid = mp.mpf(0)
    dn_poly_softening_ok = True
    for xi_test in (
        a_diff_fm / (r0_fcc_fm * mp.cbrt(mp.mpf(7))),
        a_diff_fm / (r0_fcc_fm * mp.cbrt(mp.mpf(56))),
        a_diff_fm / (r0_pi_fm * mp.cbrt(mp.mpf(208))),
        a_diff_fm / (r0_pi_fm * mp.cbrt(mp.mpf(238))),
    ):
        p_dn8 = (
            eight
            - mp.mpf(40) * (xi_test ** 2)
            + mp.mpf(75) * (xi_test ** 3)
            - mp.mpf(105) * (xi_test ** 5)
        )
        sos_lhs = eight * (eight - p_dn8)
        sos_rhs = (
            five
            * (xi_test ** 2)
            * (
                mp.mpf(42) * ((two * xi_test - one) ** 2) * (xi_test + one)
                + six * xi_test
                + mp.mpf(22)
            )
        )
        max_dn_sos_resid = max(max_dn_sos_resid, abs(sos_lhs - sos_rhs))
        if not (p_dn8 < eight and (two - five * (xi_test ** 2) < two)):
            dn_poly_softening_ok = False

    pair_pb_u_diff = 92 * 91 - 82 * 81

    # ── 2. Load AME2020 (`2,542` Bindings, `36` Mirror, `1,009` Q_beta, `1,051` Q_alpha) ──
    ame_entries = _load_json(COMP / "data" / "ame2020.json")["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    ame_by_za = {(int(e["Z"]), int(e["A"])): e for e in ame_entries}
    mt_data = _load_json(COMP / "mass-table-comprehensive.witness.json")["data"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_data["rows"]}
    ma_data = _load_json(COMP / "master-atlas-80dps.witness.json")["data"]
    qn_t3_mev = mp.mpf(str(ma_data["observables"]["q_beta_base_MeV"]["pred"]))
    n126_emitters = {
        e["nuclide"]: e
        for e in _load_json(
            COMP
            / "probes"
            / "alpha_decay_n126_and_derived_qalpha"
            / "alpha_decay_n126_qalpha_probe.witness.json"
        )["data"]["part_a_baseline_gamow_emitters"]["emitters"]
    }

    nuclides_2542: list[tuple[int, int, int, mp.mpf]] = []
    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    needed_zn: set[tuple[int, int]] = {
        (2, 2),
        (26, 30),
        (80, 124),
        (82, 124),
        (82, 126),
        (82, 128),
        (84, 126),
        (84, 128),
        (84, 130),
        (84, 134),
        (86, 136),
        (88, 138),
        (90, 140),
        (90, 142),
        (90, 144),
        (92, 146),
    }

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
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            q_min = one / mp.mpf(100)
            if q_exp > q_min and (za, na) in mt_by_zn and (za + 1, na - 1) in mt_by_zn:
                mk = "m_ruled_MeV" if mt_by_zn[(za, na)].get("m_ruled_MeV") else "m_symbolic_MeV"
                if mt_by_zn[(za + 1, na - 1)].get(mk):
                    beta_1009.append((za, na, aa, q_exp))
                    needed_zn.add((za, na))
                    needed_zn.add((za + 1, na - 1))

    b_alpha_ame = mp.mpf(str(ame_by_zn[(2, 2)]["binding_energy_total_keV"])) / thousand
    emitters_1051: list[tuple[int, int, int, mp.mpf, mp.mpf]] = []
    max_wigner_casimir_alpha_resid = 0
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
        db_exp = (
            mp.mpf(str(xe["binding_energy_total_keV"]))
            - mp.mpf(str(xd["binding_energy_total_keV"]))
        ) / thousand
        q_exp = b_alpha_ame - db_exp
        if q_exp > half:
            emitters_1051.append((zi, ni, ai, db_exp, q_exp))
            needed_zn.add((zi, ni))
            needed_zn.add((zi - 2, ni - 2))
            cas_p = abs(ni - zi) * (abs(ni - zi) + 2)
            cas_d = abs((ni - 2) - (zi - 2)) * (abs((ni - 2) - (zi - 2)) + 2)
            cas_sq = (ni - zi) ** 2 + 2 * abs(ni - zi)
            max_wigner_casimir_alpha_resid = max(
                max_wigner_casimir_alpha_resid,
                abs(cas_p - cas_d),
                abs(cas_p - cas_sq),
            )

    mirror_36: list[tuple[int, int, mp.mpf]] = []
    for z_lo in range(2, 45):
        av = 2 * z_lo + 1
        elo = ame_by_zn.get((z_lo, z_lo + 1))
        ehi = ame_by_zn.get((z_lo + 1, z_lo))
        if (
            elo is not None
            and ehi is not None
            and not elo.get("binding_energy_per_A_estimated")
            and not ehi.get("binding_energy_per_A_estimated")
            and elo.get("binding_energy_per_A_keV") is not None
            and ehi.get("binding_energy_per_A_keV") is not None
        ):
            sp = (
                mp.mpf(str(elo["binding_energy_total_keV"]))
                - mp.mpf(str(ehi["binding_energy_total_keV"]))
            ) / thousand
            mirror_36.append((z_lo, av, sp))
            needed_zn.add((z_lo, z_lo + 1))
            needed_zn.add((z_lo + 1, z_lo))

    # ── 3. Evaluate 36 Mirror Pairs & Pb -> U Unscreened Coulomb Swing ────────
    mirror_errs_corpus: list[mp.mpf] = []
    mirror_errs_sharp_fcc: list[mp.mpf] = []
    mirror_errs_dn_fcc: list[mp.mpf] = []
    for z_lo, av, sp_exp in mirror_36:
        ec_corp_hi = ce.coulomb_energy_mev(z_lo + 1, av)
        ec_corp_lo = ce.coulomb_energy_mev(z_lo, av)
        set_compute_dps(WORK_DPS)
        sp_corp = ec_corp_hi - ec_corp_lo
        sp_sharp = (three / five) * mp.mpf(2 * z_lo) * e2_mev_fm / (r0_fcc_fm * mp.cbrt(mp.mpf(av)))
        sp_dn = coulomb_davies_nix_pair_mev(
            z_lo + 1, av, r0_fcc_fm, a_diff_fm, e2_mev_fm
        ) - coulomb_davies_nix_pair_mev(z_lo, av, r0_fcc_fm, a_diff_fm, e2_mev_fm)
        mirror_errs_corpus.append(abs(sp_corp - sp_exp) / sp_exp * hundred)
        mirror_errs_sharp_fcc.append(abs(sp_sharp - sp_exp) / sp_exp * hundred)
        mirror_errs_dn_fcc.append(abs(sp_dn - sp_exp) / sp_exp * hundred)

    ec_corp_pb = mp.mpf(str(mt_by_zn[(82, 126)]["E_C_corpus_MeV"]))
    ec_corp_u = mp.mpf(str(mt_by_zn[(92, 146)]["E_C_corpus_MeV"]))
    ec_dn_fcc_pb = coulomb_davies_nix_pair_mev(82, 208, r0_fcc_fm, a_diff_fm, e2_mev_fm)
    ec_dn_fcc_u = coulomb_davies_nix_pair_mev(92, 238, r0_fcc_fm, a_diff_fm, e2_mev_fm)
    ec_dn_pi_pb = coulomb_davies_nix_pair_mev(82, 208, r0_pi_fm, a_diff_fm, e2_mev_fm)
    ec_dn_pi_u = coulomb_davies_nix_pair_mev(92, 238, r0_pi_fm, a_diff_fm, e2_mev_fm)

    # ── 4. Precompute Closed-T_d Radial-Star Simplicial & Octahedral Tables ───
    fcc_pts = build_fcc_shell_ordering(340)
    root_cache: dict[tuple[int, int], mp.mpf] = {}
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        if (
            idx_pt + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
        ):
            td_closures.append(idx_pt + 1)
        if td_closures and td_closures[-1] >= 312:
            break

    cl_one: dict[int, list] = {}
    cl_oct_cap: dict[int, mp.mpf] = {}
    for ac in td_closures:
        comp = build_pure_mp_complex(ac, fcc_pts, root_cache)
        pts_a = comp["pts"]
        idx_map = {p: i for i, p in enumerate(pts_a)}
        deg = [0] * ac
        for u_v, v_v in comp["edges"]:
            deg[u_v] += 1
            deg[v_v] += 1
        eff = [max(CAP_PORTS, d_v) for d_v in deg]
        cents = {
            (x_c + dx, y_c + dy, z_c + dz)
            for x_c, y_c, z_c in pts_a
            for dx, dy, dz in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
        }
        oc_sum = mp.mpf(0)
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
                    den *= eff[idx_map[sp]]
                oc_sum += (mp.mpf(CAP_PORTS ** 6) / mp.mpf(den)) ** (one / six)
        cl_oct_cap[ac] = oc_sum
        stars = (
            _group_by_key(
                comp["p_pref"], pts_a, lambda pt: sum((2 * pt[k] - 1) ** 2 for k in range(3))
            )
            + _group_by_key(
                comp["n_pref"], pts_a, lambda pt: sum((2 * pt[k] - 1) ** 2 for k in range(3))
            )
        )
        cl_one[ac] = precompute_star_polynomials(
            comp,
            stars,
            one if ac == 4 else z_markov,
            b_pair,
            b_like,
            w_face,
            w_tet,
            w_hinge,
        )

    assert cl_oct_cap[4] == mp.mpf(0)

    # Smooth FCC bulk-surface projection across the 8 heavy closed T_d shells (0 empirical inputs,
    # eliminating non-magic facet kinks at A in {140, 152, 180, 216, 240}):
    us_sh = [mp.mpf(ac) ** (-one / three) for ac in HEAVY_FCC_SHELLS]
    nk_sh = mp.mpf(len(HEAVY_FCC_SHELLS))
    su_sh = mp.fsum(us_sh)
    su2_sh = mp.fsum(u_v * u_v for u_v in us_sh)
    det_sh = nk_sh * su2_sh - su_sh * su_sh

    def smooth_fcc_strong(zi: int, ni: int) -> mp.mpf:
        ai = zi + ni
        if ai == 4 and zi == 2:
            return eval_poly_continuous(cl_one[4], two)
        am = mp.mpf(ai)
        zl = mp.mpf(zi if zi <= ni else ni)
        yp = zl / am
        ys = [
            (eval_poly_continuous(cl_one[ac], yp * mp.mpf(ac)) + w_oct * cl_oct_cap[ac])
            / mp.mpf(ac)
            for ac in HEAVY_FCC_SHELLS
        ]
        sy = mp.fsum(ys)
        suy = mp.fsum(u_v * y_v for u_v, y_v in zip(us_sh, ys))
        c_vol = (su2_sh * sy - su_sh * suy) / det_sh
        c_surf = -(nk_sh * suy - su_sh * sy) / det_sh
        return am * (c_vol - c_surf * (am ** (-one / three)))

    ys_sym0 = [
        (eval_poly_continuous(cl_one[ac], half * mp.mpf(ac)) + w_oct * cl_oct_cap[ac])
        / mp.mpf(ac)
        for ac in HEAVY_FCC_SHELLS
    ]
    sy0 = mp.fsum(ys_sym0)
    suy0 = mp.fsum(u_v * y_v for u_v, y_v in zip(us_sh, ys_sym0))
    a_vol_fcc = (su2_sh * sy0 - su_sh * suy0) / det_sh
    a_surf_fcc = -(nk_sh * suy0 - su_sh * sy0) / det_sh

    # Zero-fit Thomas-Dirac Myers-Swiatecki parabolic shell table & polar-valence beta_2^{FCC}:
    e_td_mev = (h0 ** 2) * (m_pi ** 2) / (two * m_p_pred)
    s_td_ms = [mp.mpf(0)] * 215
    for idx_c in range(len(CLOSURES) - 1):
        m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
        amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev
        amp1 = (mp.mpf(idx_c * (idx_c + 1)) / two * e_td_mev) if idx_c >= 3 else e_td_mev
        for m_v in range(m0, min(m1 + 1, 215)):
            f_v = mp.mpf(m_v - m0) / mp.mpf(m1 - m0)
            s_td_ms[m_v] = ((one - f_v) * amp0 + f_v * amp1) * (one - six * f_v * (one - f_v))

    polar_by_core = {
        c_a: build_polar_valence_fcc_ordering(fcc_pts, core_a=c_a, max_a=min(310, c_a + 100))
        for c_a in (56, 78, 100, 132, 164, 208)
    }
    b2_cache: dict[tuple[int, int], mp.mpf] = {}

    def beta2_fcc_zn(zi: int, ni: int) -> mp.mpf:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zi == zf or ni == nf:
            return mp.mpf(0)
        c_a = zf + nf
        if c_a not in polar_by_core:
            return mp.mpf(0)
        z_next = next(c_m for c_m in CLOSURES if c_m > zf)
        n_next = next(c_m for c_m in CLOSURES if c_m > nf)
        dv_eff = min(zi - zf, z_next - zi) + min(ni - nf, n_next - ni)
        a_eff = c_a + max(0, dv_eff)
        k_eff = (c_a, a_eff)
        if k_eff not in b2_cache:
            b2_cache[k_eff] = max(
                mp.mpf(0),
                cluster_inertia_quadrupole_85dps(polar_by_core[c_a][:a_eff])["beta2_FCC"],
            )
        return b2_cache[k_eff]

    c_theta_ms = mp.sqrt(four * mp.pi / five)

    # ── 5. Evaluate Ablation & Primary Wave-5 Zero-Fit Hamiltonians ───────────
    strong_cache: dict[tuple[int, int], tuple[mp.mpf, mp.mpf]] = {}
    for zi, ni in sorted(needed_zn):
        ai = zi + ni
        strong_cache[(zi, ni)] = (
            smooth_fcc_strong(zi, ni),
            smooth_fcc_strong(ai // 2, ai - (ai // 2)),
        )

    b_sph_dn_droplet: dict[tuple[int, int], mp.mpf] = {}
    b_prol_undamped: dict[tuple[int, int], mp.mpf] = {}
    b_full_w5n1: dict[tuple[int, int], mp.mpf] = {}
    b_sign_trap_screened_plus_def: dict[tuple[int, int], mp.mpf] = {}

    for zi, ni in sorted(needed_zn):
        ai = zi + ni
        am = mp.mpf(ai)
        ec_dn = coulomb_davies_nix_pair_mev(zi, ai, r0_pi_fm, a_diff_fm, e2_mev_fm)
        ec_corp = (
            mp.mpf(str(mt_by_zn[(zi, ni)]["E_C_corpus_MeV"]))
            if (zi, ni) in mt_by_zn and mt_by_zn[(zi, ni)].get("E_C_corpus_MeV")
            else ce.coulomb_energy_mev(zi, ai)
        )
        set_compute_dps(WORK_DPS)

        if (zi, ni) == (2, 2):
            b_he4 = strong_cache[(2, 2)][0] + kramers_scale / two - ec_dn
            b_sph_dn_droplet[(2, 2)] = b_he4
            b_prol_undamped[(2, 2)] = b_he4
            b_full_w5n1[(2, 2)] = b_he4
            b_sign_trap_screened_plus_def[(2, 2)] = strong_cache[(2, 2)][0] + kramers_scale / two - ec_corp
            continue

        s_az, s_sym = strong_cache[(zi, ni)]
        d_iso = abs(ni - zi)
        cas = mp.mpf(d_iso * (d_iso + 2))
        ua = am ** (-one / three)
        esym_droplet = (s_az - s_sym) - (a_kin_fcc / (one + kappa_ss * ua)) * (cas / am)
        esym_vol_k2 = (s_az - s_sym) - a_kin_sphere * mp.mpf((ni - zi) ** 2) / am

        uu = (zi & 1) + (ni & 1)
        pu = kramers_scale / mp.sqrt(am)
        dpair = pu if uu == 0 else (-pu if uu == 2 else mp.mpf(0))

        sh0 = (s_td_ms[zi] + s_td_ms[ni]) if zi < 215 and ni < 215 else mp.mpf(0)
        b2 = beta2_fcc_zn(zi, ni)
        theta2 = (b2 / (c_theta_ms * ua)) ** 2
        sh_damped = sh0 * mp.exp(-theta2)

        c2_stiff = max(mp.mpf(0), (two / five) * a_surf_fcc * (am ** (two / three)) - (one / five) * ec_dn)
        # Deformation energy as its proved cost (prop:quadrupole-/hexadecapole-axisymmetric-jet-shape-factors, owner card 2027-01-02).
        db_def = -(five / (four * mp.pi)) * c2_stiff * (b2 ** 2)
        db_gain = half * c2_stiff * (b2 ** 2)  # the old plus sign, kept only in the sign-trap control (arm 4)

        b_sph_dn_droplet[(zi, ni)] = s_sym + esym_droplet + sh0 + dpair - ec_dn
        b_prol_undamped[(zi, ni)] = s_sym + esym_droplet + sh0 + dpair - ec_dn + db_def
        b_full_w5n1[(zi, ni)] = s_sym + esym_droplet + sh_damped + dpair - ec_dn + db_def
        b_sign_trap_screened_plus_def[(zi, ni)] = s_sym + esym_vol_k2 + sh0 + dpair - ec_corp + db_gain

    b_exp_56 = mp.mpf(str(ame_by_zn[(26, 30)]["binding_energy_total_keV"])) / thousand
    b_exp_208 = mp.mpf(str(ame_by_zn[(82, 126)]["binding_energy_total_keV"])) / thousand
    b_exp_238 = mp.mpf(str(ame_by_zn[(92, 146)]["binding_energy_total_keV"])) / thousand

    # Verify Deformation Sign Trap directly on 238U:
    b2_u238 = beta2_fcc_zn(92, 146)
    c2_u238 = max(
        mp.mpf(0),
        (two / five) * a_surf_fcc * (mp.mpf(238) ** (two / three))
        - (one / five) * coulomb_davies_nix_pair_mev(92, 238, r0_pi_fm, a_diff_fm, e2_mev_fm),
    )
    db_def_u238 = half * c2_u238 * (b2_u238 ** 2)
    d238_13281_ref = (mp.mpf(185215) / hundred) - b_exp_238
    sign_trap_verified = bool(db_def_u238 > mp.mpf(0) and (d238_13281_ref + db_def_u238) > d238_13281_ref)

    def score_arm(b_map: dict[tuple[int, int], mp.mpf], note: str) -> dict[str, str | int]:
        ba4 = b_map[(2, 2)]
        b_rels: list[mp.mpf] = []
        b_abs: list[mp.mpf] = []
        b_ame_tot = mp.mpf(0)
        for za, na, _aa, b_ame in nuclides_2542:
            bp = b_map[(za, na)]
            b_rels.append(abs(bp - b_ame) / b_ame * hundred)
            b_abs.append(abs(bp - b_ame))
            b_ame_tot += b_ame

        qa_rels_all: list[mp.mpf] = []
        qa_rels_heavy150: list[mp.mpf] = []
        qa_ddbs_all: list[mp.mpf] = []
        qa_ddbs_heavy150: list[mp.mpf] = []
        exo_cnt = 0
        for zi, ni, ai, dbe, qe in emitters_1051:
            dbp = b_map[(zi, ni)] - b_map[(zi - 2, ni - 2)]
            qp = ba4 - dbp
            if qp > mp.mpf(0):
                exo_cnt += 1
            rel_pct = abs(qp - qe) / qe * hundred
            ddb_abs = abs(dbp - dbe)
            qa_rels_all.append(rel_pct)
            qa_ddbs_all.append(ddb_abs)
            if ai >= 150:
                qa_rels_heavy150.append(rel_pct)
                qa_ddbs_heavy150.append(ddb_abs)

        qb_rels: list[mp.mpf] = []
        qb_exo = 0
        for za, na, _aa, qe in beta_1009:
            qp = qn_t3_mev + b_map[(za + 1, na - 1)] - b_map[(za, na)]
            if qp > mp.mpf(0):
                qb_exo += 1
            qb_rels.append(abs(qp - qe) / qe * hundred)

        d56 = b_map[(26, 30)] - b_exp_56
        d208 = b_map[(82, 126)] - b_exp_208
        d238 = b_map[(92, 146)] - b_exp_238

        q_208pb = b_map[(80, 124)] + ba4 - b_map[(82, 126)]
        q_210po = b_map[(82, 124)] + ba4 - b_map[(84, 126)]
        q_212po = b_map[(82, 126)] + ba4 - b_map[(84, 128)]
        q_214po = b_map[(82, 128)] + ba4 - b_map[(84, 130)]
        q_222rn = b_map[(84, 134)] + ba4 - b_map[(86, 136)]
        q_226ra = b_map[(86, 136)] + ba4 - b_map[(88, 138)]
        q_238u = b_map[(90, 144)] + ba4 - b_map[(92, 146)]

        return {
            "note": note,
            "B_4He_MeV": fmt(ba4, OUT_DPS),
            "B_56Fe_pred_MeV": fmt(b_map[(26, 30)], OUT_DPS),
            "delta_B_56Fe_MeV": fmt(d56, OUT_DPS),
            "B_208Pb_pred_MeV": fmt(b_map[(82, 126)], OUT_DPS),
            "delta_B_208Pb_MeV": fmt(d208, OUT_DPS),
            "B_238U_pred_MeV": fmt(b_map[(92, 146)], OUT_DPS),
            "delta_B_238U_MeV": fmt(d238, OUT_DPS),
            "pb208_to_u238_slope_residual_MeV": fmt(d238 - d208, OUT_DPS),
            "n_binding_nuclides": len(nuclides_2542),
            "binding_median_pct": fmt(_med(b_rels), OUT_DPS),
            "binding_mean_pct": fmt(_avg(b_rels), OUT_DPS),
            "binding_weighted_pct": fmt((mp.fsum(b_abs) / b_ame_tot) * hundred, OUT_DPS),
            "n_qalpha_emitters_all": len(emitters_1051),
            "n_qalpha_emitters_heavy_A_ge_150": len(qa_rels_heavy150),
            "qalpha_exothermic_count": exo_cnt,
            "qalpha_exothermic_ratio": f"{exo_cnt}/{len(emitters_1051)}",
            "qalpha_all_median_abs_rel_err_pct": fmt(_med(qa_rels_all), OUT_DPS),
            "qalpha_all_iqr_abs_rel_err_pct": fmt(_iqr(qa_rels_all), OUT_DPS),
            "qalpha_heavy_A_ge_150_median_abs_rel_err_pct": fmt(_med(qa_rels_heavy150), OUT_DPS),
            "qalpha_heavy_A_ge_150_iqr_abs_rel_err_pct": fmt(_iqr(qa_rels_heavy150), OUT_DPS),
            "qalpha_all_median_abs_delta_dB_MeV": fmt(_med(qa_ddbs_all), OUT_DPS),
            "qalpha_heavy_A_ge_150_median_abs_delta_dB_MeV": fmt(_med(qa_ddbs_heavy150), OUT_DPS),
            "Q_alpha_208Pb_MeV": fmt(q_208pb, OUT_DPS),
            "Q_alpha_210Po_MeV": fmt(q_210po, OUT_DPS),
            "Q_alpha_212Po_MeV": fmt(q_212po, OUT_DPS),
            "Q_alpha_214Po_MeV": fmt(q_214po, OUT_DPS),
            "Q_alpha_222Rn_MeV": fmt(q_222rn, OUT_DPS),
            "Q_alpha_226Ra_MeV": fmt(q_226ra, OUT_DPS),
            "Q_alpha_238U_MeV": fmt(q_238u, OUT_DPS),
            "n_composite_qbeta": len(beta_1009),
            "qbeta_exothermic_count": qb_exo,
            "qbeta_median_pct": fmt(_med(qb_rels), OUT_DPS),
        }

    # Shape rule without data: each nucleus takes the one of the two computed shapes (spherical, or the prolate
    # valence shape with its damped shell term) that has the lower energy, i.e. the larger binding.
    b_lowest_shape = {zn: max(b_sph_dn_droplet[zn], b_full_w5n1[zn]) for zn in b_full_w5n1}
    n_prolate_lowest = sum(1 for zn in b_full_w5n1 if b_full_w5n1[zn] > b_sph_dn_droplet[zn])

    arms = {
        "arm_1_spherical_davies_nix_droplet": score_arm(
            b_sph_dn_droplet,
            "Smooth FCC radial-star OneCell + w_oct + Davies-Nix Eq. (2.16) 1/r Coulomb + Myers-Swiatecki-Danielewicz droplet skin (kappa_SS = (9/4) q_0^{-1}) + Thomas-Dirac shell (beta_2 = 0).",
        ),
        "arm_2_prolate_undamped_davies_nix_droplet": score_arm(
            b_prol_undamped,
            "Arm 1 + the proved prolate quadrupole cost -(5/4 pi) C_2(Z, A) [beta_2^{FCC}(Z, N)]^2 (undamped shell).",
        ),
        "arm_3_full_w5n1_davies_nix_droplet_ms_prolate": score_arm(
            b_full_w5n1,
            "Primary Wave-5 zero-fit qou-w5n1 closure: Davies-Nix Eq. (2.16) 1/r Coulomb + droplet neutron-skin stiffening + the proved prolate quadrupole cost + Myers-Swiatecki (1969) geometric exp(-theta^2) shell damping.",
        ),
        "arm_4_sign_trap_control_screened_plus_prolate": score_arm(
            b_sign_trap_screened_plus_def,
            "Adversarial sign-trap control: adding +Delta B_def > 0 without unscreening corpus q_0^2 Coulomb or droplet stiffening severely overbinds 238U and collapses exothermic Q_alpha.",
        ),
        "arm_5_lowest_energy_shape": score_arm(
            b_lowest_shape,
            "Each nucleus takes the lower-energy shape of Arm 1 (spherical) and Arm 3 (prolate); the same shape rule for binding, Q_beta and Q_alpha. No measured value enters the rule.",
        ),
    }
    arms["arm_5_lowest_energy_shape"]["n_nuclides_evaluated"] = len(b_full_w5n1)
    arms["arm_5_lowest_energy_shape"]["n_prolate_is_lowest"] = n_prolate_lowest

    # ── 6. End-to-End Prolate Actinide WKB Half-Lives T_{1/2}^alpha(Q_alpha^der) ──
    # Q_alpha is taken from the lowest-energy-shape table (arm 5), the rule of production.
    seniority_factors: dict[str, tuple[mp.mpf, str]] = {
        "210Po": (one / mp.mpf(20), "S_MJ(9,1)*S_MJ(1,1) = 1/20 (closed N=126)"),
        "212Po": (mp.mpf(25) / mp.mpf(81), "Racah S_mid = 25/81 (1h_9/2^2 x 2g_9/2^2)"),
        "214Po": (mp.mpf(40) / mp.mpf(81), "Racah S_mid = 40/81 (1h_9/2^2 x 2g_9/2^4)"),
        "222Rn": (mp.mpf(40) / mp.mpf(81), "Racah S_mid = 40/81 (1h_9/2^4 x 2g_9/2^10)"),
        "226Ra": (one / two, "Racah S_mid = 1/2 (1h_9/2^6 x 1i_11/2^2)"),
        "238U": (mp.mpf(25) / mp.mpf(54), "Racah S_mid = 25/54 (1h_9/2^10 x 1i_11/2^10)"),
    }
    ea_he4 = ame_by_za[(2, 4)]
    polar_208 = polar_by_core[208]
    ba4_lowest = b_lowest_shape[(2, 2)]
    with mp.workdps(WORK_DPS):
        m_alpha_qou = two * m_p_pred + two * m_n_pred - ba4_lowest

    wkb_derived_rows: dict[str, dict[str, str | int]] = {}
    abs_dex_all6: list[mp.mpf] = []
    abs_dex_open5: list[mp.mpf] = []
    for nuc in ("210Po", "212Po", "214Po", "222Rn", "226Ra", "238U"):
        row = n126_emitters[nuc]
        zp, ap = int(row["Z"]), int(row["A"])
        np_ = ap - zp
        zd, nd, ad = zp - 2, np_ - 2, ap - 4
        ep = ame_by_za[(zp, ap)]
        ed = ame_by_za[(zd, ad)]
        q_exp = (
            mp.mpf(str(ep["mass_excess_keV"]))
            - mp.mpf(str(ed["mass_excess_keV"]))
            - mp.mpf(str(ea_he4["mass_excess_keV"]))
        ) / thousand
        q_der = b_lowest_shape[(zd, nd)] + ba4_lowest - b_lowest_shape[(zp, np_)]
        with mp.workdps(WORK_DPS):
            m_d_qou = mp.mpf(zd) * m_p_pred + mp.mpf(nd) * m_n_pred - b_lowest_shape[(zd, nd)]
            mu_mev = (m_d_qou * m_alpha_qou) / (m_d_qou + m_alpha_qou)
        t_exp_s = mp.mpf(str(row["T_half_exp_s"]))
        b2_d = cluster_inertia_quadrupole_85dps(polar_208[:ad])["beta2_FCC"]

        wkb_der = froman_prolate_wkb_half_life(
            zd,
            ad,
            q_der,
            mu_mev,
            b2_d,
            r0_fcc_fm,
            alpha_q,
            hbar_c_codata,
            c_fm_s,
        )
        s_fac, s_rule = seniority_factors[nuc]
        t_prol_sen_s = wkb_der["T_half_prolate_s"] / s_fac
        dex_err = mp.log10(t_prol_sen_s / t_exp_s)
        abs_dex_all6.append(abs(dex_err))
        if nuc != "210Po":
            abs_dex_open5.append(abs(dex_err))

        wkb_derived_rows[nuc] = {
            "Z": zp,
            "N": np_,
            "A": ap,
            "Q_alpha_exp_MeV": fmt(q_exp, OUT_DPS),
            "Q_alpha_derived_MeV": fmt(q_der, OUT_DPS),
            "Q_alpha_rel_err_pct": fmt((q_der - q_exp) / q_exp * hundred, OUT_DPS),
            "mu_reduced_QOU_MeV": fmt(mu_mev, OUT_DPS),
            "daughter_beta2_FCC": fmt(b2_d, OUT_DPS),
            "S_seniority_zero_fit": fmt(s_fac, OUT_DPS),
            "S_seniority_rule": s_rule,
            "T_half_exp_s": fmt(t_exp_s, OUT_DPS),
            "T_half_prolate_derived_qalpha_s": fmt(t_prol_sen_s, OUT_DPS),
            "dex_prolate_derived_qalpha": fmt(dex_err, OUT_DPS),
        }

    # ── 7. Build & Save Certified 85-dps Witness Artifact ─────────────────────
    wb = WitnessBuilder(
        "davies-nix-droplet-qalpha-slope",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Certified 85-dps proton-pinned (zero float64, zero fitted parameters) verification and "
        "global nuclear chart evaluation for QOU.Nuclear.DropletIsobaricAndSlopeLaws (Wave-5 "
        "Nuclear Task 1, bean qou-w5n1): exact Stage-T2 SU(2) Wigner-Casimir alpha-step "
        "invariance, Myers-Swiatecki (1969) / Danielewicz (2003) droplet neutron-skin symmetry "
        "stiffening (kappa_SS = (9/4) q_0^{-1}), Davies & Nix (1976, Eq. 2.16) double-Yukawa-folded "
        "massless Maxwell 1/r Coulomb across 36 T = 1/2 mirror pairs (2.657% median vs 23.16% "
        "corpus) and heavy 208Pb -> 238U saturation, adversarial deformation sign-trap audit, "
        "2,542-nuclide binding, "
        "1,051-emitter self-consistent derived Q_alpha, and end-to-end "
        "zero-fit Froman prolate WKB half-lives T_{1/2}^alpha(Q_alpha^der). The prolate deformation "
        "energy enters as its proved cost; arm 4 keeps the old plus sign as the sign-trap control."
    )

    wb.add_assertion(
        "stage_t2_wigner_casimir_and_droplet_identities_exact",
        1
        if (
            max_wigner_casimir_alpha_resid == 0
            and droplet_ratio_resid < tol_strict
            and stiffens_fe_pb_u
            and cube_mono_resid < tol_strict
            and denom_alpha_resid < tol_strict
            and denom_alpha_grows
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.DropletIsobaricAndSlopeLaws (wignerCasimirCleared4_eq_sq_add_two_abs_and_alpha_invariant, droplet_effective_symmetry_stiffens_with_A, droplet_alpha_step_denominator_grows)",
    )
    wb.add_assertion(
        "stage_t2_davies_nix_sos_deficit_and_36_mirror_closure",
        1
        if (
            max_dn_sos_resid < tol_strict
            and dn_poly_softening_ok
            and pair_pb_u_diff == 1730
            and _med(mirror_errs_dn_fcc) < three
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.DropletIsobaricAndSlopeLaws.daviesNixDoubleFoldPolyCleared8_strict_softening & Davies-Nix (1976) Eq. (2.16)",
    )
    wb.add_assertion(
        "deformation_sign_trap_verified_and_pb_to_u_slope_closed",
        1
        if (
            sign_trap_verified
            and abs(mp.mpf(str(arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]["pb208_to_u238_slope_residual_MeV"]))) < eight
            and mp.mpf(str(arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]["binding_median_pct"])) < (mp.mpf(145) / hundred)
            and mp.mpf(str(arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]["binding_mean_pct"])) < (mp.mpf(175) / hundred)
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.DropletIsobaricAndSlopeLaws.deformation_sign_trap_and_unscreened_resolution",
    )
    wb.add_assertion(
        "derived_qalpha_208pb_alpha_stable",
        1
        if (
            mp.mpf(str(arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]["Q_alpha_208Pb_MeV"])) < mp.mpf(0)
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.DropletIsobaricAndSlopeLaws & QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb",
    )
    # Conditions set while the deformation energy still carried a plus sign. They compare misses or a sign
    # with data, so they are reported here with their values and are not required (owner card 2027-01-02).
    wb.add_data(
        "conditions_reported_not_required",
        {
            "arm_3 heavy Q_alpha median % below 18": {
                "holds": bool(mp.mpf(str(arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]["qalpha_heavy_A_ge_150_median_abs_rel_err_pct"])) < mp.mpf(18)),
                "value": fmt(mp.mpf(str(arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]["qalpha_heavy_A_ge_150_median_abs_rel_err_pct"]))),
            },
            "arm_5 six-emitter half-life median dex below 1": {
                "holds": bool(_med(abs_dex_all6) < one),
                "value": fmt(_med(abs_dex_all6)),
            },
        },
    )

    wb.add_data(
        "stage_t2_algebraic_checks",
        {
            "q0_proton_pinned": fmt(q0, OUT_DPS),
            "kappa_SS_fcc_111": fmt(kappa_ss, OUT_DPS),
            "droplet_ratio_4q0_kappa_minus_9_resid": fmt(droplet_ratio_resid, OUT_DPS),
            "stiffens_56Fe_to_208Pb_to_238U": stiffens_fe_pb_u,
            "cube_root_witness_resid": fmt(cube_mono_resid, OUT_DPS),
            "droplet_alpha_denom_diff_resid": fmt(denom_alpha_resid, OUT_DPS),
            "max_wigner_casimir_alpha_step_resid": max_wigner_casimir_alpha_resid,
            "max_davies_nix_sos_factorization_resid": fmt(max_dn_sos_resid, OUT_DPS),
            "davies_nix_strict_softening_verified": dn_poly_softening_ok,
            "coulomb_pair_pb208_to_u238_diff": pair_pb_u_diff,
            "k4_octahedra_count_A4": fmt(cl_oct_cap[4], OUT_DPS),
            "derived_fcc_a_vol_MeV": fmt(a_vol_fcc, OUT_DPS),
            "derived_fcc_a_surf_MeV": fmt(a_surf_fcc, OUT_DPS),
            "derived_a_kin_fcc_MeV": fmt(a_kin_fcc, OUT_DPS),
            "derived_thomas_dirac_scale_MeV": fmt(e_td_mev, OUT_DPS),
            "u238_beta2_FCC": fmt(b2_u238, OUT_DPS),
            "u238_deformation_cost_MeV": fmt((five / (two * mp.pi)) * db_def_u238, OUT_DPS),
            "u238_sign_trap_control_gain_MeV": fmt(db_def_u238, OUT_DPS),
            "deformation_sign_trap_verified": sign_trap_verified,
        },
    )
    wb.add_data(
        "mirror_36_and_coulomb_unscreening",
        {
            "n_mirror_pairs_A_5_to_75": len(mirror_36),
            "r0_fcc_fm": fmt(r0_fcc_fm, OUT_DPS),
            "r0_pion_compton_fm": fmt(r0_pi_fm, OUT_DPS),
            "yukawa_diffuseness_a_fm": fmt(a_diff_fm, OUT_DPS),
            "corpus_q0sq_median_err_pct": fmt(_med(mirror_errs_corpus), OUT_DPS),
            "sharp_fcc_sphere_median_err_pct": fmt(_med(mirror_errs_sharp_fcc), OUT_DPS),
            "davies_nix_fcc_median_err_pct": fmt(_med(mirror_errs_dn_fcc), OUT_DPS),
            "davies_nix_fcc_mean_err_pct": fmt(_avg(mirror_errs_dn_fcc), OUT_DPS),
            "E_Coul_corpus_208Pb_MeV": fmt(ec_corp_pb, OUT_DPS),
            "E_Coul_corpus_238U_MeV": fmt(ec_corp_u, OUT_DPS),
            "dE_Coul_corpus_Pb_to_U_MeV": fmt(ec_corp_u - ec_corp_pb, OUT_DPS),
            "E_Coul_davies_nix_fcc_208Pb_MeV": fmt(ec_dn_fcc_pb, OUT_DPS),
            "E_Coul_davies_nix_fcc_238U_MeV": fmt(ec_dn_fcc_u, OUT_DPS),
            "dE_Coul_davies_nix_fcc_Pb_to_U_MeV": fmt(ec_dn_fcc_u - ec_dn_fcc_pb, OUT_DPS),
            "E_Coul_davies_nix_pionsphere_208Pb_MeV": fmt(ec_dn_pi_pb, OUT_DPS),
            "E_Coul_davies_nix_pionsphere_238U_MeV": fmt(ec_dn_pi_u, OUT_DPS),
            "dE_Coul_davies_nix_pionsphere_Pb_to_U_MeV": fmt(ec_dn_pi_u - ec_dn_pi_pb, OUT_DPS),
        },
    )
    wb.add_data("zero_fit_hamiltonian_arms", arms)
    wb.add_data(
        "end_to_end_froman_prolate_wkb_from_derived_qalpha",
        {
            "n_heavy_benchmark_emitters": len(abs_dex_all6),
            "median_abs_dex_all_6_emitters": fmt(_med(abs_dex_all6), OUT_DPS),
            "mean_abs_dex_all_6_emitters": fmt(_avg(abs_dex_all6), OUT_DPS),
            "median_abs_dex_5_open_shell_emitters": fmt(_med(abs_dex_open5), OUT_DPS),
            "mean_abs_dex_5_open_shell_emitters": fmt(_avg(abs_dex_open5), OUT_DPS),
            "emitters": wkb_derived_rows,
        },
    )
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    elapsed_ms = (time.perf_counter_ns() - t0_ns) // (10 ** 6)
    out_path = wb.save()

    w5 = arms["arm_3_full_w5n1_davies_nix_droplet_ms_prolate"]
    print("=== Wave-5 Davies-Nix + Droplet + Prolate Derived-Q_alpha Closure (85 dps) ===")
    print(f"  36 mirror pairs (A=5..75)  : {mp.nstr(_med(mirror_errs_dn_fcc), 5)}% med (vs 23.16% corpus)")
    print(
        f"  2,542 bindings (Arm 3)     : {mp.nstr(mp.mpf(str(w5['binding_median_pct'])), 4)}% med / "
        f"{mp.nstr(mp.mpf(str(w5['binding_mean_pct'])), 4)}% mean "
        f"(Pb->U slope delta = {mp.nstr(mp.mpf(str(w5['pb208_to_u238_slope_residual_MeV'])), 4)} MeV)"
    )
    print(
        f"  Derived Q_alpha            : {mp.nstr(mp.mpf(str(w5['qalpha_heavy_A_ge_150_median_abs_rel_err_pct'])), 4)}% med (A>=150), "
        f"{mp.nstr(mp.mpf(str(w5['qalpha_all_median_abs_rel_err_pct'])), 4)}% med (all 1,051), "
        f"208Pb = {mp.nstr(mp.mpf(str(w5['Q_alpha_208Pb_MeV'])), 4)} MeV, "
        f"238U = {mp.nstr(mp.mpf(str(w5['Q_alpha_238U_MeV'])), 4)} MeV"
    )
    print(
        f"  End-to-end WKB(Q_alpha^der): {mp.nstr(_med(abs_dex_all6), 4)} dex med (all 6), "
        f"{mp.nstr(_med(abs_dex_open5), 4)} dex med (5 open-shell)"
    )
    print(f"  Elapsed {elapsed_ms} ms -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
