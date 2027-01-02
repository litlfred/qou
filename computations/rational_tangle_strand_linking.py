"""Linking contribution L(F) of a rational tangle with odd numerator and odd denominator.

A rational tangle T(F) with F = a/b, a and b odd, connects its ends NW-SE and SW-NE, like one crossing.
Orient the strands NW -> SE and SW -> NE. L(F) is half the signed count of crossings between the two
strands. Reidemeister moves II and III inside the tangle keep this count, and move I changes only
self-crossings. By Conway's theorem, tangles with the same fraction are isotopic rel boundary, so L(F)
depends only on F. The script also checks this on random twist words.

If the crossing of a link diagram between components i and j is replaced by T(F), then lk_ij changes
by L(F) - L(1), up to a sign fixed by the orientations.

Exact arithmetic only (Fractions). Checks: 2-bridge links b(2,1), b(4,1), b(8,3), b(10,3), b(12,5) have
|lk| = 1, 2, 0, 3, 2.
"""
import random, sys
from fractions import Fraction as Fr
from sympy import primerange, legendre_symbol as ls

def word(F):
    w = []
    while F != 0:
        if F >= 1: w.append('H'); F -= 1
        elif F > 0: w.append('V'); F = F / (1 - F)
        else: raise ValueError("positive fractions only")
    return ''.join(w[::-1])

def build(ops):
    C = {'NW': (0, 0), 'NE': (0, 1), 'SW': (1, 0), 'SE': (1, 1)}; X = []; F = (0, 1)
    for op in ops:
        a, b = F
        if op in 'Hh':
            t, bt = C['NE'], C['SE']
            X.append(((bt, (1, 1)), (t, (1, -1))) if op == 'H' else ((t, (1, -1)), (bt, (1, 1))))
            C['NE'], C['SE'] = bt, t; F = (a + b, b) if op == 'H' else (a - b, b)
        else:
            l, r = C['SW'], C['SE']
            X.append(((r, (-1, -1)), (l, (1, -1))) if op == 'V' else ((l, (1, -1)), (r, (-1, -1))))
            C['SW'], C['SE'] = r, l; F = (a, a + b) if op == 'V' else (a, b - a)
    return C, X, F

def half_count(C, X, ends):
    ex = {C[ends[0]][0]: C[ends[1]][1], C[ends[2]][0]: C[ends[3]][1]}
    s = 0
    for (o, do), (u, du) in X:
        if o[0] == u[0]: continue
        do = do if o[1] == ex[o[0]] else (-do[0], -do[1])
        du = du if u[1] == ex[u[0]] else (-du[0], -du[1])
        s += 1 if do[0] * du[1] - do[1] * du[0] > 0 else -1
    return Fr(s, 2)

def L(a, b):
    C, X, _ = build(word(Fr(a, b)))
    assert C['NW'][0] == C['SE'][0]
    return half_count(C, X, ('NW', 'SE', 'SW', 'NE'))

def lk_two_bridge(a, b):
    C, X, _ = build(word(Fr(a, b)))
    assert C['NW'][0] == C['NE'][0]
    return half_count(C, X, ('NW', 'NE', 'SW', 'SE'))

if __name__ == "__main__":
    assert [abs(lk_two_bridge(*f)) for f in [(2, 1), (4, 1), (8, 3), (10, 3), (12, 5)]] == [1, 2, 0, 3, 2]
    random.seed(0); seen = {}
    for _ in range(50000):
        ops = ''.join(random.choice('HhVv') for _ in range(random.randint(1, 9)))
        C, X, (a, b) = build(ops)
        if b < 0: a, b = -a, -b
        if b == 0 or C['NW'][0] != C['SE'][0]: continue
        v = half_count(C, X, ('NW', 'SE', 'SW', 'NE'))
        assert seen.setdefault(Fr(a, b), v) == v
    print("L depends only on the fraction:", len(seen), "fractions checked")
    for f in [(1, 1), (3, 1), (29, 5), (41, 5), (5, 29), (5, 41)]:
        print("L(%d/%d) = %s, word %s" % (f[0], f[1], L(*f), word(Fr(*f))))
    ps = [p for p in primerange(3, 400) if p % 4 == 1]
    T = [(x, y, z) for x in ps for y in ps for z in ps if len({x, y, z}) == 3
         and ls(x, y) == 1 and ls(y, z) == 1 and ls(x, z) == 1]
    vals = sorted({L(y, x) for x, y, z in T})
    print(len(T), "admissible triples below 400; L(p2/p1) takes", len(vals), "values, from", vals[0], "to", vals[-1])
