#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string.
"""Shape census and colour-singlet weight of the Markov pairing (see PREREGISTRATION.md). Exact, no float."""
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from fractions import Fraction
from math import factorial

Q = Fraction(Q_50_DIGIT_STR)   # proton pin (decimal string taken as exact rational)
q = Q
ZS = {"z_D": q**3 / (q**2 + 1), "z=q": q, "z=1": Fraction(1)}


def partitions(n, mx=None):
    mx = n if mx is None else mx
    if n == 0:
        yield ()
        return
    for k in range(min(n, mx), 0, -1):
        for p in partitions(n - k, k):
            yield (k,) + p


def hooks(s):
    cols = [sum(1 for r in s if r > j) for j in range(s[0])] if s else []
    return [(s[i] - j - 1) + (cols[j] - i - 1) + 1 for i in range(len(s)) for j in range(s[i])]


def dim(s):
    n = sum(s)
    h = 1
    for x in hooks(s):
        h *= x
    return factorial(n) // h


def y(s, z):
    num = Fraction(1)
    den = Fraction(1)
    for i, r in enumerate(s):
        for j in range(r):
            num *= q ** (2 * i) * (q * q - 1 - q * z) + q ** (2 * j + 1) * z
    for h in hooks(s):
        den *= q ** (2 * h) - 1
    return num / den


def main():
    print("S1/S2 shape census (exact)")
    for A in range(1, 5):
        n = 3 * A
        P = list(partitions(n))
        plan_tot = Fraction(sum(dim(p) ** 2 for p in P), factorial(n))
        plan3 = Fraction(sum(dim(p) ** 2 for p in P if len(p) >= 3), factorial(n))
        print(f"A={A} n={n} shapes={len(P)} classical Plancherel mass on >=3 rows = {float(plan3):.6f} (total {plan_tot})")
        for name, z in ZS.items():
            norm = sum(dim(p) * y(p, z) for p in P)
            zero = sum(1 for p in P if y(p, z) == 0)
            m3 = sum(dim(p) * y(p, z) for p in P if len(p) >= 3)
            print(f"  {name}: sum f*y = {norm} (==1: {norm == 1}); shapes y=0: {zero}/{len(P)}; Markov mass on >=3 rows = {float(m3):.6g}")
    print("S3 colour-singlet rectangle (A,A,A): f*y")
    val = {}
    for A in range(1, 5):
        s = (A, A, A)
        for name, z in ZS.items():
            val[(A, name)] = dim(s) * y(s, z)
            print(f"  A={A} {name}: f*y = {float(val[(A, name)]):.10g}  (zero: {val[(A, name)] == 0})")
    print("S4 ladder ratios f*y(A+1)/f*y(A) vs rho")
    rho = ((q + 1 / q) * (q**2 + 1 + q**-2) / (q**3 + q + q**-1 + q**-3)) ** Fraction(1, 2) if False else None
    q2 = q + 1 / q
    q3 = q**2 + 1 + q**-2
    q4 = q**3 + q + q**-1 + q**-3
    rho2 = q2 * q3 / q4
    print(f"  rho^2 = [2][3]/[4] = {float(rho2):.10g}; rho = {float(rho2) ** 0.5:.10g} (display only)")
    for name in ZS:
        for A in (1, 2, 3):
            a, b = val[(A, name)], val[(A + 1, name)]
            if a == 0:
                print(f"  {name} A={A}->{A+1}: undefined (0 -> {float(b):.6g})")
            else:
                r = b / a
                print(f"  {name} A={A}->{A+1}: ratio {float(r):.8g}; ratio^2/rho^2 = {float(r*r/rho2):.6g}")


main()
