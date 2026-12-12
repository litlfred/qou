"""Held-out test of kappa = n kappa(H2) on O2, F2, NO, Cl2 (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-n2-heldout-preregistration.md. mpmath only."""
import json, mpmath as mp
mp.mp.dps = 50
M = {k: mp.mpf(v) for k, v in dict(O="15.9949146", F="18.99840316", N="14.0030740", Cl="34.96885268").items()}
mu = lambda a, b: a*b/(a+b)
amu, Eh, a0 = mp.mpf("1822.888486"), mp.mpf("219474.6313632"), mp.mpf("0.529177210903")
prev = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
k0 = mp.mpf(str(prev["H2"]["kappa"]))
S = {"O2": ("oxygen", mu(M["O"], M["O"]), 2), "F2": ("fluorine", mu(M["F"], M["F"]), 1),
     "Cl2": ("chlorine", mu(M["Cl"], M["Cl"]), 1), "NO": ("nitric-oxide", mu(M["N"], M["O"]), mp.mpf("2.5"))}
res = {}
for m, (k, mur, n) in S.items():
    c = json.load(open(f"library/nist-webbook-{k}/constants.json"))["X_state"]
    kap = mur*amu*(mp.mpf(str(c["omega_e"]))/Eh)**2; rho = mp.mpf(str(c["r_e"]))/a0
    ratio = kap/k0
    res[m] = {"n": float(n), "kappa": float(kap), "ratio": float(ratio), "pred": float(n), "err_pct": float((n-ratio)/ratio*100),
              "pass15": bool(abs((n-ratio)/ratio) <= mp.mpf("0.15")), "rho": float(rho), "zeta": float(kap*rho**3/(2*n))}
json.dump(res, open("docs/audits/diatomic/2026-12-12-heldout-output.json", "w"), indent=1)
for m, v in res.items(): print(m, {a: round(b, 3) if isinstance(b, float) else b for a, b in v.items()})
