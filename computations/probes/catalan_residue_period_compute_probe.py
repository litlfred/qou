#!/usr/bin/env python3
"""Catalan Constant-Term Period Residue & Binary-Splitting Benchmark Probe.

Evaluates pi and Vol(4_1) = 2 * Cl_2(pi / 3) via the unified sixth-root
Eisenstein-chord (x = 1/2) Catalan constant-term kernel:

    (n + 1) * C_n = binom(2n, n) = CT_z(z^{-n} (1 + z)^{2n}),
    C_n           = CT_z(z^{-n} (1 - z) (1 + z)^{2n}),

giving the exact weight-1 / weight-2 pair:

    pi       = 3 * sum_{n >= 0} ((n + 1) * C_n) / (16^n * (2n + 1)^1),
    Vol(4_1) = 2 * sum_{n >= 0} ((n + 1) * C_n) / (16^n * (2n + 1)^2),

together with:
  1. Honest comparison against the x = 1 series 2 * sum ((n + 1) * C_n) / (4^n * (2n + 1)),
     whose terms satisfy binom(2n, n) / 4^n >= 1 / (2n + 1) and therefore converge only
     algebraically at O(N^{-1/2}) instead of exponentially at O(4^{-N}).
  2. Pure-integer binary-splitting evaluation of both weight-1 (pi) and weight-2 (Vol(4_1))
     Catalan constant-term series at 85 dps and 250 dps, cross-checked against mpmath's
     mp.pi and 2 * mp.clsin(2, mp.pi / 3) as well as the constructive rational StagedCut
     tail bounds formalized in QOU/Core/CatalanConstantTermPeriodResidues.lean.
  3. Comparison against Kashaev's cyclotomic state sum (2 * pi / N) * ln J_N(4_1), whose
     truncation error is O(ln N / N) over Q(zeta_N)^+ (degree phi(N)/2), vs exponential
     O(4^{-N} / N^2) over pure Q (degree 1) for the Catalan constant-term StagedCut.

Strict discipline: zero float64, zero math module, pure integer binary splitting + mpmath
arbitrary precision (>= 85 dps and >= 260 dps).
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import argparse
import json
import os
import sys
import time
from pathlib import Path

from mpmath import mp

_HERE = Path(__file__).resolve()
_CANDIDATE_ROOT = _HERE.parents[2]
if (_CANDIDATE_ROOT / "tools" / "qou-substrate" / "python").is_dir():
    REPO_ROOT = _CANDIDATE_ROOT
else:
    REPO_ROOT = Path("/Users/litlfred/space_cats/qou-wt/ws4-mathlib-infra")

for extra in (REPO_ROOT / "tools" / "qou-substrate" / "python", REPO_ROOT / "computations"):
    if str(extra) not in sys.path:
        sys.path.insert(0, str(extra))

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def binary_split_catalan_chord(a: int, b: int, weight: int) -> tuple[int, int, int, int]:
    """Pure-integer binary splitting on [a, b) for sum_{n=0}^{N-1} u_n / (2n + 1)^weight.

    Here u_0 = 1 and u_{n+1} / u_n = (2n + 1) / (8 * (n + 1)), certified by the
    Zeilberger Laurent coboundary (n + 1) * binom(2n + 2, n + 1) = 2 * (2n + 1) * binom(2n, n)
    divided by 16.

    Returns (P, Q, D, S) in Z^4 such that:
        S / (Q * D) = sum_{n=a}^{b-1} (1 / (2n + 1)^weight) * prod_{k=a}^{n-1} (p(k) / q(k)).
    """
    if b - a == 1:
        p_a = 2 * a + 1
        q_a = 8 * (a + 1)
        d_a = (2 * a + 1) ** weight
        return (p_a, q_a, d_a, q_a)
    mid = (a + b) // 2
    p_l, q_l, d_l, s_l = binary_split_catalan_chord(a, mid, weight)
    p_r, q_r, d_r, s_r = binary_split_catalan_chord(mid, b, weight)
    return (
        p_l * p_r,
        q_l * q_r,
        d_l * d_r,
        s_l * q_r * d_r + p_l * d_l * s_r,
    )


def eval_catalan_chord_mp(num_terms: int, weight: int, prefactor: int) -> mp.mpf:
    """Evaluate prefactor * sum_{n=0}^{num_terms - 1} ((n + 1) C_n) / (16^n (2n + 1)^weight)."""
    _, q_tot, d_tot, s_tot = binary_split_catalan_chord(0, num_terms, weight)
    return mp.mpf(prefactor * s_tot) / (mp.mpf(q_tot) * mp.mpf(d_tot))


def staged_cut_width_bound_mp(n_max: int, weight: int) -> mp.mpf:
    """Exact constructive StagedCut width bound formalized in Lean at stage N = n_max.

    Here S_N sums indices 0 <= n <= N (so num_terms = N + 1):
      - weight 1 (pi):       width_N = 4 / (4^{N+1} * (2N + 3))
      - weight 2 (Vol(4_1)): width_N = 8 / (3 * 4^{N+1} * (2N + 3)^2)
    """
    four_pow = mp.mpf(4) ** (n_max + 1)
    odd_next = mp.mpf(2 * n_max + 3)
    if weight == 1:
        return mp.mpf(4) / (four_pow * odd_next)
    if weight == 2:
        return mp.mpf(8) / (mp.mpf(3) * four_pow * (odd_next ** 2))
    raise ValueError(f"Unsupported weight: {weight}")


def eval_slow_x1_pi_mp(n_max: int) -> mp.mpf:
    """Evaluate Newton's x = 1 Catalan series 2 * sum_{n=0}^{n_max} binom(2n, n) / (4^n (2n + 1))."""
    binom_num = 1
    four_pow = 1
    acc = mp.mpf(0)
    for n in range(n_max + 1):
        acc += mp.mpf(2 * binom_num) / mp.mpf(four_pow * (2 * n + 1))
        binom_num = (binom_num * 2 * (2 * n + 1)) // (n + 1)
        four_pow *= 4
    return acc


