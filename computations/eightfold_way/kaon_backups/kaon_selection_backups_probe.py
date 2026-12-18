#!/usr/bin/env python3
"""N40 kaon selection backups (bean qou-mk34). Exact, no floats. See PREREGISTRATION.md.
Options 1 (energy functional) and 2 (rank-3 generation factor)."""
import itertools
import sympy as sp

q = sp.symbols('q', positive=True)
def qi(n): return sp.cancel((q**n - q**-n) / (q - 1/q))
TARGET = sp.cancel(qi(3) * qi(4))

# ---- Option 1 -------------------------------------------------------------
t = q**-2
B1 = sp.Matrix([[-t, 1], [0, 1]]); B2 = sp.Matrix([[1, 0], [t, -t]])
S1, S2 = q * B1, q * B2
assert sp.simplify(S1*S2*S1 - S2*S1*S2) == sp.zeros(2)          # braid relation
for S in (S1, S2):                                                # Hecke relation
    assert sp.simplify((S - q*sp.eye(2)) * (S + sp.eye(2)/q)) == sp.zeros(2)
S1i, S2i = S1.inv(), S2.inv()

def mpow(M, Mi, n): return (M**n) if n >= 0 else (Mi**(-n))

def TD(n1, n2):
    W = mpow(S1, S1i, n1) * mpow(S2, S2i, -n2) * S1 * S2i
    wr = n1 - n2
    return sp.cancel(qi(4) * q**wr + qi(2) * sp.simplify(W.trace()))

def U1(n1, n2):  # q-derivative energy at q=1: -q d/dq log T_D
    T = TD(n1, n2)
    return sp.limit(sp.cancel(-q * sp.diff(T, q) / T), q, 1)

for n1, n2 in [(3, 3), (3, 5)]:
    print(f'T_D(1) clasp({n1},{n2}) =', sp.limit(TD(n1, n2), q, 1))
fam = [(a, b) for a in range(1, 8) for b in range(1, 8)]
U = {w: U1(*w) for w in fam}
print('U(3,3) =', U[(3, 3)], ' U(3,5) =', U[(3, 5)])
pi_, K = U[(3, 3)], U[(3, 5)]
if pi_ != 0 and K != 0:
    r = K / pi_
    print('Test A ratio K/pi =', r, ' squared =', r**2, ' inverse =', 1/r, ' equals 12 (any form)?',
          12 in (r, r**2, 1/r, 1/r**2))
else:
    print('Test A: a functional is zero (pi,K) =', pi_, K, '-> ratio undefined or zero; no 12')
hits = [(a, b) for a in fam for b in fam if U[b] != 0 and U[a] / U[b] == 12]
print('Test B: ordered pairs with U ratio exactly 12:', len(hits), 'of', len(fam)**2, hits[:6])

# ---- Option 2 -------------------------------------------------------------
def d2(a): return qi(a + 1)
def d3(b1, b2): return sp.cancel(qi(b1 + 1) * qi(b2 + 1) * qi(b1 + b2 + 2) / qi(2))
irreps = [(a, (b1, b2), (c1, c2))
          for a in range(4) for b1 in range(4) for b2 in range(4)
          for c1 in range(4) for c2 in range(4) if a + b1 + b2 + c1 + c2 <= 3]
dq = {x: sp.cancel(d2(x[0]) * d3(*x[1]) * d3(*x[2])) for x in irreps}
print('Option 2 search space: irreps', len(irreps), ' ordered pairs', len(irreps)**2)
G = d3(1, 0)
print('Test C: dim_q G =', sp.simplify(G), ' equals [3][4]?', sp.simplify(G - TARGET) == 0)
pairs = [(x, y) for x in irreps for y in irreps if sp.cancel(dq[x] / dq[y] - TARGET) == 0]
print('Test D: pairs with dim_q ratio = [3][4] exactly:', len(pairs), 'of', len(irreps)**2)
for p in pairs[:8]: print('   ', p)
# Test E: irreps (any a) of cost <= 3 whose dim_q is divisible by [4] as a Laurent polynomial
def divisible(f, g):
    r = sp.cancel(f / g); n, d = sp.fraction(r)
    return sp.Poly(sp.expand(n * q**20), q).degree() >= 0 and sp.simplify(d / q**sp.degree(d, q) if d != 1 else 1) in (1,) or d.is_number or sp.denom(sp.together(d)) == 1 and not d.has(q - 1)
def divides_laurent(f, g):
    r = sp.cancel(f / g); n, d = sp.fraction(r)
    return sp.Poly(d, q).is_monomial
has4 = [x for x in irreps if divides_laurent(dq[x], qi(4))]
print('Test E: irreps of cost<=3 with [4] dividing dim_q:', len(has4), [(x, x[0]) for x in has4][:8])
print('   of those with sl2 label a<=2:', [x for x in has4 if x[0] <= 2])
