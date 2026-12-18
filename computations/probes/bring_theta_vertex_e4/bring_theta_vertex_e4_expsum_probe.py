#!/usr/bin/env python3
"""E4 Addendum 3, T10 (preregistered in PREREGISTRATION.md before running).

Exact integer / Fraction arithmetic only; no empirical input.
(1) Abelianisation of Delta(2,5,5) = <x,y | x^2, y^5, (xy)^5>: Smith normal form, and
    the image of x.  Same for Delta(2,4,5) for comparison.
(2) For n = 3..8: exponent sums e(delta) = n-1, e(eps) = n with delta = s1..s_{n-1},
    eps = delta*s1; the powers delta^k, eps^k with e = 0 mod n(n-1) are exactly the
    central ones (k = 0 mod n, resp. n-1); and delta^n = eps^(n-1) under the unreduced
    Burau representation at t = 2/3 (necessary condition only; Burau is not faithful
    for n >= 5).
"""
import json, os
from fractions import Fraction


def snf_diag(M):
    M = [r[:] for r in M]
    m, n = len(M), len(M[0]); d = []; r = c = 0
    while r < m and c < n:
        piv = None
        for i in range(r, m):
            for j in range(c, n):
                if M[i][j] and (piv is None or abs(M[i][j]) < abs(M[piv[0]][piv[1]])): piv = (i, j)
        if piv is None: break
        M[r], M[piv[0]] = M[piv[0]], M[r]
        for row in M: row[c], row[piv[1]] = row[piv[1]], row[c]
        while True:
            done = True
            for i in range(r + 1, m):
                q = M[i][c] // M[r][c]
                M[i] = [a - q * b for a, b in zip(M[i], M[r])]
                if M[i][c]: done = False
            for j in range(c + 1, n):
                q = M[r][j] // M[r][c]
                for row in M: row[j] -= q * row[c]
                if M[r][j]: done = False
            if done: break
            piv = min(((i, c) for i in range(r, m) if M[i][c]), key=lambda p: abs(M[p[0]][p[1]]), default=None)
            piv2 = min(((r, j) for j in range(c, n) if M[r][j]), key=lambda p: abs(M[p[0]][p[1]]), default=None)
            if piv and abs(M[piv[0]][c]) < abs(M[r][c]): M[r], M[piv[0]] = M[piv[0]], M[r]
            elif piv2 and abs(M[r][piv2[1]]) < abs(M[r][c]):
                for row in M: row[c], row[piv2[1]] = row[piv2[1]], row[c]
        d.append(abs(M[r][c])); r += 1; c += 1
    return d


def ab_triangle(a, b, c):
    # relations as rows in Z^2 (x, y):  a x, b y, c (x + y)
    rel = [[a, 0], [0, b], [c, c]]
    diag = snf_diag(rel)
    # x dies iff x is in the row lattice: brute force over small coefficients
    x_dead = any(i * a + k * c == 1 and j * b + k * c == 0
                 for i in range(-60, 61) for j in range(-60, 61) for k in range(-60, 61)
                 if (i * a + k * c == 1))
    return {"smith_diag": diag, "group": "x".join(f"Z/{d}" for d in diag if d != 1) or "trivial",
            "x_maps_to_zero": x_dead}


t = Fraction(2, 3)


def burau(n, i):  # unreduced Burau of sigma_i (1-based), exact
    M = [[Fraction(int(r == c)) for c in range(n)] for r in range(n)]
    M[i - 1][i - 1] = 1 - t; M[i - 1][i] = t; M[i][i - 1] = Fraction(1); M[i][i] = Fraction(0)
    return M


def mm(A, B):
    return [[sum(A[r][k] * B[k][c] for k in range(len(B))) for c in range(len(B[0]))] for r in range(len(A))]


def word(n, w):
    M = [[Fraction(int(r == c)) for c in range(n)] for r in range(n)]
    for i in w: M = mm(M, burau(n, i))
    return M


out = {"Delta(2,5,5)": ab_triangle(2, 5, 5), "Delta(2,4,5)": ab_triangle(2, 4, 5), "braids": {}}
for n in range(3, 9):
    delta = list(range(1, n)); eps = delta + [1]
    N = n * (n - 1)
    e_d, e_e = len(delta), len(eps)
    dz = [k for k in range(1, 2 * N + 1) if (k * e_d) % N == 0]
    ez = [k for k in range(1, 2 * N + 1) if (k * e_e) % N == 0]
    out["braids"][n] = {
        "e_delta": e_d, "e_eps": e_e, "e_Delta2": N,
        "delta_powers_with_e_0_mod_N_are_multiples_of_n": all(k % n == 0 for k in dz) and dz[0] == n,
        "eps_powers_with_e_0_mod_N_are_multiples_of_n_minus_1": all(k % (n - 1) == 0 for k in ez) and ez[0] == n - 1,
        "burau_delta^n_equals_eps^(n-1)": word(n, delta * n) == word(n, eps * (n - 1)),
    }
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "bring_theta_vertex_e4_expsum_probe.out.json"), "w") as fh:
    json.dump(out, fh, indent=1, sort_keys=True)
print(json.dumps(out, indent=1, sort_keys=True))
