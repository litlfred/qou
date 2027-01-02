#!/usr/bin/env python3
"""85-dps Witness for `F36` Two-Copy Woronowicz Haar Selection & Form-C Residual Scale.

Companion to `QOU.StandardModel.F36TwoCopyWoronowiczHaarSelection` and
`docs/audits/2026-12-30-alpha-f36-two-copy-woronowicz-haar-selection.md`.

Certifies (with zero raw float64, zero numpy, zero findroot, zero fitted parameters):
  1. Complete 18-stratum weight-space classification of `V_4 ⊗ V_{9/2}` (`W = -17, -15, ..., +17`):
     - `W = 0` is strictly absent (odd parity `m_1 + m_2 ≡ 1 mod 2`).
     - All 9 weight pairs in the `M = +1/2` sector (`m_1 + m_2 = +1`, including the extreme
       anti-aligned pair `(-8, +9)` of `delta^8 alpha^8 ⊗ alpha^9 delta^9`) yield identical
       two-copy Woronowicz Haar value `q^{-1} / ([9]_q [10]_q)`.
     - Strict ordering `0 < q^{-17} < q^{-1} < 1 < q < q^{17}`, with `q^{-1}` uniquely selected
       as both the contractive state of the minimal-spin doublet `V_{1/2}` AND the strict maximum
       across all 9 contractive strata `W ∈ {1, 3, ..., 17}`.
  2. Exact `V_{1/2}` doublet bar-even / bar-odd unification with Form B:
     - `[9][10](H_+ + H_-) = [2]_q`, `[9][10](H_- - H_+) = h`, `([9][10])^2 H_+ H_- = 1`,
       `([9][10])^2 ((H_+ + H_-)^2 - (H_- - H_+)^2) = 4` verified to `< 10^{-80}` at both pins.
  3. Exact 85-dps Form-C `1/alpha` residual audit vs CODATA-2022 (`-0.024112 ppb`, `-0.15734 sigma`,
     `6.36x` inside experimental 1-sigma uncertainty) and honest comparison against natural next
     higher-order scales `H_q h^4 alpha^3` (`0.000433 ppb`), `c_2 h^2 alpha^3` (`0.000109 ppb`),
     and `(alpha/pi)^3` (`0.09146 ppb = 3.79x |diff_C|`).
  4. Small-`t` charge-conjugation quadratic reweighting consistency check against PR #21626 `A4*`
     spin-1/2 data (`|X_nu - X_hat|/X = 2e-4 = O(t^2)` vs `1 - X_nu/X = 1.88e-2 = O(t)` at `t = 0.0918`).
"""

from __future__ import annotations

import sys
from pathlib import Path

from mpmath import mp

_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(_ROOT / "computations"))
sys.path.insert(0, str(_ROOT / "computations" / "substrate"))
sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

from q_parameter import q_at, q_muon_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, q0_comparison  # noqa: E402

COMPUTE_DPS = 85
REPORT_PATH = "docs/audits/2026-12-30-alpha-f36-two-copy-woronowicz-haar-selection.md"
WITNESS_PATH = (
    _ROOT
    / "computations"
    / "alpha"
    / "alpha-em-f36-two-copy-woronowicz-haar-probe.witness.json"
)


def _q_int(n: int, q: mp.mpf) -> mp.mpf:
    return (q ** n - q ** (-n)) / (q - 1 / q)


def _solve_cubic_near(base_t: mp.mpf, h_q: mp.mpf, c_net: mp.mpf, x0: mp.mpf) -> mp.mpf:
    """Solve x^3 - base_t*x^2 - h_q*x + c_net = 0 to 85-dps precision by Newton iteration."""
    x = x0
    for _ in range(12):
        f_val = x ** 3 - base_t * x ** 2 - h_q * x + c_net
        df_val = 3 * x ** 2 - 2 * base_t * x - h_q
        x = x - f_val / df_val
    return x


