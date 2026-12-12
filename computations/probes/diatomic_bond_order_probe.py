"""Bond-order rule kappa = n*kappa_1 (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-bond-order-rule-preregistration.md. mpmath only."""
import json, mpmath as mp
mp.mp.dps = 50
out = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
N = {"H2":1,"HD":1,"D2":1,"N2":3,"CO":3,"HCl":1}   # from the InChI thread's table (ansatz)
k = {m: mp.mpf(str(out[m]["kappa"])) for m in N}
rho = {m: mp.mpf(str(out[m]["rho"])) for m in N}
res = {}
for m in ("HD","D2","N2","CO","HCl"):
    r = k[m]/k["H2"]; pred = mp.mpf(N[m])
    res[m] = {"n": N[m], "kappa_ratio": float(r), "pred": float(pred), "miss_pct": float((pred-r)/r*100),
              "exponent_p": float(mp.log(r)/mp.log(N[m])) if N[m] > 1 else None}
res["rho_H2_vs_HCl"] = [float(rho["H2"]), float(rho["HCl"])]
json.dump(res, open("docs/audits/diatomic/2026-12-12-bond-order-output.json","w"), indent=1)
print(json.dumps(res, indent=1))
