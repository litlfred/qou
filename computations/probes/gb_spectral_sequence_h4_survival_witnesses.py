#!/usr/bin/env python3
"""Survival witnesses for QOU/BraidsAndKnots/LengthSpectralSequenceH4Survival.lean (n = 4).

Bean qou-533j. For each degree-one class D of weight p of the length spectral sequence of H_4(q)
(L: p = 0, r = 2; delta_1, delta_2: p = -5, r = 2; eps: p = -4, r = 6) this solves for a cochain
c = D + (terms of weight p+1, ..., p+r-1) with d c in F^{p+r}, page by page: at weight k the new
part c_k must satisfy d_NC(c_k) = -(weight-k part of d(c_{<k})). The nil-Coxeter operator d_NC has
integer coefficients, so each h-coefficient is solved exactly over Q (python-flint rref) and c is
polynomial in h. Every witness is then re-checked on all 24^3 entries with sympy, and the lists
used by the Lean file (2c, integer coefficient lists, lowest degree first) are printed with --lean.

Result: all four witnesses exist with denominator 2 (so 2L, 2 delta_i in Z_2 and 2 eps in Z_6);
no float arithmetic anywhere. Requires sympy, python-flint. Run: python3 -u <this> [--lean] (~3 min)
"""
from __future__ import annotations
import json, sys
from pathlib import Path
import sympy as sp
from flint import fmpq_mat, fmpq
sys.path.insert(0, str(Path(__file__).parent))
import gb_spectral_sequence_generic_exact_probe as P

h = sp.Symbol('h')
n = 4
W, L, mult = P.structure(n)
N = len(W)
T = [[{v: pp for v, pp in mult[x][y].items()} for y in range(N)] for x in range(N)]


def tw(x, y, v):
    return L[x] + L[y] - L[v]


def poly(pp):
    return sum(cf * h ** k for k, cf in pp.items())


def dc(x, y, v, c):
    e = 0
    for z in range(N):
        if v in T[x][z] and (y, z) in c:
            e += poly(T[x][z][v]) * c[(y, z)]
        if v in T[z][y] and (x, z) in c:
            e += c[(x, z)] * poly(T[z][y][v])
    for u, pp in T[x][y].items():
        if (u, v) in c:
            e -= poly(pp) * c[(u, v)]
    return sp.expand(e)


def solve_class(p, r, cls):
    c = {k: sp.Integer(v) for k, v in cls.items()}
    for k in range(p + 1, p + r):
        vars_ = [(w, z) for w in range(N) for z in range(N) if L[w] - L[z] == k]
        trip = [(x, y, v) for x in range(N) for y in range(N) for v in range(N) if tw(x, y, v) == k]
        rhs = [dc(x, y, v, c) for (x, y, v) in trip]
        col = {vz: i for i, vz in enumerate(vars_)}
        A = fmpq_mat(len(trip), len(vars_) + 1)
        for i, (x, y, v) in enumerate(trip):
            for z in range(N):
                if v in T[x][z] and tw(x, z, v) == 0 and (y, z) in col:
                    A[i, col[(y, z)]] += T[x][z][v].get(0, 0)
                if v in T[z][y] and tw(z, y, v) == 0 and (x, z) in col:
                    A[i, col[(x, z)]] += T[z][y][v].get(0, 0)
            for u, pp in T[x][y].items():
                if tw(x, y, u) == 0 and (u, v) in col:
                    A[i, col[(u, v)]] -= pp.get(0, 0)
        deg = max([sp.Poly(e, h).degree() for e in rhs if e != 0], default=-1)
        sol = {vz: sp.Integer(0) for vz in vars_}
        for d in range(deg + 1):
            for i, e in enumerate(rhs):
                q = sp.Rational(sp.Poly(-e, h).coeff_monomial(h ** d)) if e != 0 else sp.Integer(0)
                A[i, len(vars_)] = fmpq(int(q.p), int(q.q))
            Rm, rk = A.rref()
            piv, j = [], 0
            for i in range(rk):
                while Rm[i, j] == 0:
                    j += 1
                piv.append(j)
            assert len(vars_) not in piv, f"class does not survive past weight {k}"
            for i, pc in enumerate(piv):
                val = Rm[i, len(vars_)]
                sol[vars_[pc]] += sp.Rational(int(val.p), int(val.q)) * h ** d
        for vz, s in sol.items():
            if s != 0:
                c[vz] = sp.expand(s)
    return c


def check(c, bound):
    for x in range(N):
        for y in range(N):
            for v in range(N):
                if tw(x, y, v) < bound:
                    assert dc(x, y, v, c) == 0, (x, y, v)


def lean_rows(c):
    def plist(e):
        e = sp.expand(2 * e)
        if e == 0:
            return "[]"
        cs = sp.Poly(e, h).all_coeffs()[::-1]
        assert all(sp.Rational(a).q == 1 for a in cs)
        return "[" + ", ".join(str(int(a)) for a in cs) + "]"
    rows = []
    for w in range(N):
        ent = [f"({z}, {plist(c[(w, z)])})" for z in range(N) if (w, z) in c and sp.expand(c[(w, z)]) != 0]
        rows.append("[" + ", ".join(ent) + "]")
    return "[" + ",\n  ".join(rows) + "]"


CLASSES = {
    'L': (0, 2, {(w, w): L[w] for w in range(N)}),
    'delta1': (-5, 2, {(1, 23): 1}),
    'delta2': (-5, 2, {(2, 23): 1}),
    'eps': (-4, 6, {(5, 23): 1, (4, 23): 1, (1, 21): 1}),
}

if __name__ == '__main__':
    out = {}
    for name, (p, r, cls) in CLASSES.items():
        c = solve_class(p, r, cls)
        check(c, p + r)
        den = sp.lcm([sp.fraction(sp.together(v))[1] for v in c.values()])
        print(f"{name}: weight {p}, in Z_{r}, {sum(1 for v in c.values() if v != 0)} nonzero entries, denominator {den}")
        out[name] = {f"{w},{z}": str(v) for (w, z), v in c.items() if v != 0}
        if '--lean' in sys.argv:
            print(lean_rows(c))
    Path(__file__).with_suffix('.json').write_text(json.dumps(out, indent=1))
