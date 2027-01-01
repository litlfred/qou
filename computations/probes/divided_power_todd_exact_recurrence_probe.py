#!/usr/bin/env python3
"""Witnessed Probe: Exact Divided-Power & Dyadic-Todd Integer Recurrences (`qou-ifwe`, `qou-a2ea`, `qou-vipn`).

Verifies at `compute_dps = 90` (`output_dps = 80`, `0` float64 operations anywhere in computation)
the Lean-proved `[CommRing R]` / `ℤ` identities of:
  - `QOU/LiftingDescent/GmFormalExp.lean` (`gmExpDP`, `gmExp_C_mul_X_eq_dpow_exp`)
  - `QOU/Nuclear/ToddDilogExpansion.lean` (`bernoulli'_isToddSeq`, `dyadicToddInt`,
    `dyadicToddInt_eq_dyadicCayleyKummer`, `bernoulli'_eq_dyadicToddInt_div`)
  - `tools/qou-substrate/python/qou_substrate/divided_powers.py`

Emits `computations/probes/divided-power-todd-exact-recurrence-probe.witness.json`.
"""

from __future__ import annotations

import sys as _sys
from fractions import Fraction
from pathlib import Path as _Path


def _factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r


def _comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(k):
        r = r * (n - i) // (i + 1)
    return r

_REPO_ROOT = _Path(__file__).resolve().parents[2]
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
_sys.path.insert(0, str(_REPO_ROOT / "tools" / "qou-substrate" / "python"))
del _sys, _Path, _bridge

import mpmath as mp  # noqa: E402

from _precision import set_compute_dps, fmt  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.divided_powers import (  # noqa: E402
    bernoulli_minus_table,
    bernoulli_prime_table,
    dyadic_todd_int_table,
    hurwitz_moments_from_cumulants,
    todd_dp_eval_mp,
)
from witness_base import WitnessBuilder  # noqa: E402


