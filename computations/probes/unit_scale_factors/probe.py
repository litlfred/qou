"""Unit and scale-factor survey. Exact Fractions at q=9/4 for closure, mpmath (substrate dps) at the proton pin.
Measured constants (CODATA 2022) appear only in comparison lines, never in a derivation."""
from fractions import Fraction as F
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from mpmath import mp, mpf as D
from qou_substrate.precision import COMPUTE_DPS
from qou_substrate.constants import Q_50_DIGIT_STR, M_E_MEV_STR
mp.workdps(COMPUTE_DPS).__enter__()  # substrate precision for the whole run, not a local choice
Q0 = D(Q_50_DIGIT_STR)  # proton pin from the constants module

def prims(q, sq):  # sq = sqrt(q), passed in so exact and Decimal share one code path
    h = (q-1)/q; c = 1/(q-1); G = q*q/(q-1)**4
    lI, tI = 1, 1/h
    lG, tG = sq, sq*(q-1)
    mG = (q-1)**2/(q*sq)
    return dict(h=h, c=c, G=G, lI=lI, tI=tI, lG=lG, tG=tG, mG=mG, EG=mG*c*c, EI=h*h)

print("== U1 exact closure at q=9/4 (sqrt q = 3/2)")
p = prims(F(9,4), F(3,2))
chk = {
 "triple c=lG/tG": p["lG"]/p["tG"] == p["c"],
 "triple hbar=EG*tG": p["EG"]*p["tG"] == p["h"],
 "triple G*(h/c)^2=1": p["G"]*(p["h"]/p["c"])**2 == 1,
 "LayerI c=lI/tI": F(p["lI"])/p["tI"] == p["c"],
}
for k, v in chk.items(): print(f"  {k}: {v}")
print("  LayerI c/(lI/tI) =", p["c"]/(F(p["lI"])/p["tI"]), "= q/(q-1)^2 =", F(9,4)/(F(5,4)**2))
print("  c*hbar =", p["c"]*p["h"], "= 1/q =", 1/F(9,4))
print("  E0/m_e = c^2*hbar =", p["c"]**2*p["h"], "= 1/(q(q-1)) =", 1/(F(9,4)*F(5,4)))

print("== U2 scale factors at q0")
q = Q0; sq = mp.sqrt(q); p = prims(q, sq)
print("  lG/lI =", p["lG"], " (sqrt q)")
print("  tI/tG =", p["tI"]/p["tG"], " vs sqrt(q)*c^2 =", sq*p["c"]**2)
print("  EG/EI =", p["EG"]/p["EI"], " vs sqrt(q)*c^2 =", sq*p["c"]**2)
print("  c / (lI/tI) =", p["c"]/(1/p["tI"]), " vs q/(q-1)^2 =", q/(q-1)**2)

print("== U3 candidate step energies (m_e units) and kelvin  [comparison: m_e c^2=0.51099895069 MeV, k_B=8.617333262e-11 MeV/K]")
ME = D(M_E_MEV_STR); KB = D("8.617333262e-11"); T = p["h"]
cands = {"m_e": D(1), "m_e c^2": p["c"]**2, "E0=m_e c^2 hbar": p["c"]**2*p["h"],
         "m_e c^2 hbar^2": p["c"]**2*p["h"]**2,
         "B3 U-1 unit m_e/f": (q**4+1)/(q*q*(q*q-1)),
         "B4 class unit m_e q^3/[4]": q**3/(q**3+q+1/q+1/q**3),
         "B4c class unit times c^2": q**3/(q**3+q+1/q+1/q**3)*p["c"]**2}
for k, e in cands.items():
    Emev = e*ME
    print(f"  E_step={k:28s} {e:.6f} m_e = {Emev:.4f} MeV;  T_q*E = {T*Emev:.5f} MeV = {T*Emev/KB:.3e} K")

print("== U4 E_step making T_q = 300 K")
E300 = D(300)*KB/T
print(f"  E_step = {E300*D(10)**6:.4f} eV = {E300/ME:.3e} m_e")

print("== U5 gravity chart: m_e in step-mass units if G_q = G_Newton")
mP = D("1.220890e22")  # MeV, comparison
x = ME/mP*p["mG"]
print(f"  m_e/m_P = {ME/mP:.4e}; m_P^G = {p['mG']:.6f}; m_e = {x:.4e} step masses; step mass = {1/x:.3e} m_e")

print("== U6 Reeb-step thermal energy")
lnq = mp.log(q); eps = p["h"]*lnq
print(f"  ln q = {lnq:.8f}; eps = hbar ln q = {eps:.8f}; eps/T = {eps/T:.8f}")
print(f"  eps vs E_I=hbar^2: ratio {eps/p['EI']:.6f} = ln q / hbar")

print("== backups: Compton clock / Layer I clock / triple clock (m_e = unit mass, hbar=hbar_q, c=c_q)")
tC = p["h"]/(p["c"]**2)
print(f"  t_C = hbar/(m c^2) = {tC:.6e}; t_C/t_I = {tC/p['tI']:.6e}; t_C/t_G = {tC/p['tG']:.6e} (= m_P^G)")
lam = p["h"]/p["c"]
print(f"  Compton length hbar/(m c) = {lam:.6e} = (q-1)^2/q ; ratio to lG {lam/p['lG']:.6e}")

print("== C1-C2 clock unification (PREREGISTRATION_CLOCKS.md)")
lI2 = p["c"]*p["tI"]
lam = (q-1)**2/sq
print("  l_I' = c t_I =", lI2, " = q/(q-1)^2:", q/(q-1)**2)
print("  l_G/l_I' =", p["lG"]/lI2, " t_G/t_I =", p["tG"]/p["tI"], " lam =", lam, " q*m_G =", q*p["mG"])
print("  T_c = t_G/hbar =", p["tG"]/p["h"], " q^(3/2) =", q*sq, " 1/E_G =", 1/p["EG"])
# exact check at q=9/4
qq=F(9,4); s=F(3,2); pp=prims(qq,s)
print("  exact q=9/4: T_c = q^(3/2):", pp["tG"]/pp["h"]==qq*s, " lam = q m_G:", pp["tG"]/pp["tI"]==qq*pp["mG"])

print("== G1-G3 gravity reduction (PREREGISTRATION_GRAVITY.md), exact at q=9/4 and q=7/3")
for qq in (F(9,4), F(7,3)):
    h = (qq-1)/qq; eta = (2*qq-1)/qq**3
    S = eta*h*h/(1-h*h)
    e = -1/qq
    print(f"  q={qq}: S=h^2/q: {S==h*h/qq}  S=(q-1)^2/q^3: {S==(qq-1)**2/qq**3}  eta=(1-h^2)/q: {eta==(1-h*h)/qq}  S=-e(1+e)^2: {S==-e*(1+e)**2}")
    G = qq**2/(qq-1)**4
    print(f"     G=q c^3/hbar: {G==qq*(1/(qq-1))**3/h}   l_G^2=hbar G/c^3 = q: {h*G*(qq-1)**3==qq}")
