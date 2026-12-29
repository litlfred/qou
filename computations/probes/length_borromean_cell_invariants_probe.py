"""Preregistered in docs/audits/length-dimensional/2026-12-19-borromean-cell-invariants-prereg.md (scope a). Needs snappy."""
import json, random
from mpmath import mpf, exp, log
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import M_E_MEV_STR  # CODATA 2022 m_e (reference-literal ratchet)
set_compute_dps()
import snappy
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
M = snappy.Manifold("6^3_2")
cn = M.cusp_neighborhood()
Xs = {"modulus": mpf(2), "tets": mpf(M.num_tetrahedra()), "cusps": mpf(M.num_cusps()),
      "1/cuspvol": 1 / mpf(str(cn.volume(0))), "e^disp": exp(mpf(str(cn.stopping_displacement(0)))),
      "vol": mpf(str(M.volume())), "vol/c": mpf(str(M.volume())) / 6}
hc = mpf("197.3269804"); me = mpf(M_E_MEV_STR); Mp = mpf(_codata_value("proton-electron mass ratio")) * me
units = {"hc/M": hc / Mp, "lpi": hc / mpf("139.57039")}
ps = {"-2": mpf(-2), "-1": mpf(-1), "-1/2": mpf(-1) / 2, "1/2": mpf(1) / 2, "1": mpf(1), "2": mpf(2), "3": mpf(3)}
fam = {f"{un}*{xn}^{pn}": u * x**p for un, u in units.items() for xn, x in Xs.items() for pn, p in ps.items()}
tgt = mpf("0.8409"); tol = mpf("0.01")
hits = {n: str(v)[:8] for n, v in fam.items() if abs(v / tgt - 1) < tol}
random.seed(0)
nul = sum(sum(abs(v / t - 1) < tol for v in fam.values())
          for t in (exp(log(mpf("0.05")) + mpf(random.random()) * log(1000)) for _ in range(2000))) / 2000
res = {"n": len(fam), "X": {k: str(v)[:8] for k, v in Xs.items()}, "hits_1pct": hits, "null_mean_hits": nul}
print(res)
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-borromean-cell-invariants-output.json", "w"), indent=1, default=_mpf_strict_json_default)
