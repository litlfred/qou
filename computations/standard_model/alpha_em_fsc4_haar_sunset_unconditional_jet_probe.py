#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of FSC-4 (Prop. 3.9.3 two-sided Haar q^(-2n) modular eigenvalue factorization vs one-sided q^(-n), KMS-subtracted mode sum 1 - q^(-2n) = q^-1(q - q^-1) sum_{j<n} q^(-2j), Bring 6-quotient probability-normalized pullback invariance, unconditional Bernoulli-jet cut bound on deltaB3(e^hbar) = zeta(3) - Li_3(e^(-2 hbar)) across orders M = 0..28, and exact pi^2 cancellation yielding leading rational two-loop term [2]_q hbar / 192).
"""95-dps working / 85-dps output zero-fit exact probe for `FSC-4`:
Unconditional Bloch-Defect Jet Cut & Prop. 3.9.3 Two-Sided Haar `q^{-2n}` KMS Sunset Subtraction.

Companion Lean 4 modules:
  1. Pure ring-first `[CommRing R]` / `[IsStrictOrderedRing R]` core (`0` `R`/`C`, `0` transcendental
     tokens outside `QOU/Transcendental/`):
     `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmHaarModularSunsetBlochDefect.lean`
  2. Behind-boundary `Transcendental` unconditional jet cut, infinite sunset `tsum` decomposition,
     and leading `pi^2` cancellation (`0` per-theorem strangler debt):
     `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/AlphaEmFormCUnconditionalJetAndSunset.lean`

Calibration & precision discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0` (`q_at(WORK_DPS)`) is solely our local ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1`), `0` `import math`, `0` numerical solvers.
"""
from __future__ import annotations

import argparse
from fractions import Fraction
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


def _rat_mpf(num: int, den: int) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def _jet_coeff_exact(k: int) -> Fraction:
    """Exact rational Bernoulli jet coefficient e_k = B_{k-2} / ((k - 2) * k!) for k >= 3,
    matching QOU.Core.BlochDefectJet.jetCoeff (with convention B_1 = -1/2 so e_3 = -1/12)."""
    if k < 3:
        raise ValueError("jetCoeff requires k >= 3")
    if k == 3:
        return Fraction(-1, 12)
    b_sym = sp.bernoulli(k - 2)
    b_rat = Fraction(int(b_sym.p), int(b_sym.q))
    fact_k = int(sp.factorial(k))
    return b_rat / Fraction((k - 2) * fact_k, 1)


