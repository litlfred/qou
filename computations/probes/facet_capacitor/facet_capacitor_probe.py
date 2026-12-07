"""Facet-as-capacitor probe (issue 12162). Preregistration committed first. mpmath only, no float64 arithmetic."""
from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf, sqrt
mp.dps = 50
a = mpf(1)
A_f = sqrt(3) / 4 * a**2                       # regular triangle area (eps = 1)
r_tet = a * sqrt(6) / 12                       # tet centre -> facet
r_oct = a / sqrt(6)                            # oct centre -> facet
C_to = A_f / (r_tet + r_oct)
C_tt = A_f / (2 * r_tet)
out = {}
print("G1 C_to=%s (1/sqrt2=%s)  C_tt=%s (3/(2sqrt2)=%s)  ratio=%s" % (
    mp.nstr(C_to, 15), mp.nstr(1/sqrt(2), 15), mp.nstr(C_tt, 15), mp.nstr(3/(2*sqrt(2)), 15), mp.nstr(C_to/C_tt, 15)))
G1 = abs(C_to - 1/sqrt(2)) < mpf(10)**-40 and abs(C_tt - 3/(2*sqrt(2))) < mpf(10)**-40 and abs(C_to/C_tt - mpf(2)/3) < mpf(10)**-40
print("G1 held:", G1)
# G2: gap scaling cancels in ratios
d = mpf(10)**-35
print("G2 ratio at gap delta:", mp.nstr((A_f/d/(r_tet+r_oct))/(A_f/d/(2*r_tet)), 15))
# E1 evenness: E(Q)=Q^2/2C
C = C_to
E = lambda Q: Q**2 / (2*C)
print("E1 E(Q)-E(-Q) =", E(mpf('0.3')) - E(mpf('-0.3')), " (zero => even)")
# S1 ensembles around an edge with t facets (equal C)
print("S1 t: clampedV-share, clampedQ-share(1/t), R4=min(1,2/t)")
for t in range(1, 8):
    print("  ", t, 1, mpf(1)/t, min(mpf(1), mpf(2)/t))
# S2 triangle network: closing facet vs two-facet series path
Cd = mpf(1); Cp = Cd/2
share_net = Cd/(Cd+Cp)
q0 = Q_MP; h = q0 - 1/q0
zD = q0**3/(q0**2+1)
obs_sig, obs_sinv = mpf('0.993219230211'), mpf('0.976283303885')
print("S2 network closing share %s ; observed closing/z: sigma %s sigma^-1 %s" % (mp.nstr(share_net,6), obs_sig, obs_sinv))
print("   S2 (network fails) held:", abs(share_net-obs_sig) > mpf('0.3') and abs(share_net-obs_sinv) > mpf('0.3'))
# S3
import json as _json, pathlib as _pl
_z = _json.loads((_pl.Path(__file__).resolve().parent.parent / 'b4-connected-bar-parity.witness.json').read_text())['result']['z']
sh_s, sh_i = mpf(_z['q']), mpf(_z['qinv'])
print("S3 zD=%s h=%s share(s)-share(s^-1)=%s diff-h=%s" % (mp.nstr(zD,12), mp.nstr(h,12), mp.nstr(sh_s-sh_i,12), mp.nstr(sh_s-sh_i-h,3)))
print("   S3 held (|diff-h|<1e-9):", abs(sh_s-sh_i-h) < mpf('1e-9'))
# S4 post hoc
r = (1-obs_sinv)/(1-obs_sig); g = zD/(zD-h)
print("S4 deficit ratio=%s ; (z/(z-h))^k:" % mp.nstr(r,6), [mp.nstr(g**k,6) for k in range(1,5)])
print("   hits within 3%:", [k for k in range(1,5) if abs(g**k/r-1) < mpf('0.03')])
# T1
print("T1 Tait weight -q^s[2] at q0, s=+1:", mp.nstr(-q0*(q0+1/q0),8), "(negative: not a positive capacitance)")

# ---- Preregistration 2 (PREREGISTRATION_FORCE.md)
from mpmath import acos, log, diff
import sympy as sp
print("--- D1")
eps, Aa, V, Q = mpf(1), mpf('0.7'), mpf('1.3'), mpf('0.4')
U_V = lambda g: eps*Aa*V**2/(2*g)
g0 = mpf('0.05')
F_V = -diff(U_V, g0)
print("D1 fixed V: F*g - U =", mp.nstr(F_V*g0 - U_V(g0), 3))
U_Q = lambda g: Q**2*g/(2*eps*Aa)
print("D1 fixed Q: F at g=.05,.5 :", mp.nstr(-diff(U_Q, g0),12), mp.nstr(-diff(U_Q, mpf('0.5')),12), " Q^2/(2 eps A)=", mp.nstr(Q**2/(2*eps*Aa),12))
print("--- D2")
th = acos(mpf(1)/3); h = sqrt(3)/2
_r, _a, _th, _h = sp.symbols("r a th h", positive=True)
_prim = sp.integrate(_a*(1-_r/_h)/(_r*_th), _r)          # exact antiderivative
def Cw(delta):
    r0 = delta/th
    val = (_prim.subs({_r: sp.Float(str(h), 60)}) - _prim.subs({_r: sp.Float(str(r0), 60)})).subs({_a: 1, _th: sp.Float(str(th), 60), _h: sp.Float(str(h), 60)})
    return mpf(str(sp.N(val, 55)))
for dl in [mpf(10)**-5, mpf(10)**-20, mpf(10)**-35]:
    cf = (a/th)*(log(th*h/dl) - 1 + dl/(th*h))
    print("delta=%s quad=%s closed=%s" % (mp.nstr(dl,2), mp.nstr(Cw(dl),12), mp.nstr(cf,12)))
c1, c2 = Cw(mpf(10)**-20), Cw(mpf(10)**-35)
print("C_w(1e-35)/C_w(1e-20) =", mp.nstr(c2/c1, 8), "(not 1: gap not fixed; only ln dependence)")
print("--- D3")
x = mpf(1)/3                      # in units of g0
k = 1; Uspr = k*x**2/2
Fe = k*x                          # force at pull-in
Ue = Fe*(1-x)                     # U = F g at fixed V
print("D3 pull-in x=g0/3: U_elec/U_spring =", mp.nstr(Ue/Uspr, 10))
