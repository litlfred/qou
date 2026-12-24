#!/usr/bin/env python3
"""Probe: one-parameter equisymmetric families through Bring's curve (bean qou-l4t2, epic 08a2).

Audit: docs/audits/2026-12-04-bring-family-germ.md. Lean: QOU/MassTheory/BringS4LegendreFamily.lean.

1. Signature of B/H for every subgroup class H of S5, from Bring's (2,4,5) triple (cosets method).
2. One-dimensional strata (S4 (0;2,2,2,4), D5 (0;2,2,5,5)): all generating vectors, braid orbits
   (Hurwitz moves + conjugation by N_S5(H)), and the admissible-cover limit at every adjacent
   collision of every vector in each orbit (components, genera, nodes, b1, sum of genera).
3. S4: H_1 of the limit graph as an S4-character (expected sgn + std3(x)sgn at every cusp).
4. j-invariants of the A4- and C4-quotients of the quartic family t^4 + p t^2 + q t, and Bring's point.
Exact arithmetic only. Run: python3 -I <this file>   (needs sympy)
"""
import itertools
from sympy import symbols, Poly, expand, simplify, factor, sqrt, Rational, gcd, numer, together, solve
from sympy.combinatorics import Permutation, PermutationGroup
from sympy.combinatorics.named_groups import SymmetricGroup

G = SymmetricGroup(5); ELS = list(G.elements)
def ct(p): return tuple(sorted(len(c) for c in p.full_cyclic_form))
def gen(L): return PermutationGroup(list(L))

def bring_triple():
    x = Permutation([1, 0, 2, 3, 4])
    for y in ELS:
        if y.order() != 4: continue
        z = (x * y) ** -1
        if z.order() == 5 and gen([x, y]).order() == 120:
            return (x, y, z)

def quotient_signature(H, trip):
    Hs = set(H.elements); idx = {}; cos = []
    for g in ELS:
        if g in idx: continue
        c = frozenset(h * g for h in Hs)
        for e in c: idx[e] = len(cos)
        cos.append(c)
    N = len(cos); sig = []; R = 0
    for c in trip:
        m = c.order(); seen = set()
        for i in range(N):
            if i in seen: continue
            g = next(iter(cos[i])); l = 0; j = i
            while True:
                seen.add(j); l += 1; g = g * c; j = idx[g]
                if j == i: break
            R += l - 1
            if m // l > 1: sig.append(m // l)
    return (N * (-2) + R + 2) // 2, sorted(sig)

def hurwitz(v, i):
    a, b = v[i], v[i + 1]; w = list(v); w[i] = b; w[i + 1] = b ** -1 * a * b; return tuple(w)

def vectors_and_orbits(Hgens, types):
    H = gen(Hgens); He = list(H.elements); N = H.order()
    cand = [[h for h in He if ct(h) == t] for t in types]
    vecs = set()
    for combo in itertools.product(*cand[:-1]):
        p = Permutation(4)
        for h in combo: p = p * h
        last = p ** -1
        if ct(last) != types[-1]: continue
        v = tuple(combo) + (last,)
        if gen(v).order() == N: vecs.add(v)
    Nz = [g for g in ELS if all(g ** -1 * h * g in set(He) for h in Hgens)]
    rem = set(vecs); orbits = []
    while rem:
        v0 = rem.pop(); orb = {v0}; st = [v0]
        while st:
            v = st.pop()
            for w in [hurwitz(v, i) for i in range(3)] + [tuple(g ** -1 * h * g for h in v) for g in Nz]:
                if w not in orb: orb.add(w); st.append(w)
        rem -= orb; orbits.append(orb)
    return H, He, orbits

