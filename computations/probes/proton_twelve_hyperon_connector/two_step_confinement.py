"""Preregistered (2026-12-26 16:09Z, owner card "Run the two-step probe"; before any hyperon mass):
(A) two-step candidates V^3 * (g1 V g1^-1) * (g2 V g2^-1), reduced g1, g2 of length <= 3 (Xi-like, two
d->s connectors); (B) one-step candidates V^3 * g V g^-1 with reduced g of length <= 6.
Criterion as in connector_confinement.py: chi_(2,1)(w) >= 0 on all of 1 < q <= 23/20
(prop:gamma-gamma-endpoint-selection). Distinct characters counted once. Exact arithmetic:
Laurent polynomials over Z (matrices scaled to polynomial entries), sign by real-root isolation."""
import itertools
import sympy as sp

q = sp.symbols('q')
# (2,1) block, scaled: T1 = [[q,1],[0,-1/q]] etc.  Work with q*T to stay polynomial.
Q = sp.Poly
def P(e): return sp.Poly(e, q)
# entries as sympy rational functions, simplified via cancel at the end only for traces
T1 = sp.Matrix([[q, 1], [0, -1/q]]); T2 = sp.Matrix([[-1/q, 0], [1, q]])
gen = {'a': T1, 'A': T1.inv(), 'b': T2, 'B': T2.inv()}
inv = {'a': 'A', 'A': 'a', 'b': 'B', 'B': 'b'}
LO, HI = sp.Integer(1), sp.Rational(23, 20)
cache = {'': sp.eye(2)}
def mat(w):
    if w in cache: return cache[w]
    m = (mat(w[:-1]) * gen[w[-1]]).applyfunc(sp.cancel)
    cache[w] = m
    return m
def reduced(n):
    out = ['']
    for k in range(1, n + 1):
        for t in itertools.product('aAbB', repeat=k):
            w = ''.join(t)
            if all(w[i] != inv[w[i + 1]] for i in range(len(w) - 1)):
                out.append(w)
    return out
def conj(g): return g + 'aB' + ''.join(inv[c] for c in reversed(g))
def nonneg(expr):
    num, den = sp.fraction(sp.cancel(expr))
    p = sp.Poly(sp.expand(num * den), q)
    roots = [r for r in p.real_roots() if LO < r <= HI]
    pts = sorted(set([LO] + roots + [HI]))
    return all(p.eval((x + y) / 2) >= 0 for x, y in zip(pts, pts[1:])) and p.eval(HI) >= 0
V3 = mat('aB' * 3)
def run(label, conjs):
    seen = {}
    for cs in conjs:
        m = V3
        for c in cs: m = m * mat(c)
        chi = sp.cancel(m.trace())
        if chi not in seen:
            seen[chi] = cs
    confined = [cs for chi, cs in seen.items() if nonneg(chi)]
    print(f"{label}: distinct classes {len(seen)}, confined {len(confined)}")
    for cs in confined: print("  confined:", cs)
g3 = reduced(3)
run("A two-step |g|<=3", [(conj(a), conj(b)) for a in g3 for b in g3])
run("B one-step |g|<=6", [(conj(g),) for g in reduced(6)])
