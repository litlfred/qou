"""R-C vs kinetic-inertia offset u (issue 13844). Prereg: docs/audits/diatomic/2026-12-12-rc-vs-kinetic-inertia-preregistration.md."""
import os, mpmath as mp
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "diatomic_spectral_transform_probe.py")).read().split("out = {}")[0]
src = src.replace("__file__", repr(os.path.abspath(__file__)))
exec(src)
u = mp.sqrt(q)
for nm, sc in dict(one=1, u=u, inv_u=1/u).items():
    e = {m: (base*sc*Cf(p)-rho)/rho*100 for m, (p, rho) in d.items()}
    print(nm, sum(abs(v) <= 15 for v in e.values()), "/13 fails:", {m: mp.nstr(v, 3) for m, v in e.items() if abs(v) > 15})
