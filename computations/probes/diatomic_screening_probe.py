"""Screening / electron-count readings of zeta = kappa rho^3/(2n) (issue #13793).
Preregistered (with contamination disclosure) in docs/audits/diatomic/2026-12-12-screening-preregistration.md."""
import json, mpmath as mp
mp.mp.dps = 50
o = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
N = {"H2":1,"N2":3,"CO":3,"HCl":1}; AT = {"H2":("H","H"),"N2":("N","N"),"CO":("C","O"),"HCl":("H","Cl")}
SL = {k: mp.mpf(v) for k, v in dict(H="1.00", C="3.25", N="3.90", O="4.55", Cl="6.10").items()}
VA = {k: mp.mpf(v) for k, v in dict(H=1, C=4, N=5, O=6, Cl=7).items()}
red = lambda a, b: a*b/(a+b)
res = {}
for m, n in N.items():
    z = mp.mpf(str(o[m]["kappa"]))*mp.mpf(str(o[m]["rho"]))**3/(2*n); a, b = AT[m]
    c = {"S1": SL[a]*SL[b], "S2": red(SL[a], SL[b]), "S3": red(VA[a], VA[b])}
    res[m] = {"zeta": float(z), **{k: {"pred": float(v), "err_pct": float((v-z)/z*100), "pass15": bool(abs((v-z)/z) <= mp.mpf("0.15"))} for k, v in c.items()}}
json.dump(res, open("docs/audits/diatomic/2026-12-12-screening-output.json", "w"), indent=1)
for m in N: print(m, round(res[m]["zeta"], 3), {k: (round(res[m][k]["pred"], 3), round(res[m][k]["err_pct"], 1), res[m][k]["pass15"]) for k in ("S1","S2","S3")})
