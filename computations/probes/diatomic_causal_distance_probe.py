"""Causal-distance maps for diatomic r_e and kappa (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-causal-distance-preregistration.md. mpmath only; alpha enters
only as the unit conversion a0 = lambda_C/alpha at the comparison boundary."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()  # sets mp.dps from the precision module
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
hb = 1 - 1/q; alpha = 1/mp.mpf("137.035999177"); a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)
lamC_A = a0*alpha; mpi_me = mp.mpf("273.132")
Q = q*hb**2
L = {"L1_hb2": hb**2, "L2_hb": hb, "L3_q-1": q-1, "L4_absQ": Q, "L5_invsqrtQ": 1/mp.sqrt(Q)}
P = dict(H2=(1,1,1,"h2"), HCl=(1,3,1,"hydrogen-chloride"), N2=(2,2,3,"nitrogen"), CO=(2,2,3,"carbon-monoxide"), O2=(2,2,2,"oxygen"),
         F2=(2,2,1,"fluorine"), Cl2=(3,3,1,"chlorine"), Br2=(4,4,1,"bromine"), I2=(5,5,1,"iodine"))
G = {"g1": lambda a, b: mp.mpf(1), "g2": lambda a, b: mp.mpf(a+b)/2, "g3": lambda a, b: q**(mp.mpf(a+b)/2-1)}
rho = {}
for m, (a, b, n, k) in P.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    rho[m] = mp.mpf(str(c["r_e"]))/a0
out = {"lambda_C_A": _F(lamC_A), "Q": _F(Q), "rho": {m: _F(v) for m, v in rho.items()}, "maps": {}}
for ln, Lv in L.items():
    for gn, g in G.items():
        r = {}
        for m, (a, b, n, k) in P.items():
            pred = Lv*g(a, b)/alpha
            e = (pred-rho[m])/rho[m]*100
            r[m] = {"rho_pred": _F(pred), "err_pct": _F(e), "pass15": bool(abs(e) <= 15), "coulomb_kappa": _F(2*n/pred**3)}
        out["maps"][f"{ln}_{gn}"] = r
out["pion_unit_H2_L_needed"] = _F(rho["H2"]*a0/(lamC_A/mpi_me))
json.dump(out, open("docs/audits/diatomic/2026-12-12-causal-distance-output.json", "w"), indent=1, default=_J)
for k, r in out["maps"].items(): print(k, {m: round(v["err_pct"], 1) for m, v in r.items()}, sum(v["pass15"] for v in r.values()), "/9")
print("pion unit, L needed for H2:", out["pion_unit_H2_L_needed"])
