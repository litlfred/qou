"""Exact valuation probe for the unit eps = m_e/(q(q-1)). Run: python3 -I probe.py"""
from fractions import Fraction
import itertools, math
import sympy as sp
q = sp.symbols('q')
def val(expr, d):
    """order of vanishing of expr (rational function) at Phi_d(q)"""
    P = sp.cyclotomic_poly(d, q); num, den = sp.fraction(sp.cancel(sp.together(expr)))
    def v(p):
        n = 0; p = sp.Poly(p, q); Pp = sp.Poly(P, q)
        while True:
            Qt, R = sp.div(p, Pp)
            if R.is_zero and not p.is_zero: n += 1; p = Qt
            else: return n
    return v(num) - v(den)
h = q - 1/q; hb = (q-1)/q
cands = {
 'vacuum tr(unknot)=1': sp.Integer(1),
 'eps/m_e = 1/(q(q-1))': 1/(q*(q-1)),
 'q^k/(q-1), k=-3': q**-3/(q-1),
 'q^2/(q-1)': q**2/(q-1),
 'Reeb pressure h^2': h**2,
 'hbar_q': hb,
 'T_q=hbar_q (gas PV=NT)': hb,
 'Planck step 1/hbar_q': 1/hb,
}
print("valuations at Phi_d, d=1..12")
for name, e in cands.items():
    vs = {d: val(e, d) for d in range(1, 13)}
    print(f"{name:28s}", {d: v for d, v in vs.items() if v})
print("\nexact identities")
eps = 1/(q*(q-1))
print("eps*h =", sp.factor(sp.cancel(eps*h)))
print("eps*q^2*hbar_q =", sp.simplify(eps*q**2*hb))
# P2: search eps = +-q^k * p^(a/b) for corpus pressures
press = {'h^2': h**2, 'hbar_q': hb, 'h': h}
hits = []
for (n, p), a, b, k in itertools.product(press.items(), range(-4, 5), range(1, 5), range(-6, 7)):
    if a == 0: continue
    # eps^b = q^(kb) p^a  (exact rational function identity)
    if sp.simplify(eps**b - q**(k*b)*p**a) == 0: hits.append((n, a, b, k))
print("\nP2 exact hits eps=q^k p^(a/b):", hits)
# N: empirical comparison only
q0 = 1.1099785827513808; me = 0.51099895; E = me/(q0*(q0-1))
print(f"\neps = {E:.4f} MeV; ratio to B^1/4=145 MeV: {E/145:.4f}; to rho_L^1/4=2.3e-9 MeV: {E/2.3e-9:.3e}")
# look-elsewhere: constants x coefficients
consts = [q0, q0-1, 1/q0, 1-1/q0, q0**2, q0-1/q0, q0**2-1, (q0**2-1)*q0]
coef = [1, 2, 3, 4, 6, 0.5, 1/3, 0.25]
for tgt, name in [(E/145, 'bag'), ]:
    n = sum(1 for c in consts for k in coef for s in (1, -1, 2, -2) if abs(c**s*k/tgt-1) < 0.01)
    print(f"N look-elsewhere hits within 1% for ratio to {name}: {n} of {len(consts)*len(coef)*4}")
