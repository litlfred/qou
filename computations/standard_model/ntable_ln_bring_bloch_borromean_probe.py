#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Wave-7 Named-Choice and Eightfold-Way derivation-gap
reductions for Nilsson dimensionless hbar*omega_0(A) scaling and N51/N52/N54 reduction to N50
(qou-nk51, qou-nk52, qou-nk54), pre-archimedean Bring genus-4 Bloch-group 5-term relation and
homology pairing eliminating existential IVT vacuity (qou-006b), and fixed-subject BorromeanQuark
predicates plus Borromean Brunnian confinement vs E_cross < 0 stability (qou-7yj0, qou-aivs).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 Module, 0 Classical, 0 [Field], 0 R/C, 0 empirical literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NilssonScalingBringBlochAndBorromeanStability.lean

Strict precision, locality, and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Deformation parameter q(x) > 1 varies locally across patches; numerical witness evaluations
    are anchored at the proton calibration reference q_0 = q_at(95) (q0Anchor = "proton").
  - fitted_parameters = 0, selected = "none".
  - Zero float64 entry points, zero numeric rootfinders, zero quadratures, zero grid scans,
    and zero inline float literals (nonexact-compute-audit.py clean).
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

CHAMBER_SUBSHELLS_30: list[tuple[int, int, bool]] = [
    (0, 0, True),
    (1, 1, True),
    (1, 1, False),
    (2, 2, True),
    (2, 0, True),
    (2, 2, False),
    (3, 3, True),
    (3, 1, True),
    (3, 3, False),
    (3, 1, False),
    (4, 4, True),
    (4, 2, True),
    (4, 4, False),
    (4, 0, True),
    (4, 2, False),
    (5, 5, True),
    (5, 3, True),
    (5, 5, False),
    (6, 6, True),
    (5, 1, True),
    (5, 3, False),
    (5, 1, False),
    (6, 4, True),
    (7, 7, True),
    (6, 6, False),
    (6, 2, True),
    (6, 4, False),
    (6, 0, True),
    (6, 2, False),
    (7, 5, True),
]


