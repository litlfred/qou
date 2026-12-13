"""Period-dependent Morse width, AM vs q-mean (issue 13793). Prereg: docs/audits/diatomic/2026-12-12-morse-period-preregistration.md (0c3ec15bb)."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
hbq = (q-1)/q; r = mp.sqrt(q+1+1/q)
hbar = mp.mpf("1.054571817e-34"); amu = mp.mpf("1.66053906660e-27"); hc = mp.mpf("1.98644586e-23")
m = dict(H=mp.mpf("1.00782503"), D=mp.mpf("2.01410178"), C=mp.mpf(12), N=mp.mpf("14.0030740"), O=mp.mpf("15.9949146"),
         F=mp.mpf("18.9984032"), Cl=mp.mpf("34.96885268"), Br=mp.mpf("78.9183376"), I=mp.mpf("126.904473"))
per = dict(H=1, D=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2":("h2","H","H"),"HD":("deuterium-hydride","H","D"),"D2":("deuterium","D","D"),"HCl":("hydrogen-chloride","H","Cl"),
     "N2":("nitrogen","N","N"),"O2":("oxygen","O","O"),"F2":("fluorine","F","F"),"Cl2":("chlorine","Cl","Cl"),
     "Br2":("bromine","Br","Br"),"I2":("iodine","I","I"),"CO":("carbon-monoxide","C","O"),"NO":("nitric-oxide","N","O")}
def qn(n): return (q**n-1)/(q-1)
def qinv(x): return mp.log(1+x*(q-1))/mp.log(q)
rows = {}
for k,(d,A,B) in S.items():
<<<<<<< HEAD
    c = json.load(open(f"library/nist-webbook-{d}/constants.json")); c = c.get("X_1Sigma_g_plus", c.get("X_state", c))
=======
    c = json.load(open(f"computations/data/nist-webbook-{d}/constants.json")); c = c.get("X_1Sigma_g_plus", c.get("X_state", c))
>>>>>>> 289fb826a40c4761de95cf3255e892cb618ce4a1
    mu = m[A]*m[B]/(m[A]+m[B])*amu
    pa, pb = per[A], per[B]
    rows[k] = dict(re=mp.mpf(c["r_e"]), mu=mu, ob=mp.mpf(c["omega_e_x_e"]), AM=mp.mpf(pa+pb)/2, QM=qinv((qn(pa)+qn(pb))/2))
def wx(kap, re, mu):
    a = kap/re*mp.mpf(10)**10
    return hbar**2*a**2/(2*mu)/hc
out = {}
for mean in ("AM","QM"):
    for k0n,k0 in (("lnq/hbq", mp.log(q)/hbq), ("1", mp.mpf(1))):
        res = {}
        for k,v in rows.items():
            kap = k0*(1+(v[mean]-1)/r); pr = wx(kap, v["re"], v["mu"]); res[k] = (pr, (pr-v["ob"])/v["ob"]*100)
        out[f"{mean}|{k0n}"] = res
summ = {}
for n,res in out.items():
    e = [abs(x[1]) for x in res.values()]
    summ[n] = dict(pass15=sum(x<=15 for x in e), pass30=sum(x<=30 for x in e), max=mp.nstr(max(e),5))
    print(n, summ[n]); print("  ", {k:mp.nstr(x[1],4) for k,x in res.items()})
json.dump(dict(summary=summ, per={n:{k:x for k,x in r_.items()} for n,r_ in out.items()}),
          open("docs/audits/diatomic/2026-12-12-morse-period-output.json","w"), indent=1, default=lambda x: mp.nstr(x,15))
