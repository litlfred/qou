#!/usr/bin/env python3
"""Expansion of the proton word in the cocentre of H_3, and a check on 4 and 5 strands. Exact."""
import itertools

from sympy import Matrix, cancel, eye, factor, series, symbols, zeros

q, x = symbols("q x")
W = {"1": [], "V3": [1, -2] * 3, "V2": [1, -2] * 2, "e": [1, 2, 1], "mu": [1] * 4 + [-2]}


def ev(gens, w):
    P = eye(gens[1].shape[0])
    for a in w:
        P = (P * gens[a]).applyfunc(cancel)
    return cancel(P.trace())


def close(g):
    return {**g, **{-i: (M - (q - 1 / q) * eye(M.shape[0])) for i, M in g.items()}}  # s^-1 = s - h


blocks = [close({1: Matrix([[q]]), 2: Matrix([[q]])}), close({1: Matrix([[-1 / q]]), 2: Matrix([[-1 / q]])}),
          close({1: Matrix([[q, 1], [0, -1 / q]]), 2: Matrix([[-1 / q, 0], [1, q]])})]
b = blocks[2]
assert (b[1] * b[2] * b[1] - b[2] * b[1] * b[2]).applyfunc(cancel) == zeros(2)
C = {n: Matrix([ev(g, w) for g in blocks]) for n, w in W.items()}
sol = {}
for name, basis in (("M1", ["1", "V2", "e"]), ("M2", ["1", "mu", "V2"])):
    c = Matrix.hstack(*[C[n] for n in basis]).LUsolve(C["V3"]).applyfunc(lambda t: factor(cancel(t)))
    sol[name] = (basis, c)
    print(name)
    for n, t in zip(basis, c):
        print(f"  [{n}]  {t}\n        near q = 1 + x:", series(t.subs(q, 1 + x), x, 0, 5))


def weight_space(n, k, val):
    """H_n on the weight space of (C^2)^n with k ones."""
    B = [t for t in itertools.product((0, 1), repeat=n) if sum(t) == k]
    ix, g = {t: i for i, t in enumerate(B)}, {}
    for i in (1, 2):
        M = zeros(len(B))
        for t in B:
            a, c = t[i - 1], t[i]
            s = list(t)
            s[i - 1], s[i] = c, a
            j = ix[t]
            if a == c:
                M[j, j] = val
            else:
                M[ix[tuple(s)], j] = 1
                if a < c:
                    M[j, j] = val - 1 / val
        h = val - 1 / val
        g[i], g[-i] = M, M - h * eye(len(B))
    return g


from sympy import Rational
val = Rational(3, 2)
for n in (4, 5):
    for k in range(n // 2 + 1):
        g = weight_space(n, k, val)
        assert g[1] * g[2] * g[1] == g[2] * g[1] * g[2]
        t = {m: ev(g, w) for m, w in W.items()}
        for name, (basis, c) in sol.items():
            assert t["V3"] == sum(ci.subs(q, val) * t[m] for m, ci in zip(basis, c))
    print(f"{n} strands: expansion holds on every weight space (q = 3/2)")