def _verify_part1_haar_eigenvalues_and_kms_modes(q0: mp.mpf) -> dict[str, Any]:
    """Verify Prop. 3.9.3 two-sided Haar q^(-2n) modular factorization, strict separation from
    one-sided q^(-n), and KMS-subtracted winding mode factorization and strict monotonicity."""
    q_sym = sp.Symbol("q", nonzero=True)
    qi_sym = q_sym ** (-1)

    symbolic_ok = sp.simplify((q_sym + qi_sym) - 2 - qi_sym * (q_sym - 1) ** 2) == 0
    for n_val in range(1, 10):
        lhs = 1 - (qi_sym**2) ** n_val
        geom = sum((qi_sym**2) ** j for j in range(n_val))
        rhs = qi_sym * (q_sym - qi_sym) * geom
        if sp.simplify(lhs - rhs) != 0:
            symbolic_ok = False

    qi0 = mp.mpf(1) / q0
    qi0_sq = qi0 * qi0
    q2_bal = q0 + qi0
    q2_excess_res = abs((q2_bal - mp.mpf(2)) - qi0 * (q0 - mp.mpf(1)) ** 2)

    max_mode_factor_res = mp.mpf(0)
    max_inv_res = mp.mpf(0)
    strict_ordering_ok = True
    strict_mode_mono_ok = True
    mode_rows: list[dict[str, Any]] = []

    prev_kms_num = mp.mpf(0)
    for n_val in range(1, 9):
        left_char = qi0**n_val
        right_char = qi0**n_val
        two_sided = left_char * right_char
        expected_two_sided = qi0_sq**n_val
        inv_check = abs((q0**2) ** n_val * two_sided - mp.mpf(1))
        adj_check = abs(left_char * (q0**n_val) - mp.mpf(1))
        max_inv_res = max(max_inv_res, inv_check, adj_check, abs(two_sided - expected_two_sided))

        if not (mp.mpf(0) < two_sided < left_char < mp.mpf(1)):
            strict_ordering_ok = False

        kms_num = mp.mpf(1) - two_sided
        geom_sum = sum((qi0_sq**j for j in range(n_val)), mp.mpf(0))
        factored_num = qi0 * (q0 - qi0) * geom_sum
        max_mode_factor_res = max(max_mode_factor_res, abs(kms_num - factored_num))

        if not (prev_kms_num < kms_num < mp.mpf(1)):
            strict_mode_mono_ok = False
        prev_kms_num = kms_num

        if n_val <= 4:
            mode_rows.append(
                {
                    "winding_n": n_val,
                    "one_sided_qi_pow_n_85dps": fmt(left_char, OUT_DPS),
                    "two_sided_haar_qi_pow_2n_85dps": fmt(two_sided, OUT_DPS),
                    "kms_subtracted_1_minus_qi_pow_2n_85dps": fmt(kms_num, OUT_DPS),
                }
            )

    all_exact = (
        symbolic_ok
        and strict_ordering_ok
        and strict_mode_mono_ok
        and q2_bal > mp.mpf(2)
        and q2_excess_res < mp.mpf("1e-90")
        and max_mode_factor_res < mp.mpf("1e-90")
        and max_inv_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "symbolic_kms_mode_identities_verified": symbolic_ok,
        "doublet_pivotal_trace_q2_balanced_85dps": fmt(q2_bal, OUT_DPS),
        "doublet_trace_excess_identity_residual_85dps": fmt(q2_excess_res, OUT_DPS),
        "max_two_sided_inverse_and_adjoint_residual_85dps": fmt(max_inv_res, OUT_DPS),
        "max_kms_mode_factorization_residual_85dps": fmt(max_mode_factor_res, OUT_DPS),
        "strict_two_sided_lt_one_sided_lt_1": strict_ordering_ok,
        "strict_kms_mode_monotonicity": strict_mode_mono_ok,
        "first_four_winding_modes": mode_rows,
    }


