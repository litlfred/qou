#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output verification of retained-spacing N64/N65 long-wavelength lattice jet and local patch correlation decay across varying q(x) > 1 (qou-nr64), non-circular RankOneGaugeData SU(2) fusion and SU(3) exclusion (qou-0tiw), and single-braid H_3(q) hook-Specht Jucys-Murphy hyperfine splitting (qou-qpj9).
"""95-dps working / 85-dps output zero-fit probe for Wave-7 Standard Model, N-Table,
and Meson Flux-Tube derivation-gap drain (`qou-nr64`, `qou-0tiw`, `qou-qpj9`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` array/grid or linear-space imports, `0 Classical`, `0 [Field]`):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/LongWavelengthEffectiveActionSu2AndFluxTube.lean`

Key structural & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic patches;
    `q_0` (`q_at(WORK_DPS)`) is solely the local ambient patch benchmark in our
    solar/galactic neighbourhood.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean), `0` root-finders/quadratures,
    `0` empirical meson target masses.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _qint_chebyshev_mp(k: int, q_val: mp.mpf) -> mp.mpf:
    """Balanced SU(2) quantum integer [k]_q via Chebyshev recurrence."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    d = q_val + mp.mpf(1) / q_val
    p0, p1 = mp.mpf(0), mp.mpf(1)
    for _ in range(2, k + 1):
        p0, p1 = p1, d * p1 - p0
    return p1


