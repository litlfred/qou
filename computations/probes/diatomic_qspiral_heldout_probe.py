"""Held-out test of the q-spiral step rule (issue 13793). Prereg: docs/audits/diatomic/2026-12-12-qspiral-heldout-preregistration.md (e88150fd1)."""
import json, sys, os, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
r = mp.sqrt(q+1+1/q); base = (q-1)**2/q/alpha
per = dict(H=1, Li=2, Na=3, Cl=3, Br=4, I=5)
S = {"HBr": ("hydrogen-bromide","H","Br"), "HI": ("hydrogen-iodide","H","I"), "ICl": ("iodine-monochloride","I","Cl"),
     "Li2": ("lithium-dimer","Li","Li"), "Na2": ("disodium","Na","Na")}
for m, (k, A, B) in S.items():
    c = json.load(open(f"computations/data/nist-webbook-{k}/constants.json"))["X_state"]
    p = mp.mpf(per[A]+per[B])/2; pred = a0*base*(1+(p-1)/r); obs = mp.mpf(c["r_e"])
    e = (pred-obs)/obs*100
    print(m, "pred", mp.nstr(pred, 5), "obs", c["r_e"], "err_pct", mp.nstr(e, 4), "pass15", abs(e) <= 15)