def eval_kashaev_4_1_mp(level_n: int) -> mp.mpf:
    """Evaluate (2 * pi / N) * ln J_N(4_1) at cyclotomic root q = exp(2 * pi * i / N)."""
    theta = (mp.mpf(2) * mp.pi) / mp.mpf(level_n)
    prod_term = mp.mpf(1)
    total = mp.mpf(1)
    for k in range(1, level_n):
        factor = mp.mpf(4) * (mp.sin((mp.mpf(k) * theta) / mp.mpf(2)) ** 2)
        prod_term *= factor
        total += prod_term
    return (mp.mpf(2) * mp.pi / mp.mpf(level_n)) * mp.log(total)


def verify_constant_term_identities(max_n: int = 12) -> dict[str, object]:
    """Verify combinatorial Laurent constant-term and Zeilberger coboundary identities."""
    all_ok = True
    rows = []
    for n in range(max_n + 1):
        # Expand (1 + z)^{2n} coefficients
        coeffs = [1]
        for _ in range(2 * n):
            nxt = [0] * (len(coeffs) + 1)
            for idx, val in enumerate(coeffs):
                nxt[idx] += val
                nxt[idx + 1] += val
            coeffs = nxt
        ct_balanced = coeffs[n]
        ct_shifted = coeffs[n - 1] if n >= 1 else 0
        ct_catalan = ct_balanced - ct_shifted
        binom_2n_n = coeffs[n]
        ok_n = (ct_balanced == binom_2n_n) and ((n + 1) * ct_catalan == binom_2n_n)
        all_ok = all_ok and ok_n
        if n <= 6:
            rows.append(
                {
                    "n": n,
                    "central_binom": binom_2n_n,
                    "catalan_ct": ct_catalan,
                    "np1_times_catalan": (n + 1) * ct_catalan,
                }
            )
    return {"verified_through_n": max_n, "all_identities_hold": all_ok, "sample_rows": rows}


