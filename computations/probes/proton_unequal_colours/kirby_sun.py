#!/usr/bin/env python3
"""Test A: Tr(T^3 S) for SU(N) at level k, zero decided exactly.

Weights shifted by rho are l_1 > ... > l_N = 0 with l_1 < r = k + N, and (x, y) = sum x_i y_i - (sum x)(sum y)/N.
With z a primitive 2Nr-th root of unity, T_l ~ z^(N(l,l)) and S_ll ~ sum_w sgn(w) z^(-+2N(wl,l)).
The trace x is an algebraic integer. It is evaluated at every primitive 2Nr-th root of unity mod a prime P = 1 mod 2Nr.
A nonzero value proves x != 0. If all values vanish then P divides x, so x = 0 or some conjugate has size >= P, and
every conjugate is at most (colours)*N! < P."""
import itertools
from math import comb, factorial, gcd

from flint import nmod_mat
from sympy import isprime


def prime(n, floor):
    p = (floor // n + 1) * n + 1
    while not isprime(p):
        p += n
    return p


def trace(N, r, z, P, sign):
    pw = [1] * (2 * N * r)
    for i in range(1, len(pw)):
        pw[i] = pw[i - 1] * z % P
    n, tot = len(pw), 0
    for rest in itertools.combinations(range(1, r), N - 1):
        l = (0, *rest)
        s, Q = sum(l), N * sum(x * x for x in l) - sum(l) ** 2
        M = nmod_mat(N, N, [pw[-sign * 2 * N * x * y % n] for x in l for y in l], P)
        tot += int(M.det()) * pw[(3 * Q + sign * 2 * s * s) % n]
    return tot % P


def is_zero(N, r, sign):
    n = 2 * N * r
    P = prime(n, max(2**50, comb(r - 1, N - 1) * factorial(N) * 2))
    assert P < 2**63
    g = next(w for a in range(2, 1000) for w in [pow(a, (P - 1) // n, P)]
             if all(pow(w, n // d, P) != 1 for d in range(2, n + 1) if n % d == 0))
    return all(trace(N, r, pow(g, u, P), P, sign) == 0 for u in range(1, n) if gcd(u, n) == 1)


for N in range(2, 13):
    zeros, six = [], []
    for k in range(1, 25):
        c = comb(k + N - 1, N - 1)
        if c > 400:
            break
        z = [is_zero(N, k + N, s) for s in (1, -1)]
        if N == 2:
            assert z[0] == z[1] == ((k + 2) % 5 in (1, 4)), "control"
        if all(z):
            zeros.append((k, c))
        if c in (6, 12):
            six.append(f"k={k}: {c} colours, muon {'zero' if all(z) else 'zero in one lift' if any(z) else 'nonzero'}")
    print(f"SU({N}) k<={k}: muon zero at (level, colours) {zeros}\n   6 or 12 colours: {six}", flush=True)
