# R19: VQD test of R15 Morse ladder; see preregistration-R19-quantum-defect.md. Exact (sympy), see exact_inputs.py
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, log
from exact_inputs import Q0, MEAS, PRIOR, fl
eV = MEAS["eV_cm"]  # cm^-1 per eV (CODATA)
D = MEAS["D_QOU_H2_eV"]*eV
w_H2 = PRIOR["w_Wang_H2"]
mp, md = MEAS["mp_u"], MEAS["md_u"]
D0 = {"H2": MEAS["D0_H2"], "D2": MEAS["D0_D2"]}
w = {"H2": w_H2, "D2": w_H2*sqrt((mp/2)/(md/2))}
def vqd(m, Dep):
    om = w[m]; x = om/(4*Dep); wx = om*x; vD = 1/(2*x) - sp.Rational(1, 2)
    d = [vD - v - sqrt(D0[m][v]/wx) for v in range(7)]
    n = len(d); mv = sp.Rational(n-1, 2); md_ = sum(d)/n
    slope = sum((v-mv)*(d[v]-md_) for v in range(n))/sum((v-mv)**2 for v in range(n))
    return x, d, md_, slope
for m in ("H2", "D2"):
    x, d, mean, slope = vqd(m, D)
    dd = [fl(t) for t in d]; spr = max(dd) - min(dd)
    print('%s (QOU depth): x=%.5f delta(v)=%s' % (m, fl(x), ' '.join('%+.4f' % t for t in dd)))
    print('   V1 spread %.4f -> %s ; mean %+.4f ; slope %+.4f per quantum' % (spr, 'PASS' if spr < 0.10 else 'FAIL', fl(mean), fl(slope)))
# information: Wang D_e (R12b) instead of QOU depth
Dw = PRIOR["De_Wang"]*MEAS["Eh_cm"]
for m in ("H2", "D2"):
    x, d, mean, slope = vqd(m, Dw)
    dd = [fl(t) for t in d]
    print('info %s (Wang D_e): x=%.5f spread %.4f mean %+.4f slope %+.4f' % (m, fl(x), max(dd)-min(dd), fl(mean), fl(slope)))
