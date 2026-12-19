#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string.
"""Family z_N of Markov parameters and the colour singlet weight (see PREREGISTRATION.md). Exact, no float."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tetra_stokes_pairing"))
from tetra_stokes_pairing_probe import partitions, dim, y, q  # reuse the verified weight formula
from fractions import Fraction
from math import factorial


def zN(N):
    return q ** (2 * N - 1) * (q * q - 1) / (q ** (2 * N) - 1)


def main():
    ok = {}
    zD = q ** 3 / (q * q + 1)
    ok["P2 z_2 == z_D"] = zN(2) == zD
    ok["P6 z_2 != z_3"] = zN(2) != zN(3)
    p1 = p3 = p4 = p5 = True
    for A in range(1, 5):
        n = 3 * A
        P = list(partitions(n))
        for N in (2, 3, 4):
            z = zN(N)
            for p in P:
                if (len(p) > N) != (y(p, z) == 0):
                    p1 = False
            if N in (2, 3) and sum(dim(p) * y(p, z) for p in P) != 1:
                p3 = False
        z3 = zN(3)
        if any(y(p, z3) <= 0 for p in P if len(p) <= 3):
            p4 = False
        s = dim((A, A, A)) * y((A, A, A), z3)
        if s <= 0:
            p5 = False
        m3 = sum(dim(p) * y(p, z3) for p in P if len(p) == 3)
        print(f"A={A} n={n}: singlet f*y at z_3 = {float(s):.6g}; Markov mass on exactly 3 rows at z_3 = {float(m3):.6g}; "
              f"singlet share of 3-row mass = {float(s / m3):.6g}; 3/4 = 0.75 (port-cap ratio, reported only)")
        print(f"      mass on <=2 rows at z_3 = {float(sum(dim(p) * y(p, z3) for p in P if len(p) <= 2)):.6g} "
              f"(at z_D this is 1)")
    ok["P1 zero iff > N rows (N=2,3,4)"] = p1
    ok["P3 normalisation z_2,z_3"] = p3
    ok["P4 positive on <=3 rows at z_3"] = p4
    ok["P5 singlet positive at z_3"] = p5
    for k, v in ok.items():
        print(("HELD  " if v else "FAILED"), k)
    return 0 if all(ok.values()) else 1


if __name__ == "__main__":
    raise SystemExit(main())
