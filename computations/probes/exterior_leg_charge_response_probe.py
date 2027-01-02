#!/usr/bin/env python3
"""Lead D, exterior leg (docs/audits/2027-01-02-twisted-dirac-yang-mills-gap.md, section 11).

Response -d^2/dtheta^2 log G at theta = 0 for the exterior object on five letters with quantum
weights x_i and charges Q_i: G = F(+1) (plain trace), F(-1) (signed), or their even/odd parts,
F(t) = prod(1 + t x_i e^{i theta Q_i}). Exact (sympy), no float; no comparison with data."""
import sympy as sp
q, th, t = sp.symbols('q theta t', positive=True)
I = sp.I
def resp(letters, which):
    # letters: list of (x, Q); F_t(theta) = prod (1 + t x e^{i theta Q})
    Fp = sp.prod([1 + x*sp.exp(I*th*Q) for x, Q in letters])
    Fm = sp.prod([1 - x*sp.exp(I*th*Q) for x, Q in letters])
    G = {'full': Fp, 'signed': Fm, 'even': (Fp + Fm)/2, 'odd': (Fp - Fm)/2}[which]
    L = sp.log(G)
    r = -sp.diff(L, th, 2)
    r0 = sp.limit(r, th, 0) if which in ('signed',) else sp.simplify(r.subs(th, 0))
    return sp.factor(sp.simplify(r0))
W = [(q**2, sp.Rational(-1,3)), (1, sp.Rational(-1,3)), (q**-2, sp.Rational(-1,3))]
V = [(q, 1), (1/q, 0)]
letters = W + V
for which in ('full', 'even', 'odd'):
    r = resp(letters, which)
    print(which, ':', r, '   at q=1:', sp.nsimplify(r.subs(q, 1)))
# signed trace: check pole
Fm0 = sp.prod([1 - x for x, Q in letters])
print('signed trace F(-1) at theta=0:', sp.simplify(Fm0))
# counts of states and sum Q^2 over even / odd exterior states at q=1
import itertools
ch = [Q for x, Q in letters]
ev = [s for k in range(0,6,2) for s in itertools.combinations(range(5), k)]
od = [s for k in range(1,6,2) for s in itertools.combinations(range(5), k)]
sq = lambda S: sum(sum(ch[i] for i in s)**2 for s in S)
print('even states', len(ev), 'sum Q^2', sq(ev), 'mean', sp.Rational(sq(ev), len(ev)))
print('odd states', len(od), 'sum Q^2', sq(od), 'mean', sp.Rational(sq(od), len(od)))