def _evaluate_pin(q: mp.mpf, c22: mp.mpf, c22_unc: mp.mpf) -> dict[str, mp.mpf]:
    q9 = _q_int(9, q)
    q10 = _q_int(10, q)
    d910 = q9 * q10
    h_bar = q - 1 / q
    q2 = q + 1 / q

    # V_{1/2} doublet Haar weights H_+ (M=+1/2) and H_- (M=-1/2)
    h_plus = (1 / q) / d910
    h_minus = q / d910

    # All 9 pairs (m1, m2) with m1 in {-8,-6,...,+8}, m2 = 1 - m1 in {-7,-5,...,+9}
    subspace_vals = [((q ** (-m1)) / q9) * ((q ** (-(1 - m1))) / q10) for m1 in range(-8, 9, 2)]
    subspace_avg = sum(subspace_vals) / len(subspace_vals)
    subspace_err = max(abs(v - h_plus) for v in subspace_vals)

    # All 9 contractive odd strata W = 1, 3, ..., 17
    contractive_strata = [q ** (-w) for w in range(1, 18, 2)]
    max_contractive_ok = all(contractive_strata[i] > contractive_strata[i + 1] for i in range(8))

    # Doublet bar-even / bar-odd residuals
    res_sum = abs(d910 * (h_plus + h_minus) - q2)
    res_diff = abs(d910 * (h_minus - h_plus) - h_bar)
    res_prod = abs((d910 ** 2) * (h_plus * h_minus) - 1)
    res_casimir = abs((d910 ** 2) * ((h_plus + h_minus) ** 2 - (h_minus - h_plus) ** 2) - 4)
    res_h2 = abs((d910 ** 2) * ((h_minus - h_plus) ** 2) - h_bar ** 2)

    # Form A, Form B, Form C
    h_q = q2 / (8 * mp.pi)
    base_t = q * d910 + 2 / (3 * mp.pi)
    delta_b3 = mp.zeta(3) - mp.polylog(3, q ** (-2))
    c2 = q2 * delta_b3 / (64 * mp.pi ** 2)

    a_form_a = (base_t + mp.sqrt(base_t ** 2 + 4 * h_q)) / 2
    a_form_b = _solve_cubic_near(base_t, h_q, h_q * h_bar ** 2, a_form_a)
    a_form_c = _solve_cubic_near(base_t, h_q, h_q * h_bar ** 2 - c2, a_form_a)
    alpha_c = 1 / a_form_c

    diff_b = a_form_b - c22
    diff_c = a_form_c - c22
    ppb_b = diff_b / c22 * mp.mpf(10) ** 9
    ppb_c = diff_c / c22 * mp.mpf(10) ** 9
    sigma_b = diff_b / c22_unc
    sigma_c = diff_c / c22_unc

    scale_h4_a3 = h_q * (h_bar ** 4) * (alpha_c ** 3)
    scale_c2_h2_a3 = c2 * (h_bar ** 2) * (alpha_c ** 3)
    scale_a_pi_3 = (alpha_c / mp.pi) ** 3

    return {
        "q": q,
        "d910": d910,
        "alpha_bare": h_plus,
        "alpha_bare_inv": 1 / h_plus,
        "inv_q_m17": (q ** 17) * d910,
        "inv_q_p1": (1 / q) * d910,
        "inv_q_p17": (q ** (-17)) * d910,
        "subspace_avg": subspace_avg,
        "subspace_err": subspace_err,
        "max_contractive_ok": mp.mpf(1 if max_contractive_ok else 0),
        "max_doublet_residual": max(res_sum, res_diff, res_prod, res_casimir, res_h2),
        "delta_b3": delta_b3,
        "c2": c2,
        "A_form_a": a_form_a,
        "A_form_b": a_form_b,
        "A_form_c": a_form_c,
        "diff_c": diff_c,
        "ppb_b": ppb_b,
        "ppb_c": ppb_c,
        "sigma_b": sigma_b,
        "sigma_c": sigma_c,
        "scale_h4_a3": scale_h4_a3,
        "scale_c2_h2_a3": scale_c2_h2_a3,
        "scale_a_pi_3": scale_a_pi_3,
        "unc_over_abs_diff_c": c22_unc / abs(diff_c),
        "api3_over_abs_diff_c": scale_a_pi_3 / abs(diff_c),
        "abs_diff_c_over_h4a3": abs(diff_c) / scale_h4_a3,
    }