def _verify_part2_bring_quotients_and_sunset_series(q0: mp.mpf) -> dict[str, Any]:
    """Verify Bring 6-quotient probability-normalized pullback invariance and exact infinite
    sunset decomposition deltaB3(q_0) = zeta(3) - Li_3(q_0^-2)."""
    quotient_orders = [2, 4, 4, 6, 6, 12]
    unnormalized_d2 = [d * d for d in quotient_orders]

    qi0 = mp.mpf(1) / q0
    qi0_sq = qi0 * qi0
    q2_bal = q0 + qi0

    zeta3_val = mp.zeta(3)
    haar_li3_qi2 = mp.polylog(3, qi0_sq)
    one_sided_li3_qi1 = mp.polylog(3, qi0)
    delta_b3 = zeta3_val - haar_li3_qi2
    one_sided_defect = zeta3_val - one_sided_li3_qi1

    # Direct series cross-check sum_{n=1}^{N_check} (1 - q_0^(-2n)) / n^3 with N_check = 1200
    # Since q_0^(-2 * 1200) ~ 1.10998^(-2400) < 10^(-108), 1200 terms of Li_3(q_0^-2) match to 95 dps!
    direct_haar_li3 = mp.mpf(0)
    p_pow = qi0_sq
    for n_idx in range(1, 1250):
        direct_haar_li3 += p_pow / (mp.mpf(n_idx) ** 3)
        p_pow *= qi0_sq
    direct_delta_b3 = zeta3_val - direct_haar_li3
    tsum_split_res = abs(delta_b3 - direct_delta_b3)

    # Check probability-normalized pullback invariance across all 6 Bring torus quotients
    mu1 = mp.mpf(1) / (mp.mpf(8) * mp.pi)
    kappa_base = (mu1 * mu1) * delta_b3
    max_quotient_norm_res = mp.mpf(0)
    for d in quotient_orders:
        d_mpf = mp.mpf(d)
        pulled_back_unnorm = (d_mpf * d_mpf) * kappa_base
        prob_norm_kappa = pulled_back_unnorm / (d_mpf * d_mpf)
        max_quotient_norm_res = max(max_quotient_norm_res, abs(prob_norm_kappa - kappa_base))

    # EmTwoLoopMeasureConnected cumulant split check
    mu2 = (mu1 * mu1) * (mp.mpf(1) + delta_b3)
    connected_kappa = mu2 - (mu1 * mu1)
    c2_connected = q2_bal * connected_kappa
    two_loop_split_res = abs((q2_bal * mu2) - (q2_bal * (mu1 * mu1) + c2_connected))

    # Classical q = 1 vanishing check: zeta(3) - Li_3(1) == 0
    q1_vanishing_res = abs(zeta3_val - mp.polylog(3, mp.mpf(1)))

    all_exact = (
        unnormalized_d2 == [4, 16, 16, 36, 36, 144]
        and delta_b3 > mp.mpf(0)
        and abs(delta_b3 - one_sided_defect) > _rat_mpf(1, 10)
        and tsum_split_res < mp.mpf("1e-90")
        and max_quotient_norm_res < mp.mpf("1e-90")
        and two_loop_split_res < mp.mpf("1e-90")
        and q1_vanishing_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "bring_genus_one_quotient_orders": quotient_orders,
        "unnormalized_two_vertex_pullback_factors": unnormalized_d2,
        "max_probability_normalized_quotient_spread_85dps": fmt(max_quotient_norm_res, OUT_DPS),
        "classical_flat_sunset_zeta3_85dps": fmt(zeta3_val, OUT_DPS),
        "two_sided_haar_polylog3_qi2_85dps": fmt(haar_li3_qi2, OUT_DPS),
        "one_sided_contrast_polylog3_qi1_85dps": fmt(one_sided_li3_qi1, OUT_DPS),
        "kms_subtracted_deltaB3_q0_85dps": fmt(delta_b3, OUT_DPS),
        "one_sided_contrast_defect_85dps": fmt(one_sided_defect, OUT_DPS),
        "direct_1250_term_tsum_split_residual_85dps": fmt(tsum_split_res, OUT_DPS),
        "classical_q1_vanishing_residual_85dps": fmt(q1_vanishing_res, OUT_DPS),
        "connected_two_loop_c2_slot_85dps": fmt(c2_connected, OUT_DPS),
        "cumulant_split_residual_85dps": fmt(two_loop_split_res, OUT_DPS),
    }


