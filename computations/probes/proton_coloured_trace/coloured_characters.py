#!/usr/bin/env python3
"""Part A: characters of coloured three-strand braids on the U_q(sl2) multiplicity blocks. Exact (sympy, Q(q))."""
import itertools
import sys

from sympy import QQ, Poly, cancel, factor, fraction, gcd, symbols, together
from sympy.polys.matrices import DomainMatrix

q = symbols("q")
K = QQ.frac_field(q)
Q = K(q)


def qi(n):
    return sum((Q ** (n - 1 - 2 * k) for k in range(n)), K(0))


def qf(n):
    r = K(1)
    for k in range(1, n + 1):
        r *= qi(k)
    return r


def r_check(N):
    """R-check on V_N (x) V_N, basis e_i (weight N-1-2i), F e_i = [i+1] e_{i+1}, E e_i = [N-i] e_{i-1}."""
    m, h, out = N - 1, Q - 1 / Q, {}
    for i, j in itertools.product(range(N), repeat=2):
        for n in range(0, min(i, N - 1 - j) + 1):
            c = Q ** (n * (n - 1) // 2) * h**n / qf(n)
            for k in range(n):
                c *= qi(N - i + k) * qi(j + 1 + k)
            a, b = i - n, j + n
            wa, wb = m - 2 * a, m - 2 * b
            c *= Q ** ((wa * wb - m * m) // 2)
            out[(b, a), (i, j)] = out.get(((b, a), (i, j)), K(0)) + c  # flip
    return out


def characters(N, words):
    R = r_check(N)
    traces = {}
    for total in range(0, 3 * (N - 1) // 2 + 1):
        B = [t for t in itertools.product(range(N), repeat=3) if sum(t) == total]
        ix = {t: n for n, t in enumerate(B)}
        d = len(B)
        g = {}
        for s in (1, 2):
            M = [[K(0)] * d for _ in range(d)]
            for t in B:
                pair = t[:2] if s == 1 else t[1:]
                for (o, p), c in R.items():
                    if p == pair:
                        new = (*o, t[2]) if s == 1 else (t[0], *o)
                        M[ix[new]][ix[t]] += c
            g[s] = DomainMatrix(M, (d, d), K)
            g[-s] = g[s].inv()
        assert g[1] * g[2] * g[1] == g[2] * g[1] * g[2]
        for name, w in words.items():
            P = DomainMatrix.eye(d, K).to_dense()
            for x in w:
                P = P * g[x]
            P = P.to_Matrix()
            traces[total, name] = K.from_sympy(cancel(together(P.trace())))
    top = 3 * (N - 1) // 2
    return {name: [traces[t, name] - (traces[t - 1, name] if t else K(0)) for t in range(top + 1)]
            for name in words}


W = {"p": [1, -2] * 3, "4_1": [1, -2] * 2, "e": [1, 2, 1], "mu": [1] * 4 + [-2],
     "tauW": [1, 1, -2, 1, -2], "tauT": [1] * 6 + [-2], "1": []}


def minors_gcd(rows, r):
    """gcd in Q[q, 1/q] of the r x r minors of a matrix of Laurent polynomials (powers of q dropped)."""
    g = Poly(0, q)
    for cols in itertools.combinations(range(len(rows[0])), r):
        d = DomainMatrix([[row[c] for c in cols] for row in rows], (r, r), K).charpoly()[-1]
        num, den = fraction(K.to_sympy(d))
        assert len(Poly(den, q).terms()) == 1, "Laurent polynomial expected"
        g = gcd(g, Poly(num, q))
        if g.degree() == 0 and not g.is_zero:
            break
    while not g.is_zero and g.eval(0) == 0:
        g = g.quo(Poly(q, q))
    return g.monic() if not g.is_zero else g


def value_ideal(C, blind):
    """Generator of {psi(proton)} over Laurent-weight traces psi that vanish on the blind words."""
    rows = []
    for n in blind:  # keep an independent set
        if rank_rows(rows + [C[n]]) > len(rows):
            rows.append(C[n])
    if rank_rows(rows + [C["p"]]) == len(rows):
        return 0
    return minors_gcd(rows + [C["p"]], len(rows) + 1).quo(minors_gcd(rows, len(rows))).as_expr()


def rank_rows(rows):
    return DomainMatrix(rows, (len(rows), len(rows[0])), K).rank()


LISTS = (("the figure-eight", ["4_1"]), ("e, mu, tauW", ["e", "mu", "tauW"]),
         ("e, mu, tauT", ["e", "mu", "tauT"]), ("e, mu, tauW, 4_1", ["e", "mu", "tauW", "4_1"]),
         ("e, mu, tauT, 4_1", ["e", "mu", "tauT", "4_1"]))


def rank(C, names):
    return rank_rows([C[n] for n in names])


for N in (int(a) for a in (sys.argv[1:] or ("2", "3"))):
    C = characters(N, W)
    keep = [j for j, x in enumerate(C["1"]) if x != 0]
    C = {k: [r[j] for j in keep] for k, r in C.items()}
    print(f"\nN = {N}: {len(keep)} blocks, multiplicities {[str(x) for x in C['1']]}")
    for n in ("4_1", "p"):
        print(f"  {n}:", [str(factor(K.to_sympy(x))) for x in C[n]])
    for label, L in LISTS:
        r0, r1 = rank(C, L), rank(C, L + ["p"])
        print(f"  blind to {label}: rank {r0}, with proton {r1} -> "
              f"{'trace with nonzero proton value exists' if r1 > r0 else 'proton value forced to 0'}")
    for label, L in LISTS:
        g = value_ideal(C, L)
        print(f"  values on the proton of traces blind to {label}: multiples of", factor(g) if g else 0)
