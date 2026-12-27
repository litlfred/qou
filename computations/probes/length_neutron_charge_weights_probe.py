"""Preregistered in docs/audits/length-dimensional/2026-12-19-neutron-charge-weights-prereg.md (scope a)."""
import json, random
from mpmath import mpf, log, exp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at()
tgt = mpf("-0.1155") / mpf("0.8409")**2
ratio = lambda x: (mpf(2) / 3 - 2 * x / 3) / (mpf(2) / 3 - x / 3)
xs = {f"q^({k}/6)": q**(mpf(k) / 6) for k in range(1, 7)}
xs["q^2"] = q**2; xs["[3]/3"] = (q**2 + 1 + q**-2) / 3
vals = {n: (str(x)[:7], str(ratio(x))[:8]) for n, x in xs.items()}
hits = [n for n, x in xs.items() if abs(ratio(x) / tgt - 1) < mpf("0.03")]
x_need = (mpf(2) / 3 - tgt * mpf(2) / 3) / (mpf(2) / 3 - tgt * mpf(1) / 3)  # solves ratio(x) = tgt
random.seed(0)
c = 0
for _ in range(2000):
    xr = exp(mpf(random.random()) * log(2))
    c += sum(abs(ratio(x) / ratio(xr) - 1) < mpf("0.03") for x in xs.values())
res = {"target_ratio": str(tgt)[:8], "x_needed": str(x_need)[:8], "caseA_ratio": "0", "values": vals,
       "hits_3pct": hits, "null_mean_hits": c / 2000}
print(res)
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-neutron-charge-weights-output.json", "w"), indent=1, default=_mpf_strict_json_default)