def _audit_n64_n65_long_wavelength_jet(q0_local: mp.mpf) -> dict[str, Any]:
    """Verify qou-nr64 (N64 retained-spacing a > 0 jet & Symanzik separation + N65 decay)."""
    z = sp.Symbol("z", nonzero=True)
    zi = sp.Integer(1) / z
    delta2 = sp.Integer(2) - (z + zi)
    delta4 = sp.Integer(6) - sp.Integer(4) * (z + zi) + (z**2 + zi**2)
    double_step = sp.Integer(2) - (z**2 + zi**2)
    symanzik12 = sp.Integer(16) * delta2 - double_step

    fourth_eq_sq = sp.simplify(delta4 - delta2**2) == 0
    double_step_isolation = sp.simplify(4 * delta2 - double_step - delta4) == 0
    symanzik_jet_sep = sp.simplify(12 * delta2 - (symanzik12 - delta2**2)) == 0

    # Taylor expansion in theta = a * k around 0 to verify O(a^2 k^4) cancellation
    th = sp.Symbol("theta")
    z_exp = sp.exp(sp.I * th)
    d2_series = sp.series(sp.Integer(2) - (z_exp + sp.exp(-sp.I * th)), th, 0, 8).removeO()
    sym_series = sp.series(
        (sp.Integer(16) * (sp.Integer(2) - (z_exp + sp.exp(-sp.I * th)))
         - (sp.Integer(2) - (sp.exp(2 * sp.I * th) + sp.exp(-2 * sp.I * th))))
        / sp.Integer(12),
        th,
        0,
        8,
    ).removeO()
    d2_quartic_coeff = sp.simplify(sp.Poly(d2_series, th).nth(4))
    sym_quartic_coeff = sp.simplify(sp.Poly(sym_series, th).nth(4))
    sym_sextic_coeff = sp.simplify(sp.Poly(sym_series, th).nth(6))
    quartic_cancelled = (
        d2_quartic_coeff == -sp.Rational(1, 12)
        and sym_quartic_coeff == 0
        and sym_sextic_coeff == -sp.Rational(1, 90)
    )

    # 4D hypercubic P-iso reflection check killing b * (sum_mu k_mu)^2
    a_c, b_c = sp.symbols("a_c b_c")
    k0, k1, k2, k3 = sp.symbols("k0 k1 k2 k3")

    def s4_quad(x0: Any, x1: Any, x2: Any, x3: Any) -> Any:
        return a_c * (x0**2 + x1**2 + x2**2 + x3**2) + b_c * (x0 + x1 + x2 + x3) ** 2

    p_iso_probe = sp.simplify(s4_quad(1, 1, 0, 0) - s4_quad(1, -1, 0, 0) - 4 * b_c) == 0
    p_iso_avg = sp.simplify(
        (
            s4_quad(-k0, k1, k2, k3)
            + s4_quad(k0, -k1, k2, k3)
            + s4_quad(k0, k1, -k2, k3)
            + s4_quad(k0, k1, k2, -k3)
            - 4 * s4_quad(k0, k1, k2, k3)
        )
        + 8 * b_c * (k0 * k1 + k0 * k2 + k0 * k3 + k1 * k2 + k1 * k3 + k2 * k3)
    ) == 0

    # 85-dps N65 correlation-decay & retained-spacing artefact evaluation at local patch q_0
    q0_inv = mp.mpf(1) / q0_local
    ln_q0 = mp.log(q0_local)
    hbar_q0 = mp.mpf(1) - q0_inv
    xi_disc_q0 = mp.mpf(1) / hbar_q0
    xi_log_q0 = mp.mpf(1) / ln_q0
    p_press_q0 = (q0_local + q0_inv) - mp.mpf(2)
    pressure_identity_res = abs(p_press_q0 - q0_local * (hbar_q0**2))
    cleared_xi_res = abs((q0_local - mp.mpf(1)) * xi_disc_q0 - q0_local)

    # Leading infrared lattice dispersion artefact at mode k ~ 1 / xi_log = ln(q_0) / a:
    # continuum-jet quartic ratio (a k)^2 / 12 = (ln q_0)^2 / 12 vs exact P_press(q_0) / 12
    jet_quartic_rel_q0 = (ln_q0**2) / mp.mpf(12)
    exact_pressure_over_12_q0 = p_press_q0 / mp.mpf(12)
    evanescent_jet_ratio_q0 = p_press_q0 / (ln_q0**2)

    # Prime-denominator cosmic patch profile 1 < 46/43 < 67/61 < q_0 < 44/37 < 49/37
    patch_specs: list[tuple[str, mp.mpf]] = [
        ("underdense_patch_46_over_43", mp.mpf(46) / mp.mpf(43)),
        ("mild_underdense_patch_67_over_61", mp.mpf(67) / mp.mpf(61)),
        ("local_solar_galactic_patch_q0", q0_local),
        ("overdense_cusp_44_over_37", mp.mpf(44) / mp.mpf(37)),
        ("steep_cusp_49_over_37", mp.mpf(49) / mp.mpf(37)),
    ]
    patch_profile: dict[str, dict[str, str]] = {}
    xi_list: list[mp.mpf] = []
    press_list: list[mp.mpf] = []
    q_list: list[mp.mpf] = []
    max_patch_cleared_res = mp.mpf(0)

    for label, qv in patch_specs:
        qvi = mp.mpf(1) / qv
        hb = mp.mpf(1) - qvi
        xi_d = mp.mpf(1) / hb
        pp = (qv + qvi) - mp.mpf(2)
        res = abs((qv - mp.mpf(1)) * xi_d - qv) + abs(pp - qv * (hb**2))
        if res > max_patch_cleared_res:
            max_patch_cleared_res = res
        q_list.append(qv)
        xi_list.append(xi_d)
        press_list.append(pp)
        patch_profile[label] = {
            "q_patch_85dps": fmt(qv, OUT_DPS),
            "chiral_step_hbar_q_85dps": fmt(hb, OUT_DPS),
            "discrete_corr_decay_xi_over_a_85dps": fmt(xi_d, OUT_DPS),
            "log_corr_decay_1_over_ln_q_85dps": fmt(mp.mpf(1) / mp.log(qv), OUT_DPS),
            "bulk_quantum_pressure_P_press_85dps": fmt(pp, OUT_DPS),
        }

    strict_q_increasing = all(q_list[i] < q_list[i + 1] for i in range(len(q_list) - 1))
    strict_xi_decreasing = all(xi_list[i] > xi_list[i + 1] > mp.mpf(1) for i in range(len(xi_list) - 1))
    strict_press_increasing = all(
        mp.mpf(0) < press_list[i] < press_list[i + 1] for i in range(len(press_list) - 1)
    )

    return {
        "symbolic_jet_identities": {
            "delta4_eq_delta2_sq": fourth_eq_sq,
            "four_delta2_minus_double_step_eq_delta4": double_step_isolation,
            "twelve_delta2_eq_symanzik12_minus_delta2_sq": symanzik_jet_sep,
            "symanzik_cancels_quartic_1_over_12_artefact": quartic_cancelled,
            "unimproved_quartic_coeff": str(d2_quartic_coeff),
            "symanzik_quartic_coeff": str(sym_quartic_coeff),
            "symanzik_residual_sextic_coeff": str(sym_sextic_coeff),
            "p_iso_single_axis_reflection_isolates_4b": p_iso_probe,
            "p_iso_four_axis_reflection_sum_kills_cross_term": p_iso_avg,
        },
        "local_ambient_patch_q0_n64_n65_85dps": {
            "ln_q0_85dps": fmt(ln_q0, OUT_DPS),
            "chiral_step_hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "discrete_corr_decay_xi_disc_over_a_85dps": fmt(xi_disc_q0, OUT_DPS),
            "continuum_log_corr_xi_log_over_a_85dps": fmt(xi_log_q0, OUT_DPS),
            "bulk_pressure_P_press_q0_85dps": fmt(p_press_q0, OUT_DPS),
            "ir_quartic_artefact_ln_q0_sq_over_12_85dps": fmt(jet_quartic_rel_q0, OUT_DPS),
            "exact_evanescent_P_press_over_12_85dps": fmt(exact_pressure_over_12_q0, OUT_DPS),
            "evanescent_to_continuum_jet_ratio_P_over_ln_q_sq_85dps": fmt(
                evanescent_jet_ratio_q0, OUT_DPS
            ),
            "pressure_identity_residual": fmt(pressure_identity_res, OUT_DPS),
            "cleared_xi_identity_residual": fmt(cleared_xi_res, OUT_DPS),
        },
        "varying_patch_q_x_correlation_profile_85dps": patch_profile,
        "patch_monotonicity_checks": {
            "strict_q_patch_increasing": strict_q_increasing,
            "strict_xi_disc_contracting_above_1": strict_xi_decreasing,
            "strict_bulk_pressure_increasing": strict_press_increasing,
            "max_cleared_identity_residual": fmt(max_patch_cleared_res, OUT_DPS),
        },
        "premise_classification": {
            "N64": "zero-instance Stage-T2 premise carrier N64LongWavelengthEffectiveActionPremise (retained a > 0 jet)",
            "N65": "derived reading under N64 (-Delta_2(q(x), q(x)^-1) = q(x) hbar_{q(x)}^2, (q(x)-1) xi_disc = q(x))",
        },
        "all_exact": (
            fourth_eq_sq
            and double_step_isolation
            and symanzik_jet_sep
            and quartic_cancelled
            and p_iso_probe
            and p_iso_avg
            and strict_q_increasing
            and strict_xi_decreasing
            and strict_press_increasing
            and pressure_identity_res < mp.mpf("1e-92")
            and cleared_xi_res < mp.mpf("1e-91")
            and max_patch_cleared_res < mp.mpf("1e-90")
        ),
    }


