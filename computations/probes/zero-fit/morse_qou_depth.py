"""Preregistration C comparison (measured values only here, via the labelled table in exact_inputs.py). Exact (sympy)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, cos, sin, pi
from exact_inputs import MEAS, PRIOR, fl
Eh_eV = MEAS["Eh_eV_short"]; Eh_cm = MEAS["Eh_cm_short"]; u = MEAS["u_me"]
D = {"H2": MEAS["D_QOU_H2_eV"]/Eh_eV, "OH": MEAS["D_QOU_OH_eV"]/Eh_eV}           # QOU, Conditional
mH, mD, mO = MEAS["m_H"], MEAS["m_D"], MEAS["m_O"]
mu = {"H2": mH*mH/(2*mH)*u, "OH": mH*mO/(mH+mO)*u, "OD": mD*mO/(mD+mO)*u}
obs = {"H2": dict(we=MEAS["we_H2"], x=MEAS["wexe_H2"]/MEAS["we_H2"]), "OH": dict(we=MEAS["we_OH"], x=MEAS["wexe_OH"]/MEAS["we_OH"])}  # Huber-Herzberg
def miss(p, o): return fl(100*(o/p-1))
K = MEAS["D0_H2"]   # Komasa D0(v): E1 = D0(0)-D0(1), E2 = D0(0)-D0(2)
for route, a in (("M1 a=1/a0", sp.Integer(1)), ("M2 a=2/a0", sp.Integer(2))):
    print(f"== {route}")
    for mol in ("H2", "OH"):
        w = a*sqrt(2*D[mol]/mu[mol]); x = w/(4*D[mol])
        mw, mx = miss(w*Eh_cm, obs[mol]['we']), miss(x, obs[mol]['x'])
        print(f"  {mol}: omega {fl(w*Eh_cm):7.1f} cm-1 (obs {fl(obs[mol]['we']):g}) miss {mw:+.1f} % {'PASS' if abs(mw)<5 else 'FAIL'} | "
              f"x {fl(x):.5f} (obs {fl(obs[mol]['x']):.5f}) miss {mx:+.1f} % {'PASS' if abs(mx)<10 else 'FAIL'} | depth n = {fl(1/x-2):.1f}")
        if mol == "H2":
            r = -2*x/(1-2*x)
            o = ((K[0]-K[2]) - 2*(K[0]-K[1]))/(K[0]-K[1])
            print(f"  C3 H2 D2(0)/(E1-E0): pred {fl(r):+.5f} obs {fl(o):+.5f} miss {miss(r,o):+.1f} % {'PASS' if abs(miss(r,o))<10 else 'FAIL'}")
        if mol == "OH":
            a_ang = PRIOR["HOH_angle_deg"]*pi/180
            g = lambda my: 1/my + (1/mO)*(1-cos(a_ang))
            harm = sqrt(g(mD)/g(mH)); xD = x*sqrt(mu["OH"]/mu["OD"])
            pred = harm*(1-2*xD)/(1-2*x); o = MEAS["D2O_nu3"]/MEAS["H2O_nu3"]
            print(f"  C4 D2O/H2O nu3: harmonic {fl(harm):.5f} corrected {fl(pred):.5f} obs {fl(o):.5f} miss {miss(pred,o):+.3f} % {'PASS' if abs(miss(pred,o))<0.5 else 'FAIL'}")
