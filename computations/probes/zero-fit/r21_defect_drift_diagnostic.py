# R21: defect drift diagnosis; see preregistration-R21-defect-drift-diagnosis.md. Exact (sympy), see exact_inputs.py
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, log
from exact_inputs import Q0, MEAS, PRIOR, fl
Eh = MEAS["Eh_cm"]; eV = MEAS["eV_cm"]
D0 = {"H2": MEAS["D0_H2"], "D2": MEAS["D0_D2"]}
me_mp = MEAS["mp_me"]; mp, md = MEAS["mp_u"], MEAS["md_u"]
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2}
DQ = MEAS["D_QOU_H2_eV"]*eV
half = sp.Rational(1, 2)
def G(w, wx, v): return w*(v+half) - wx*(v+half)**2
def rel_vqd(w, wx, E):
    out = []
    for v in range(len(E)):
        t = E[v] - E[0] + G(w, wx, 0)
        # solve w(u+1/2) - wx(u+1/2)^2 = t, smaller root
        y = (w - sqrt(w*w - 4*wx*t))/(2*wx); out.append(y - half - v)
    return out
for m in ("H2", "D2"):
    E = [D0[m][0]-t for t in D0[m]]
    d2 = E[2]-2*E[1]+E[0]; wx3 = -d2/2; w3 = E[1]-E[0] + 2*wx3
    wR15 = PRIOR["w_Wang_H2"]*(1 if m == "H2" else sqrt(mu["H2"]/mu["D2"])); wxR15 = wR15**2/(4*DQ)
    wR20 = sqrt(2*DQ/Eh/mu[m])*Eh; wxR20 = Eh/(2*mu[m])
    print(m)
    spd = {}
    for tag, w, wx in (("M3 measured 3-level Morse", w3, wx3), ("R15", wR15, wxR15), ("R20", wR20, wxR20)):
        d = [fl(t) for t in rel_vqd(w, wx, E)]; spd[tag[:3]] = max(abs(t) for t in d)
        print('  %-26s w=%.2f wx=%.3f delta=%s max|delta|=%.4f' % (tag, fl(w), fl(wx), ' '.join('%+.4f' % t for t in d), spd[tag[:3]]))
    D3 = [E[v+3]-3*E[v+2]+3*E[v+1]-E[v] for v in range(4)]
    print('  D3(v)/|D2(0)| =', ' '.join('%+.4f' % fl(t/abs(d2)) for t in D3), '; wy = D3(0)/6 = %.3f cm^-1' % fl(D3[0]/6))
    for t in ("R15", "R20"):
        frac = spd["M3 "]/spd[t]
        print('  shape share of %s drift = %.2f -> %s' % (t, frac, 'mainly SHAPE' if frac >= 0.5 else 'mainly SCALE'))