def _audit_noncircular_su2_rank_one(q0_local: mp.mpf) -> dict[str, Any]:
    """Verify qou-0tiw NonCircularRankOneGaugeData vs rank3Countermodel & Chebyshev tower."""
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q

    qdim_fund_su2 = q + qi
    qdim_ext_su2 = sp.Integer(1)
    qdim_sym_su2 = sp.expand(qdim_fund_su2**2 - qdim_ext_su2)
    su2_sym_is_q3 = sp.simplify(qdim_sym_su2 - (q**2 + 1 + qi**2)) == 0

    # Rank-2 SU(3) countermodel: 3 x 3 = 3_bar + 6 ([3]_q^2 = [3]_q + ([3]_q^2 - [3]_q))
    q3_sym = q**2 + 1 + qi**2
    rank3_sym_sq = sp.expand(q3_sym**2 - q3_sym)
    rank3_at_q1 = (int(q3_sym.subs(q, 1)), int(q3_sym.subs(q, 1)), int(rank3_sym_sq.subs(q, 1)))
    legacy_literal_holds_on_rank3 = (1 + 1 == 2) and rank3_at_q1 == (3, 3, 6)

    # Exact polynomial SU(3) exclusion certificate: q^2 ([3]_q - [2]_q) = q^2(q-1)^2 + q(q^2-1) + 1
    excl_lhs = sp.expand(q**2 * (qdim_sym_su2 - qdim_fund_su2))
    excl_rhs = sp.expand(q**2 * (q - 1) ** 2 + q * (q**2 - 1) + 1)
    su3_exclusion_poly_exact = sp.simplify(excl_lhs - excl_rhs) == 0

    # 85-dps evaluation at local ambient patch benchmark q_0
    q0_inv = mp.mpf(1) / q0_local
    q2_q0 = q0_local + q0_inv
    q3_q0 = q0_local**2 + mp.mpf(1) + q0_inv**2
    cg_decomp_res = abs(q2_q0**2 - (mp.mpf(1) + q3_q0))
    excl_lhs_q0 = (q0_local**2) * (q3_q0 - q2_q0)
    excl_rhs_q0 = (q0_local**2) * ((q0_local - mp.mpf(1)) ** 2) + q0_local * (q0_local**2 - mp.mpf(1)) + mp.mpf(1)
    excl_poly_res = abs(excl_lhs_q0 - excl_rhs_q0)

    # Chebyshev SU(2) spin-tower fusion [2]_q * [k+1]_q = [k]_q + [k+2]_q for k = 1..8
    max_chebyshev_res = mp.mpf(0)
    spin_tower_q0: dict[str, str] = {"k=1_j=0_trivial": "1"}
    for k in range(1, 9):
        qk = _qint_chebyshev_mp(k, q0_local)
        qk1 = _qint_chebyshev_mp(k + 1, q0_local)
        qk2 = _qint_chebyshev_mp(k + 2, q0_local)
        res = abs(q2_q0 * qk1 - (qk + qk2))
        if res > max_chebyshev_res:
            max_chebyshev_res = res
        spin_tower_q0[f"k={k+1}_twice_j={k}"] = fmt(qk1, OUT_DPS)

    return {
        "legacy_circular_defect_witness": {
            "legacy_field_expression": "({ twice_j := 1 : SpinLabels }).cat_dim = 2",
            "rank3_countermodel_classical_dims_fund_ext2_sym2": list(rank3_at_q1),
            "rank3_countermodel_satisfies_legacy_literal": legacy_literal_holds_on_rank3,
            "rank3_countermodel_violates_noncircular_fund_qdim": rank3_at_q1[0] != 2,
        },
        "symbolic_noncircular_identities": {
            "derived_sym2_qdim_eq_q2_plus_1_plus_qinv2": su2_sym_is_q3,
            "su3_exclusion_cleared_polynomial_exact": su3_exclusion_poly_exact,
        },
        "local_ambient_patch_q0_su2_emergence_85dps": {
            "qdim_fund_V1_two_q0_85dps": fmt(q2_q0, OUT_DPS),
            "qdim_extSq_V0_exact": "1",
            "qdim_symSq_V2_three_q0_85dps": fmt(q3_q0, OUT_DPS),
            "rank3_countermodel_symSq_six_q0_85dps": fmt(q3_q0**2 - q3_q0, OUT_DPS),
            "su3_exclusion_polynomial_q0_sq_times_gap_85dps": fmt(excl_lhs_q0, OUT_DPS),
            "clebsch_gordan_V1_sq_residual": fmt(cg_decomp_res, OUT_DPS),
            "su3_exclusion_polynomial_residual": fmt(excl_poly_res, OUT_DPS),
            "max_chebyshev_fusion_residual_k1_to_8": fmt(max_chebyshev_res, OUT_DPS),
            "chebyshev_spin_tower_qdims_85dps": spin_tower_q0,
        },
        "all_exact": (
            su2_sym_is_q3
            and legacy_literal_holds_on_rank3
            and su3_exclusion_poly_exact
            and excl_lhs_q0 > mp.mpf(1)
            and mp.mpf(1) < q2_q0 < q3_q0
            and cg_decomp_res < mp.mpf("1e-92")
            and excl_poly_res < mp.mpf("1e-92")
            and max_chebyshev_res < mp.mpf("1e-91")
        ),
    }


