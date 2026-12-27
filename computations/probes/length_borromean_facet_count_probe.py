"""Preregistered in docs/audits/length-dimensional/2026-12-19-borromean-facet-count-prereg.md (scope a)."""
import json
from mpmath import mpf
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); lpi = mpf("197.3269804") / mpf("139.57039"); tgt = mpf("0.8409")
fam = {f"lpi*q^({s*F})": lpi * q**(s * F) for F in (4, 6, 8, 16) for s in (-1, 1)}
res = {"values_fm": {n: str(v)[:7] for n, v in fam.items()},
       "hits_1pct": [n for n, v in fam.items() if abs(v / tgt - 1) < mpf("0.01")]}
print(res)
json.dump(res, open("docs/audits/length-dimensional/2026-12-19-borromean-facet-count-output.json", "w"), indent=1, default=_mpf_strict_json_default)
