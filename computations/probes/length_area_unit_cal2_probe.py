"""Preregistered in docs/audits/length-dimensional/2026-12-12-area-unit-cal2-prereg.md (scope a)."""
import json, random
from mpmath import mpf, log, exp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
q = q_at(); hq = 1 - 1 / q
lamC = mpf("386.15926796"); lpi = mpf("197.3269804") / mpf("139.57039")
units = {"lamC": lamC, "hbarc/eps": lamC * q * (q - 1), "lpi": lpi}
fam = []
for un, u in units.items():
    for p, pn in ((mpf(1) / 3, "1/3"), (mpf(1) / 2, "1/2"), (mpf(1), "1")):
        for N in (6, 9, 12):
            fam.append((f"{un}*(N={N}/hq)^{pn}", u * (N / hq) ** p))
def hits(t, tol):
    return [n for n, v in fam if abs(v / t - 1) < tol]
target = mpf("252.23")
res = {"n": len(fam), "hits_1pct": hits(target, mpf("0.01")),
       "values": {n: str(v)[:8] for n, v in fam}}
random.seed(0)
c = [len(hits(exp(mpf(random.random()) * log(1000)), mpf("0.01"))) for _ in range(2000)]
res["null_mean_hits"] = sum(c) / len(c)
print(res["hits_1pct"], res["null_mean_hits"])
json.dump(res, open("docs/audits/length-dimensional/2026-12-12-area-unit-cal2-output.json", "w"), indent=1, default=_mpf_strict_json_default)
