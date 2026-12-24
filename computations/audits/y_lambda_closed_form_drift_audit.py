#!/usr/bin/env python3
"""Drift check: the cached Markov weights y_λ(q₀) against the proved closed form.

Lean (PR #15917, `QOU.Core.WenzlWeightsAreYLambda`) proves, at convention D
z_D = q³/(q²+1):

  * two-row shapes (a, b):  y_(a,b) = [a − b + 1]_q / [2]_q^(a+b)
    (`ocneanuWeight_twoRow_eq_yw`; the closed form is
    `TwoRowBratteliWeights.twoRow_weight_eq_y`);
  * three or more rows:     y_λ = 0
    (`ocneanuWeight_conventionD_eq_zero_of_three_rows`).

Here [m]_q = (q^m − q^−m)/(q − q^−1). About 95 compute scripts read
`computations/y-lambda-at-q0.witness.json` instead of recomputing the weights.
This audit fails if that cache drifts from the closed form, or if its q₀ drifts
from the live proton pin.

Exact arithmetic: the closed form is a rational function of q and the cache's
q_0 is a decimal string, so everything is a `fractions.Fraction`; no float64. Two-row entries
must agree to the cache's own stated precision (relative error below
10^−(precision_dps − 3)); three-row entries must be exactly zero.

Usage:
  python3 computations/audits/y_lambda_closed_form_drift_audit.py           # report
  python3 computations/audits/y_lambda_closed_form_drift_audit.py --check   # exit 1 on drift
  python3 computations/audits/y_lambda_closed_form_drift_audit.py --selftest
"""
from __future__ import annotations

import copy
import json
import sys
from pathlib import Path

from fractions import Fraction

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / "computations" / "y-lambda-at-q0.witness.json"


def qint(q: Fraction, m: int) -> Fraction:
    """[m]_q = (q^m − q^−m)/(q − q^−1)."""
    qi = 1 / q
    return (q ** m - qi ** m) / (q - qi)


def dec(x: Fraction, digits: int) -> str:
    """A Fraction as a decimal string with `digits` significant digits (display and fixtures)."""
    if x == 0:
        return "0"
    sign = "-" if x < 0 else ""
    x = abs(x)
    e = len(str(x.numerator)) - len(str(x.denominator))
    if Fraction(10) ** e > x:
        e -= 1
    m = x / Fraction(10) ** e  # 1 <= m < 10
    digits_int = (m.numerator * 10 ** (digits - 1)) // m.denominator
    s = str(digits_int)
    return f"{sign}{s[0]}.{s[1:]}e{e}"


def closed_form(q: Fraction, partition: list[int]) -> Fraction:
    """The proved value of y_λ at z_D: [a−b+1]_q/[2]_q^n on ≤ 2 rows, 0 otherwise."""
    parts = [p for p in partition if p > 0]
    if len(parts) >= 3:
        return Fraction(0)
    a = parts[0] if parts else 0
    b = parts[1] if len(parts) > 1 else 0
    n = a + b
    return qint(q, a - b + 1) / qint(q, 2) ** n


def partition_count(n: int) -> int:
    """Number of partitions of n (to check the cache is complete)."""
    p = [1] + [0] * n
    for k in range(1, n + 1):
        for j in range(k, n + 1):
            p[j] += p[j - k]
    return p[n]


def live_q0() -> str | None:
    """The live proton pin, if qou_substrate is importable; else None."""
    sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
    try:
        from qou_substrate.constants import Q_50_DIGIT_STR  # type: ignore
    except Exception:
        return None
    return Q_50_DIGIT_STR


