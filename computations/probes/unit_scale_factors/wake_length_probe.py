"""Does the wake healing length l = hbar_q/(2 kappa c_q) coincide with a corpus length or fix kappa?
Scope (a), Conditional. mpmath at the proton pin; no measured value enters."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from mpmath import mp, mpf, sqrt
from qou_substrate.precision import COMPUTE_DPS
from qou_substrate.constants import Q_50_DIGIT_STR
mp.workdps(COMPUTE_DPS).__enter__()
q = mpf(Q_50_DIGIT_STR); h = (q-1)/q; c = 1/(q-1)
f = q**2*(q**2-1)/(q**4+1)
kap = {"m_e": mpf(1), "E0/m_e = c^2 hbar": c**2*h, "U-1 unit m_e/f": 1/f, "c^2": c**2, "class unit q^3/[4]": q**3/((q**4-q**-4)/(q-1/q))}
lens = {"l_I = 1 (Layer I)": mpf(1), "l_I' = c t_I = q/(q-1)^2": q/(q-1)**2, "l_G = sqrt q": sqrt(q), "hbar_q": h}
print("wake l = hbar_q/(2 kappa c_q) for each kappa candidate (step units):")
for k, v in kap.items():
    l = h/(2*v*c); print(f"  kappa = {k:22s} {mp.nstr(v,8):>12s}  l = {mp.nstr(l,8)}")
print("kappa needed for l to equal each corpus length: kappa = hbar_q/(2 c_q l)")
for n, l in lens.items():
    k = h/(2*c*l); print(f"  l = {n:28s} kappa = {mp.nstr(k,8)}  ratio to each candidate: " + ", ".join(f"{mp.nstr(k/v,5)}" for v in kap.values()))