def cusp(H, v, i):
    N = H.order(); a, b = v[i], v[(i + 1) % 4]; o = [v[(i + 2) % 4], v[(i + 3) % 4]]; c = a * b
    A = gen([a, b]); B = gen(o)
    def g0(K, hs):
        k = K.order(); return (k * (-2) + sum(k - k // h.order() for h in hs) + 2) // 2
    gA = g0(A, [a, b, c ** -1]); gB = g0(B, o + [c]); nA = N // A.order(); nB = N // B.order()
    E = N // c.order()
    return dict(colliding=(ct(a), ct(b)), c=ct(c), nA=nA, gA=gA, nB=nB, gB=gB, edges=E,
                b1=E - (nA + nB) + 1, sumg=nA * gA + nB * gB)

def s4_h1_characters(H, He, orb):
    def sgn(p): return 1 if p.is_even else -1
    def fix4(p): return sum(1 for i in range(4) if p(i) == i)
    def ctp(p): return tuple(sorted(len(c) for c in p.cyclic_form))
    irr = {'triv': lambda p: 1, 'sgn': sgn, 'std3': lambda p: fix4(p) - 1,
           'std3sgn': lambda p: (fix4(p) - 1) * sgn(p),
           'two': lambda p: {(): 2, (2,): 0, (2, 2): 2, (3,): -1, (4,): 0}[ctp(p)]}
    dec = lambda chi: {k: sum(chi(g) * f(g) for g in He) // 24 for k, f in irr.items()}
    out = set()
    for v in orb:
        for i in range(3):
            a, b = v[i], v[i + 1]; c = a * b
            A = set(gen([a, b]).elements); B = set(gen([v[(i + 2) % 4], v[(i + 3) % 4]]).elements)
            C = set(gen([c]).elements)
            fc = lambda K, g: sum(1 for h in He if (h ** -1 * g * h) in K) // len(K)
            chi = lambda g: fc(C, g) - fc(A, g) - fc(B, g) + 1
            out.add((ct(c), tuple(sorted(dec(chi).items()))))
    return out

def j_invariants():
    p, q, x, th, nu = symbols('p q x theta nu')
    def jcubic(f, v):
        a, b, c, d = Poly(expand(f), v).all_coeffs(); b1, c1, d1 = b / a, c / a, d / a
        A = c1 - b1 ** 2 / 3; B = d1 - b1 * c1 / 3 + 2 * b1 ** 3 / 27
        return simplify(1728 * 4 * A ** 3 / (4 * A ** 3 + 27 * B ** 2))
    disc = -256 * x ** 3 - 128 * p ** 2 * x ** 2 - 144 * p * q ** 2 * x - 27 * q ** 4 - 16 * p ** 4 * x - 4 * p ** 3 * q ** 2
    jE = factor(jcubic(disc, x).subs(q, sqrt(nu * p ** 3)))
    jB = factor(jcubic((th + p) ** 2 * (th - p) - 4 * q ** 2, th).subs(q, sqrt(nu * p ** 3)))
    print('j(E = C/A4) =', jE); print('j(B = C/C4) =', jB)
    J = [Rational(-25, 2), Rational(-121945, 32), Rational(46969655, 32768), Rational(-349938025, 8)]
    for a in J:
        for b in J:
            g = gcd(Poly(numer(together(jE - a)), nu), Poly(numer(together(jB - b)), nu))
            if g.degree() > 0: print('  class-50a pair: j(E) =', a, ' j(B) =', b, ' at nu =', solve(g.as_expr(), nu))
    t = symbols('t'); P = Poly(expand((t - Rational(1, 4)) ** 4 + (t - Rational(1, 4)) ** 3 + (t - Rational(1, 4)) ** 2 + (t - Rational(1, 4))), t).all_coeffs()
    print("Bring's quartic Z^4+Z^3+Z^2+Z depressed:", P, ' nu = q^2/p^3 =', P[3] ** 2 / P[2] ** 3)

def main():
    trip = bring_triple(); print('Bring triple (2,4,5):', [t.cyclic_form for t in trip])
    subs = {}
    for a in ELS:
        for b in ELS:
            Hh = gen([a, b]); subs.setdefault(frozenset(Hh.elements), Hh)
    reps = []; seen = set()
    for key, Hh in subs.items():
        if key in seen: continue
        seen |= {frozenset(g ** -1 * h * g for h in key) for g in ELS}; reps.append(Hh)
    print('subgroup classes:', len(reps))
    for Hh in sorted(reps, key=lambda K: K.order()):
        gq, sig = quotient_signature(Hh, trip)
        print(f'  |H|={Hh.order():3d} genus(B/H)={gq} sig={sig} dim={3 * gq - 3 + len(sig)}')
    S4 = [Permutation([1, 0, 2, 3, 4]), Permutation([1, 2, 3, 0, 4])]
    H, He, orbs = vectors_and_orbits(S4, [(1, 1, 1, 2)] * 3 + [(1, 4)])
    print('S4 (0;2,2,2,4): braid orbits', [len(o) for o in orbs])
    res = {}
    for orb in orbs:
        for v in orb:
            for i in range(4):
                d = cusp(H, v, i); k = (d['colliding'], d['c'], d['b1'], d['sumg']); res[k] = res.get(k, 0) + 1
    for k, n in sorted(res.items()): print('   ', k, n)
    print('  H_1(limit graph) as S4-rep:', s4_h1_characters(H, He, list(orbs[0])[:50]))
    D5 = [Permutation([1, 2, 3, 4, 0]), Permutation([0, 4, 3, 2, 1])]
    H, He, orbs = vectors_and_orbits(D5, [(1, 2, 2), (1, 2, 2), (5,), (5,)])
    c0 = Permutation([1, 2, 3, 4, 0]); cls1 = {c0, c0 ** 4}
    for k, orb in enumerate(orbs):
        v = next(iter(orb)); f = [h for h in v if h.order() == 5]
        bring = (f[0] in cls1) != (f[1] in cls1)
        res = {}
        for w in orb:
            for i in range(4):
                d = cusp(H, w, i); kk = (d['colliding'], d['c'], d['b1'], d['sumg']); res[kk] = res.get(kk, 0) + 1
        print(f'D5 orbit {k} (Bring\'s: {bring}):'); [print('   ', r, n) for r, n in sorted(res.items())]
    j_invariants()

if __name__ == '__main__':
    main()
