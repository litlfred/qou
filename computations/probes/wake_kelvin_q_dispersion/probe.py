"""Wake of the q-deformed Kelvin dispersion (see PREREGISTRATION.md). mpmath at package compute precision."""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from mpmath import mp, mpf, sinh, cosh, acos, atan2, sin, cos, log, pi, nstr
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (qou-rlqb)
set_compute_dps()
q0 = q_at(); lam = log(q0)   # proton pin, only for the k* unit conversion
forms = {
 "D1": (lambda u: sinh(u) / u,       lambda u: cosh(u)),
 "D2": (lambda u: sinh(u) ** 2 / u,  lambda u: sinh(2 * u)),
}
def family(form, u0, n):
    vp, vg = forms[form]; rho = vp(u0); out = []
    for i in range(1, n + 1):
        u = u0 * i / n; c = vp(u) / rho
        psi = acos(c); den = rho - vg(u) * c; num = vg(u) * sin(psi)
        out.append((u, psi, atan2(num, den), den))
    return rho, out
def extrema(vals):
    return [i for i in range(1, len(vals) - 1) if (vals[i] - vals[i-1]) * (vals[i+1] - vals[i]) < 0]
for form in forms:
    print("form", form)
    for u0 in [mpf(x) for x in ("0.05", "0.5", "1", "1.5", "2", "3", "4", "6")]:
        res = {}
        for n in (400, 800):
            rho, fam = family(form, u0, n); al = [f[2] for f in fam]
            res[n] = (rho, fam, al, extrema(al))
        rho, fam, al, ex = res[800]
        ex400 = res[400][3]
        neg = sum(1 for f in fam if f[3] < 0)
        i_hi = max(range(len(al)), key=lambda i: al[i]); i_lo = min(range(len(al)), key=lambda i: al[i])
        print(f"  u0={nstr(u0,3)} rho={nstr(rho,8)} alpha(u->0)={nstr(al[0]*180/pi,6)}deg alpha(psi=0)={nstr(al[-1]*180/pi,6)}deg "
              f"max={nstr(al[i_hi]*180/pi,6)}deg@u={nstr(fam[i_hi][0],4)} min={nstr(al[i_lo]*180/pi,6)}deg@u={nstr(fam[i_lo][0],4)} "
              f"neg_den={neg}/{len(fam)} interior_extrema(800)={len(ex)} (400)={len(ex400)} "
              f"k*(max)={nstr(fam[i_hi][0]/lam,4)}")
print("1/ln q0 =", nstr(1 / lam, 8))
