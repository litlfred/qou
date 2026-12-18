"""Level-averaged q-spiral shell rule (issue 13793). Prereg: docs/audits/diatomic/2026-12-12-cable-average-preregistration.md."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
_J = lambda x: mp.nstr(x, 12)
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
r = mp.sqrt(q+1+1/q); base = (q-1)**2/q/alpha
per = dict(H=1, C=2, N=2, O=2, F=2, Li=2, Na=3, Cl=3, Br=4, I=5)
S = {"H2": ("h2","H","H"), "HCl": ("hydrogen-chloride","H","Cl"), "N2": ("nitrogen","N","N"), "CO": ("carbon-monoxide","C","O"),
     "O2": ("oxygen","O","O"), "NO": ("nitric-oxide","N","O"), "F2": ("fluorine","F","F"), "Cl2": ("chlorine","Cl","Cl"),
     "Br2": ("bromine","Br","Br"), "I2": ("iodine","I","I"), "HBr": ("hydrogen-bromide","H","Br"), "HI": ("hydrogen-iodide","H","I"),
     "ICl": ("iodine-monochloride","I","Cl"), "Li2": ("lithium-dimer","Li","Li"), "Na2": ("disodium","Na","Na")}
d = {}
for m, (k, A, B) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = (per[A], per[B], mp.mpf(str(c["r_e"]))/a0)
def lbar(p, w):
    ws = [w(l) for l in range(p)]
    return sum(l*x for l, x in enumerate(ws))/sum(ws)
W = {"U": lambda l: mp.mpf(1), "Q+": lambda l: q**(2*l), "Q-": lambda l: q**(-2*l)}
C = {"1/r": 1/r, "1/2": mp.mpf(1)/2, "1/q": 1/q, "1": mp.mpf(1), "q": q, "r": r}
out = {}
def run(nm, F):
    e = {m: (base*F(p1, p2)-rho)/rho*100 for m, (p1, p2, rho) in d.items()}
    nonalk = [m for m in e if m not in ("Li2", "Na2")]
    out[nm] = dict(err_pct=e, pass15=sum(abs(v) <= 15 for v in e.values()), pass_nonalkali13=sum(abs(e[m]) <= 15 for m in nonalk))
run("control", lambda p1, p2: 1+(mp.mpf(p1+p2)/2-1)/r)
for wn, w in W.items():
    for cn, c in C.items():
        run(f"{wn}_c={cn}", lambda p1, p2, w=w, c=c: (2+c*(lbar(p1, w)+lbar(p2, w)))/2)
json.dump(out, open("docs/audits/diatomic/2026-12-12-cable-average-output.json", "w"), indent=1, default=_J)
for nm, v in out.items(): print(nm, v["pass15"], v["pass_nonalkali13"])
