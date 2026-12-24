"""Weak-vertex strand weighting of the mean period (issue 13793). Prereg: docs/audits/diatomic/2026-12-12-strand-weighting-preregistration.md."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
r = mp.sqrt(q+1+1/q); base = a0*(q-1)**2/q/alpha; o = mp.tanh(mp.log(q))
per = dict(H=1, Cl=3, Br=4, I=5)
S = {"HCl": ("hydrogen-chloride","H","Cl"), "HBr": ("hydrogen-bromide","H","Br"), "HI": ("hydrogen-iodide","H","I"), "ICl": ("iodine-monochloride","I","Cl")}
obs = {}
for m,(d,A,B) in S.items():
    c = json.load(open(f"computations/data/nist-webbook-{d}/constants.json")); c = c.get("X_state", c); obs[m] = mp.mpf(c["r_e"])
def err(m, pw):
    pred = base*(1+(pw-1)/r); return (pred-obs[m])/obs[m]*100
arms = {}
for name,k,heavy in (("control",0,True),("H k=1",1,True),("H k=2",2,True),("L k=1",1,False),("L k=2",2,False)):
    f = (1+o)**(-k); res = {}
    for m,(d,A,B) in S.items():
        pa, pb = per[A], per[B]
        hi, lo = (pa, pb) if pa >= pb else (pb, pa)
        wh, wl = (f, 1) if heavy else (1, f)
        res[m] = err(m, (wh*hi + wl*lo)/(wh+wl))
    arms[name] = res
    print(name, {m: mp.nstr(v,4) for m,v in res.items()}, "pass15", sum(abs(v)<=15 for v in res.values()))
json.dump({n:{m:v for m,v in r_.items()} for n,r_ in arms.items()}, open("docs/audits/diatomic/2026-12-12-strand-weight-output.json","w"), indent=1, default=lambda x: mp.nstr(x,15))
