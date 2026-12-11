"""Exact T1-T3 probe; see T123_PREREGISTRATION.md. sympy only, no floats."""
import itertools
import sympy as sp
q = sp.symbols('q', positive=True)
h = q - 1/q
b2 = q + 1/q
o = h/b2
def is_monomial(f):
    f = sp.together(sp.simplify(f))
    for m, n in itertools.product(range(-8, 9), repeat=2):
        g = sp.simplify(f/(q**m*b2**n))
        if g.free_symbols == set() or sp.simplify(sp.diff(g, q)) == 0:
            return (m, n, sp.nsimplify(g))
    return None
framework = {}
for a in (-2, -1, 1, 2):
    framework[f'(1+o)^{a}'] = (1+o)**a
    framework[f'(1-o)^{a}'] = (1-o)**a
decoys = {'1/(1+2o)': 1/(1+2*o), '1+o^2': 1+o**2, '1+h': 1+h, '(1+o)/(2+o)': (1+o)/(2+o)}
res = {}
print('T1')
t1 = True
for k, f in framework.items():
    r = is_monomial(f); print(' fw', k, r); t1 &= r is not None
for k, f in decoys.items():
    r = is_monomial(f); print(' decoy', k, r); t1 &= r is None
res['T1'] = t1
print('T2')
bar = lambda f: f.subs(q, 1/q)
t2 = True
for k, f in framework.items():
    ev = sp.simplify(bar(f) - f) == 0
    print(' fw', k, 'bar-even' if ev else 'not bar-even'); t2 &= not ev
for a in (1, 2):
    lr = sp.simplify(bar((1+o)**a*(1-o)**a) - (1+o)**a*(1-o)**a) == 0
    print(' LR product', a, lr); t2 &= lr
for k, f in {'(1-o^2)^1': 1-o**2, '(1-o^2)^2': (1-o**2)**2, '1+o^2': 1+o**2}.items():
    ev = sp.simplify(bar(f) - f) == 0
    print(' decoy', k, 'bar-even' if ev else 'NOT bar-even'); t2 &= ev
res['T2'] = t2
print('T3')
oo = lambda x: (x**2-1)/(x**2+1)
P = lambda k: (1+o)**k
R = lambda k: 1 + oo(q**k)
d1 = sp.simplify(P(1) - R(1))
d2 = sp.factor(sp.simplify(P(2) - R(2)))
lim = sp.limit(P(2) - R(2), q, 1)
print(' k=1 diff', d1, '| k=2 diff', d2, '| q->1 limit', lim)
res['T3'] = (d1 == 0 and d2 != 0 and lim == 0)
print(' report only at q0=1.1099785827513808 (not scored):', sp.N(P(2).subs(q, sp.Rational('1.1099785827513808')), 12), sp.N(R(2).subs(q, sp.Rational('1.1099785827513808')), 12))
print(res); assert all(res.values())
