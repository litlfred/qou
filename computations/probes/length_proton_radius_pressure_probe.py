"""Preregistered in docs/audits/length-dimensional/2026-12-19-proton-radius-pressure-prereg.md (scope a)."""
import json, random
from mpmath import mpf, sqrt, exp, log
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import M_E_MEV_STR  # CODATA 2022 m_e (reference-literal ratchet)
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); P = q + 1 / q - 2
hc = mpf("197.3269804"); me = mpf(M_E_MEV_STR)
M = mpf(_codata_value("proton-electron mass ratio")) * me
units = {"hbarc/Mp": hc / M, "lpi": hc / mpf("139.57039"), "lamC": hc / me,
         "lamC*q(q-1)": hc / me * q * (q - 1)}
As = {"-1/4": mpf(-1) / 4, "-1/3": mpf(-1) / 3, "-1/2": mpf(-1) / 2, "-1": mpf(-1),
      "1/4": mpf(1) / 4, "1/3": mpf(1) / 3, "1/2": mpf(1) / 2, "1": mpf(1)}
Cs = {"1/2": mpf(1) / 2, "1/sqrt2": 1 / sqrt(2), "1": mpf(1), "sqrt2": sqrt(2), "2": mpf(2)}
fam = {f"{un}*{cn}*P^{an}": u * c * P**a
       for un, u in units.items() for an, a in As.items() for cn, c in Cs.items()}
tgt = mpf("0.8409")
hits = {n: str(v)[:8] for n, v in fam.items() if abs(v / tgt - 1) < mpf("0.01")}
closest = sorted(fam.items(), key=lambda kv: abs(log(kv[1] / tgt)))[:5]
random.seed(0)
cnt = []
for _ in range(2000):
    t = exp(log(mpf("0.05")) + mpf(random.random()) * log(1000))
    cnt.append(sum(abs(v / t - 1) < mpf("0.01") for v in fam.values()))
res = {"n": len(fam), "P": str(P)[:10], "hits_1pct": hits,
       "closest5": {n: str(v)[:8] for n, v in closest}, "null_mean_hits": sum(cnt) / len(cnt)}
print(res["hits_1pct"], res["closest5"], res["null_mean_hits"])
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-proton-radius-pressure-output.json", "w"), indent=1, default=_mpf_strict_json_default)