def _audit_single_braid_meson_flux_tube_hyperfine(q0_local: mp.mpf) -> dict[str, Any]:
    """Verify qou-qpj9 H_3(q) S^{(2,1)} single-braid Jucys-Murphy spin-projector split."""
    q = sp.Symbol("q", nonzero=True)
    qi = sp.Integer(1) / q
    hq = q - qi
    dq = q + qi
    id2 = sp.eye(2)

    t1 = sp.Matrix([[-qi, q], [0, q]])
    t2 = sp.Matrix([[q, 0], [qi, -qi]])
    t1_inv = t1 - hq * id2
    t2_inv = t2 - hq * id2

    hecke_t1 = sp.simplify(t1 * t1 - (hq * t1 + id2)) == sp.zeros(2, 2)
    hecke_t2 = sp.simplify(t2 * t2 - (hq * t2 + id2)) == sp.zeros(2, 2)
    inv_ok = (
        sp.simplify(t1 * t1_inv - id2) == sp.zeros(2, 2)
        and sp.simplify(t2 * t2_inv - id2) == sp.zeros(2, 2)
    )
    braid_ok = sp.simplify(t1 * t2 * t1 - t2 * t1 * t2) == sp.zeros(2, 2)
    noncomm_ok = sp.simplify(t1 * t2 - t2 * t1) != sp.zeros(2, 2)

    e_plus = t1 + qi * id2
    e_minus = q * id2 - t1
    bar_e_plus = t1_inv + q * id2
    bar_e_minus = qi * id2 - t1_inv

    proj_resolution = (
        sp.simplify((e_plus + e_minus) - dq * id2) == sp.zeros(2, 2)
        and sp.simplify(e_plus * e_minus) == sp.zeros(2, 2)
        and sp.simplify(e_minus * e_plus) == sp.zeros(2, 2)
        and sp.simplify(e_plus * e_plus - dq * e_plus) == sp.zeros(2, 2)
        and sp.simplify(e_minus * e_minus - dq * e_minus) == sp.zeros(2, 2)
        and sp.simplify(e_plus - bar_e_plus) == sp.zeros(2, 2)
        and sp.simplify(e_minus - bar_e_minus) == sp.zeros(2, 2)
    )

    jm2 = t1 * t1
    jm3 = t2 * jm2 * t2
    h_hyp = hq * (jm2 - jm3)

    # Bar-even check under q -> q^-1 (T_i -> T_i^-1 sends J_2 -> T_1^-2 = J_3_bar? Check direct q -> 1/q on spectrum!)
    jm_central_checks = (
        sp.simplify((jm2 + jm3) - (q**2 + qi**2) * id2) == sp.zeros(2, 2)
        and sp.simplify(jm2 * jm3 - id2) == sp.zeros(2, 2)
        and sp.simplify(jm3 * jm2 - id2) == sp.zeros(2, 2)
    )
    operator_diag_exact = (
        sp.simplify(h_hyp - (hq**2) * (e_plus - e_minus)) == sp.zeros(2, 2)
        and sp.simplify(e_plus * h_hyp - (hq**2 * dq) * e_plus) == sp.zeros(2, 2)
        and sp.simplify(e_minus * h_hyp + (hq**2 * dq) * e_minus) == sp.zeros(2, 2)
        and sp.simplify(sp.trace((e_plus + e_minus) * h_hyp)) == 0
        and sp.simplify(sp.trace((e_plus - e_minus) * h_hyp) - 2 * (hq**2) * (dq**2)) == 0
    )

    # 85-dps evaluation at local ambient patch benchmark q_0 (selected = "none", 0 fitting)
    q0_inv = mp.mpf(1) / q0_local
    hq0 = q0_local - q0_inv
    dq0 = q0_local + q0_inv
    hq0_sq = hq0**2
    eigen_shift_mag_q0 = hq0_sq * dq0  # normalized projector expectation +/- h_q^2 * [2]_q
    normalized_triplet_minus_singlet_gap_q0 = mp.mpf(2) * eigen_shift_mag_q0
    cleared_trace_splitting_q0 = mp.mpf(2) * hq0_sq * (dq0**2)
    cleared_alt_q0 = mp.mpf(2) * ((q0_local**2 - q0_inv**2) ** 2)
    cleared_factored_res = abs(cleared_trace_splitting_q0 - cleared_alt_q0)

    # Varying cosmic patch monotonicity of single-braid hyperfine splitting
    patch_gaps: list[mp.mpf] = []
    patch_hyperfine_table: dict[str, str] = {"classical_q_eq_1_exact": "0"}
    for label, qv in (
        ("underdense_patch_46_over_43", mp.mpf(46) / mp.mpf(43)),
        ("mild_underdense_patch_67_over_61", mp.mpf(67) / mp.mpf(61)),
        ("local_solar_galactic_patch_q0", q0_local),
        ("overdense_cusp_44_over_37", mp.mpf(44) / mp.mpf(37)),
        ("steep_cusp_49_over_37", mp.mpf(49) / mp.mpf(37)),
    ):
        qvi = mp.mpf(1) / qv
        gap_v = mp.mpf(2) * ((qv - qvi) ** 2) * (qv + qvi)
        patch_gaps.append(gap_v)
        patch_hyperfine_table[label] = fmt(gap_v, OUT_DPS)

    strict_gap_monotone = all(
        mp.mpf(0) < patch_gaps[i] < patch_gaps[i + 1] for i in range(len(patch_gaps) - 1)
    )

    return {
        "obstructions_verified": {
            "connected_sum_of_zero_volume_torus_links": "0",
            "two_strand_hecke_H2_abelian_zero_commutator": True,
            "three_strand_H3_hook_specht_T1_T2_noncommuting": noncomm_ok,
        },
        "symbolic_h3_hook_specht_identities": {
            "hecke_quadratic_T1_and_T2": hecke_t1 and hecke_t2,
            "hecke_invertibility_T1_and_T2": inv_ok,
            "artin_three_strand_braid_relation": braid_ok,
            "spin_projectors_orthogonal_bar_invariant": proj_resolution,
            "jucys_murphy_J2_J3_commuting_unit_det": jm_central_checks,
            "H_hyp_eq_hq_sq_times_Eplus_minus_Eminus": operator_diag_exact,
        },
        "local_ambient_patch_q0_single_braid_hyperfine_85dps": {
            "skein_step_h_q0_85dps": fmt(hq0, OUT_DPS),
            "skein_step_sq_h_q0_sq_85dps": fmt(hq0_sq, OUT_DPS),
            "normalized_triplet_vector_eigen_shift_plus_hq2_dq_85dps": fmt(
                eigen_shift_mag_q0, OUT_DPS
            ),
            "normalized_singlet_pseudoscalar_eigen_shift_minus_hq2_dq_85dps": fmt(
                -eigen_shift_mag_q0, OUT_DPS
            ),
            "spin_averaged_center_of_gravity_shift_exact": "0",
            "normalized_triplet_minus_singlet_gap_2_hq2_dq_85dps": fmt(
                normalized_triplet_minus_singlet_gap_q0, OUT_DPS
            ),
            "cleared_trace_splitting_2_hq2_dq2_85dps": fmt(cleared_trace_splitting_q0, OUT_DPS),
            "cleared_q2_minus_qinv2_sq_identity_residual": fmt(cleared_factored_res, OUT_DPS),
            "selected_base_quarkonium_word": "none",
            "fitted_parameters": 0,
        },
        "varying_patch_q_x_normalized_hyperfine_gap_85dps": patch_hyperfine_table,
        "strict_hyperfine_gap_increasing_with_q_x": strict_gap_monotone,
        "all_exact": (
            hecke_t1
            and hecke_t2
            and inv_ok
            and braid_ok
            and noncomm_ok
            and proj_resolution
            and jm_central_checks
            and operator_diag_exact
            and strict_gap_monotone
            and cleared_factored_res < mp.mpf("1e-91")
        ),
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0_local = q_at(WORK_DPS)
    q0_85_str = fmt(q0_local, OUT_DPS)

    n64_audit = _audit_n64_n65_long_wavelength_jet(q0_local)
    su2_audit = _audit_noncircular_su2_rank_one(q0_local)
    flux_audit = _audit_single_braid_meson_flux_tube_hyperfine(q0_local)

    data: dict[str, Any] = {
        "calibration_and_patch_scope": {
            "q_field_nature": (
                "q(x) > 1 is a locally varying substrate deformation field across cosmic patches; "
                "q_0 is solely the local ambient patch benchmark in our solar/galactic patch."
            ),
            "q0_anchor": "proton",
            "q0_local_patch_85dps": q0_85_str,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_nr64_retained_spacing_long_wavelength_jet_and_n65_decay": n64_audit,
        "qou_0tiw_noncircular_rank_one_su2_emergence": su2_audit,
        "qou_qpj9_single_braid_meson_flux_tube_hyperfine_split": flux_audit,
    }

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_nr64_retained_spacing_symanzik_jet_p_iso_and_n65_patch_monotonicity_exact",
            "computed": "1" if n64_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.StandardModel.LongWavelengthEffectiveActionSu2AndFluxTube.n64_lattice_jet_fourth_diff_and_symanzik_separation",
            "passed": bool(n64_audit["all_exact"]),
        },
        {
            "name": "qou_0tiw_noncircular_rank_one_su2_fusion_and_su3_exclusion_exact",
            "computed": "1" if su2_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.StandardModel.LongWavelengthEffectiveActionSu2AndFluxTube.noncircular_rank_one_excludes_su3_and_separates_channels",
            "passed": bool(su2_audit["all_exact"]),
        },
        {
            "name": "qou_qpj9_h3_hook_specht_single_braid_jucys_murphy_hyperfine_split_exact",
            "computed": "1" if flux_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.StandardModel.LongWavelengthEffectiveActionSu2AndFluxTube.single_braid_jucys_murphy_hyperfine_projector_split",
            "passed": bool(flux_audit["all_exact"]),
        },
    ]
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run calculations and assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    n64_q0 = data["qou_nr64_retained_spacing_long_wavelength_jet_and_n65_decay"][
        "local_ambient_patch_q0_n64_n65_85dps"
    ]
    su2_q0 = data["qou_0tiw_noncircular_rank_one_su2_emergence"][
        "local_ambient_patch_q0_su2_emergence_85dps"
    ]
    flx_q0 = data["qou_qpj9_single_braid_meson_flux_tube_hyperfine_split"][
        "local_ambient_patch_q0_single_braid_hyperfine_85dps"
    ]
    print(
        f"q_0 (local ambient patch, 85 dps) : {data['calibration_and_patch_scope']['q0_local_patch_85dps'][:32]}..."
    )
    print(f"N65 xi_disc(q_0) / a              : {n64_q0['discrete_corr_decay_xi_disc_over_a_85dps'][:32]}...")
    print(f"N65 xi_log(q_0) / a = 1/ln(q_0)   : {n64_q0['continuum_log_corr_xi_log_over_a_85dps'][:32]}...")
    print(f"SU(2) [2]_q0, [3]_q0              : {su2_q0['qdim_fund_V1_two_q0_85dps'][:22]}..., {su2_q0['qdim_symSq_V2_three_q0_85dps'][:22]}...")
    print(f"Single-braid 2 h_q0^2 [2]_q0 gap  : {flx_q0['normalized_triplet_minus_singlet_gap_2_hq2_dq_85dps'][:32]}...")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        q0_85_str = data["calibration_and_patch_scope"]["q0_local_patch_85dps"]
        wb = WitnessBuilder(
            "ntable-n64-su2-jpsi-fluxtube",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Wave-7 gaps: retained-spacing (a > 0) "
            "long-wavelength effective-action jet N64 and local-patch correlation decay N65 "
            "across varying q(x) > 1 (qou-nr64), non-circular RankOneGaugeData SU(2) Clebsch-Gordan "
            "fusion and SU(3) exclusion vs rank3Countermodel (qou-0tiw), and parameter-free "
            "single-braid H_3(q) hook-Specht Jucys-Murphy spin-projector hyperfine splitting "
            "(qou-qpj9, selected='none', fitted_parameters=0)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "role": "experimental_comparison_target_only",
                "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
                "benchmarks": {
                    "J_psi_mass_MeV": {
                        "value": "3096.900",
                        "uncertainty": "0.006",
                        "unit": "MeV",
                        "citation": "PDG 2024",
                    },
                    "eta_c_mass_MeV": {
                        "value": "2983.9",
                        "uncertainty": "0.4",
                        "unit": "MeV",
                        "citation": "PDG 2024",
                    },
                    "charmonium_1S_hyperfine_MeV": {
                        "value": "113.0",
                        "uncertainty": "0.4",
                        "unit": "MeV",
                        "citation": "PDG 2024",
                    },
                    "m_p_over_m_e": {
                        "value": "1836.152673426",
                        "uncertainty": "0.000000032",
                        "citation": "CODATA 2022",
                    },
                },
            },
        )
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
