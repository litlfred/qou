"""Needed multiplier on the Markov flavour eps for the scored Q_beta. See PREREGISTRATION.md."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys, pathlib, itertools
from qou_substrate.precision import set_compute_dps  # noqa: E402
HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1])); sys.path.insert(0, str(HERE.parents[1]/'qbeta'))
import mpmath as mp
set_compute_dps(30)
import derived_masses as d
q = d._q_0(); me = d.M_E_MEV
E0 = d._qbeta_e0.canonical(q=q, m_e=me); eps = abs(d.eps_flavour_v3(q))
TARGET = mp.mpf('0.78233343')   # CODATA/AME Q_beta(n), comparison only
M = TARGET/(E0*eps)
cands = {}
for p in range(1, 13):
    for r in range(1, 13): cands[f"{p}/{r}"] = mp.mpf(p)/r
for n in range(2, 31):
    for m in range(1, 7): cands[f"sqrt({n})/{m}"] = mp.sqrt(n)/m
vals = {}
for k, v in cands.items(): vals[round(float(v), 12)] = (k, v)
lo, hi = float(M)/3, float(M)*3
pool = [(k, v) for (_, (k, v)) in vals.items() if lo <= float(v) <= hi]
near = min(pool, key=lambda kv: abs(kv[1]-M))
rel = abs(near[1]-M)/M
span = mp.log(hi/lo)
expected = len(pool)*2*rel/span
out = dict(M=str(M), nearest=near[0], nearest_value=str(near[1]), rel_dist=float(rel), pool_size=len(pool),
           expected_chance_matches=float(expected), notable=bool(expected < .05),
           Q_scored_per_state=str(eps*E0*(mp.mpf(1)/(1))*((q+1/q)**3/3)))
json.dump(out, open(HERE/'result.json', 'w'), indent=1, default=_mpf_strict_json_default); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
