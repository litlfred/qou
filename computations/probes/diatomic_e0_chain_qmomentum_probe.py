"""E0/chain-mass and q-momentum links to diatomic kappa (issue #13793). Preregistered in
docs/audits/diatomic/2026-12-12-e0-chain-qmomentum-preregistration.md. mpmath only."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()  # sets mp.dps from the precision module
q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
u = mp.sqrt(q); hb = 1 - 1/q
qn = lambda n: (q**n - q**(-n))/(q - 1/q)
cq = 1/(q-1)
# 1/alpha and m_e from the CODATA 2022 table, not pasted (bean qou-q5pf): the
# typed m_e was 510998.95 eV, cut at 8 digits from 510998.95069.
alpha = 1 / mp.mpf(_codata_value("inverse fine-structure constant")); Eh_eV = mp.mpf(_codata_value("Hartree energy in eV"))
me_eV = mp.mpf(_codata_value("electron mass energy equivalent in MeV")) * 10**6
E0 = me_eV*cq**2
out = {"a1": {"E0_MeV": _F(E0/10**6), "Eh_over_E0": _F(Eh_eV/E0), "alpha2_over_cq2": _F(alpha**2/cq**2)}}
h = mp.mpf("0.01")
E = lambda a, b, c: (a - 2*b + c)/h**2
kol = E(mp.mpf("-1.1744517"), mp.mpf("-1.1744744"), mp.mpf("-1.1744599"))*(-1)*(-1)
M = dict(H="1.00782503", N="14.0030740", C="12.0", O="15.9949146", F="18.99840316", Cl="34.96885268", Br="78.9183376", I="126.904473")
M = {k: mp.mpf(v) for k, v in M.items()}; mu = lambda a, b: a*b/(a+b)
amu, Eh, a0 = mp.mpf("1822.888486"), mp.mpf(_codata_value("hartree-inverse meter relationship")) / 100, (mp.mpf(_codata_value("Bohr radius")) * 10**10)
S = {"H2": ("h2", mu(M["H"], M["H"]), 1), "HCl": ("hydrogen-chloride", mu(M["H"], M["Cl"]), 1), "N2": ("nitrogen", mu(M["N"], M["N"]), 3),
     "CO": ("carbon-monoxide", mu(M["C"], M["O"]), 3), "O2": ("oxygen", mu(M["O"], M["O"]), 2), "NO": ("nitric-oxide", mu(M["N"], M["O"]), mp.mpf("2.5")),
     "F2": ("fluorine", mu(M["F"], M["F"]), 1), "Cl2": ("chlorine", mu(M["Cl"], M["Cl"]), 1), "Br2": ("bromine", mu(M["Br"], M["Br"]), 1), "I2": ("iodine", mu(M["I"], M["I"]), 1)}
kap = {}
for m, (k, mur, n) in S.items():
    J = json.load(open(f"computations/data/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    kap[m] = mur*amu*(mp.mpf(str(c["omega_e"]))/Eh)**2
k0 = kap["H2"]
out["a2"] = {"kolos_kappa": _F(kol), "nist_kappa": _F(k0), "nist_vs_kolos_pct": _F((k0-kol)/kol*100),
             "u": _F(u), "u_kappa": _F(u*k0), "u_kappa_vs_kolos_pct": _F((u*k0-kol)/kol*100)}
Dn = lambda n: (qn(2*n) - 2*qn(n))/hb
rules = {"n": lambda n: n, "b1_qmom": lambda n: qn(n)/qn(1), "b2_Dnn": lambda n: Dn(n)/Dn(1)}
out["b"] = {}
for r, f in rules.items():
    out["b"][r] = {}
    for m, (k, mur, n) in S.items():
        pred = k0*f(n); e = (pred-kap[m])/kap[m]*100
        out["b"][r][m] = {"pred": _F(pred), "err_pct": _F(e), "pass15": bool(abs(e) <= 15)}
json.dump(out, open("docs/audits/diatomic/2026-12-12-e0-chain-qmomentum-output.json", "w"), indent=1, default=_J)
print(out["a1"]); print(out["a2"])
for r in out["b"]: print(r, {m: round(v["err_pct"], 1) for m, v in out["b"][r].items()}, sum(v["pass15"] for v in out["b"][r].values()), "/10")
