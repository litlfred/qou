"""Selection-rule probe for the depletion weight; see PREREGISTRATION-selection-rule.md."""
import json, itertools
import sympy as sp
q = sp.symbols('q', positive=True)
two = q + 1/q
Ublk = sp.Matrix([[q, -1], [-1, 1/q]])
U2 = sp.zeros(4); U2[1:3, 1:3] = Ublk
U1 = sp.kronecker_product(U2, sp.eye(2)); U2_ = sp.kronecker_product(sp.eye(2), U2)
I = sp.eye(8)
mu = sp.diag(q, 1/q); M = sp.kronecker_product(sp.kronecker_product(mu, mu), mu)
def tr(x): return sp.simplify((M*x).trace()/two**3)
f2 = I - U1/two
f3 = sp.simplify(f2 - (two/(q**2+1+q**-2)) * f2*U2_*f2)
z = sp.simplify(I - f3)
target = (q**2+1+q**-2)/two**2
out = {}
def rec(name, v):
    v = sp.simplify(v); out[name] = {'value': str(sp.factor(v)), 'at_q1': str(v.subs(q, 1)),
                                    'selects_tr_f2': sp.simplify(v - target) == 0}
# R1: classical nucleon state, spin swap on slots 1,2
Q = [(s, f) for s in (0, 1) for f in (0, 1)]
def pUp(x):
    nD = sum(1 for a in x if a[1] == 1); nDn = sum(1 for a in x if a[0] == 1)
    nDd = sum(1 for a in x if a == (1, 1))
    return (2 if nDd == 1 else -1) if (nD == 1 and nDn == 1) else 0
norm = sum(pUp(x)**2 for x in itertools.product(Q, Q, Q))
swap = sum(pUp(x) * pUp(((x[1][0], x[0][1]), (x[0][0], x[1][1]), x[2])) for x in itertools.product(Q, Q, Q))
out['R1 nucleon pair spin-symmetric probability (q=1)'] = {'norm': norm, '<p|P12spin|p>': swap,
    'value': str(sp.Rational(1, 2)*(1 + sp.Rational(swap, norm)))}
rec('R2 nucleon (2,1) block: tr(f2 z)/tr(z)', tr(f2*z)/tr(z))
rec('R3 spin-3/2 block: tr(f2 f3)/tr(f3)', tr(f2*f3)/tr(f3))
rec('R4 tracial state: tr(f2 (x) 1)', tr(f2))
s1 = I - U1/q; s2i = I - q*U2_   # s = 1 - q^-1 U, inverse 1 - q U
beta = (s1*s2i)**3
rec('R5a proton braid: tr(beta f2)/tr(beta)', tr(beta*f2)/tr(beta))
rec('R5b proton braid in (2,1) block: tr(beta f2 z)/tr(beta z)', tr(beta*f2*z)/tr(beta*z))
out['checks'] = {'s s^-1 = 1': sp.simplify(s1*(I - q*U1) - I) == sp.zeros(8),
                 'braid relation': sp.simplify(s1*(I - U2_/q)*s1 - (I - U2_/q)*s1*(I - U2_/q)) == sp.zeros(8),
                 'f3 idempotent': sp.simplify(f3*f3 - f3) == sp.zeros(8)}
for k, v in out.items():
    if isinstance(v, dict):
        out[k] = {a: (bool(b) if isinstance(b, (bool, sp.logic.boolalg.BooleanAtom)) else b) for a, b in v.items()}
print(json.dumps(out, indent=1, default=str))
json.dump(out, open('selection_rule_result.json', 'w'), indent=1, default=str)
