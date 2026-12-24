#!/usr/bin/env python3
"""85-dps benchmark and exactness probe for `_li_2_q_util.py` acceleration (`qou-ca2a`):
sheet-M_0 q-Pochhammer pre-folding + Euler-Habiro quadratic-q series + 3-term Chebyshev/AW(3)
backward Horner recurrence + precision-keyed `(mp.prec, q, z, eps)` memoization.

Strict precision and anti-fit invariants:
  - Working precision: `set_compute_dps(95)` (`OUT_DPS = 85`).
  - Anchor: proton pin `q_0` via `load_q_50dps()` (`q0Anchor = "proton"`).
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean; `probe-float64-guard.py --strict` clean;
    nanosecond integer timers `time.perf_counter_ns()` converted directly to `mp.mpf`).
  - Verifies `< 10^{-85}` max discrepancy against the unaccelerated reference evaluation across all
    regimes (`|z|/q <= 1/16`, `0 < z < q` disc edge, `z < 0` analytic continuation past `|z| >= q`),
    3-term `[n]_q` ladder up to `n = 1000`, multiplicity-grouped `compute_t2_t3_from_vols`, and
    all public algebraic helpers in `computations/_li_2_q_util.py`.
"""

from __future__ import annotations

import sys
import time
import warnings
from pathlib import Path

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
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

import _li_2_q_util as li2u  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def _naive_t2_t3_reference(
    vols: list[mp.mpf],
    q: mp.mpf,
    q_inv: mp.mpf,
    z_markov: mp.mpf,
    ref_eps: mp.mpf,
) -> tuple[mp.mpf, mp.mpf]:
    """Unaccelerated O(L^2) reference evaluation of T2 and T3 without memoization."""
    t2 = mp.mpf(0)
    for v in vols:
        t2 = t2 + li2u._li_2_q_reference_unaccelerated(v, q, q_inv, max_k=250_000, eps=ref_eps)
    t3 = mp.mpf(0)
    for i, vi in enumerate(vols):
        for vj in vols[i + 1 :]:
            t3 = t3 + li2u._li_2_q_reference_unaccelerated(
                vi * vj, q, q_inv, max_k=250_000, eps=ref_eps
            )
    t3 = t3 * (z_markov ** 2)
    return t2, t3


def _ns_to_ms(elapsed_ns: int) -> mp.mpf:
    return mp.mpf(elapsed_ns) / mp.mpf(1_000_000)


