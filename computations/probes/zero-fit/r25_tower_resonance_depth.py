# R25: tower-resonance depth; see preregistration-R25-tower-resonance-depth.md. Exact (sympy), see exact_inputs.py
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, log
from exact_inputs import Q0, MEAS, PRIOR, fl
q0 = Q0; me_mp = MEAS["mp_me"]; mp, md = MEAS["mp_u"], MEAS["md_u"]
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2, "HD": me_mp*md/(mp+md)}
obs = {"H2": MEAS["x_H2"], "D2": MEAS["x_D2"], "HD": MEAS["x_HD"]}
for tag, div in (('(a) mode index, rate q0', 2), ('(b) level index, rate q0^2', 4)):
    print(tag)
    n = {m: log(mu[m])/(div*log(q0)) for m in mu}
    for m in ("H2", "D2", "HD"):
        x = 1/(n[m]+2); miss = fl((x-obs[m])/obs[m]*100)
        print('  %s: n = %.3f, x = %.5f vs %.5f miss %+.1f %% %s' % (m, fl(n[m]), fl(x), fl(obs[m]), miss, 'PASS' if abs(miss) < 10 else 'FAIL'))
    r = (n["D2"]+2)/(n["H2"]+2); need = sqrt(mu["D2"]/mu["H2"])
    print('  (S) (n_D2+2)/(n_H2+2) = %.4f vs BO %.4f miss %+.1f %% %s' % (fl(r), fl(need), fl((r-need)/need*100), 'PASS' if fl(abs(r-need)/need) < 0.10 else 'FAIL'))
