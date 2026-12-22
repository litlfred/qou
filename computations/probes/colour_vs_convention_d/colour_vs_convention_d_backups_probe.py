#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string.
"""B1-B3 of PREREGISTRATION_BACKUPS.md. Exact, no float. Run with qou_substrate on PYTHONPATH."""
import io, os, sys, contextlib
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tetra_stokes_pairing"))
with contextlib.redirect_stdout(io.StringIO()):
    from tetra_stokes_pairing_probe import partitions, dim, y, q
from fractions import Fraction


def zN(N):
    return q ** (2 * N - 1) * (q * q - 1) / (q ** (2 * N) - 1)


def qn(n):
    return (q ** n - q ** (-n)) / (q - 1 / q)


ok = {}
ok["B1 z_N == q^N/[N], N=2,3,4"] = all(zN(N) == q ** N / qn(N) for N in (2, 3, 4))
b2 = True; b3n = b3p = b3s = True
for A in range(1, 5):
    P = list(partitions(3 * A)); z2, z3 = zN(2), zN(3)
    m3 = sum(dim(p) * y(p, z3) for p in P if len(p) == 3)
    s = dim((A, A, A)) * y((A, A, A), z3)
    if s / m3 == Fraction(3, 4):
        b2 = False
    for w in (Fraction(0), Fraction(1, 3), Fraction(1, 2), Fraction(9, 10), Fraction(1)):
        tot = sum(dim(p) * (w * y(p, z2) + (1 - w) * y(p, z3)) for p in P)
        if tot != 1: b3n = False
        if any(w * y(p, z2) + (1 - w) * y(p, z3) < 0 for p in P): b3p = False
        sw = (1 - w) * s
        if (w < 1) != (sw > 0): b3s = False
ok["B2 prediction held: cap 3/4 != singlet share, A=1..4"] = b2
ok["B3 normalised for all tested w"] = b3n
ok["B3 positive on all shapes, 0<=w<=1"] = b3p
ok["B3 singlet weight positive iff w<1"] = b3s
for k, v in ok.items():
    print(("HELD  " if v else "FAILED"), k)
print("B3 note: w is free; no corpus derivation fixes it (not tested, stated).")
raise SystemExit(0 if all(ok.values()) else 1)
