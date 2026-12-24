"""Preregistered: docs/audits/diatomic/2026-12-13-h2-binding-convention-d-preregistration.md"""
import json, random
from mpmath import mp, mpf, log, nstr, sqrt
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
q = q_at(); zD = q**3/(q*q+1); zC = sqrt(q)/(q+1)
R = mpf('4.6231')/mpf('0.8645')   # bean qou-wjw8 recorded ratio (comparison, not proof)
cands = {}
for k in range(-8, 9):
    if k == 0: continue
    cands[f"(zD/zC)^{k}"] = (zD/zC)**k
    cands[f"[2]^{k}"] = (q+1/q)**k
    cands[f"q^{k}"] = q**k
hits = {n: v for n, v in cands.items() if abs(v/R-1) < mpf('0.01')}
random.seed(0); null = []
for _ in range(2000):
    t = mp.e**(random.uniform(0, float(log(20))))  # null target draw only
    null.append(sum(1 for v in cands.values() if abs(v/t-1) < mpf('0.01')))
out = {"R": nstr(R, 8), "zD": nstr(zD, 8), "zC": nstr(zC, 8), "zD/zC": nstr(zD/zC, 8),
       "hits_1pct": {n: nstr(v, 8) for n, v in hits.items()}, "n_cands": len(cands),
       "null_mean": nstr(sum(null)/mpf(len(null)), 4), "null_max": max(null)}
json.dump(out, open("docs/audits/diatomic/2026-12-13-h2-binding-convention-d-output.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