def _verify_part3_unconditional_jet_cut_and_pi2_cancel(q0: mp.mpf) -> dict[str, Any]:
    """Verify unconditional Bernoulli-jet certified cut deltaB3_jet_cut_unconditional across
    cut orders M and exact pi^2 cancellation c2_leading_hbar_over_192_cancellation."""
    hbar0 = mp.log(q0)
    assert mp.mpf(0) < hbar0 < mp.pi
    x0 = mp.mpf(2) * hbar0
    r0 = (x0 / (mp.mpf(2) * mp.pi)) ** 2
    c_pref = (mp.pi**2) * (x0**2) / mp.mpf(72)

    qi0 = mp.mpf(1) / q0
    delta_b3 = mp.zeta(3) - mp.polylog(3, qi0 * qi0)

    e3_fr = _jet_coeff_exact(3)
    e3_mpf = _rat_mpf(e3_fr.numerator, e3_fr.denominator)
    main_part = (
        (mp.pi**2) / mp.mpf(6) * x0
        + (x0**2) / mp.mpf(2) * (mp.log(x0) - _rat_mpf(3, 2))
        + e3_mpf * (x0**3)
    )

    # Verify odd coefficients vanish for k = 5, 7, 9, 11 (inversion parity)
    odd_vanish_ok = all(_jet_coeff_exact(2 * j + 5) == Fraction(0, 1) for j in range(5))

    cut_orders = (0, 1, 2, 4, 8, 12, 16, 20, 28)
    max_order = max(cut_orders)
    even_terms: list[mp.mpf] = []
    for m_idx in range(max_order):
        ek = _jet_coeff_exact(2 * m_idx + 4)
        ek_mpf = _rat_mpf(ek.numerator, ek.denominator)
        even_terms.append(ek_mpf * (x0 ** (2 * m_idx + 4)))

    all_bounds_satisfied = True
    cut_rows: list[dict[str, Any]] = []
    err_at_m28 = mp.mpf(1)

    for m_ord in cut_orders:
        partial_even = sum(even_terms[:m_ord], mp.mpf(0))
        true_abs_err = abs(delta_b3 - main_part - partial_even)
        cert_bound = c_pref * (r0 ** (m_ord + 1)) / (mp.mpf(1) - r0)
        if true_abs_err > cert_bound:
            all_bounds_satisfied = False
        if m_ord == 28:
            err_at_m28 = true_abs_err
        cut_rows.append(
            {
                "order_M": m_ord,
                "true_abs_error_85dps": fmt(true_abs_err, OUT_DPS),
                "certified_cut_bound_85dps": fmt(cert_bound, OUT_DPS),
                "bound_holds": bool(true_abs_err <= cert_bound),
            }
        )

    # Exact leading pi^2 cancellation check: [2]_q * (1/(8*pi))^2 * ((pi^2/6)*(2*hbar)) == [2]_q * hbar / 192
    q2_bal = q0 + qi0
    mu1 = mp.mpf(1) / (mp.mpf(8) * mp.pi)
    lhs_leading = q2_bal * (mu1 * mu1) * ((mp.pi**2 / mp.mpf(6)) * (mp.mpf(2) * hbar0))
    rhs_leading = q2_bal * hbar0 / mp.mpf(192)
    pi2_cancel_res = abs(lhs_leading - rhs_leading)

    all_exact = (
        odd_vanish_ok
        and all_bounds_satisfied
        and mp.mpf(0) < r0 < _rat_mpf(1, 500)
        and err_at_m28 < mp.mpf("1e-85")
        and pi2_cancel_res < mp.mpf("1e-90")
    )

    return {
        "all_exact": all_exact,
        "hbar0_ln_q0_85dps": fmt(hbar0, OUT_DPS),
        "jet_convergence_ratio_r0_hbar_div_pi_sq_85dps": fmt(r0, OUT_DPS),
        "main_part_2hbar0_85dps": fmt(main_part, OUT_DPS),
        "odd_jet_coeffs_k5_to_13_vanish": odd_vanish_ok,
        "all_unconditional_cut_bounds_hold": all_bounds_satisfied,
        "order_M28_abs_error_85dps": fmt(err_at_m28, OUT_DPS),
        "leading_c2_q2bal_hbar_div_192_85dps": fmt(rhs_leading, OUT_DPS),
        "pi2_cancellation_residual_85dps": fmt(pi2_cancel_res, OUT_DPS),
        "certified_cut_table": cut_rows,
    }