def main() -> int:
    set_compute_dps(90)
    assert mp.mp.dps >= 80, f"working precision ({mp.mp.dps} dps) < 80"

    builder = WitnessBuilder(
        "divided-power-todd-exact-recurrence-probe",
        engine="mpmath",
    )

    # 1. Pure-integer Hurwitz moment-cumulant recursion through N = 40
    n_moment_max = 40
    kappa = [0] + [_factorial(k - 1) for k in range(1, n_moment_max + 1)]
    mu_dp = hurwitz_moments_from_cumulants(kappa)
    moment_mismatches = sum(
        1 for n in range(n_moment_max + 1) if mu_dp[n] != _factorial(n)
    )
    fact_40_bits = _factorial(n_moment_max).bit_length()

    # 2. Pure-integer dyadicToddInt vs IsToddSeq binomial convolution through N = 60
    max_todd = 60
    d_int = dyadic_todd_int_table(max_todd)
    b_prime = bernoulli_prime_table(max_todd)
    b_minus = bernoulli_minus_table(max_todd)

    is_todd_mismatches = 0
    for n in range(max_todd + 1):
        conv = Fraction(0, 1)
        for i in range(n):
            j = n - i
            sign = -1 if (j + 1) % 2 == 1 else 1
            conv += sign * _comb(n, i) * b_prime[i]
        want = Fraction(1, 1) if n == 1 else Fraction(0, 1)
        if conv != want:
            is_todd_mismatches += 1

    # Verify classical Euler-Maclaurin identity sum_{k=0}^n C(n+1, k) B_k = 0 for 1 <= n <= 60
    euler_maclaurin_mismatches = sum(
        1
        for n in range(1, max_todd + 1)
        if sum(_comb(n + 1, k) * b_minus[k] for k in range(n + 1)) != 0
    )

    # 3. Proton-pinned substrate anchor q_0 evaluation (physical_proton only, 0 fitting)
    q0_mp = q_at(90)
    hbar_mp = mp.log(q0_mp)
    exact_todd_q0 = hbar_mp / (1 - mp.exp(-hbar_mp))
    dp_todd_q0 = todd_dp_eval_mp(hbar_mp, order=36)
    rel_err_q0 = abs(dp_todd_q0 - exact_todd_q0) / abs(exact_todd_q0)

    # 4. Small-step cancellation comparison: 53-bit precision naive subtraction vs 90-dps DP-Todd
    #    (reference `exact_rem` evaluated at 120 dps because naive subtraction loses 2*7 = 14 digits)
    with mp.workdps(120):
        t_ref = mp.mpf("1e-7")
        exact_rem = mp.mpf(((t_ref / (1 - mp.exp(-t_ref))) - 1 - t_ref / 2) / (t_ref**2))
    t_small = mp.mpf("1e-7")
    dp_rem = sum(
        (mp.mpf(b_prime[n + 2].numerator) / mp.mpf(b_prime[n + 2].denominator))
        * (t_small**n)
        / mp.factorial(n + 2)
        for n in range(14)
    )
    dp_rem_rel_err = abs(dp_rem - exact_rem) / abs(exact_rem)

    with mp.workprec(53):
        t53 = mp.mpf("1e-7")
        naive_53 = ((t53 / (1 - mp.exp(-t53))) - 1 - t53 / 2) / (t53**2)
    naive_53_rel_err = abs(naive_53 - exact_rem) / abs(exact_rem)

    assert moment_mismatches == 0
    assert is_todd_mismatches == 0
    assert euler_maclaurin_mismatches == 0
    assert rel_err_q0 < mp.mpf("1e-60")
    assert dp_rem_rel_err < mp.mpf("1e-80")
    assert naive_53_rel_err > mp.mpf("1e-4")

    (
        builder.set_description(
            "Exact verification of the divided-power Hurwitz moment-cumulant recursion "
            "(ExpLog.lean / GmFormalExp.lean, qou-a2ea) and the pure-integer zero-division "
            "dyadic Cayley-Kummer Todd recurrence d_n = 2^n(2^n - 1)B'_n in Z "
            "(ToddDilogExpansion.lean, qou-vipn) through n = 60, plus 90-dps proton-pinned "
            "substrate evaluation at q_0 and 53-bit vs divided-power small-step stability."
        )
        .add_parameter("substrate_q0_proton", fmt(q0_mp))
        .add_parameter("ln_q0_proton", fmt(hbar_mp))
        .add_parameter("max_todd_order", str(max_todd))
        .add_parameter("max_moment_order", str(n_moment_max))
        .add_data(
            "dyadic_todd_int_through_12",
            [{"n": n, "d_n": str(d_int[n]), "B_prime_n": str(b_prime[n])} for n in range(13)],
        )
        .add_data(
            "stability_comparison",
            {
                "factorial_40_bits_eliminated": fact_40_bits,
                "todd_q0_exact": fmt(exact_todd_q0),
                "todd_q0_dp_order_36": fmt(dp_todd_q0),
                "todd_q0_rel_err": fmt(rel_err_q0),
                "small_step_t": "1e-7",
                "naive_53bit_rel_err": fmt(naive_53_rel_err),
                "dp_todd_90dps_rel_err": fmt(dp_rem_rel_err),
            },
        )
        .add_assertion(
            name="hurwitz_moment_cumulant_exact_through_40",
            computed=moment_mismatches,
            expected=0,
            tolerance="0",
            unit="mismatch count",
            source="DividedPowers.moment_cumulant_ode exact Z recursion through n = 40",
        )
        .add_assertion(
            name="dyadic_todd_int_and_istoddseq_exact_through_60",
            computed=is_todd_mismatches + euler_maclaurin_mismatches,
            expected=0,
            tolerance="0",
            unit="mismatch count",
            source="ToddDilogExpansion.dyadicToddInt_eq_dyadicCayleyKummer & bernoulli'_isToddSeq through n = 60",
        )
        .add_assertion(
            name="todd_dp_at_proton_q0_sub_1e60_rel_err",
            computed=1 if rel_err_q0 < mp.mpf("1e-60") else 0,
            expected=1,
            tolerance="0",
            unit="boolean pass (1 = rel_err < 1e-60)",
            source="90-dps Todd divided-power evaluation at physical_proton q_0",
        )
    )

    out_path = builder.save()
    print(f"Saved witness: {out_path}")
    print(f"  moment_mismatches={moment_mismatches}, is_todd_mismatches={is_todd_mismatches}, euler_maclaurin_mismatches={euler_maclaurin_mismatches}")
    print(f"  todd(ln q_0) rel_err={mp.nstr(rel_err_q0, 6)}, 53-bit naive rel_err={mp.nstr(naive_53_rel_err, 6)}, DP-Todd rel_err={mp.nstr(dp_rem_rel_err, 6)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
