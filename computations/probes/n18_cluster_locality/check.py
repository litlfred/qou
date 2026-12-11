"""Exact check C1 of PREREGISTRATION.md (issue #12692).

Whole-word slot additivity on two pieces holds exactly when Z(xy) Z(1) = Z(x) Z(y), with
Z(x) = prod_{m<M} (1 + x q^-(2m+1)). Fractions only; no float, no measured value.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement

Q = F(11, 10)
M = 20
PTS = [F(1, 10), F(1, 4), F(1, 2), F(3, 4), F(9, 10)]


def Z(x):
    z = F(1)
    for m in range(M):
        z *= 1 + x / Q ** (2 * m + 1)
    return z


def main():
    ok = 0
    pairs = list(combinations_with_replacement(PTS, 2))
    for x, y in pairs:
        lhs, rhs = Z(x * y) * Z(F(1)), Z(x) * Z(y)
        holds = lhs > rhs
        ok += holds
        print(f"x={x} y={y}  Z(xy)Z(1)/(Z(x)Z(y)) - 1 = {float(lhs / rhs - 1):.6e}  C1={'PASS' if holds else 'FAIL'}")
    print(f"C1: {ok}/{len(pairs)} pairs strict, exact")
    return 0 if ok == len(pairs) else 1


if __name__ == "__main__":
    raise SystemExit(main())