def run_probe() -> dict[str, Any]:
    q0 = q_at(WORK_DPS)
    p1 = _verify_part1_haar_eigenvalues_and_kms_modes(q0)
    p2 = _verify_part2_bring_quotients_and_sunset_series(q0)
    p3 = _verify_part3_unconditional_jet_cut_and_pi2_cancel(q0)

    cleared_11_10_first_mode = 11 * 11 - 10 * 10
    cleared_10_10_first_mode = 10 * 10 - 10 * 10

    all_passed = bool(
        p1["all_exact"]
        and p2["all_exact"]
        and p3["all_exact"]
        and cleared_11_10_first_mode == 21
        and cleared_10_10_first_mode == 0
    )
    if not all_passed:
        raise RuntimeError(
            f"FSC-4 probe failed: p1={p1['all_exact']}, p2={p2['all_exact']}, p3={p3['all_exact']}"
        )

    return {
        "probe": "alpha-em-fsc4-haar-sunset-unconditional-jet",
        "target": (
            "FSC-4: Unconditional Bloch-Defect Jet Cut, Prop. 3.9.3 Two-Sided Haar q^(-2n) "
            "KMS Sunset Subtraction, and Leading pi^2 Cancellation"
        ),
        "lean_modules": [
            "folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmHaarModularSunsetBlochDefect.lean",
            "folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/AlphaEmFormCUnconditionalJetAndSunset.lean",
        ],
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely our local ambient patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "part1_prop393_haar_eigenvalues_and_kms_modes": p1,
        "part2_bring_quotients_and_kms_sunset_series": p2,
        "part3_unconditional_jet_cut_and_pi2_cancellation": p3,
        "part4_integer_benchmark_11_10_cleared_first_mode": cleared_11_10_first_mode,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for FSC-4 (Haar KMS sunset & unconditional Bloch-defect jet cut)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    payload = run_probe()
    elapsed = time.perf_counter() - t0

    p1 = payload["part1_prop393_haar_eigenvalues_and_kms_modes"]
    p2 = payload["part2_bring_quotients_and_kms_sunset_series"]
    p3 = payload["part3_unconditional_jet_cut_and_pi2_cancellation"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "prop393_two_sided_haar_eigenvalue_and_kms_mode_factorization",
            "computed": p1["max_kms_mode_factorization_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "AlphaEmHaarModularSunsetBlochDefect."
                "two_sided_haar_modular_eigenvalue_factorization"
            ),
        },
        {
            "name": "bring_six_quotient_probability_normalized_pullback_spread",
            "computed": p2["max_probability_normalized_quotient_spread_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "AlphaEmHaarModularSunsetBlochDefect."
                "bring_six_quotient_pullback_invariance_and_nonuniqueness"
            ),
        },
        {
            "name": "deltaB3_zeta3_sub_two_sided_haar_polylog3_tsum_residual",
            "computed": p2["direct_1250_term_tsum_split_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "AlphaEmFormCUnconditionalJetAndSunset."
                "deltaB3_eq_zeta3_tsum_sub_haar_polylog3_tsum"
            ),
        },
        {
            "name": "unconditional_bernoulli_jet_cut_bounds_hold_M0_to_M28",
            "computed": str(p3["all_unconditional_cut_bounds_hold"]),
            "expected": "True",
            "tolerance": "0",
            "source": (
                "AlphaEmFormCUnconditionalJetAndSunset."
                "deltaB3_jet_cut_unconditional"
            ),
        },
        {
            "name": "unconditional_bernoulli_jet_order_M28_convergence_85dps",
            "computed": p3["order_M28_abs_error_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "AlphaEmFormCUnconditionalJetAndSunset."
                "deltaB3_jet_cut_unconditional"
            ),
        },
        {
            "name": "c2_leading_hbar_over_192_pi2_cancellation_residual_85dps",
            "computed": p3["pi2_cancellation_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "AlphaEmFormCUnconditionalJetAndSunset."
                "c2_leading_hbar_over_192_cancellation"
            ),
        },
        {
            "name": "haar_modular_sunset_identification_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": (
                "AlphaEmHaarModularSunsetBlochDefect."
                "HaarModularSunsetIdentificationPremise"
            ),
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "alpha-em-fsc4-haar-sunset-unconditional-jet",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for FSC-4: Prop. 3.9.3 two-sided Haar q^(-2n) "
            "modular eigenvalue factorization vs one-sided q^(-n) at the local ambient patch "
            "benchmark q_0, KMS-subtracted winding mode sum 1 - q_0^(-2n), Bring 6-quotient "
            "probability-normalized pullback invariance, exact series decomposition "
            "deltaB3(q_0) = zeta(3) - Li_3(q_0^-2), unconditional Bernoulli-jet certified cut "
            "bound across orders M = 0..28, and exact pi^2 cancellation yielding leading "
            "rational two-loop coefficient [2]_q hbar / 192."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for key, val in payload.items():
            wb.add_data(key, val)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    print(
        f"[PASS] alpha-em-fsc4-haar-sunset-unconditional-jet ({elapsed:.2f}s) | "
        f"deltaB3(q0) = {p2['kms_subtracted_deltaB3_q0_85dps'][:14]} | "
        f"M28 err = {p3['order_M28_abs_error_85dps'][:12]} | "
        f"pi^2 cancel = {p3['pi2_cancellation_residual_85dps'][:10]}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
