import itertools, sympy as sp
q = sp.symbols('q', positive=True)
qi = lambda n: sp.cancel((q**n - q**-n)/(q - 1/q))
r = sp.expand(sp.cancel(2*qi(3)*qi(4) - 1))
P = sp.Poly(sp.expand(r*q**5), q)
exps = sorted(m[0]-5 for m in P.monoms()); co = {m[0]-5: c for m, c in zip(P.monoms(), P.coeffs())}
print('G1 monomial?', len(exps) == 1)
print('G2 exponents/coeffs:', sorted(co.items()), ' parities present:', sorted({e % 2 for e in exps}))
from fractions import Fraction as F
def qint(n, x): return (x**n - x**-n)/(x - 1/x)
def R(x): return 2*qint(3, x)*qint(4, x) - 1
xs = [F(2), F(3), F(5, 2)]
cs = range(-2, 3); hits = []; tot = 0
for a, b, c, d, e, f in itertools.product(cs, repeat=6):
    for k in (1, 2, 3):
        ok = True; nonzero = True
        for x in xs:
            num = a + b*x**(2*k) + c*x**(-2*k); den = d + e*x**(2*k) + f*x**(-2*k)
            if den == 0 or num == 0: nonzero = False; break
            if num/den != R(x): ok = False; break
        if not nonzero: continue
        tot += 1
        if ok: hits.append((a, b, c, d, e, f, k))
print('G3 weight-sum rules equal to r_q at three exact points:', len(hits), 'of ~', 5**6*3, hits[:3])