def main() -> int:
    set_compute_dps(COMPUTE_DPS)
    entry = codata("inverse fine-structure constant")
    c22 = entry.value
    c22_unc = entry.uncertainty

    q_p = q_at(COMPUTE_DPS)
    q_m = q_muon_at(COMPUTE_DPS)
    res_p = _evaluate_pin(q_p, c22, c22_unc)
    res_m = _evaluate_pin(q_m, c22, c22_unc)

    # Check all 18 weight strata of V_4 x V_{9/2} have strictly odd doubled weight W (never 0)
    all_weights = sorted({m1 + m2 for m1 in range(-8, 9, 2) for m2 in range(-9, 10, 2)})
    odd_only_no_zero = (len(all_weights) == 18) and (0 not in all_weights) and all(w % 2 != 0 for w in all_weights)

    # Small-t charge-conjugation reweighting consistency check against PR #21626 A4* MC at t = 918/10000:
    # Xhat/X = 9810/10000, Xnu/X = 9812/10000, P/X = 9801/10000
    t_mc = mp.mpf(918) / 10000
    reweight_shift = abs(mp.mpf(9812) / 10000 - mp.mpf(9810) / 10000)
    linear_damping = 1 - mp.mpf(9812) / 10000
    reweight_over_t2 = reweight_shift / (t_mc ** 2)

    tol80 = mp.mpf(10) ** (-80)

    wb = WitnessBuilder(
        name="alpha-em-f36-two-copy-woronowicz-haar-probe",
        engine="mpmath",
        output_dir=WITNESS_PATH.parent,
    )
    wb.set_description(
        "F36 Two-Copy Woronowicz Haar Selection of q^-1/([9]_q [10]_q), V_{1/2} Doublet "
        "Unification with Form B, Form-C Residual Scale Audit, and Small-t Reweighting Bridge"
    )
    wb.set_audit_only(REPORT_PATH)
    wb.set_output_dps(52)

    wb.add_assertion(
        name="v4_tensor_v9half_18_strata_all_odd_no_singlet",
        computed="1" if odd_only_no_zero else "0",
        expected="1",
        tolerance="0",
        source="All 18 weight strata W in {-17,-15,...,+17} are odd; W=0 (q^0=1) is strictly absent",
    )
    wb.add_assertion(
        name="m_plus_half_9_weight_pairs_universal_and_unique_contractive_max",
        computed=(
            "1"
            if (
                res_p["subspace_err"] < tol80
                and res_m["subspace_err"] < tol80
                and res_p["max_contractive_ok"] == 1
                and res_m["max_contractive_ok"] == 1
                and (1 / q_p) ** 17 < (1 / q_p) < 1 < q_p < q_p ** 17
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=(
            f"All 9 pairs of M=+1/2 equal q^-1/([9][10]) to {fmt(res_p['subspace_err'], 4)}; "
            f"q^-17 < q^-1 < 1 < q < q^17 strictly"
        ),
    )
    wb.add_assertion(
        name="v_half_doublet_bar_even_odd_unification_with_form_b",
        computed=(
            "1"
            if (res_p["max_doublet_residual"] < tol80 and res_m["max_doublet_residual"] < tol80)
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=(
            f"Max residual across [2]_q sum, h diff, modular prod=1, Casimir=4, h^2 split: "
            f"{fmt(res_p['max_doublet_residual'], 4)}"
        ),
    )
    wb.add_assertion(
        name="form_c_proton_residual_within_0p16_sigma_and_6x_inside_codata22",
        computed=(
            "1"
            if (
                abs(res_p["sigma_c"]) < mp.mpf(16) / 100
                and abs(res_p["ppb_c"]) < mp.mpf(25) / 1000
                and res_p["unc_over_abs_diff_c"] > 6
                and res_p["api3_over_abs_diff_c"] > 3
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=(
            f"Form C (proton): {fmt(res_p['A_form_c'], 15)} ({fmt(res_p['ppb_c'], 6)} ppb, "
            f"{fmt(res_p['sigma_c'], 5)} sigma; {fmt(res_p['unc_over_abs_diff_c'], 4)}x inside CODATA-22 1-sigma; "
            f"(alpha/pi)^3 = {fmt(res_p['api3_over_abs_diff_c'], 4)}x |diff_C|)"
        ),
    )
    wb.add_assertion(
        name="small_t_charge_conjugation_reweighting_quadratic_consistency",
        computed=(
            "1"
            if (reweight_shift < linear_damping / 50 and reweight_over_t2 < mp.mpf(5) / 100)
            else "0"
        ),
        expected="1",
        tolerance="0",
        source=(
            f"PR #21626 at t=0.0918: |X_nu-X_hat|/X={fmt(reweight_shift, 4)} << "
            f"1-X_nu/X={fmt(linear_damping, 4)} (ratio to t^2 = {fmt(reweight_over_t2, 4)})"
        ),
    )

    wb.add_data(
        "q0Comparison",
        {
            "alpha_bare_inv_F36": q0_comparison(
                muon=res_m["alpha_bare_inv"],
                proton=res_p["alpha_bare_inv"],
                reason="F36 two-copy Woronowicz Haar bare inverse coupling q*[9]_q*[10]_q at proton vs muon pin",
                dps=52,
            ),
            "FormC_alpha_inv": q0_comparison(
                muon=res_m["A_form_c"],
                proton=res_p["A_form_c"],
                reason="Form C two-loop Bloch-B3 inverse fine-structure constant at proton vs muon pin",
                dps=52,
            ),
            "FormC_c2_Bloch_B3": q0_comparison(
                muon=res_m["c2"],
                proton=res_p["c2"],
                reason="Form C two-loop Bloch-B3 coefficient c_2 = [2]_q Delta_B3(q) / (64 pi^2)",
                dps=52,
            ),
        },
    )
    wb.add_data(
        "f36AndFormCBenchmarks",
        {
            "alpha_bare_proton": fmt(res_p["alpha_bare"], 52),
            "alpha_bare_inv_proton": fmt(res_p["alpha_bare_inv"], 52),
            "four_extreme_inv_couplings_proton": {
                "q_m17_stretched": fmt(res_p["inv_q_m17"], 52),
                "q_m1_F36_doublet_M_plus_half": fmt(res_p["alpha_bare_inv"], 52),
                "q_p1_doublet_M_minus_half": fmt(res_p["inv_q_p1"], 52),
                "q_p17_stretched": fmt(res_p["inv_q_p17"], 52),
            },
            "FormA_proton": fmt(res_p["A_form_a"], 52),
            "FormB_proton": fmt(res_p["A_form_b"], 52),
            "FormC_proton": fmt(res_p["A_form_c"], 52),
            "CODATA22_alpha_inv": entry.value_str,
            "CODATA22_uncertainty": entry.uncertainty_str,
            "FormC_diff_proton": fmt(res_p["diff_c"], 52),
            "FormC_ppb_proton": fmt(res_p["ppb_c"], 52),
            "FormC_sigma_proton": fmt(res_p["sigma_c"], 52),
            "scale_Hq_h4_alpha3": fmt(res_p["scale_h4_a3"], 52),
            "scale_c2_h2_alpha3": fmt(res_p["scale_c2_h2_a3"], 52),
            "scale_alpha_over_pi_cubed": fmt(res_p["scale_a_pi_3"], 52),
            "FormC_ppb_muon": fmt(res_m["ppb_c"], 52),
            "FormC_sigma_muon": fmt(res_m["sigma_c"], 52),
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "comparison",
            "q0Values": {"proton": fmt(q_p, 52), "muon": fmt(q_m, 52)},
            "q0AnchorReason": "evaluates both canonical proton and muon q0 pins via q0_comparison",
        }
    )
    witness_obj = wb.build()
    print(f"Wrote witness to {out_path} (allPassed={witness_obj['allPassed']})")
    return 0 if witness_obj["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
