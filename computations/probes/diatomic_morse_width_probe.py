"""Morse-width test of w_e x_e (issue 13793). Prereg: docs/audits/diatomic/2026-12-12-morse-width-preregistration.md (a0b7a50bb)."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); alpha = 1/mp.mpf("137.035999177"); a0 = mp.mpf("0.529177210903")
hbq = (q-1)/q; r = mp.sqrt(q+1+1/q); u = a0*(q-1)**2/q/alpha
hbar = mp.mpf("1.054571817e-34"); amu = mp.mpf("1.66053906660e-27"); hc = mp.mpf("1.98644586e-23")  # J cm
m = dict(H=mp.mpf("1.00782503"), D=mp.mpf("2.01410178"), C=mp.mpf(12), N=mp.mpf("14.0030740"), O=mp.mpf("15.9949146"),
         F=mp.mpf("18.9984032"), Cl=mp.mpf("34.96885268"), Br=mp.mpf("78.9183376"), I=mp.mpf("126.904473"))
S = {"H2":("h2","H","H"),"HD":("deuterium-hydride","H","D"),"D2":("deuterium","D","D"),"HCl":("hydrogen-chloride","H","Cl"),
     "N2":("nitrogen","N","N"),"O2":("oxygen","O","O"),"F2":("fluorine","F","F"),"Cl2":("chlorine","Cl","Cl"),
     "Br2":("bromine","Br","Br"),"I2":("iodine","I","I"),"CO":("carbon-monoxide","C","O"),"NO":("nitric-oxide","N","O")}
rows = {}
for k,(d,A,B) in S.items():
<<<<<<< HEAD
    c = json.load(open(f"library/nist-webbook-{d}/constants.json")); c = c.get("X_1Sigma_g_plus", c.get("X_state", c))
=======
    c = json.load(open(f"computations/data/nist-webbook-{d}/constants.json")); c = c.get("X_1Sigma_g_plus", c.get("X_state", c))
>>>>>>> 289fb826a40c4761de95cf3255e892cb618ce4a1
    mu = m[A]*m[B]/(m[A]+m[B])*amu
    rows[k] = (mp.mpf(c["r_e"]), mu, mp.mpf(c["omega_e_x_e"]))
def wx(a_inv_A, mu):  # a in 1/Angstrom
    a = a_inv_A*mp.mpf(10)**10
    return hbar**2*a**2/(2*mu)/hc
cands = {"K0": None, "K1": mp.log(q)/hbq, "K2": r}
out = {}
for name,kap in cands.items():
    res = {}
    for k,(re,mu,ob) in rows.items():
        a = mp.log(q)*r/u if kap is None else kap/re
        pr = wx(a,mu); res[k] = (pr, (pr-ob)/ob*100)
    out[name] = res
# control: constant kappa minimising max |error| (a fit); search by bisection on log scale grid
best = None
for i in range(1,4001):
    kap = mp.mpf(i)/1000
    mx = max(abs((wx(kap/re,mu)-ob)/ob*100) for re,mu,ob in rows.values())
    if best is None or mx < best[0]: best = (mx, kap)
out["fit"] = {k:(wx(best[1]/re,mu),(wx(best[1]/re,mu)-ob)/ob*100) for k,(re,mu,ob) in rows.items()}
summ = {}
for name,res in out.items():
    e = [abs(v[1]) for v in res.values()]
    summ[name] = dict(pass15=sum(x<=15 for x in e), pass30=sum(x<=30 for x in e), n=len(e), max=mp.nstr(max(e),5))
    print(name, summ[name], "kappa" if name=="fit" else "", mp.nstr(best[1],5) if name=="fit" else "")
    print("  ", {k:mp.nstr(v[1],4) for k,v in res.items()})
json.dump(dict(summary=summ, fit_kappa=best[1], per={n:{k:(v[0],v[1]) for k,v in r_.items()} for n,r_ in out.items()}),
          open("docs/audits/diatomic/2026-12-12-morse-width-output.json","w"), indent=1, default=lambda x: mp.nstr(x,15))
