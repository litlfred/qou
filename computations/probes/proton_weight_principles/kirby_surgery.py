#!/usr/bin/env python3
"""P7: SU(2) at level k = r - 2, t a primitive 4r-th root of unity. Exact, in Q[x]/Phi_{4r}.

Borromean rings, framing 0: the 3-torus, invariant = trace of the identity on the torus space = r - 1.
Figure-eight, framing 0: the torus bundle with monodromy of trace 3; T^3 S is conjugate to it up to sign and
S^2 = 1 on SU(2) colours. With S_ab ~ t^(2ab) - t^(-2ab), T_a ~ t^(a^2), Tr(T^3 S) ~ sum_a t^(5a^2) - t^(a^2)."""
from flint import fmpq_poly, fmpz_poly

for r in range(3, 25):
    n = 4 * r
    p = [0] * n
    for a in range(1, r):
        p[5 * a * a % n] += 1
        p[a * a % n] -= 1
    rem = fmpq_poly(p) % fmpq_poly(list(fmpz_poly.cyclotomic(n)))
    print(f"level {r - 2:2d}: 3-torus {r - 1:2d}   figure-eight bundle {'0' if rem == 0 else 'nonzero'}")
