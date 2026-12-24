#!/usr/bin/env python3
"""Depth-one hexagon probe (exact arithmetic, sympy rationals; no floats).

Solves the 2-cycle relation Phi(A,B) Phi(B,A) = 1 and the hexagon
    e^{mu A/2} Phi(C,A) e^{mu C/2} Phi(B,C) e^{mu B/2} Phi(A,B) = 1,  A + B + C = 0,
for a general group-like Phi = exp(L), L a Lie series in A, B written in the Lyndon basis
with unknown coefficients, truncated at total degree N. The pentagon is NOT imposed.
Equations of degree n may fix free unknowns of lower degree, so at each degree all free
unknowns are solved for.

Prints the coefficient of the word A^{n-1} B in Phi (the depth-one data, = -z n in
MathlibExt/AssociatorGammaRelations.lean). Expected (N = 7):
    2: mu^2/24, 4: -mu^4/1440, 6: mu^6/60480   (= B_{2k} mu^{2k} / (2 (2k)!))
    odd degrees: free parameters.
Usage: python3 associator_depth_one_hexagon_probe.py [N]   (N = 7 takes ~10-30 min)
"""
import itertools
import sys

import sympy as sp

N = int(sys.argv[1]) if len(sys.argv) > 1 else 5
mu = sp.Symbol("mu")
ONE = {"": 1}


def mul(f, g):
    h = {}
    for w1, c1 in f.items():
        for w2, c2 in g.items():
            if len(w1) + len(w2) <= N:
                w = w1 + w2
                h[w] = h.get(w, 0) + c1 * c2
    return h


def add(f, g, s=1):
    h = dict(f)
    for w, c in g.items():
        h[w] = h.get(w, 0) + s * c
    return h


def scal(f, s):
    return {w: c * s for w, c in f.items()}


def exp_(f):
    r, t = dict(ONE), dict(ONE)
    for k in range(1, N + 1):
        t = scal(mul(t, f), sp.Rational(1, k))
        r = add(r, t)
    return r


def comm(f, g):
    return add(mul(f, g), mul(g, f), -1)


def lyndon(n):
    out = []
    for w in itertools.product("AB", repeat=n):
        w = "".join(w)
        if all(w < w[i:] + w[:i] for i in range(1, n)):
            out.append(w)
    return out


LY = set()
for n in range(1, N + 1):
    LY |= set(lyndon(n))


def std(w):
    if len(w) == 1:
        return {w: 1}
    for i in range(1, len(w)):
        if w[i:] in LY:
            return comm(std(w[:i]), std(w[i:]))


A, B = {"A": 1}, {"B": 1}
syms, L = [], {}
for n in range(2, N + 1):
    for w in lyndon(n):
        s = sp.Symbol("c_" + w)
        syms.append(s)
        L = add(L, scal(std(w), s))
Phi = exp_(L)


def subst(f, X, Y):
    r = {}
    for w, c in f.items():
        t = dict(ONE)
        for ch in w:
            t = mul(t, X if ch == "A" else Y)
        r = add(r, scal(t, c))
    return r


C = scal(add(A, B), -1)
cyc = add(mul(Phi, subst(Phi, B, A)), ONE, -1)
hexa = Phi
for f in [exp_(scal(B, mu / 2)), subst(Phi, B, C), exp_(scal(C, mu / 2)), subst(Phi, C, A),
          exp_(scal(A, mu / 2))]:
    hexa = mul(f, hexa)
hexa = add(hexa, ONE, -1)

sol = {}
for n in range(2, N + 1):
    E = [sp.expand(sp.sympify(c).subs(sol)) for w, c in list(cyc.items()) + list(hexa.items())
         if len(w) == n]
    E = [e for e in E if e != 0]
    free = sorted(set().union(*[e.free_symbols for e in E]) - {mu}, key=str) if E else []
    s = sp.solve(E, free, dict=True)
    assert s, f"no solution at degree {n}"
    sol = {k: sp.expand(v.subs(s[0])) for k, v in sol.items()}
    sol.update(s[0])

for n in range(2, N + 1):
    w = "A" * (n - 1) + "B"
    print(n, sp.factor(sp.expand(sp.sympify(Phi.get(w, 0)).subs(sol))))