def audit(witness: dict) -> dict:
    params = witness["parameters"]
    q = Fraction(params["q_0"])
    dps = int(params["precision_dps"])
    tol = Fraction(1, 10 ** (dps - 3))
    failures: list[str] = []
    worst = Fraction(0)
    n_two = n_three = 0
    by_n = witness["data"]["by_n"]
    for n_str, entries in by_n.items():
        n = int(n_str)
        if len(entries) != partition_count(n):
            failures.append(f"n={n}: {len(entries)} entries, expected {partition_count(n)}")
        for e in entries:
            lam = e["partition"]
            if sum(lam) != n:
                failures.append(f"n={n}: partition {lam} does not sum to n")
                continue
            cached = Fraction(e["y_at_q0_50dps"])
            want = closed_form(q, lam)
            if len([p for p in lam if p > 0]) >= 3:
                n_three += 1
                if cached != 0:
                    failures.append(f"{lam}: three-row weight must be exactly 0, cache has {e['y_at_q0_50dps']}")
            else:
                n_two += 1
                rel = abs(cached - want) / abs(want)
                worst = max(worst, rel)
                if rel > tol:
                    failures.append(f"{lam}: cache {dec(cached, 20)} vs closed form "
                                    f"{dec(want, 20)} (rel {dec(rel, 5)})")
    q_live = live_q0()
    pin_ok = None
    if q_live is not None:
        k = min(len(q_live), len(params["q_0"]), 50)
        pin_ok = q_live[:k] == params["q_0"][:k]
        if not pin_ok:
            failures.append(f"cache q_0 {params['q_0'][:k]} differs from live proton pin {q_live[:k]}")
    return {
        "two_row": n_two, "three_row": n_three, "worst_rel": worst, "tol": tol,
        "pin_checked": q_live is not None, "pin_ok": pin_ok, "failures": failures,
    }


def selftest() -> int:
    q = Fraction("1.1")
    good = {"parameters": {"q_0": "1.1", "precision_dps": 50},
            "data": {"by_n": {"3": [
                {"partition": [3], "y_at_q0_50dps": dec(closed_form(q, [3]), 55)},
                {"partition": [2, 1], "y_at_q0_50dps": dec(closed_form(q, [2, 1]), 55)},
                {"partition": [1, 1, 1], "y_at_q0_50dps": "0"}]}}}
    bad_two = copy.deepcopy(good)
    bad_two["data"]["by_n"]["3"][1]["y_at_q0_50dps"] = dec(closed_form(q, [2, 1]) * (1 + Fraction(1, 10 ** 30)), 55)
    bad_three = copy.deepcopy(good)
    bad_three["data"]["by_n"]["3"][2]["y_at_q0_50dps"] = "1e-60"
    missing = copy.deepcopy(good)
    missing["data"]["by_n"]["3"].pop()
    ok = True
    for name, w, expect_fail in [("good", good, False), ("bad_two", bad_two, True),
                                 ("bad_three", bad_three, True), ("missing", missing, True)]:
        r = audit(w)
        r["failures"] = [f for f in r["failures"] if "proton pin" not in f]
        got = bool(r["failures"])
        print(f"selftest {name}: {'FAIL' if got != expect_fail else 'ok'}")
        ok &= got == expect_fail
    # The closed form sums to 1 over standard-tableau multiplicities at n = 4 (Markov normalisation).
    f = {(4,): 1, (3, 1): 3, (2, 2): 2}
    s = sum(m * closed_form(q, list(lam)) for lam, m in f.items())
    norm_ok = s == 1
    print(f"selftest normalisation n=4: {'ok' if norm_ok else 'FAIL'}")
    return 0 if ok and norm_ok else 1


def main(argv: list[str]) -> int:
    if "--selftest" in argv:
        return selftest()
    r = audit(json.loads(CACHE.read_text()))
    print(f"y_lambda closed-form drift: {r['two_row']} two-row entries, worst rel error "
          f"{dec(r['worst_rel'], 4)} (tolerance {dec(r['tol'], 2)}); "
          f"{r['three_row']} three-row entries checked exactly 0")
    if r["pin_checked"]:
        print(f"q_0 vs live proton pin: {'match' if r['pin_ok'] else 'MISMATCH'}")
    else:
        print("q_0 vs live proton pin: not checked (qou_substrate not importable)")
    for f in r["failures"]:
        print(f"  DRIFT: {f}")
    if r["failures"]:
        print("Fix at the producer (computations/y_lambda_at_q0_cache.py); never edit the cache by hand.")
    return 1 if (r["failures"] and "--check" in argv) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
