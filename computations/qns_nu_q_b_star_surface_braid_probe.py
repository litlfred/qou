#!/usr/bin/env python3
"""Route B* item (iv), carrier (3): surface braids / affine Hecke (bean qou-ff5v).

Audit: docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md §9 (pre-registration,
written before this file ran) and §10 (results). Symbolic sympy only; no floats.

Markov carrier: each generator acts as a positive scalar times a column-stochastic
matrix. Then 1^T is a common left eigenvector, and chi(g) = (eigenvalue on 1^T) is a
homomorphism to the positive reals. The crossing is sigma = q T (T stochastic), so
chi(sigma) = q.

  S1  Annulus / affine type A~: ring exclusion representation on L = 3, 4, 5 sites.
      sigma_i = q T on bond (i, i+1 mod L); tau = rotation by one site. Checks: tau
      sigma_i tau^-1 = sigma_{i+1 mod L}; Hecke quadratic; braid relation on every
      adjacent pair of bonds, including the wrap bond; far bonds commute; 1^T sigma_i
      = q 1^T and 1^T tau = 1^T. So chi(sigma) = q is free, but the carrier is a ring.
  S2  Closed surfaces (genus g >= 1, and the sphere), n >= 2: the boundary-word
      relation makes chi(sigma)^(2(n-1)) = 1 (the commutator product maps to 1).
      With q > 0 the only solution is q = 1, for n = 2..6.
  S3  DAHA-type central extension: chi(c) * q^(+-2(n-1)) = 1 gives a required
      frakq(n) = q^(-+2(n-1)). frakq(n) = frakq(n') for n != n' iff q = 1.
"""
import sys

import sympy as sp

fails = 0


def report(name, ok):
    global fails
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        fails += 1


def zero(M):
    return all(sp.simplify(e) == 0 for e in M)


q = sp.Symbol("q", positive=True)
Tb = sp.Matrix([[1, 0, 0, 0], [0, 1 - q**-2, 1, 0], [0, q**-2, 0, 0], [0, 0, 0, 1]])  # basis 00,01,10,11


def bond_op(L, i, j):
    """q*T acting on sites (i, j) of an L-site ring, binary configs as ints (site k = bit k)."""
    n = 2**L
    M = sp.zeros(n, n)
    for c in range(n):
        a, b = (c >> i) & 1, (c >> j) & 1
        col = 2 * a + b
        for row in range(4):
            w = Tb[row, col]
            if w == 0:
                continue
            a2, b2 = row // 2, row % 2
            c2 = (c & ~(1 << i) & ~(1 << j)) | (a2 << i) | (b2 << j)
            M[c2, c] += q * w
    return M


def rotation(L):
    n = 2**L
    M = sp.zeros(n, n)
    for c in range(n):
        c2 = ((c << 1) | (c >> (L - 1))) & (n - 1)  # site k -> k+1
        M[c2, c] = 1
    return M


ok = True
for L in (3, 4, 5):
    S = [bond_op(L, i, (i + 1) % L) for i in range(L)]
    tau = rotation(L)
    one = sp.ones(1, 2**L)
    ok &= zero(one * tau - one)
    for i in range(L):
        ok &= zero(one * S[i] - q * one)
        ok &= zero(S[i] * S[i] - (q - 1 / q) * S[i] - sp.eye(2**L))
        ok &= zero(tau * S[i] * tau.inv() - S[(i + 1) % L])
        j = (i + 1) % L
        ok &= zero(S[i] * S[j] * S[i] - S[j] * S[i] * S[j])
        for k in range(L):
            if k not in (i, (i + 1) % L, (i - 1) % L):
                ok &= zero(S[i] * S[k] - S[k] * S[i])
report("S1 ring rep satisfies affine Hecke (tau-conjugation, Hecke, braid incl. wrap bond, far-commuting); chi(sigma)=q, chi(tau)=1, L=3,4,5", ok)

ok = True
for n in range(2, 7):
    sols = sp.solve(sp.Eq(q ** (2 * (n - 1)), 1), q)
    ok &= sols == [1]
report("S2 closed surface: chi(sigma)^(2(n-1)) = 1 with q > 0 forces q = 1, n = 2..6", ok)

ok = True
for n in range(2, 6):
    for n2 in range(n + 1, 7):
        for s in (1, -1):
            sols = sp.solve(sp.Eq(q ** (s * 2 * (n - 1)), q ** (s * 2 * (n2 - 1))), q)
            ok &= sols == [1]
report("S3 DAHA-type: required frakq = q^(-+2(n-1)) differs between particle numbers unless q = 1", ok)

print(f"\n{'ALL PASS' if fails == 0 else str(fails) + ' FAIL'}")
sys.exit(1 if fails else 0)
