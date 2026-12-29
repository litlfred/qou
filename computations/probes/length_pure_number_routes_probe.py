"""Preregistered in docs/audits/length-dimensional/2026-12-19-pure-number-routes-prereg.md (scope a)."""
import json, random
from mpmath import mpf, sqrt, exp, log
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import M_E_MEV_STR  # CODATA 2022 m_e (reference-literal ratchet)
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); hq = 1 - 1 / q; P = q + 1 / q - 2
hc = mpf("197.3269804"); me = mpf(M_E_MEV_STR); mpi = mpf("139.57039")
Mr = mpf(_codata_value("proton-electron mass ratio")); M = Mr * me
qi = lambda n: (q**n - q**-n) / (q - 1 / q)
tau = q**3 * (q**4 + 1) / (q**2 + 1)**2
us = {"E0": 1 / (q * (q - 1)), "me": mpf(1), "log_unit": 1 / (-log(tau)), "E0*hq2": hq**2 / (q * (q - 1))}
gs = {"ln(q2+q-2)": log(q**2 + q**-2), "1/hq2": 1 / hq**2, "1/P": 1 / P, "q2+q-2": q**2 + q**-2,
      "[3]": qi(3), "[4]/[2]": qi(4) / qi(2), "1/hq": 1 / hq, "[2]": qi(2)}
r2 = {}
for un, u in us.items():
    for gn, g in gs.items():
        eps = u * g / Mr  # gap/M, both in m_e
        r2[f"gap={un}*{gn}"] = sqrt(q / 2) / sqrt(eps) * hc / M
units = {"hc/M": hc / M, "lpi": hc / mpi, "lamC": hc / me, "lamC*q(q-1)": hc / me * q * (q - 1)}
r3 = {f"{un}*q^{k}": u * q**k for un, u in units.items() for k in [mpf(i) / 2 for i in range(-24, 25)]}
ratio = M / mpi
r4 = {f"hc/M*{cn}*(M/mpi)^{an}": hc / M * c * ratio**a
      for an, a in (("1/4", mpf(1) / 4), ("1/3", mpf(1) / 3), ("1/2", mpf(1) / 2), ("2/3", mpf(2) / 3), ("3/4", mpf(3) / 4), ("1", mpf(1)))
      for cn, c in (("1/2", mpf(1) / 2), ("1/sqrt2", 1 / sqrt(2)), ("1", mpf(1)), ("sqrt2", sqrt(2)), ("2", mpf(2)))}
tgt = mpf("0.8409"); tol = mpf("0.01")
random.seed(0)
ts = [exp(log(mpf("0.05")) + mpf(random.random()) * log(1000)) for _ in range(2000)]
res = {}
for name, fam in (("route2", r2), ("route3", r3), ("route4", r4)):
    hit = {n: str(v)[:8] for n, v in fam.items() if abs(v / tgt - 1) < tol}
    near = {n: str(v)[:8] for n, v in sorted(fam.items(), key=lambda kv: abs(log(kv[1] / tgt)))[:3]}
    null = sum(sum(abs(v / t - 1) < tol for v in fam.values()) for t in ts) / len(ts)
    res[name] = {"n": len(fam), "hits": hit, "closest3": near, "null_mean_hits": null}
    print(name, len(fam), hit, near, null)
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-pure-number-routes-output.json", "w"), indent=1, default=_mpf_strict_json_default)
