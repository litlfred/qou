# R20: Morse a = 1/a0 (Herring-Flicker), QOU depth; see preregistration-R20-herring-flicker-range.md. Exact (sympy)
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, log
from exact_inputs import Q0, MEAS, PRIOR, fl
Eh = MEAS["Eh_cm"]; eV = MEAS["eV_cm"]
D = MEAS["D_QOU_H2_eV"]*eV/Eh  # in E_h
me_mp = MEAS["mp_me"]; mp, md = MEAS["mp_u"], MEAS["md_u"]
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2}
D0 = {"H2": MEAS["D0_H2"], "D2": MEAS["D0_D2"]}
def rep(tag, p, o):
    m = fl((p-o)/o*100); print('  %s: pred %.3f obs %.3f miss %+.2f %% %s' % (tag, fl(p), fl(o), m, 'PASS' if abs(m) < 10 else 'FAIL'))
for m in ("H2", "D2"):
    a = 1; om = a*sqrt(2*D/mu[m])*Eh; wx = sp.Rational(a*a)/(2*mu[m])*Eh; x = wx/om
    E = [D0[m][0]-t for t in D0[m]]
    print(m, ': omega %.2f cm^-1, omega x %.3f, x %.5f, depth n %.2f' % (fl(om), fl(wx), fl(x), fl(1/x-2)))
    rep('(i) omega x vs -D2(0)/2', wx, -(E[2]-2*E[1]+E[0])/2)
    rep('(ii) nu1', om-2*wx, E[1]-E[0])
    vD = 1/(2*x) - sp.Rational(1, 2)
    d = [fl(vD - v - sqrt(D0[m][v]/wx)) for v in range(7)]
    spr = max(d)-min(d)
    print('  (iii) VQD delta(v) = %s ; spread %.4f %s' % (' '.join('%+.3f' % t for t in d), spr, 'PASS' if spr < 0.10 else 'FAIL'))
