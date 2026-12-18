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
# N: empirical comparison only, in exact rationals (no float arithmetic).
# Inputs are labelled exact decimal strings, read as Fractions.
INPUTS = {
    # q0: the proton-pin cut, 17 significant digits (corpus Q0_PROTON_PIN,
    # scripts/drain-literals-to-named-inputs.py); a derived value, not measured.
    'q0': '1.1099785827513808',
    # m_e in MeV: CODATA 2018/2022 electron mass energy 0.51099895069(16) MeV,
    # truncated to the 8 digits this probe was preregistered with.
    'm_e_MeV': '0.51099895',
    # Comparison scales (rough, order-of-magnitude): MIT bag constant B^(1/4)
    # ~ 145 MeV; dark-energy density rho_L^(1/4) ~ 2.3e-9 MeV.
    'bag_quarter_MeV': '145',
    'rhoL_quarter_MeV': '2.3e-9',
}
X = {k: Fraction(v) for k, v in INPUTS.items()}
def fix(x, k):
    """exact x rounded to k decimals (half-even), as text"""
    n = round(Fraction(x) * 10**k); sgn = '-' if n < 0 else ''; n = abs(n)
    s = str(n).rjust(k + 1, '0'); return f"{sgn}{s[:-k]}.{s[-k:]}" if k else f"{sgn}{s}"
def sci(x, k):
    """exact x > 0 in k-decimal scientific notation, as text"""
    x = Fraction(x); e = 0
    while x >= 10: x /= 10; e += 1
    while x < 1: x *= 10; e -= 1
    m = round(x * 10**k)
    if m >= 10**(k + 1): m //= 10; e += 1   # exact; m was 10^(k+1)
    s = str(m); return f"{s[0]}.{s[1:]}e{'+' if e >= 0 else '-'}{abs(e):02d}"
q0, me = X['q0'], X['m_e_MeV']; E = me/(q0*(q0-1))
print(f"\neps = {fix(E, 4)} MeV; ratio to B^1/4=145 MeV: {fix(E/X['bag_quarter_MeV'], 4)}; to rho_L^1/4=2.3e-9 MeV: {sci(E/X['rhoL_quarter_MeV'], 3)}")
# look-elsewhere: constants x coefficients (all exact rationals)
consts = [q0, q0-1, 1/q0, 1-1/q0, q0**2, q0-1/q0, q0**2-1, (q0**2-1)*q0]
coef = [Fraction(1), Fraction(2), Fraction(3), Fraction(4), Fraction(6), Fraction(1, 2), Fraction(1, 3), Fraction(1, 4)]
for tgt, name in [(E/X['bag_quarter_MeV'], 'bag'), ]:
    n = sum(1 for c in consts for k in coef for s in (1, -1, 2, -2) if abs(c**s*k/tgt-1) < Fraction(1, 100))
    print(f"N look-elsewhere hits within 1% for ratio to {name}: {n} of {len(consts)*len(coef)*4}")
