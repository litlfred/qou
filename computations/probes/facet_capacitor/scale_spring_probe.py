"""Preregistration 3, K1 and K2. mpmath. Planck/pion numbers are EMPIRICAL INPUT NUMBERS for a scale comparison only (never in a proof)."""
from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf, log, acos, sqrt
mp.dps = 40
q0 = Q_MP; hq = 1 - 1/q0
zD = q0**3/(q0**2+1); th = acos(mpf(1)/3)
# K1: fixed-V coenergy W = eps A V^2/(2g): stiffness k = -d2W/dg2 = -eps A V^2/g^3 ; U = eps A V^2/(2g) -> k g^2/U
print("K1 k*g^2/U_elec (fixed V) = -2 ; (fixed Q) = 0 ; q0^2 =", mp.nstr(q0**2, 8))
# K2
lam_pi = mpf('197.3269804') / mpf('139.57039'); a = mpf('1.5') * lam_pi; h = a*sqrt(3)/2
lP = mpf('1.616255e-20')   # fm
cands = {"hbar_q": hq*h, "hbar_q^2": hq**2*h, "1/2": h/2, "l_Planck(fm)": lP}
targets = {"q0^2": q0**2, "z_D": zD, "2/3": mpf(2)/3}
hits = 0
for n, d in cands.items():
    L = log(th*h/d) - 1
    row = {t: mp.nstr(L/v, 6) for t, v in targets.items()}
    hit = [t for t, v in targets.items() if abs(L/v - 1) < mpf('0.03')]
    hits += len(hit)
    print("K2 %-12s delta/h=%s  L=%s  L/target=%s hits=%s" % (n, mp.nstr(d/h, 5), mp.nstr(L, 6), row, hit))
print("K2 total hits (12 trials, chance ~1):", hits)
