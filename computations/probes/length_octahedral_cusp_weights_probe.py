"""Preregistered in docs/audits/length-dimensional/2026-12-19-octahedral-cusp-weights-prereg.md (scope a)."""
import json
from mpmath import mpf
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); lpi = mpf("197.3269804") / mpf("139.57039"); tgt = mpf("0.8409")
es = {"1/3": mpf(1) / 3, "1/2": mpf(1) / 2, "2/3": mpf(2) / 3, "1": mpf(1)}
fam = {f"F={F},e={en}": lpi * q**(-F * e) for F in (4, 6, 8, 16) for en, e in es.items()}
res = {"values_fm": {n: str(v)[:7] for n, v in fam.items()},
       "hits_1pct": [n for n, v in fam.items() if abs(v / tgt - 1) < mpf("0.01")]}
print(res["hits_1pct"], sorted(((abs(v / tgt - 1), n) for n, v in fam.items()))[:3])
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-octahedral-cusp-weights-output.json", "w"), indent=1, default=_mpf_strict_json_default)
