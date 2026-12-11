"""Preregistration C comparison (measured values only here)."""
from math import sqrt, cos, radians
Eh_eV = 27.211386; Eh_cm = 219474.63; u = 1822.888486
D = {"H2": 4.50243/Eh_eV, "OH": 4.74119/Eh_eV}           # QOU, Conditional
mH, mD, mO = 1.00782503, 2.01410178, 15.99491462
mu = {"H2": mH*mH/(2*mH)*u, "OH": mH*mO/(mH+mO)*u, "OD": mD*mO/(mD+mO)*u}
obs = {"H2": dict(we=4401.21, x=121.33/4401.21), "OH": dict(we=3737.76, x=84.88/3737.76)}  # Huber-Herzberg
def miss(p, o): return 100*(o/p-1)
for route, a in (("M1 a=1/a0", 1.0), ("M2 a=2/a0", 2.0)):
    print(f"== {route}")
    for mol in ("H2", "OH"):
        w = a*sqrt(2*D[mol]/mu[mol]); x = w/(4*D[mol])
        mw, mx = miss(w*Eh_cm, obs[mol]['we']), miss(x, obs[mol]['x'])
        print(f"  {mol}: omega {w*Eh_cm:7.1f} cm-1 (obs {obs[mol]['we']}) miss {mw:+.1f} % {'PASS' if abs(mw)<5 else 'FAIL'} | "
              f"x {x:.5f} (obs {obs[mol]['x']:.5f}) miss {mx:+.1f} % {'PASS' if abs(mx)<10 else 'FAIL'} | depth n = {1/x-2:.1f}")
        if mol == "H2":
            r = -2*x/(1-2*x); o = (8086.993-2*4161.166)/4161.166
            # Komasa: E1=4161.1662, E2=8086.9974
            o = ((36118.0696-28031.0670) - 2*(36118.0696-31956.9034))/(36118.0696-31956.9034)
            print(f"  C3 H2 D2(0)/(E1-E0): pred {r:+.5f} obs {o:+.5f} miss {miss(r,o):+.1f} % {'PASS' if abs(miss(r,o))<10 else 'FAIL'}")
        if mol == "OH":
            a_ang = radians(104.7195)
            g = lambda my: 1/my + (1/mO)*(1-cos(a_ang))
            harm = sqrt(g(mD)/g(mH)); xD = x*sqrt(mu["OH"]/mu["OD"])
            pred = harm*(1-2*xD)/(1-2*x); o = 2787.72/3755.93
            print(f"  C4 D2O/H2O nu3: harmonic {harm:.5f} corrected {pred:.5f} obs {o:.5f} miss {miss(pred,o):+.3f} % {'PASS' if abs(miss(pred,o))<0.5 else 'FAIL'}")
