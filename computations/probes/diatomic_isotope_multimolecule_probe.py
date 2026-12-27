"""Isotope and multi-molecule checks for the diatomic frame (issue #13793).
Preregistered in docs/audits/diatomic/2026-12-12-isotope-multimolecule-preregistration.md.
mpmath throughout. Inputs: computations/data/nist-webbook-*/constants.json (NIST, owner-permitted)."""
import json, mpmath as mp
_F = lambda x: __import__("mpmath").mpmathify(x)  # stays mpf; JSON via _J
_J = lambda x: __import__("mpmath").nstr(x, 15)
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()  # sets mp.dps from the precision module
Q = mp.mpf("1.1099785827513808075916690956107688798744991218736")
def qn(n): return (Q**n - Q**-n)/(Q - 1/Q)
def load(k):
    c = json.load(open(f"computations/data/nist-webbook-{k}/constants.json"))
    return {a: mp.mpf(str(b)) for a, b in (c.get("X_state") or c["X_1Sigma_g_plus"]).items()}
M = {"H":"1.00782503","D":"2.01410178","N":"14.0030740","C":"12.0","O":"15.9949146","Cl":"34.96885268"}
M = {k: mp.mpf(v) for k, v in M.items()}
mu = lambda a, b: a*b/(a+b)
MOL = {"H2":("h2",mu(M["H"],M["H"])),"HD":("deuterium-hydride",mu(M["H"],M["D"])),"D2":("deuterium",mu(M["D"],M["D"])),
       "N2":("nitrogen",mu(M["N"],M["N"])),"CO":("carbon-monoxide",mu(M["C"],M["O"])),"HCl":("hydrogen-chloride",mu(M["H"],M["Cl"]))}
C = {n: load(k) for n, (k, _) in MOL.items()}
out = {}
pct = lambda p, m: _F((p-m)/m*100)
# Test I
H = C["H2"]; out["I"] = {}
for n in ("HD", "D2"):
    r = mp.sqrt(MOL["H2"][1]/MOL[n][1]); m = C[n]
    pred = {"omega_e":H["omega_e"]*r, "omega_e_x_e":H["omega_e_x_e"]*r**2, "B_e":H["B_e"]*r**2,
            "alpha_e":H["alpha_e"]*r**3, "D_e_centrifugal":H["D_e_centrifugal"]*r**4, "r_e":H["r_e"]}
    out["I"][n] = {k: {"pred": _F(pred[k]), "nist": _F(m[k]), "err_pct": pct(pred[k], m[k])} for k in pred}
# Test II
qr = qn(3)*qn(4)/(qn(1)*qn(2)); out["II"] = {"q_rotor_E3_over_E1": _F(qr)}
for n, m in C.items():
    E = lambda J: m["B_e"]*J*(J+1) - m["D_e_centrifugal"]*(J*(J+1))**2
    r = E(3)/E(1)
    out["II"][n] = {"measured_E3_E1": _F(r), "q_rotor_miss_pct": pct(qr, r), "omega_e_x_e_positive": bool(m["omega_e_x_e"] > 0)}
# Test III
hc = mp.mpf("1.986445857e-23")  # placeholder replaced below
out["III"] = {}
amu_over_me = mp.mpf("1822.888486")      # unit conversion, not a model input
Eh_cm = mp.mpf(_codata_value("hartree-inverse meter relationship")) / 100         # hartree in cm^-1, unit conversion
a0 = (mp.mpf(_codata_value("Bohr radius")) * 10**10)            # angstrom
out["III"]["units"] = "kappa in E_h/a0^2, rho in a0, via standard unit conversions"
for n, m in C.items():
    mur = MOL[n][1]*amu_over_me                 # mass in m_e
    rho = m["r_e"]/a0
    # omega_e (hartree) = sqrt(kappa/mur); kappa = mur*(omega_e/Eh)^2
    kappa = mur*(m["omega_e"]/Eh_cm)**2
    kratzer = 2*mp.sqrt(m["B_e"]**3/m["D_e_centrifugal"])  # = omega_e if omega^2 = 4B^3/D
    out["III"][n] = {"rho": _F(rho), "kappa": _F(kappa), "kappa_over_4ln2q": _F(kappa/(4*mp.log(Q)**2)),
                     "kratzer_omega": _F(kratzer), "omega_e": _F(m["omega_e"]), "kratzer_err_pct": pct(kratzer, m["omega_e"])}
json.dump(out, open("docs/audits/diatomic/2026-12-12-isotope-multimolecule-output.json", "w"), indent=1, default=_J)
print(json.dumps(out, indent=1, default=_J))
