"""Held-out test of kappa = n kappa(H2) on O2, F2, NO, Cl2 (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-n2-heldout-preregistration.md. mpmath only."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()  # sets mp.dps from the precision module
M = {k: mp.mpf(v) for k, v in dict(O="15.9949146", F="18.99840316", N="14.0030740", Cl="34.96885268").items()}
mu = lambda a, b: a*b/(a+b)
amu, Eh, a0 = mp.mpf("1822.888486"), mp.mpf(_codata_value("hartree-inverse meter relationship")) / 100, (mp.mpf(_codata_value("Bohr radius")) * 10**10)
prev = json.load(open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json"))["III"]
k0 = mp.mpf(str(prev["H2"]["kappa"]))
S = {"O2": ("oxygen", mu(M["O"], M["O"]), 2), "F2": ("fluorine", mu(M["F"], M["F"]), 1),
     "Cl2": ("chlorine", mu(M["Cl"], M["Cl"]), 1), "NO": ("nitric-oxide", mu(M["N"], M["O"]), mp.mpf("2.5"))}
res = {}
for m, (k, mur, n) in S.items():
    c = json.load(open(f"computations/data/nist-webbook-{k}/constants.json"))["X_state"]
    kap = mur*amu*(mp.mpf(str(c["omega_e"]))/Eh)**2; rho = mp.mpf(str(c["r_e"]))/a0
    ratio = kap/k0
    res[m] = {"n": _F(n), "kappa": _F(kap), "ratio": _F(ratio), "pred": _F(n), "err_pct": _F((n-ratio)/ratio*100),
              "pass15": bool(abs((n-ratio)/ratio) <= mp.mpf("0.15")), "rho": _F(rho), "zeta": _F(kap*rho**3/(2*n))}
json.dump(res, open("docs/audits/diatomic/2026-12-12-heldout-output.json", "w"), indent=1, default=_J)
for m, v in res.items(): print(m, {a: round(b, 3) if isinstance(b, float) else b for a, b in v.items()})
