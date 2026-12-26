#!/usr/bin/env python3
"""Traces fixed by a principle, on three strands of colour N. Exact rational arithmetic at rational q.

A nonzero value at one rational q disproves "vanishes for all q"; two unequal values disprove "constant".
Vanishing or constancy at every sample point is reported as such and is not a proof."""
import itertools
import sys
from fractions import Fraction as Fr

from flint import fmpq, fmpq_mat

WORDS = {"V3": [1, -2] * 3, "V2": [1, -2] * 2, "e": [1, 2, 1], "mu": [1] * 4 + [-2],
         "tauW": [1, 1, -2, 1, -2], "tauT": [1] * 6 + [-2], "1": []}
POINTS = [fmpq(1), fmpq(11, 10), fmpq(3, 2), fmpq(2)]


def qi(n, q):
    return sum((q ** (n - 1 - 2 * k) for k in range(n)), fmpq(0))


def crossing(N, q):
    m, h, out = N - 1, q - 1 / q, {}
    for i, j in itertools.product(range(N), repeat=2):
        for n in range(min(i, N - 1 - j) + 1):
            c = q ** (n * (n - 1) // 2) * h**n
            for k in range(n):
                c *= qi(N - i + k, q) * qi(j + 1 + k, q) / qi(k + 1, q)
            wa, wb = m - 2 * (i - n), m - 2 * (j + n)
            out[(j + n, i - n), (i, j)] = c * q ** ((wa * wb - m * m) // 2)
    return out


def characters(N, q):
    """{J: {word: chi_J(word)}} from traces on weight spaces."""
    R, top, tr = crossing(N, q), 3 * (N - 1) // 2, []
    for total in range(top + 1):
        B = [t for t in itertools.product(range(N), repeat=3) if sum(t) == total]
        ix, d, g = {t: n for n, t in enumerate(B)}, len(B), {}
        for s in (1, 2):
            M = fmpq_mat(d, d)
            for t in B:
                p = t[:2] if s == 1 else t[1:]
                for x in range(sum(p) + 1):
                    o = (x, sum(p) - x)
                    if (o, p) in R:
                        M[ix[(*o, t[2]) if s == 1 else (t[0], *o)], ix[t]] = R[o, p]
            g[s], g[-s] = M, M.inv()
        assert g[1] * g[2] * g[1] == g[2] * g[1] * g[2]
        row = {}
        for name, w in WORDS.items():
            P = fmpq_mat(d, d, [int(a == b) for a in range(d) for b in range(d)])
            for x in w:
                P = P * g[x]
            row[name] = sum((P[k, k] for k in range(d)), fmpq(0))
        tr.append(row)
    return {3 * (N - 1) - 2 * t + 1: {w: tr[t][w] - (tr[t - 1][w] if t else 0) for w in WORDS}
            for t in range(top + 1)}


PRINCIPLES = {
    "P1 KMS/Markov [J]": lambda J, m, N, q: qi(J, q),
    "P2 ordinary J": lambda J, m, N, q: fmpq(J),
    "P3 finite Plancherel m_J": lambda J, m, N, q: m,
    "P4 dual Plancherel [J]^2": lambda J, m, N, q: qi(J, q) ** 2,
    "P5 Haar/Kirby charge 1": lambda J, m, N, q: fmpq(int(J == 1)),
    "P6 four-point vacuum": lambda J, m, N, q: fmpq(int(J == N)),
}
LEP = ["e", "mu", "tauW", "tauT"]

for N in (int(a) for a in (sys.argv[1:] or "23456")):
    X = [characters(N, q) for q in POINTS]
    print(f"\nN = {N}: multiplicities", {J: int(r["1"].p) for J, r in X[0].items()})
    for name, w in PRINCIPLES.items():
        v = [{k: sum((w(J, r["1"], N, q) * r[k] for J, r in C.items()), fmpq(0)) for k in WORDS}
             for q, C in zip(POINTS, X)]
        assert v[0]["V3"] == v[0]["1"]
        const = len({str(r["V3"]) for r in v}) == 1
        blind = lambda ks, rs: all(r[k] == 0 for r in rs for k in ks)
        print(f"  {name:26s} constant at q=1: {str(v[0]['V3']):>5s}  V2(1)={str(v[0]['V2']):>4s} e(1)={str(v[0]['e']):>4s}"
              f"  T1 const: {'yes' if const else 'no':3s} T2a: {'yes' if blind(['V2'] + LEP, v) else 'no':3s}"
              f" T2b: {'yes' if blind(['V2'] + LEP, v[:1]) else 'no'}")
        if name.startswith("P6") and blind(["V2"] + LEP, v[:1]):
            for q, r in list(zip(POINTS, v))[1:3]:
                print(f"      q={q}:", {k: f"{float(Fr(int(x.p), int(x.q))):.5g}" for k, x in r.items()})
