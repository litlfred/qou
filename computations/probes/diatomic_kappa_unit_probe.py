"""Coulomb and Kron readings for the force-constant unit (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-kappa-unit-mechanisms-preregistration.md. mpmath only."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # sets mp.dps from the precision module
Q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
out = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
N = {"H2":1,"HD":1,"D2":1,"N2":3,"CO":3,"HCl":1}
res = {}
for m, n in N.items():
    k = mp.mpf(str(out[m]["kappa"])); rho = mp.mpf(str(out[m]["rho"]))
    c = {"C1": 2*n/rho**3, "C1_no_n": 2/rho**3, "K1": n*(1-1/Q), "K2": n*(1-1/Q)**2}
    res[m] = {"kappa": _F(k), **{a: {"pred": _F(v), "err_pct": _F((v-k)/k*100), "pass30": bool(abs((v-k)/k) <= mp.mpf("0.3"))} for a, v in c.items()}}
spread = lambda f: _F(max(f(m) for m in N)/min(f(m) for m in N))
res["spread_ratio"] = {"measured": spread(lambda m: mp.mpf(str(out[m]["kappa"]))),
  "C1": spread(lambda m: 2*N[m]/mp.mpf(str(out[m]["rho"]))**3),
  "K1": spread(lambda m: N[m]*(1-1/Q))}
json.dump(res, open("docs/audits/diatomic/2026-12-12-kappa-unit-output.json","w"), indent=1, default=_J)
for m in N: print(m, round(res[m]["kappa"],3), {a: (round(res[m][a]["pred"],4), round(res[m][a]["err_pct"],1), res[m][a]["pass30"]) for a in ("C1","C1_no_n","K1","K2")})
print(res["spread_ratio"])