def run_benchmark() -> dict[str, object]:
    set_compute_dps(260)
    mp.dps = 260

    pi_ref = +mp.pi
    vol41_ref = mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))

    ct_check = verify_constant_term_identities(14)

    # Stage table comparing N = 10, 30, 67 (40 dps), 133 (80 dps), 415 (250 dps)
    stage_rows = []
    for n_stage in (10, 30, 67, 133, 415):
        t0 = time.perf_counter_ns()
        pi_approx = eval_catalan_chord_mp(n_stage + 1, weight=1, prefactor=3)
        t1 = time.perf_counter_ns()
        vol_approx = eval_catalan_chord_mp(n_stage + 1, weight=2, prefactor=2)
        t2 = time.perf_counter_ns()

        pi_err = abs(pi_ref - pi_approx)
        vol_err = abs(vol41_ref - vol_approx)
        pi_bound = staged_cut_width_bound_mp(n_stage, weight=1)
        vol_bound = staged_cut_width_bound_mp(n_stage, weight=2)

        assert pi_approx <= pi_ref <= pi_approx + pi_bound, f"pi StagedCut bracket violated at N={n_stage}"
        assert vol_approx <= vol41_ref <= vol_approx + vol_bound, (
            f"Vol(4_1) StagedCut bracket violated at N={n_stage}"
        )

        row: dict[str, object] = {
            "stage_N": n_stage,
            "num_terms": n_stage + 1,
            "pi_abs_err": fmt(pi_err, 12),
            "pi_staged_cut_width": fmt(pi_bound, 12),
            "pi_time_us": (t1 - t0) // 1000,
            "vol41_abs_err": fmt(vol_err, 12),
            "vol41_staged_cut_width": fmt(vol_bound, 12),
            "vol41_time_us": (t2 - t1) // 1000,
        }
        if n_stage <= 133:
            pi_x1 = eval_slow_x1_pi_mp(n_stage)
            row["pi_slow_x1_abs_err"] = fmt(abs(pi_ref - pi_x1), 12)
            kashaev_est = eval_kashaev_4_1_mp(max(n_stage, 5))
            row["kashaev_4_1_abs_err_at_same_N"] = fmt(abs(vol41_ref - kashaev_est), 12)
        stage_rows.append(row)

    # Dedicated 85-dps timing vs 250-dps timing
    set_compute_dps(90)
    mp.dps = 90
    t_pi85_0 = time.perf_counter_ns()
    pi_85 = eval_catalan_chord_mp(142, weight=1, prefactor=3)
    t_pi85_1 = time.perf_counter_ns()
    vol_85 = eval_catalan_chord_mp(142, weight=2, prefactor=2)
    t_vol85_1 = time.perf_counter_ns()

    set_compute_dps(260)
    mp.dps = 260
    pi_85_err = abs(pi_ref - pi_85)
    vol_85_err = abs(vol41_ref - vol_85)

    t_pi250_0 = time.perf_counter_ns()
    pi_250 = eval_catalan_chord_mp(416, weight=1, prefactor=3)
    t_pi250_1 = time.perf_counter_ns()
    vol_250 = eval_catalan_chord_mp(416, weight=2, prefactor=2)
    t_vol250_1 = time.perf_counter_ns()

    pi_250_err = abs(pi_ref - pi_250)
    vol_250_err = abs(vol41_ref - vol_250)

    return {
        "constant_term_identities": ct_check,
        "pi_ref_85dps": fmt(pi_ref, 85),
        "vol41_ref_85dps": fmt(vol41_ref, 85),
        "benchmark_85dps_N141": {
            "pi_abs_err": fmt(pi_85_err, 12),
            "pi_time_us": (t_pi85_1 - t_pi85_0) // 1000,
            "vol41_abs_err": fmt(vol_85_err, 12),
            "vol41_time_us": (t_vol85_1 - t_pi85_1) // 1000,
        },
        "benchmark_250dps_N415": {
            "pi_abs_err": fmt(pi_250_err, 12),
            "pi_time_us": (t_pi250_1 - t_pi250_0) // 1000,
            "vol41_abs_err": fmt(vol_250_err, 12),
            "vol41_time_us": (t_vol250_1 - t_pi250_1) // 1000,
        },
        "stage_comparison": stage_rows,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write-witness",
        action="store_true",
        help="Write stamped .witness.json next to this script.",
    )
    args = parser.parse_args()

    results = run_benchmark()
    # The checks below compare against 1e-85 / 1e-250, so they are built at
    # the benchmark's 260 dps. run_benchmark() already leaves mp.dps there;
    # state it here so the bound does not depend on that side effect.
    set_compute_dps(260)
    checks = {
        "constant_term_identities_through_n14": bool(
            results["constant_term_identities"]["all_identities_hold"]
        ),
        "pi_85dps_err_below_1e_85": mp.mpf(results["benchmark_85dps_N141"]["pi_abs_err"])
        < mp.mpf("1e-85"),
        "vol41_85dps_err_below_1e_85": mp.mpf(results["benchmark_85dps_N141"]["vol41_abs_err"])
        < mp.mpf("1e-85"),
        "pi_250dps_err_below_1e_250": mp.mpf(results["benchmark_250dps_N415"]["pi_abs_err"])
        < mp.mpf("1e-250"),
        "vol41_250dps_err_below_1e_250": mp.mpf(results["benchmark_250dps_N415"]["vol41_abs_err"])
        < mp.mpf("1e-250"),
    }
    assert all(checks.values()), f"Failed checks: {checks}"
    results["checks"] = checks

    if args.write_witness:
        witness = {
            "schema": "probe-witness/v1",
            "probe": "catalan_residue_period_compute_probe",
            "source": (
                "QOU/Core/CatalanConstantTermPeriodResidues.lean: unified x = 1/2 Eisenstein-chord "
                "Catalan constant-term kernel ((n+1) C_n) / 16^n for pi (weight 1) and Vol(4_1) (weight 2)"
            ),
            "scriptFile": os.path.basename(__file__),
            **results,
        }
        WitnessBuilder.stamp_staleness_metadata(
            witness, script_path=str(_HERE), engine=None, q0_anchor=False
        )
        out_path = _HERE.with_name("catalan_residue_period_compute_probe.witness.json")
        atomic_write_json(out_path, witness, indent=2, ensure_ascii=True)

    print(json.dumps(results, indent=2, default=_mpf_strict_json_default))
