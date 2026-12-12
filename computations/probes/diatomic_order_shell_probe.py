"""Bond order n and shell depth p_bar as observables for diatomic r_e and kappa (issue #13793).
Preregistered in docs/audits/diatomic/2026-12-12-order-shell-observables-preregistration.md. mpmath only."""
import json, itertools, mpmath as mp
mp.mp.dps = 50
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); hb = 1-1/q
alpha = 1/mp.mpf("137.035999177"); a0 = mp.mpf("0.529177210903"); rho0 = hb**2/alpha
M = dict(H="1.00782503", N="14.0030740", C="12.0", O="15.9949146", F="18.99840316", Cl="34.96885268", Br="78.9183376", I="126.904473")
M = {k: mp.mpf(v) for k, v in M.items()}; mu = lambda a, b: a*b/(a+b)
amu, Eh = mp.mpf("1822.888486"), mp.mpf("219474.6313632")
per = dict(H=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2": ("h2","H","H",1), "HCl": ("hydrogen-chloride","H","Cl",1), "N2": ("nitrogen","N","N",3), "CO": ("carbon-monoxide","C","O",3),
     "O2": ("oxygen","O","O",2), "NO": ("nitric-oxide","N","O",mp.mpf("2.5")), "F2": ("fluorine","F","F",1), "Cl2": ("chlorine","Cl","Cl",1),
     "Br2": ("bromine","Br","Br",1), "I2": ("iodine","I","I",1)}
d = {}
for m, (k, A, B, n) in S.items():
    J = json.load(open(f"library/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = dict(n=mp.mpf(n), pb=mp.mpf(per[A]+per[B])/2, rho=mp.mpf(str(c["r_e"]))/a0, kap=mu(M[A], M[B])*amu*(mp.mpf(str(c["omega_e"]))/Eh)**2)
k0 = d["H2"]["kap"]
out = {"length": {}, "kappa": {}}
for a, b in itertools.product([mp.mpf(1)/2, mp.mpf(2)/3, mp.mpf(3)/4, mp.mpf(1)], [0, mp.mpf(1)/4, mp.mpf(1)/3, mp.mpf(1)/2]):
    r = {m: float((rho0*v["pb"]**a*v["n"]**(-b)-v["rho"])/v["rho"]*100) for m, v in d.items()}
    out["length"][f"a={float(a):.3f},b={float(b):.3f}"] = dict(err=r, npass=sum(abs(e) <= 15 for e in r.values()))
for c in [mp.mpf(1)/2, mp.mpf(2)/3, mp.mpf(1)]:
    r = {m: float((v["n"]*k0*v["pb"]**(-c)-v["kap"])/v["kap"]*100) for m, v in d.items()}
    out["kappa"][f"c={float(c):.3f}"] = dict(err=r, npass=sum(abs(e) <= 15 for e in r.values()))
json.dump(out, open("docs/audits/diatomic/2026-12-12-order-shell-output.json", "w"), indent=1)
for g in out:
    for k, v in out[g].items(): print(g, k, v["npass"], "/10", {m: round(e) for m, e in v["err"].items()})
