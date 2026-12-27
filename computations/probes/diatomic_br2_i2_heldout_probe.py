"""Br2/I2 held-out for halogen rules S0-S4 (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-halogen-split-preregistration.md. mpmath only."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()  # sets mp.dps from the precision module
M = dict(H="1.00782503", N="14.0030740", C="12.0", O="15.9949146", F="18.99840316", Cl="34.96885268", Br="78.9183376", I="126.904473")
M = {k: mp.mpf(v) for k, v in M.items()}
mu = lambda a, b: a*b/(a+b)
amu, Eh, a0 = mp.mpf("1822.888486"), mp.mpf(_codata_value("hartree-inverse meter relationship")) / 100, (mp.mpf(_codata_value("Bohr radius")) * 10**10)
S = {"H2": ("h2", mu(M["H"], M["H"]), 1), "HCl": ("hydrogen-chloride", mu(M["H"], M["Cl"]), 1),
     "N2": ("nitrogen", mu(M["N"], M["N"]), 3), "CO": ("carbon-monoxide", mu(M["C"], M["O"]), 3),
     "O2": ("oxygen", mu(M["O"], M["O"]), 2), "NO": ("nitric-oxide", mu(M["N"], M["O"]), mp.mpf("2.5")),
     "F2": ("fluorine", mu(M["F"], M["F"]), 1), "Cl2": ("chlorine", mu(M["Cl"], M["Cl"]), 1),
     "Br2": ("bromine", mu(M["Br"], M["Br"]), 1), "I2": ("iodine", mu(M["I"], M["I"]), 1)}
d = {}
for m, (k, mur, n) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = (mur*amu*(mp.mpf(str(c["omega_e"]))/Eh)**2, mp.mpf(str(c["r_e"]))/a0, n)
rules = {"S0": (None, 0), "S1_F2": ("F2", 1), "S1_Cl2": ("Cl2", 1), "S3_F2": ("F2", 2), "S4_F2": ("F2", 3)}
res = {}
for r, (anc, p) in rules.items():
    res[r] = {}
    for m, (kap, rho, n) in d.items():
        if anc is None: pred = n*d["H2"][0]
        else: pred = n*d[anc][0]/n_a*(d[anc][1]/rho)**p if False else n*d[anc][0]/d[anc][2]*(d[anc][1]/rho)**p
        e = (pred-kap)/kap*100
        res[r][m] = {"kappa": _F(kap), "pred": _F(pred), "err_pct": _F(e), "pass15": bool(abs(e) <= 15)}
json.dump(res, open("docs/audits/diatomic/2026-12-12-halogen-split-br2-i2-output.json", "w"), indent=1, default=_J)
for r in res: print(r, {m: round(v["err_pct"], 1) for m, v in res[r].items()}, sum(v["pass15"] for v in res[r].values()), "/8")
