"""Coulomb and Kron readings for the force-constant unit (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-kappa-unit-mechanisms-preregistration.md. mpmath only."""
import json, mpmath as mp
mp.mp.dps = 50
Q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
out = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
N = {"H2":1,"HD":1,"D2":1,"N2":3,"CO":3,"HCl":1}
res = {}
for m, n in N.items():
    k = mp.mpf(str(out[m]["kappa"])); rho = mp.mpf(str(out[m]["rho"]))
    c = {"C1": 2*n/rho**3, "C1_no_n": 2/rho**3, "K1": n*(1-1/Q), "K2": n*(1-1/Q)**2}
    res[m] = {"kappa": float(k), **{a: {"pred": float(v), "err_pct": float((v-k)/k*100), "pass30": bool(abs((v-k)/k) <= mp.mpf("0.3"))} for a, v in c.items()}}
spread = lambda f: float(max(f(m) for m in N)/min(f(m) for m in N))
res["spread_ratio"] = {"measured": spread(lambda m: mp.mpf(str(out[m]["kappa"]))),
  "C1": spread(lambda m: 2*N[m]/mp.mpf(str(out[m]["rho"]))**3),
  "K1": spread(lambda m: N[m]*(1-1/Q))}
json.dump(res, open("docs/audits/diatomic/2026-12-12-kappa-unit-output.json","w"), indent=1)
for m in N: print(m, round(res[m]["kappa"],3), {a: (round(res[m][a]["pred"],4), round(res[m][a]["err_pct"],1), res[m][a]["pass30"]) for a in ("C1","C1_no_n","K1","K2")})
print(res["spread_ratio"])