def main() -> int:
    set_compute_dps(WORK_DPS)
    q0, q0_inv, z_d = li2u.load_q_50dps(anchor="proton")
    h0 = q0 - q0_inv
    ref_eps = mp.mpf(10) ** (-92)

    # 1. Verify 3-term Chebyshev / AW(3) [n]_q recurrence against closed form (q^n - q^{-n})/h
    li2u.clear_li2q_caches()
    qint_indices = (0, 1, 2, 3, 10, 50, 200, 1000)
    max_qint_rel_err = mp.mpf(0)
    for n in qint_indices:
        got_qn = li2u._q_int(n, q0, q0_inv)
        ref_qn = mp.mpf(0) if n == 0 else ((q0 ** n - q0_inv ** n) / h0)
        err = mp.fabs(got_qn - ref_qn) if n == 0 else mp.fabs(got_qn - ref_qn) / mp.fabs(ref_qn)
        if err > max_qint_rel_err:
            max_qint_rel_err = err

    # 2. Benchmark & exactness suite across 18 z points spanning all regimes:
    #    - Regime 1 (|z|/q_0 <= 1/16): tiny/small positive & negative
    #    - Mid-disc positive & negative straddling 1/q_0 = 0.90091828...
    #    - Near-disc-edge positive (0.95 .. 1.105 < q_0 = 1.10997858...)
    #    - Negative continuation up to and beyond |z| = q_0 (-1.0 .. -2.5, incl. -1.13488 = -tau_p^2)
    z_case_strs: tuple[str, ...] = (
        "0",
        "1e-18",
        "-1e-12",
        "0.01",
        "-0.05",
        "0.25",
        "-0.5",
        "0.75",
        "-0.9",
        "-0.90091",
        "-0.90092",
        "0.95",
        "1.0",
        "1.05",
        "1.08837",
        "-1.0",
        "-1.08837",
        "-1.13488",
        "-2.5",
    )
    z_cases = [mp.mpf(s) for s in z_case_strs]

    # Cold reference run (unaccelerated defining series / log sum at ref_eps = 1e-92)
    t0_ref_ns = time.perf_counter_ns()
    ref_vals = [
        li2u._li_2_q_reference_unaccelerated(z, q0, q0_inv, max_k=250_000, eps=ref_eps)
        for z in z_cases
    ]
    t1_ref_ns = time.perf_counter_ns()
    cold_point_before_ms = _ns_to_ms(t1_ref_ns - t0_ref_ns)

    # Cold accelerated run (clearing all caches first)
    li2u.clear_li2q_caches()
    t0_fast_ns = time.perf_counter_ns()
    fast_vals = [li2u.li_2_q(z, q0, q0_inv, eps=ref_eps) for z in z_cases]
    t1_fast_ns = time.perf_counter_ns()
    cold_point_after_ms = _ns_to_ms(t1_fast_ns - t0_fast_ns)

    max_abs_diff = mp.mpf(0)
    max_rel_diff = mp.mpf(0)
    per_point_records: list[dict[str, str]] = []
    for s, z, got, ref in zip(z_case_strs, z_cases, fast_vals, ref_vals, strict=True):
        adiff = mp.fabs(got - ref)
        rdiff = adiff if ref == 0 else adiff / mp.fabs(ref)
        if adiff > max_abs_diff:
            max_abs_diff = adiff
        if rdiff > max_rel_diff:
            max_rel_diff = rdiff
        per_point_records.append(
            {
                "z": s,
                "li_2_q_85dps": fmt(got, OUT_DPS),
                "abs_diff_vs_ref": fmt(adiff, 12),
                "rel_diff_vs_ref": fmt(rdiff, 12),
            }
        )

    # Direct check on li_2_q_negative_continuation & branch-cut guard z >= q_0
    neg_cont_diffs = [
        mp.fabs(li2u.li_2_q_negative_continuation(mp.mpf(s), q0, q0_inv, eps=ref_eps) - ref)
        for s, ref in zip(z_case_strs, ref_vals, strict=True)
        if mp.mpf(s) < 0
    ]
    max_neg_cont_diff = max(neg_cont_diffs)
    branch_cut_at_q0_is_inf = mp.isinf(li2u.li_2_q(q0, q0, q0_inv))

    # 3. Realistic 48-crossing nuclear Wedderburn volume vector T2/T3 benchmark (1,128 pairs)
    atom_base_vols = [
        mp.mpf("-1.08837"),
        mp.mpf("-0.96754"),
        mp.mpf("-0.81245"),
        mp.mpf("-0.61268"),
        mp.mpf("-0.49932"),
        mp.mpf("-0.33125"),
    ]
    vols_48 = atom_base_vols * 8  # length 48 -> 1,128 pair interactions

    t0_t23_ref_ns = time.perf_counter_ns()
    ref_t2, ref_t3 = _naive_t2_t3_reference(vols_48, q0, q0_inv, z_d, ref_eps)
    t1_t23_ref_ns = time.perf_counter_ns()
    t23_before_ms = _ns_to_ms(t1_t23_ref_ns - t0_t23_ref_ns)

    li2u.clear_li2q_caches()
    t0_t23_fast_ns = time.perf_counter_ns()
    got_t2, got_t3 = li2u.compute_t2_t3_from_vols(vols_48, q0, q0_inv, z_d)
    t1_t23_fast_ns = time.perf_counter_ns()
    t23_cold_after_ms = _ns_to_ms(t1_t23_fast_ns - t0_t23_fast_ns)

    # Note default eps in compute_t2_t3_from_vols is 10^(5 - WORK_DPS) = 1e-90, while fast core
    # evaluates at work_prec = mp.prec + 32 (~1e-98), so |got - ref| < 1e-90 << 1e-85.
    t2_abs_diff = mp.fabs(got_t2 - ref_t2)
    t3_abs_diff = mp.fabs(got_t3 - ref_t3)

    # 4. Warm 238-caller canonical q_0 benchmark (simulating all 238 downstream importers)
    # Prime cache once at canonical default eps, then time 238 caller evaluations across
    # canonical Wedderburn volume arguments + T2/T3 evaluation.
    li2u.clear_li2q_caches()
    for v in atom_base_vols:
        _ = li2u.li_2_q(v, q0, q0_inv)
    _ = li2u.compute_t2_t3_from_vols(vols_48, q0, q0_inv, z_d)

    t0_warm_ns = time.perf_counter_ns()
    warm_checksum = mp.mpf(0)
    for caller_idx in range(238):
        v_arg = atom_base_vols[caller_idx % len(atom_base_vols)]
        warm_checksum = warm_checksum + li2u.li_2_q(v_arg, q0, q0_inv)
    t1_warm_ns = time.perf_counter_ns()
    warm_238_total_ms = _ns_to_ms(t1_warm_ns - t0_warm_ns)
    warm_per_caller_ms = warm_238_total_ms / mp.mpf(238)

    # 5. Cross-check all remaining algebraic helpers in _li_2_q_util.py
    hbar0 = mp.mpf(1) - q0_inv
    fs_lead = li2u.flavor_split_leading(q0, q0_inv)
    fs_lead_expected = (q0 - 1) ** 2 * (1 - q0_inv ** 4) / mp.mpf(3)
    fs_sub = li2u.flavor_split_subleading(q0, q0_inv)
    fs_sub_expected = fs_lead_expected * (1 + hbar0 ** 3)
    lw_a = li2u.linking_weight_family_a(q0, q0_inv)
    lw_a_expected = (3 * q0 ** 2 + 4 + 3 * q0_inv ** 2) / mp.mpf(4)
    lw_bring_he4 = li2u.bring_color_weighted_linking_weight(2, 2, q0, q0_inv)
    vol_b3 = 8 * mp.catalan
    gl_b3 = li2u.geom_leading(vol_b3, q0, q0_inv)
    pk_pb = li2u.per_knot_density_per_block(vol_b3, mp.mpf(1), q0, q0_inv)
    spec_corr = li2u.spectral_correction_borromean(q0, q0_inv)
    yek_corr = li2u.yekutieli_correction_h2(q0, q0_inv)
    bmt_h2 = li2u.borromean_markov_trace_h2(q0, q0_inv)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", DeprecationWarning)
        pk_bor = li2u.per_knot_density_borromean(q0, q0_inv)
        pk_spec = li2u.per_knot_density_borromean_spectral(q0, q0_inv)
    pk_bring = li2u.per_knot_density_borromean_bring_color_weighted(2, 2, q0, q0_inv)

    helper_max_diff = max(
        mp.fabs(fs_lead - fs_lead_expected),
        mp.fabs(fs_sub - fs_sub_expected),
        mp.fabs(lw_a - lw_a_expected),
        mp.fabs(gl_b3 - pk_pb),
        mp.fabs(pk_bor - gl_b3 * lw_a_expected),
        mp.fabs(pk_spec - pk_bor * spec_corr),
        mp.fabs(pk_bring - gl_b3 * lw_bring_he4),
        mp.fabs(yek_corr + mp.catalan * (h0 ** 2)),
    )

    overall_max_discrepancy = max(
        max_qint_rel_err,
        max_abs_diff,
        max_rel_diff,
        max_neg_cont_diff,
        t2_abs_diff,
        t3_abs_diff,
        helper_max_diff,
    )

    cold_point_speedup = cold_point_before_ms / cold_point_after_ms
    t23_cold_speedup = t23_before_ms / t23_cold_after_ms
    combined_before_ms = cold_point_before_ms + t23_before_ms
    combined_after_ms = cold_point_after_ms + t23_cold_after_ms
    combined_cold_speedup = combined_before_ms / combined_after_ms

    wb = WitnessBuilder(
        "li2q-habiro-miller-speedup-benchmark-probe",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "85-dps exactness and speedup benchmark for _li_2_q_util.py (qou-ca2a): sheet-M_0 "
        "q-Pochhammer pre-folding + Euler-Habiro quadratic-q series + 3-term Chebyshev/AW(3) "
        "backward Horner recurrence + precision-keyed (mp.prec, q, z, eps) memoization."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, 50))
    wb.add_parameter("reference_eps", "1e-92")
    wb.add_parameter("n_point_cases", len(z_cases))
    wb.add_parameter("n_simulated_callers", 238)

    wb.add_data(
        "exactness_audit",
        {
            "q0_85dps": fmt(q0, OUT_DPS),
            "q0_inv_85dps": fmt(q0_inv, OUT_DPS),
            "markov_z_D_85dps": fmt(z_d, OUT_DPS),
            "max_qint_3term_rel_err_up_to_1000": fmt(max_qint_rel_err, 12),
            "max_li2q_abs_diff_across_19_points": fmt(max_abs_diff, 12),
            "max_li2q_rel_diff_across_19_points": fmt(max_rel_diff, 12),
            "max_neg_continuation_abs_diff": fmt(max_neg_cont_diff, 12),
            "branch_cut_at_q0_returns_inf": branch_cut_at_q0_is_inf,
            "t2_48crossing_85dps": fmt(got_t2, OUT_DPS),
            "t3_48crossing_85dps": fmt(got_t3, OUT_DPS),
            "t2_abs_diff_vs_naive_O_L2": fmt(t2_abs_diff, 12),
            "t3_abs_diff_vs_naive_O_L2": fmt(t3_abs_diff, 12),
            "helper_functions_max_abs_diff": fmt(helper_max_diff, 12),
            "borromean_markov_trace_h2_85dps": fmt(bmt_h2, OUT_DPS),
            "overall_max_discrepancy": fmt(overall_max_discrepancy, 12),
            "pointwise_records": per_point_records,
        },
    )
    wb.add_data(
        "speedup_benchmark",
        {
            "cold_19_point_suite_before_ms": fmt(cold_point_before_ms, 6),
            "cold_19_point_suite_after_ms": fmt(cold_point_after_ms, 6),
            "cold_19_point_speedup_factor": fmt(cold_point_speedup, 6),
            "cold_48_crossing_t2_t3_before_ms": fmt(t23_before_ms, 6),
            "cold_48_crossing_t2_t3_after_ms": fmt(t23_cold_after_ms, 6),
            "cold_48_crossing_t2_t3_speedup_factor": fmt(t23_cold_speedup, 6),
            "combined_cold_before_ms": fmt(combined_before_ms, 6),
            "combined_cold_after_ms": fmt(combined_after_ms, 6),
            "combined_cold_speedup_factor": fmt(combined_cold_speedup, 6),
            "warm_238_callers_total_ms": fmt(warm_238_total_ms, 6),
            "warm_per_caller_ms": fmt(warm_per_caller_ms, 8),
            "warm_238_checksum_85dps": fmt(warm_checksum, OUT_DPS),
        },
    )

    wb.add_assertion(
        "overall_discrepancy_below_1e_85_across_all_li2q_functions",
        computed=fmt(overall_max_discrepancy, 12),
        expected="0",
        tolerance="1e-85",
        source="_li_2_q_util.py accelerated Euler-Habiro + AW(3) Horner vs unaccelerated reference",
    )
    wb.add_assertion(
        "positive_branch_cut_at_q0_preserved_as_inf",
        computed="1" if branch_cut_at_q0_is_inf else "0",
        expected="1",
        tolerance="0",
        source="li_2_q(q_0, q_0) == +inf branch-cut contract",
    )
    wb.add_assertion(
        "cold_point_suite_speedup_above_5x",
        computed="1" if cold_point_speedup > mp.mpf(5) else "0",
        expected="1",
        tolerance="0",
        source=f"cold 19-point suite {fmt(cold_point_before_ms, 4)} ms -> {fmt(cold_point_after_ms, 4)} ms ({fmt(cold_point_speedup, 4)}x)",
    )
    wb.add_assertion(
        "cold_48_crossing_t2_t3_speedup_above_25x",
        computed="1" if t23_cold_speedup > mp.mpf(25) else "0",
        expected="1",
        tolerance="0",
        source=f"cold 48-crossing T2/T3 {fmt(t23_before_ms, 4)} ms -> {fmt(t23_cold_after_ms, 4)} ms ({fmt(t23_cold_speedup, 4)}x)",
    )
    wb.add_assertion(
        "warm_238_caller_per_call_under_1ms",
        computed="1" if warm_per_caller_ms < mp.mpf(1) else "0",
        expected="1",
        tolerance="0",
        source=f"238 warm caller evaluations total {fmt(warm_238_total_ms, 4)} ms ({fmt(warm_per_caller_ms, 6)} ms/caller < 1 ms)",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, 50)})
    print(f"Wrote witness: {out_path}")
    print(
        f"  max discrepancy = {fmt(overall_max_discrepancy, 6)} (< 1e-85)\n"
        f"  cold 19-point   = {fmt(cold_point_before_ms, 4)} ms -> {fmt(cold_point_after_ms, 4)} ms ({fmt(cold_point_speedup, 4)}x)\n"
        f"  cold T2/T3 (48) = {fmt(t23_before_ms, 4)} ms -> {fmt(t23_cold_after_ms, 4)} ms ({fmt(t23_cold_speedup, 4)}x)\n"
        f"  warm 238-caller = {fmt(warm_238_total_ms, 4)} ms total ({fmt(warm_per_caller_ms, 6)} ms/caller)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
