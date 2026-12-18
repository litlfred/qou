"""Morse range on the Bohr scale by mean period (bean qou-zf3f).
Prereg: docs/audits/diatomic/2026-12-14-morse-range-period-preregistration.md (commit 908cb29d0).
a = g(pbar)/a0, a0 = lambda_C/alpha; r_e is not an input. Scored against NIST w_e x_e."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
r = mp.sqrt(q+1+1/q)
a0 = mp.mpf(_codata_value("Bohr radius"))  # m
hbar = mp.mpf("1.054571817e-34"); amu = mp.mpf("1.66053906660e-27"); hc = mp.mpf("1.98644586e-23")  # J cm
m = dict(H=mp.mpf("1.00782503"), D=mp.mpf("2.01410178"), C=mp.mpf(12), N=mp.mpf("14.0030740"), O=mp.mpf("15.9949146"),
         F=mp.mpf("18.9984032"), Cl=mp.mpf("34.96885268"), Br=mp.mpf("78.9183376"), I=mp.mpf("126.904473"))
per = dict(H=1, D=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2":("h2","H","H"),"HD":("deuterium-hydride","H","D"),"D2":("deuterium","D","D"),"HCl":("hydrogen-chloride","H","Cl"),
     "N2":("nitrogen","N","N"),"O2":("oxygen","O","O"),"F2":("fluorine","F","F"),"Cl2":("chlorine","Cl","Cl"),
     "Br2":("bromine","Br","Br"),"I2":("iodine","I","I"),"CO":("carbon-monoxide","C","O"),"NO":("nitric-oxide","N","O")}
rows = {}
for k,(d,A,B) in S.items():
    c = json.load(open(f"computations/data/nist-webbook-{d}/constants.json")); c = c.get("X_1Sigma_g_plus", c.get("X_state", c))
    mu = m[A]*m[B]/(m[A]+m[B])*amu
    rows[k] = dict(mu=mu, ob=mp.mpf(c["omega_e_x_e"]), p=mp.mpf(per[A]+per[B])/2)
def wx(a, mu): return hbar**2*a**2/(2*mu)/hc          # a in 1/m, result in cm^-1
def g_obs(ob, mu): return mp.sqrt(ob*hc*2*mu)/hbar*a0   # a_obs * a0
G = {"M0": lambda p: mp.mpf(1), "M1": lambda p: 1/(1+(p-1)/r), "M2": lambda p: 1+(p-1)/r, "M3": lambda p: 1/p}
out, summ = {}, {}
for n,g in G.items():
    res = {k: (wx(g(v["p"])/a0, v["mu"]), None) for k,v in rows.items()}
    res = {k: (pr, (pr-rows[k]["ob"])/rows[k]["ob"]*100) for k,(pr,_) in res.items()}
    out[n] = res; e = [abs(x[1]) for x in res.values()]
    summ[n] = dict(pass15=sum(x<=15 for x in e), pass30=sum(x<=30 for x in e), n=len(e), max=mp.nstr(max(e),5))
    print(n, summ[n]); print("  ", {k: mp.nstr(v[1],4) for k,v in res.items()})
gobs = {k: g_obs(v["ob"], v["mu"]) for k,v in rows.items()}
print("g_obs = a_obs a0:", {k: (mp.nstr(v,4), float(rows[k]["p"])) for k,v in gobs.items()})
json.dump(dict(prereg="908cb29d0", summary=summ, g_obs={k:(v, rows[k]["p"]) for k,v in gobs.items()},
               per={n:{k:(v[0],v[1]) for k,v in r_.items()} for n,r_ in out.items()}),
          open("docs/audits/diatomic/2026-12-14-morse-range-period-output.json","w"), indent=1, default=lambda x: mp.nstr(x,15))
