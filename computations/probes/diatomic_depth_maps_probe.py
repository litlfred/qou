"""Shell-depth maps for the one-sided step rule (issue 13844). Prereg: docs/audits/diatomic/2026-12-12-depth-maps-preregistration.md."""
import json, mpmath as mp
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10); base = (q-1)**2/q/alpha
C = lambda p: (q**(p+1)-1)/(q**2-1)
D = {"D0_period": dict(H=1, Li=2, Na=3, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5),
     "D1_madelung_rank": dict(H=1, Li=2, Na=4, C=3, N=3, O=3, F=3, Cl=5, Br=8, I=11),
     "D2_n_plus_l": dict(H=1, Li=2, Na=3, C=3, N=3, O=3, F=3, Cl=4, Br=5, I=6)}
S = {"H2": ("h2","H","H"), "HCl": ("hydrogen-chloride","H","Cl"), "N2": ("nitrogen","N","N"), "CO": ("carbon-monoxide","C","O"),
     "O2": ("oxygen","O","O"), "NO": ("nitric-oxide","N","O"), "F2": ("fluorine","F","F"), "Cl2": ("chlorine","Cl","Cl"),
     "Br2": ("bromine","Br","Br"), "I2": ("iodine","I","I"), "HBr": ("hydrogen-bromide","H","Br"),
     "HI": ("hydrogen-iodide","H","I"), "ICl": ("iodine-monochloride","I","Cl"), "Li2": ("lithium-dimer","Li","Li"), "Na2": ("disodium","Na","Na")}
obs = {}
for m, (k, A, B) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    obs[m] = (A, B, mp.mpf(str(c["r_e"]))/a0)
out = {}
for nm, dm in D.items():
    e = {m: (base*C(mp.mpf(dm[A]+dm[B])/2)-rho)/rho*100 for m, (A, B, rho) in obs.items()}
    out[nm] = {m: mp.nstr(v, 4) for m, v in e.items()}
    print(nm, "pass", sum(abs(v) <= 15 for v in e.values()), "/15", {m: mp.nstr(v, 3) for m, v in e.items() if abs(v) > 15})
json.dump(out, open("docs/audits/diatomic/2026-12-12-depth-maps-output.json", "w"), indent=1, default=_mpf_strict_json_default)
