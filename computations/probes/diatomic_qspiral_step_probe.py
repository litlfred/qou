"""q-spiral step-offset lengths for diatomic r_e (issue 13793). Prereg:
docs/audits/diatomic/2026-12-12-qspiral-step-offset-preregistration.md. mpmath only; alpha is the unit conversion."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
_J = lambda x: mp.nstr(x, 12)
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
Qm = (q-1)**2/q; r = mp.sqrt(q+1+1/q); base = Qm/alpha
per = dict(H=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2": ("h2","H","H"), "HCl": ("hydrogen-chloride","H","Cl"), "N2": ("nitrogen","N","N"), "CO": ("carbon-monoxide","C","O"),
     "O2": ("oxygen","O","O"), "NO": ("nitric-oxide","N","O"), "F2": ("fluorine","F","F"), "Cl2": ("chlorine","Cl","Cl"),
     "Br2": ("bromine","Br","Br"), "I2": ("iodine","I","I")}
d = {}
for m, (k, A, B) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = (mp.mpf(per[A]+per[B])/2, mp.mpf(str(c["r_e"]))/a0)
maps = {}
for nm, s in dict(q=q, r=r, q2=q**2, r2=r**2).items(): maps["geo_"+nm] = lambda p, s=s: s**(p-1)
for nm, c in {"q-1": q-1, "1/r": 1/r, "1/q": 1/q, "1": mp.mpf(1), "q": q}.items(): maps["arith_"+nm] = lambda p, c=c: 1+c*(p-1)
maps["cum"] = lambda p: (q**p-1)/(q-1)
out = {}
for nm, f in maps.items():
    e = {m: (base*f(p)-rho)/rho*100 for m, (p, rho) in d.items()}
    out[nm] = dict(err_pct=e, npass=sum(abs(v) <= 15 for v in e.values()))
need = {m: rho/d["H2"][1] for m, (p, rho) in d.items()}
out["_needed_ratio_to_H2"] = need; out["_H2_rho_pred"] = base
json.dump(out, open("docs/audits/diatomic/2026-12-12-qspiral-step-output.json", "w"), indent=1, default=_J)
for nm in maps: print(nm, out[nm]["npass"], {m: mp.nstr(v, 3) for m, v in out[nm]["err_pct"].items()})
print("H2 pred", mp.nstr(base, 5))
