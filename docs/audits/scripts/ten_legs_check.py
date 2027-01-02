"""Exact checks for 2027-01-02-ten-legs-of-one-generation.md."""
import sympy as sp, itertools
from fractions import Fraction as F
q = sp.symbols('q')
def nb(n): return sum(q**(n-1-2*i) for i in range(n))
def legs(n):
    N = 2**n; add = []
    for i in range(n):
        M = {}
        for s in range(N):
            if not s >> i & 1: M[(s | 1 << i, s)] = (-1)**bin(s & ((1 << i)-1)).count('1')
        add.append(M)
    return add, [{(b, a): v for (a, b), v in M.items()} for M in add]
def mm(A, B):
    R = {}; col = {}
    for (a, b), v in B.items(): col.setdefault(a, []).append((b, v))
    for (a, b), v in A.items():
        for c, w in col.get(b, []): R[(a, c)] = R.get((a, c), 0)+v*w
    return {k: v for k, v in R.items() if v}
def ad(A, B, s=1):
    R = dict(A)
    for k, v in B.items(): R[k] = R.get(k, 0)+s*v
    return {k: v for k, v in R.items() if v}
for n in range(1, 6):
    a, b = legs(n); L = a+b; I = {(s, s): 1 for s in range(2**n)}
    for i, j in itertools.product(range(2*n), repeat=2): assert ad(mm(L[i], L[j]), mm(L[j], L[i])) == (I if abs(i-j) == n else {})
print('add and remove: 2n legs with {leg, leg} = the pairing of add with remove only (n <= 5), so the symmetry is O(2n), not GL(2n)')
# q-dimensions for so(2n), rho = (n-1, ..., 0)
for n in range(2, 8):
    r = list(range(n-1, -1, -1)); vec = sp.expand(sum(q**(2*x)+q**(-2*x) for x in r)); assert vec == sp.expand(nb(2*n-1)+1)
    w = [s*x+t*y for x, y in itertools.combinations(r, 2) for s in (1, -1) for t in (1, -1)]
    adj = n+sum(q**(2*x) for x in w); glp = sp.cancel(nb(2*n)*nb(2*n-1)/nb(2))
    assert sp.expand(adj-glp) != 0 and adj.subs(q, 1) == glp.subs(q, 1) == n*(2*n-1)
    assert sp.expand(adj*nb(2)-(nb(2*n)*nb(2*n-1))) != 0
print('so(2n): legs count as [2n-1] + 1, not [2n]; pairs of legs do not count as [2n][2n-1]/[2] (n = 2..7)')
for d, e in itertools.product(range(1, 6), repeat=2):
    assert sp.expand(2*nb(d)+2*nb(e)-nb(2*(d+e))) != 0
print('with the crossings of V and W: legs count as 2[d] + 2[e], never [2(d+e)] (d, e <= 5)')
print('n with n(n-1)/2 = 2n:', [n for n in range(1, 500) if n*(n-1)//2 == 2*n])
# the charge as a sum of two-leg operators Q_i (add_i remove_i - 1/2)
Q = [F(1), F(0)]+[F(-1, 3)]*3; ev = [sum(c for i, c in enumerate(Q) if s >> i & 1) for s in range(32)]
cs = [e-sum(Q)/2 for e in ev]; unit = F(1, 4)*32
print('charge of the five letters (1, 0, -1/3 x 3): size of the charge in units of one pair:', sum(c*c for c in cs)/unit, '= sum of squares', sum(c*c for c in Q))
print('(d,e): 2n(2n-1)', {(d, e): 2*(d+e)*(2*(d+e)-1) for d in (1, 2, 3) for e in (1, 2, 3) if d <= e})
r = [4, 3, 2, 1, 0]; adj = 5+sum(q**(2*(s*x+t*y)) for x, y in itertools.combinations(r, 2) for s in (1, -1) for t in (1, -1))
assert sp.expand(adj-nb(9)*nb(5)*(q**2-1+q**-2)) == 0; print('n = 5: pairs of legs count as [9][5](q^2 - 1 + q^-2), against [9][10]/[2]')
