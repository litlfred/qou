#!/usr/bin/env python3
"""Exact test: is the log part of each 1S truncation nonzero? (preregistered 2026-12-19,
docs/audits/hydrogen-spectral-algebra/2026-12-19-k0-transcendence-preregistration.md)

bLog n is the coefficient of ln r_n, r_n = (2n+4)/(n+1), in I_{n+2} (Lean: I1S_log_form).
Lambda_N = sum_{n<N} bLog n ln r_n = sum_p c_p(N) ln p. Logs of distinct primes are
linearly independent over Q, so Lambda_N != 0 iff some c_p(N) != 0. Fractions only.
"""
from __future__ import annotations

import json
from collections import defaultdict
from fractions import Fraction
from math import comb
from pathlib import Path

from sympy import factorint

N_MAX = 200


def b_log(n: int) -> Fraction:
    a = Fraction(n + 1, n + 3)
    return (n + 2) * sum(comb(3, j) * a * (a - 1) * (-a) ** (2 * n + 1 + j) for j in range(4))


def main() -> None:
    coeff: dict[int, Fraction] = defaultdict(Fraction)
    zero_levels = []
    rows = []
    for n in range(N_MAX):
        b = b_log(n)
        for p, e in factorint(2 * n + 4).items():
            coeff[p] += b * e
        for p, e in factorint(n + 1).items():
            coeff[p] -= b * e
        nonzero = [p for p, c in coeff.items() if c != 0]
        if not nonzero:
            zero_levels.append(n + 1)
        if n < 5:
            rows.append({"N": n + 1, "bLog": str(b),
                         "c_p": {str(p): str(c) for p, c in sorted(coeff.items()) if c != 0}})
    out = {
        "N_range": [1, N_MAX],
        "levels_with_zero_log_part": zero_levels,
        "verdict": "Lambda_N != 0 for every N in range" if not zero_levels else "cancellation found",
        "first_levels": rows,
        "scope": "(a): finite check only, nothing about N -> infinity or k0",
    }
    path = Path(__file__).with_name("bethe_log_truncation_log_part.json")
    path.write_text(json.dumps(out, indent=1) + "\n")
    print(json.dumps({k: out[k] for k in ("N_range", "levels_with_zero_log_part", "verdict")}))
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
