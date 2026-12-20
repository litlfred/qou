"""Spectral-transform shell profiles for diatomic r_e (issue 13844). Prereg:
docs/audits/diatomic/2026-12-12-spectral-transform-preregistration.md. mpmath only; alpha is the unit conversion."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); qi = 1/q
alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
base = (q-1)**2/q/alpha; r = mp.sqrt(q+1+qi)
per = dict(H=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2": ("h2","H","H","X_state"), "HCl": ("hydrogen-chloride","H","Cl","X_state"), "N2": ("nitrogen","N","N","X_state"),
     "CO": ("carbon-monoxide","C","O","X_state"), "O2": ("oxygen","O","O","X_state"), "NO": ("nitric-oxide","N","O","X_state"),
     "F2": ("fluorine","F","F","X_state"), "Cl2": ("chlorine","Cl","Cl","X_state"), "Br2": ("bromine","Br","Br","X_state"),
     "I2": ("iodine","I","I","X_state"), "HBr": ("hydrogen-bromide","H","Br","X_state"),
     "HI": ("hydrogen-iodide","H","I","X_state"), "ICl": ("iodine-monochloride","I","Cl","X_state")}
HELD = {"HBr", "HI", "ICl"}
d = {}
for m, (k, A, B, key) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get(key) or J["X_1Sigma_g_plus"]
    d[m] = (mp.mpf(per[A]+per[B])/2, mp.mpf(str(c["r_e"]))/a0)
sym = lambda n, a, b: (a**n-b**n)/(a-b)
Cf = lambda p: (q**(p+1)-1)/(q**2-1)
Cd = lambda p: (qi**(p+1)-1)/(qi**2-1)
maps = {"A_double_pole": lambda p: (p+1)/2,
        "B_dual_sym": lambda p: sym(p+1, q, qi)/sym(2, q, qi),
        "C_one_sided": Cf,
        "D_tait_avg": lambda p: (Cf(p)+Cd(p))/2,
        "ref_1_over_r": lambda p: 1+(p-1)/r}
out = {}
for nm, f in maps.items():
    e = {m: (base*f(p)-rho)/rho*100 for m, (p, rho) in d.items()}
    out[nm] = dict(err_pct=e, npass_insample=sum(abs(v) <= 15 for m, v in e.items() if m not in HELD),
                   npass_heldout=sum(abs(v) <= 15 for m, v in e.items() if m in HELD))
    print(nm, out[nm]["npass_insample"], "/10  held", out[nm]["npass_heldout"], "/3", {m: mp.nstr(v, 3) for m, v in e.items()})
json.dump(out, open("docs/audits/diatomic/2026-12-12-spectral-transform-output.json", "w"), indent=1, default=lambda x: mp.nstr(x, 12))
# discriminating power: linear c scan over all 13 (cut 15%)
passing = [mp.mpf(c)/100 for c in range(0, 151) if all(abs((base*(1+(mp.mpf(c)/100)*(p-1))-rho)/rho*100) <= 15 for p, rho in d.values())]
print("linear c passing 13/13:", mp.nstr(min(passing), 3), "to", mp.nstr(max(passing), 3))
rms = {nm: mp.sqrt(sum(v**2 for v in out[nm]["err_pct"].values())/13) for nm in out}
print("rms err % over 13:", {k: mp.nstr(v, 4) for k, v in rms.items()})
