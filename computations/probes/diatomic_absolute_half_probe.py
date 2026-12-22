"""Absolute half of the R-C split (issue 13844). Prereg: docs/audits/diatomic/2026-12-12-absolute-half-preregistration.md."""
import sys, os, json, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(H, "..", "..", "tools", "qou-substrate", "python")); sys.path.insert(0, os.path.join(H, ".."))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import _path_bridge  # noqa: F401
from q_parameter import Q_MP
from meson_em_sinh_closed_form import _alpha_em_inv_derived
import coulomb_energy as ce
from codata_constants import M_E_MEV  # canonical CODATA m_e (was a truncated literal)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
src = open(os.path.join(H, "diatomic_spectral_transform_probe.py")).read().split("out = {}")[0]
src = src.replace("__file__", repr(os.path.abspath(__file__)))
exec(src)
a_der = 1/_alpha_em_inv_derived(Q_MP)
print("alpha CODATA", mp.nstr(alpha, 12), "derived", mp.nstr(a_der, 12), "rel diff", mp.nstr((a_der-alpha)/alpha, 3))
res = {}
for nm, al in (("alpha_CODATA", alpha), ("alpha_derived", a_der)):
    b = (q-1)**2/q/al
    e = {m: (b*Cf(p)-rho*1)/ (rho) * 100 for m, (p, rho) in d.items()}
    # rho is r_e/a0 with CODATA a0; with derived alpha a0 itself is lambda_e/alpha, so rescale rho
    e = {m: (b*Cf(p)-rho*(alpha/al))/(rho*(alpha/al))*100 for m, (p, rho) in d.items()}
    res[nm] = sum(abs(v) <= 15 for v in e.values())
    print("T1", nm, res[nm], "/13")
U = (q-1)**2/q * ce.HBAR_C_MEV_FM / M_E_MEV / alpha**2  # Hartree length unit (corrected 2026-12-12; was Compton, off by alpha^-2)
print("U fm", mp.nstr(U, 6))
R = {"He4": "1.6755", "C12": "2.4702", "O16": "2.6991", "Ca40": "3.4776", "Pb208": "5.5012"}
hits = {}
for k, v in R.items():
    r = mp.mpf(v); h = [p for p in range(1, 9) if abs(U*Cf(p)-r)/r <= mp.mpf("0.15")]
    hits[k] = h; print("T2", k, "R/U", mp.nstr(r/U, 4), "hit p:", h)
x = U/ce.LAMBDA_BAR_PI_FM; kk = mp.log(x)/mp.log(q)
print("T3 U/lambda_pi", mp.nstr(x, 6), "log_q", mp.nstr(kk, 6), "rel resid to q^round", mp.nstr(abs(x/q**int(mp.nint(kk))-1), 3))
json.dump(dict(T1=res, T2=hits, U_fm=mp.nstr(U, 8), T3=mp.nstr(x, 8)), open(os.path.join(H, "..", "..", "docs/audits/diatomic/2026-12-12-absolute-half-output.json"), "w"), indent=1, default=_mpf_strict_json_default)
