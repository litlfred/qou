"""Bond-order and valence-deficit forms for the one-sided step rule (issue 13844). Prereg: docs/audits/diatomic/2026-12-12-bond-order-depth-preregistration.md."""
import json, mpmath as mp
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10); base = (q-1)**2/q/alpha; hq = (q-1)/q
C = lambda p: (q**(p+1)-1)/(q**2-1)
per = dict(H=1, Li=2, Na=3, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
val = dict(H=1, Li=1, Na=1, C=4, N=5, O=6, F=7, Cl=7, Br=7, I=7)
dfc = {a: 1-mp.mpf(val[a])/(2 if a == "H" else 8) for a in val}
S = {"H2": ("h2","H","H",1), "HCl": ("hydrogen-chloride","H","Cl",1), "N2": ("nitrogen","N","N",3), "CO": ("carbon-monoxide","C","O",3),
     "O2": ("oxygen","O","O",2), "NO": ("nitric-oxide","N","O",2.5), "F2": ("fluorine","F","F",1), "Cl2": ("chlorine","Cl","Cl",1),
     "Br2": ("bromine","Br","Br",1), "I2": ("iodine","I","I",1), "HBr": ("hydrogen-bromide","H","Br",1),
     "HI": ("hydrogen-iodide","H","I",1), "ICl": ("iodine-monochloride","I","Cl",1), "Li2": ("lithium-dimer","Li","Li",1), "Na2": ("disodium","Na","Na",1)}
obs = {}
for m, (k, A, B, n) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    obs[m] = (A, B, mp.mpf(n), mp.mpf(str(c["r_e"]))/a0)
forms = {"D0_baseline": lambda A, B, n: C(mp.mpf(per[A]+per[B])/2),
         "F1_bond_order": lambda A, B, n: C(mp.mpf(per[A]+per[B])/2)/(1+hq*(n-1)),
         "F2_valence_deficit": lambda A, B, n: C((per[A]*(1+dfc[A])+per[B]*(1+dfc[B]))/2)}
out = {}
for nm, f in forms.items():
    e = {m: (base*f(A, B, n)-rho)/rho*100 for m, (A, B, n, rho) in obs.items()}
    e13 = [v for m, v in e.items() if m not in ("Li2", "Na2")]
    out[nm] = {m: mp.nstr(v, 4) for m, v in e.items()}
    print(nm, "pass", sum(abs(v) <= 15 for v in e.values()), "/15; rms13", mp.nstr(mp.sqrt(sum(v**2 for v in e13)/13), 4),
          {m: mp.nstr(v, 3) for m, v in e.items() if abs(v) > 15 or m in ("N2", "CO", "Li2", "Na2")})
json.dump(out, open("docs/audits/diatomic/2026-12-12-bond-order-depth-output.json", "w"), indent=1, default=_mpf_strict_json_default)
