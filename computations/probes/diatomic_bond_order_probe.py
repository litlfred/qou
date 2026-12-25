"""Bond-order rule kappa = n*kappa_1 (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-bond-order-rule-preregistration.md. mpmath only."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # sets mp.dps from the precision module
out = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
N = {"H2":1,"HD":1,"D2":1,"N2":3,"CO":3,"HCl":1}   # from the InChI thread's table (ansatz)
k = {m: mp.mpf(str(out[m]["kappa"])) for m in N}
rho = {m: mp.mpf(str(out[m]["rho"])) for m in N}
res = {}
for m in ("HD","D2","N2","CO","HCl"):
    r = k[m]/k["H2"]; pred = mp.mpf(N[m])
    res[m] = {"n": N[m], "kappa_ratio": _F(r), "pred": _F(pred), "miss_pct": _F((pred-r)/r*100),
              "exponent_p": _F(mp.log(r)/mp.log(N[m])) if N[m] > 1 else None}
res["rho_H2_vs_HCl"] = [_F(rho["H2"]), _F(rho["HCl"])]
json.dump(res, open("docs/audits/diatomic/2026-12-12-bond-order-output.json","w"), indent=1, default=_J)
print(json.dumps(res, indent=1, default=_J))
