"""Exact checks for 2027-01-02-ten-edges-of-two-joined-tetrahedra.md."""
import sympy as sp, itertools
from math import comb
q = sp.symbols('q')
def nb(n): return sum(q**(n-1-2*i) for i in range(n))
# two simplices of dimension e glued along a facet with e corners: 2 tips, always
for e in range(1, 12):
    A, B = set(range(e)) | {'x'}, set(range(e)) | {'y'}
    E = {frozenset(p) for X in (A, B) for p in itertools.combinations(X, 2)}
    assert len(E) == comb(e+2, 2)-1
print('two simplices joined along a facet: 2 tips, edges C(e+2,2) - 1, one edge missing (e <= 11); e = 3:', comb(5, 2)-1)
print('missing pairs for d tips:', {d: comb(d, 2) for d in range(1, 6)})
w = [4, 2, 0, -2, -4]; pairs = sp.expand(sum(q**(a+b) for a, b in itertools.combinations(w, 2)))
assert pairs == sp.expand(nb(7)+nb(3)) == sp.expand(sp.cancel(nb(5)*nb(4)/nb(2))) != sp.expand(nb(10))
print('pairs of five equal strands: [5][4]/[2] = [7] + [3], not [10]')
parts = nb(3)+nb(2)*nb(3)+1; nine = sp.expand(nb(3)+nb(2)*nb(3)); assert nine != sp.expand(nb(9)) and sp.expand(parts) != sp.expand(nb(10))
print('by sectors: triangle [3], tips to triangle [2][3], tip to tip 1; nine edges count as [3]([2] + 1), not [9]')
# the book's conductance of the two joined tetrahedra, tip to tip, spokes q and 1/q; then the unit tenth edge
v = sp.symbols('v'); s = sp.solve(q*(1-v)-v/q, v)[0]; C = sp.cancel(3*q*(1-s)); assert sp.cancel(C-3/nb(2)) == 0
t = sp.cancel(1/(C*(C+1))); assert sp.cancel(t-nb(2)**2/(3*(3+nb(2)))) == 0 and sp.cancel(t*nb(9)*nb(10)-1) != 0
print('conductance 3/[2] before and 1 + 3/[2] after the tenth edge; no [9], no [10]')
def edges(d, e): return [p for p in itertools.combinations(range(d+e), 2) if p[1] >= d]
for d, e in ((1, 2), (2, 1), (2, 2), (1, 3), (2, 3)):
    E = edges(d, e); deg = sorted(sum(1 for f in E if f != g and set(f) & set(g)) for g in E)
    print(f'd={d} e={e}: {len(E)} edges, neighbours of each {deg}:', 'a line' if deg == [1, 1]+[2]*(len(E)-2) else 'not a line')
print('three edges:', [(d, e) for d in range(9) for e in range(9) if e*(e-1)//2+d*e == 3])
