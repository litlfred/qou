"""Polylog/pexp readings of the bond-order multiplier (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-polylog-bond-order-preregistration.md. mpmath only."""
import json, mpmath as mp
mp.mp.dps = 50
Q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
qn = lambda n: (Q**n - Q**-n)/(Q - 1/Q)
def qfac(n):
    r = mp.mpf(1)
    for i in range(1, n+1): r *= qn(i)
    return r
F = {"F1": lambda n: qn(n), "F2": qfac, "F3": lambda n: qn(2*n)/qn(2), "F4": lambda n: n*qn(n), "F5": lambda n: Q**(n-1)*qn(n)}
o = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
meas = {m: mp.mpf(str(o[m]["kappa"]))/mp.mpf(str(o["H2"]["kappa"])) for m in ("N2","CO","HCl")}
res = {"measured": {m: float(v) for m, v in meas.items()}}
for k, f in F.items():
    r3, r1 = f(3), f(1)
    res[k] = {"R1": float(r1), "R3": float(r3), **{m: {"err_pct": float((r3-meas[m])/meas[m]*100), "pass15": bool(abs((r3-meas[m])/meas[m]) <= mp.mpf("0.15"))} for m in ("N2","CO")}}
json.dump(res, open("docs/audits/diatomic/2026-12-12-polylog-bond-order-output.json","w"), indent=1)
print(res["measured"])
for k in F: print(k, {a: (round(b,3) if isinstance(b,float) else b) for a,b in res[k].items()})