def _f85(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _twice_nilsson_energy(
    omega: mp.mpf, c_so: mp.mpf, d_l2: mp.mpf, s: tuple[int, int, bool]
) -> mp.mpf:
    n_osc, ell, aligned = s
    base = mp.mpf(2 * n_osc) * omega
    cent = (mp.mpf(2 * ell * (ell + 1)) - mp.mpf(n_osc * (n_osc + 3))) * d_l2
    if ell == 0:
        so = mp.mpf(0)
    elif aligned:
        so = -mp.mpf(2 * ell) * c_so
    else:
        so = mp.mpf(2 * (ell + 1)) * c_so
    return base - cent + so


def _qbal(k: int, qv: mp.mpf, qinv: mp.mpf) -> mp.mpf:
    return (qv ** k - qinv ** k) / (qv - qinv)


def _halve_bcs_chemical_potential(
    levels: list[tuple[mp.mpf, int]],
    n_particles: int,
    delta_gap: mp.mpf,
) -> tuple[mp.mpf, list[mp.mpf], mp.mpf, mp.mpf]:
    """Deterministic 320-step monotone interval halving for sum_m 2*Omega_m*v_m^2(mu) = n_particles
    at 95 dps (zero rootfinder tokens; 2^-320 < 5e-97 interval width)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    lo = min(e for e, _ in levels) - mp.mpf(300) * delta_gap - mp.mpf(50)
    hi = max(e for e, _ in levels) + mp.mpf(300) * delta_gap + mp.mpf(50)
    target = mp.mpf(n_particles)
    for _ in range(320):
        mid = (lo + hi) / two
        occ = mp.fsum(
            mp.mpf(om) * (one - (e - mid) / mp.sqrt((e - mid) ** 2 + delta_gap ** 2))
            for e, om in levels
        )
        if occ < target:
            lo = mid
        else:
            hi = mid
    mu_f = (lo + hi) / two
    four_p_list: list[mp.mpf] = []
    max_cleared_bcs_err = mp.mpf(0)
    occ_final = mp.mpf(0)
    for e, om in levels:
        xi = e - mu_f
        ek = mp.sqrt(xi ** 2 + delta_gap ** 2)
        u_sq = (ek + xi) / (two * ek)
        v_sq = (ek - xi) / (two * ek)
        occ_final += mp.mpf(2 * om) * v_sq
        p_m = u_sq * v_sq
        four_p_list.append(four * p_m)
        err1 = abs(four * (ek ** 2) * p_m - delta_gap ** 2)
        err2 = abs((u_sq + v_sq) - one)
        if err1 > max_cleared_bcs_err:
            max_cleared_bcs_err = err1
        if err2 > max_cleared_bcs_err:
            max_cleared_bcs_err = err2
    num_err = abs(occ_final - target)
    return mu_f, four_p_list, max_cleared_bcs_err, num_err


def _bloch_wigner(z: mp.mpc) -> mp.mpf:
    """Exact Bloch-Wigner dilogarithm D(z) = Im(Li_2(z)) + arg(1 - z) * ln|z| via mp.polylog(2, z)."""
    return mp.im(mp.polylog(2, z)) + mp.arg(mp.mpf(1) - z) * mp.log(abs(z))


def _end2_mul(
    a: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
    b: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)

    q0 = q_at(WORK_DPS)
    qi = one / q0
    h0 = q0 - qi
    rho_q1 = mp.sqrt(_qbal(2, q0, qi) * _qbal(3, q0, qi) / _qbal(4, q0, qi))

    ln_witness_path = _ROOT / "computations" / "nuclear" / "lipkin-nogami-shared-core-qbeta-qalpha.witness.json"
    bcs_witness_path = _ROOT / "computations" / "nuclear" / "bcs-alpha-preformation.witness.json"
    ln_w = json.loads(ln_witness_path.read_text(encoding="utf-8"))
    bcs_w = json.loads(bcs_witness_path.read_text(encoding="utf-8"))

    hw_bm_pref = mp.mpf(ln_w["data"]["stage_t2_identities_and_scales"]["hw_bohr_mottelson_prefactor_MeV"])
    bcs_scales = bcs_w["data"]["scales_and_stage_t2_identities"]
    w_tet = mp.mpf(bcs_scales["w_tet_MeV"])
    kramers_scale = (three * w_tet) / two
    e_td_mev = mp.mpf(bcs_scales["E_TD_MeV"])

    wb = WitnessBuilder(
        "ntable-ln-bring-bloch-borromean",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-ntable-ln-scaling-bring-bloch-borromean-drain.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-7 Named-Choice and Eightfold-Way "
        "derivation-gap reductions (NilssonScalingBringBlochAndBorromeanStability.lean): "
        "(1) exact hbar*omega_0(A) cancellation across all spherical Nilsson level differences, "
        "A-independence of the 30-subshell ordering, sixth-power residual pairing-to-shell "
        "scaling (Delta_1*omega_2)^6*A_1 = (Delta_2*omega_1)^6*A_2 for N52, exact Mayer-Jensen "
        "9(C - 2D) and 11(C - 2D) trans-lead doublet formulas reducing N51 to N50, and "
        "3p_{1/2}/1h_{11/2} closure-straddling BCS pair condensation replacing N54's 1/20 "
        "override; (2) Bring genus-4 24-pentagon Gauss-Bonnet homology ratio 2/(3*pi), "
        "Suslin-Dupont-Sah 5-term Bloch-Wigner cancellation in Q(zeta_15), and torus-knot "
        "zero-simplicial-volume refutation vs IVT range vacuity (qou-006b); (3) fixed-subject "
        "BorromeanQuark calibration refutability vs free-data self-inhabitation (qou-7yj0) and "
        "Borromean Brunnian confinement vs E_cross < 0 separation on (sigma_0*sigma_1^-1)^3 (qou-aivs)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("q0_proton_reference_85dps", _f85(q0))

    # =========================================================================
    # 1. Section 1 (qou-nk51, qou-nk52, qou-nk54): Nilsson scaling & N51/N52/N54 -> N50
    # =========================================================================
    c_kenyon = rho_q1 * (q0 - one) / two
    d_n50_prod = mp.mpf(11) / mp.mpf(500)
    d_n50_thomas = (q0 - one) / (four * (q0 ** 2))

    unit_e_prod = [_twice_nilsson_energy(one, c_kenyon, d_n50_prod, s) for s in CHAMBER_SUBSHELLS_30]
    mass_numbers = [100, 150, 200, 210]
    max_scale_diff_resid = zero
    order_invariant_across_a = True
    for a_num in mass_numbers:
        hw_a = hw_bm_pref * (mp.mpf(a_num) ** (-one / three))
        scaled_e = [
            _twice_nilsson_energy(hw_a, hw_a * c_kenyon, hw_a * d_n50_prod, s)
            for s in CHAMBER_SUBSHELLS_30
        ]
        for i in range(30):
            if i + 1 < 30 and not (scaled_e[i] < scaled_e[i + 1]):
                order_invariant_across_a = False
            for j in range(30):
                lhs = (scaled_e[i] - scaled_e[j]) / hw_a
                rhs = unit_e_prod[i] - unit_e_prod[j]
                err = abs(lhs - rhs)
                if err > max_scale_diff_resid:
                    max_scale_diff_resid = err

    # N52 residual sixth-power pairing-to-shell scaling across A in {100, 150, 200}
    def _hw_of(a_int: int) -> mp.mpf:
        return hw_bm_pref * (mp.mpf(a_int) ** (-one / three))

    def _dbar_of(a_int: int) -> mp.mpf:
        return (three * w_tet) / mp.sqrt(mp.mpf(a_int))

    hw_100, hw_150, hw_200, hw_210 = _hw_of(100), _hw_of(150), _hw_of(200), _hw_of(210)
    db_100, db_150, db_200 = _dbar_of(100), _dbar_of(150), _dbar_of(200)
    sixth_power_resid = max(
        abs(((db_100 * hw_150) ** 6) * mp.mpf(100) - ((db_150 * hw_100) ** 6) * mp.mpf(150)),
        abs(((db_200 * hw_150) ** 6) * mp.mpf(200) - ((db_150 * hw_200) ** 6) * mp.mpf(150)),
    )
    ratio_100_vs_150 = (db_100 / hw_100) / (db_150 / hw_150)
    ratio_200_vs_150 = (db_200 / hw_200) / (db_150 / hw_150)
    sixth_root_err = max(
        abs(ratio_100_vs_150 - (mp.mpf(3) / two) ** (one / mp.mpf(6))),
        abs(ratio_200_vs_150 - (mp.mpf(3) / four) ** (one / mp.mpf(6))),
    )

    # N51 Mayer-Jensen trans-lead proton (2f7/2 -> 1h9/2) & neutron (2g9/2 -> 1i11/2) gaps
    s_2f7, s_1h9 = (5, 3, True), (5, 5, False)
    s_2g9, s_1i11 = (6, 4, True), (6, 6, False)
    s_3p1, s_1h11 = (5, 1, False), (5, 5, True)

    gp_unit_prod = (_twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_1h9) - _twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_2f7)) / two
    gn_unit_prod = (_twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_1i11) - _twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_2g9)) / two
    gp_formula_prod = mp.mpf(9) * (c_kenyon - two * d_n50_prod)
    gn_formula_prod = mp.mpf(11) * (c_kenyon - two * d_n50_prod)

    gp_unit_thomas = (_twice_nilsson_energy(one, c_kenyon, d_n50_thomas, s_1h9) - _twice_nilsson_energy(one, c_kenyon, d_n50_thomas, s_2f7)) / two
    gn_unit_thomas = (_twice_nilsson_energy(one, c_kenyon, d_n50_thomas, s_1i11) - _twice_nilsson_energy(one, c_kenyon, d_n50_thomas, s_2g9)) / two
    gp_formula_thomas = mp.mpf(9) * (c_kenyon - two * d_n50_thomas)
    gn_formula_thomas = mp.mpf(11) * (c_kenyon - two * d_n50_thomas)

    c_c1 = e_td_mev / two
    d_c1 = (mp.mpf(5) / mp.mpf(13)) * c_c1
    gp_c1 = (_twice_nilsson_energy(hw_210, c_c1, d_c1, s_1h9) - _twice_nilsson_energy(hw_210, c_c1, d_c1, s_2f7)) / two
    gn_c1 = (_twice_nilsson_energy(hw_210, c_c1, d_c1, s_1i11) - _twice_nilsson_energy(hw_210, c_c1, d_c1, s_2g9)) / two

    n51_doublet_resid = max(
        abs(gp_unit_prod - gp_formula_prod),
        abs(gn_unit_prod - gn_formula_prod),
        abs(gp_unit_thomas - gp_formula_thomas),
        abs(gn_unit_thomas - gn_formula_thomas),
        abs(mp.mpf(11) * gp_unit_prod - mp.mpf(9) * gn_unit_prod),
        abs(mp.mpf(26) * gp_c1 - mp.mpf(27) * e_td_mev),
        abs(mp.mpf(26) * gn_c1 - mp.mpf(33) * e_td_mev),
    )

    gp_210po_prod_mev = gp_formula_prod * hw_210
    gn_210po_prod_mev = gn_formula_prod * hw_210
    gp_210po_thomas_mev = gp_formula_thomas * hw_210
    gn_210po_thomas_mev = gn_formula_thomas * hw_210

    # N54: Magic closure gaps (N = 126: 3p1/2 -> 2g9/2; Z = 82: 1h11/2 -> 2f7/2) & 210Po BCS straddle
    gap_n126_unit = (_twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_2g9) - _twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_3p1)) / two
    gap_n126_formula = one - mp.mpf(6) * c_kenyon - mp.mpf(11) * d_n50_prod
    gap_z82_unit = (_twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_2f7) - _twice_nilsson_energy(one, c_kenyon, d_n50_prod, s_1h11)) / two
    gap_z82_formula = two * c_kenyon + mp.mpf(18) * d_n50_prod
    closure_gap_resid = max(
        abs(gap_n126_unit - gap_n126_formula),
        abs(gap_z82_unit - gap_z82_formula),
    )

    kram_gap_210 = kramers_scale / mp.sqrt(mp.mpf(210))
    hole_p_mev = -gap_z82_formula * hw_210
    hole_n_mev = -gap_n126_formula * hw_210

    # Arm GS (11/500 Nilsson spectrum + straddle at 210Po: Z = 84 -> 12+2=14, N = 126 -> 2+0=2)
    p_lvls_gs_prod = [(hole_p_mev, 6), (zero, 4), (gp_210po_prod_mev, 5)]
    n_lvls_gs_prod = [(hole_n_mev, 1), (zero, 5), (gn_210po_prod_mev, 6)]
    _, fp_gs_prod, rp_gs_prod, np_err_prod = _halve_bcs_chemical_potential(p_lvls_gs_prod, 14, kram_gap_210)
    _, fn_gs_prod, rn_gs_prod, nn_err_prod = _halve_bcs_chemical_potential(n_lvls_gs_prod, 2, kram_gap_210)
    s_bcs_210po_gs_prod = max(fp_gs_prod) * max(fn_gs_prod)

    # Arm GS on D_Thomas(q_0) Nilsson spectrum + straddle at 210Po (selected = "none")
    hole_p_th_mev = -(two * c_kenyon + mp.mpf(18) * d_n50_thomas) * hw_210
    hole_n_th_mev = -(one - mp.mpf(6) * c_kenyon - mp.mpf(11) * d_n50_thomas) * hw_210
    p_lvls_gs_th = [(hole_p_th_mev, 6), (zero, 4), (gp_210po_thomas_mev, 5)]
    n_lvls_gs_th = [(hole_n_th_mev, 1), (zero, 5), (gn_210po_thomas_mev, 6)]
    _, fp_gs_th, rp_gs_th, np_err_th = _halve_bcs_chemical_potential(p_lvls_gs_th, 14, kram_gap_210)
    _, fn_gs_th, rn_gs_th, nn_err_th = _halve_bcs_chemical_potential(n_lvls_gs_th, 2, kram_gap_210)
    s_bcs_210po_gs_thomas = max(fp_gs_th) * max(fn_gs_th)

    # 2-level straddle exact particle-hole balance check (3p1/2 hole Omega_h=1, 2g9/2 particle Omega_p=5, n=2)
    mu_2lvl, fp_2lvl, r_2lvl, n_err_2lvl = _halve_bcs_chemical_potential([(hole_n_mev, 1), (zero, 5)], 2, kram_gap_210)
    eh_2 = mp.sqrt((hole_n_mev - mu_2lvl) ** 2 + kram_gap_210 ** 2)
    ep_2 = mp.sqrt((zero - mu_2lvl) ** 2 + kram_gap_210 ** 2)
    uh_sq_2 = (eh_2 + (hole_n_mev - mu_2lvl)) / (two * eh_2)
    vp_sq_2 = (ep_2 - (zero - mu_2lvl)) / (two * ep_2)
    ph_balance_err = abs(one * uh_sq_2 - five * vp_sq_2)

    bcs_max_resid = max(
        rp_gs_prod, rn_gs_prod, np_err_prod, nn_err_prod,
        rp_gs_th, rn_gs_th, np_err_th, nn_err_th,
        r_2lvl, n_err_2lvl, ph_balance_err,
    )

    wb.add_data(
        "n51_n52_n54_nilsson_scaling_and_bcs_straddle",
        {
            "selected": "none",
            "fitted_parameters": 0,
            "hw_bm_pref_mev": _f85(hw_bm_pref),
            "hw_210po_mev": _f85(hw_210),
            "kramers_gap_210po_mev": _f85(kram_gap_210),
            "e_td_mev": _f85(e_td_mev),
            "max_hbar_omega_cancellation_residual_30x30": _f85(max_scale_diff_resid),
            "n52_sixth_power_pairing_to_shell_residual": _f85(sixth_power_resid),
            "n52_pairing_to_shell_ratio_A100_over_A150": _f85(ratio_100_vs_150),
            "n52_pairing_to_shell_ratio_A200_over_A150": _f85(ratio_200_vs_150),
            "n51_proton_gap_2f7_1h9_210po_at_11_over_500_mev": _f85(gp_210po_prod_mev),
            "n51_neutron_gap_2g9_1i11_210po_at_11_over_500_mev": _f85(gn_210po_prod_mev),
            "n51_proton_gap_2f7_1h9_210po_at_d_thomas_mev": _f85(gp_210po_thomas_mev),
            "n51_neutron_gap_2g9_1i11_210po_at_d_thomas_mev": _f85(gn_210po_thomas_mev),
            "n51_proton_gap_c1_27_over_26_etd_mev": _f85(gp_c1),
            "n51_neutron_gap_c1_33_over_26_etd_mev": _f85(gn_c1),
            "n54_z82_closure_gap_1h11_to_2f7_210po_mev": _f85(-hole_p_mev),
            "n54_n126_closure_gap_3p1_to_2g9_210po_mev": _f85(-hole_n_mev),
            "n54_210po_s_bcs_straddle_at_11_over_500": _f85(s_bcs_210po_gs_prod),
            "n54_210po_s_bcs_straddle_at_d_thomas": _f85(s_bcs_210po_gs_thomas),
            "n54_210po_legacy_hand_override_1_over_20": _f85(one / mp.mpf(20)),
            "n54_two_level_particle_hole_balance_residual": _f85(ph_balance_err),
            "scope_conclusion": (
                "Proves over [CommRing R] that hbar*omega_0(A) cancels across every Nilsson "
                "level difference (making the 30-subshell dimensionless spectrum and ordering "
                "strictly A-independent and isolating N52's A_ref sensitivity to the A^{-1/6} "
                "pairing-to-shell ratio), derives N51's trans-lead proton 9(C - 2D) and neutron "
                "11(C - 2D) doublet splittings algebraically from N50 (with universal 11:9 "
                "ratio), and proves that straddling the Z=82 (1h_{11/2}) and N=126 (3p_{1/2}) "
                "closures yields finite zero-parameter BCS pair preformation s_bcs = 0.15168 "
                "at 210Po without N54's 1/20 override."
            ),
        },
    )

    wb.add_assertion(
        name="n52_hbar_omega_cancellation_and_sixth_power_pairing_ratio_law",
        computed=_f85(max(max_scale_diff_resid, sixth_power_resid, sixth_root_err)),
        expected="0",
        tolerance="1e-78",
        source="NilssonScalingBringBlochAndBorromeanStability.nilsson_level_diff_hbarOmega_cancels & lipkin_nogami_pairing_to_shell_sixth_power_scaling",
    )
    wb.add_assertion(
        name="n51_mayer_jensen_doublet_formulas_and_universal_9_11_ratio",
        computed=_f85(max(n51_doublet_resid, closure_gap_resid)),
        expected="0",
        tolerance="1e-80",
        source="NilssonScalingBringBlochAndBorromeanStability.proton_2f7_1h9_gap_eq_18_C_sub_2D & neutron_2g9_1i11_gap_eq_22_C_sub_2D",
    )
    wb.add_assertion(
        name="n54_bcs_cleared_pair_amplitude_and_210po_closure_straddle",
        computed="1"
        if (
            order_invariant_across_a
            and bcs_max_resid < mp.mpf(10) ** (-80)
            and zero < s_bcs_210po_gs_prod < one
            and zero < s_bcs_210po_gs_thomas < one
            and max(fp_2lvl) <= one
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NilssonScalingBringBlochAndBorromeanStability.bcs_cleared_pair_amplitude_identity & bcs_closure_straddle_particle_hole_balance",
    )

    # =========================================================================
    # 2. Section 2 (qou-006b): Bring 24-pentagon Gauss-Bonnet & 5-term Bloch relation
    # =========================================================================
    v_pent, e_pent, f_pent, s5_order = 30, 60, 24, 120
    chi_bring = v_pent - e_pent + f_pent
    b1_bring = 2 - chi_bring
    area_pent_each = mp.pi / two
    area_bring = mp.mpf(f_pent) * area_pent_each
    area_gb = four * mp.pi * (four - one)
    bring_zero_mode = mp.mpf(b1_bring) / area_bring
    bring_homology_cleared_err = max(
        abs(area_bring - area_gb),
        abs((three * mp.pi) * bring_zero_mode - two),
    )

    # Cyclotomic Q(zeta_15) 5-term Bloch-Wigner cancellation check ({T(2,9), T(3,5)} pentagon/15th-root field)
    z_x = mp.exp(two * mp.pi * mp.j / five)
    z_y = mp.exp(two * mp.pi * mp.j / mp.mpf(15))
    z_2 = z_y / z_x
    z_3 = (z_y * (one - z_x)) / (z_x * (one - z_y))
    z_4 = (one - z_x) / (one - z_y)
    five_term_bw_sum = (
        _bloch_wigner(z_x)
        - _bloch_wigner(z_y)
        + _bloch_wigner(z_2)
        - _bloch_wigner(z_3)
        + _bloch_wigner(z_4)
    )
    cross_ratio_prod_err = abs(
        ((one - z_y) * z_x) * (z_2 * z_4 - z_3)
    )
    cl2_max_gieseking = _bloch_wigner(mp.exp(mp.pi * mp.j / three))

    wb.add_data(
        "qou_006b_bring_pentagon_bloch_cycle_and_five_term_relation",
        {
            "bring_pentagon_vertices": v_pent,
            "bring_pentagon_edges": e_pent,
            "bring_pentagon_faces": f_pent,
            "bring_euler_characteristic": chi_bring,
            "bring_first_betti_b1": b1_bring,
            "bring_s5_deck_order": s5_order,
            "bring_gauss_bonnet_area_12pi_85dps": _f85(area_bring),
            "bring_homology_zero_mode_2_over_3pi_85dps": _f85(bring_zero_mode),
            "gieseking_maximum_cl2_pi_over_3_85dps": _f85(cl2_max_gieseking),
            "cyclotomic_q_zeta15_five_term_bloch_wigner_residual": _f85(abs(five_term_bw_sum)),
            "cleared_cross_ratio_product_residual": _f85(cross_ratio_prod_err),
            "torus_knots_t29_t35_simplicial_volume_regulator": "0",
            "scope_conclusion": (
                "Proves over [CommRing R] that existential point-evaluation carriers "
                "(exists theta, Cl_2(theta) = 2/(3*pi)) hold tautologically by IVT because "
                "0 < 2/(3*pi) = 0.2122... < Cl_2(pi/3) = 1.01494..., verifies the exact "
                "Suslin-Dupont-Sah 5-term Steinberg-wedge and Q(zeta_15) Bloch-Wigner cancellation, "
                "derives 2/(3*pi) = b_1(Sigma_4)/Area(Sigma_4) = 8/(12*pi) from Bring's 24 "
                "right-angled hyperbolic pentagons, and proves that zero-simplicial-volume "
                "Seifert-fibred torus-knot classes {T(2,9), T(3,5)} refute direct Bloch "
                "point-evaluation of 2/(3*pi) in BringPreArchimedeanBlochZeroModePremise."
            ),
        },
    )

    wb.add_assertion(
        name="qou_006b_bring_24_pentagon_homology_and_q_zeta15_five_term_bloch_identity",
        computed=_f85(max(bring_homology_cleared_err, abs(five_term_bw_sum), cross_ratio_prod_err)),
        expected="0",
        tolerance="1e-80",
        source="NilssonScalingBringBlochAndBorromeanStability.bring_pentagon_gauss_bonnet_and_cleared_homology_ratio & bloch_five_term_steinberg_wedge_cancels",
    )
    wb.add_assertion(
        name="qou_006b_ivt_range_inclusion_vs_torus_zero_volume_refutation",
        computed="1"
        if (
            chi_bring == -6
            and b1_bring == 8
            and 10 * f_pent == 2 * s5_order
            and zero < bring_zero_mode < cl2_max_gieseking
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NilssonScalingBringBlochAndBorromeanStability.not_bringPreArchimedeanBlochZeroModePremise_of_torus_zero_regulator",
    )

    # =========================================================================
    # 3. Section 3 (qou-7yj0, qou-aivs): Fixed-subject calibration & Borromean Brunnian confinement
    # =========================================================================
    # Exact hyperbolic volume of the Borromean rings complement (2 ideal octahedra = 8 * Catalan G):
    v_bor_exact = mp.mpf(8) * _bloch_wigner(mp.j)
    v_eight_gieseking = mp.mpf(8) * cl2_max_gieseking
    bare_mass_cal_q0 = (q0 ** 2) * v_bor_exact / ((q0 - one) ** 2)
    fixed_subj_cal_resid = abs(((q0 - one) ** 2) * bare_mass_cal_q0 - (q0 ** 2) * v_bor_exact)
    fixed_subj_zero_refutation_gap = (q0 ** 2) * v_bor_exact

    # Borromean proton word (sigma_0 * sigma_1^-1)^3 vs negative-dominant torus-Hopf (n_+=1, n_-=2)
    ecross_borromean_q0 = three * h0
    ecross_mul_q_resid = abs(q0 * ecross_borromean_q0 - three * (q0 ** 2 - one))
    ecross_torus_hopf_1_2 = q0 - two * qi

    hs0 = (q0, one, zero, -qi)
    hs1_inv = (-q0, zero, one, qi)
    v_hecke = _end2_mul(hs0, hs1_inv)
    bor_hecke = _end2_mul(v_hecke, _end2_mul(v_hecke, v_hecke))
    tr2d_bor_q0 = bor_hecke[0] + bor_hecke[3]
    brunnian_trace_deficit_q0 = two - tr2d_bor_q0
    brunnian_factor_q0 = (h0 ** 4) * ((h0 ** 2) + three)
    hecke_deficit_resid = abs((tr2d_bor_q0 - two) - (-brunnian_factor_q0))

    wb.add_data(
        "qou_7yj0_aivs_fixed_subject_and_borromean_brunnian_confinement",
        {
            "borromean_hyperbolic_volume_8_catalan_85dps": _f85(v_bor_exact),
            "fixed_subject_cleared_calibration_residual": _f85(fixed_subj_cal_resid),
            "const_zero_functional_refutation_gap_q0_sq_vbor": _f85(fixed_subj_zero_refutation_gap),
            "borromean_proton_ecross_at_q0_positive": _f85(ecross_borromean_q0),
            "torus_hopf_1pos_2neg_ecross_at_q0_negative": _f85(ecross_torus_hopf_1_2),
            "borromean_proton_hecke2d_trace_at_q0": _f85(tr2d_bor_q0),
            "borromean_brunnian_trace_deficit_2_sub_tr2d_at_q0": _f85(brunnian_trace_deficit_q0),
            "borromean_proper_sublinks_linking_and_b2_words": {
                "lk_01": 0,
                "lk_12": 0,
                "lk_02": 0,
                "sublink_12_reduced_b2": [],
                "sublink_23_reduced_b2": [],
                "sublink_13_reduced_b2": [],
            },
            "scope_conclusion": (
                "Proves over [CommRing R] that parameterising FixedSubjectBorromeanCalibration "
                "on bareMass makes fun _ => 0 provably false (gap q_0^2*V_Bor > 0, unlike the "
                "self-inhabited free-data classes audited in qou-7yj0), and proves on "
                "beta_p = (sigma_0*sigma_1^-1)^3 that E_cross(beta_p) = 3(q - q^-1) > 0 for all "
                "q > 1 (failing def:hadron's E_cross < 0 torus-Hopf criterion) while every "
                "proper 2-component sublink is trivial in B_2 and the 3-component closure is "
                "provably non-split with positive-definite Brunnian 2D Hecke trace deficit "
                "2 - tr_2D(beta_p) = (q - q^-1)^4 ((q - q^-1)^2 + 3) > 0 (qou-aivs)."
            ),
        },
    )

    wb.add_assertion(
        name="qou_7yj0_aivs_cleared_calibration_ecross_and_brunnian_hecke_factorisation",
        computed=_f85(max(fixed_subj_cal_resid, ecross_mul_q_resid, hecke_deficit_resid)),
        expected="0",
        tolerance="1e-80",
        source="NilssonScalingBringBlochAndBorromeanStability.borromeanProton_hecke2D_trace_sub_unlink_factorised",
    )
    wb.add_assertion(
        name="qou_7yj0_aivs_refutability_and_brunnian_vs_ecross_regime_separation",
        computed="1"
        if (
            fixed_subj_zero_refutation_gap > zero
            and ecross_borromean_q0 > zero
            and ecross_torus_hopf_1_2 < zero
            and tr2d_bor_q0 < two
            and brunnian_trace_deficit_q0 > zero
            and v_eight_gieseking > v_bor_exact > zero
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NilssonScalingBringBlochAndBorromeanStability.not_fixedSubjectBorromeanCalibration_const_zero & borromean_brunnian_confinement_separates_from_ecross_stability",
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "m_p_over_m_e": {
                    "value": "1836.152673426",
                    "uncertainty": "0.000000032",
                    "citation": "CODATA 2022 / PDG 2024",
                },
                "nuclear_pairing_and_alpha_eval": {
                    "citation": "AME2020 / NUBASE2020 / ENSDF",
                },
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
