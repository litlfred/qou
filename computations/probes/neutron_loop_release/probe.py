#!/usr/bin/env python3
"""Pass 6 (preregistered in PREREGISTRATION.md): [2]/2 per strand as a loop-value ratio.

C1 cycle count of perm(V^3); C2 the Q_beta cell's normalisation (read, not changed);
C3 decoy family of quantum-dimension ratios. F_req is a comparison target only.
Run from the repo root with PYTHONPATH=tools/qou-substrate/python:computations.
"""
import json, sys, inspect
from itertools import combinations_with_replacement
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()

def s(i, w): w = list(w); w[i], w[i + 1] = w[i + 1], w[i]; return tuple(w)
e = (0, 1, 2)
v = s(0, s(1, e))
def compose(a, b): return tuple(a[b[k]] for k in range(3))
v3 = compose(v, compose(v, v))
def cycles(p):
    seen, n = set(), 0
    for k in range(3):
        if k not in seen:
            n += 1; j = k
            while j not in seen: seen.add(j); j = p[j]
    return n
C1 = {"perm_V": v, "perm_V3": v3, "cycles_V3": cycles(v3), "cycles_V": cycles(v)}

import derived_masses as dm
src = inspect.getsource(dm.eps_flavour_v3_per_state)
C2 = {"per_state_multiplies_by_two_cubed_over_3": "(q0 ** 2 + 1) ** 3 / (3 * q0 ** 3)" in src,
      "corrected_cell_power_of_[2]": 6}

from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at()
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0
def qint(n): return (q0**n - q0**-n) / (q0 - 1 / q0)
ratios = {f"[{n}]/{n}": qint(n) / n for n in range(2, 7)}
fam = {}
for k in (1, 2, 3):
    for combo in combinations_with_replacement(sorted(ratios), k):
        val = q0**-2
        for c in combo: val *= ratios[c]
        fam["q^-2*" + "*".join(combo)] = 100 * (val / Fr - 1)
hits = {k: mp.nstr(v, 6) for k, v in fam.items() if abs(v) <= mp.mpf("0.01")}
near = sorted(fam.items(), key=lambda kv: abs(kv[1]))[:5]
C3 = {"family_size": len(fam), "hits_within_0.01pct": hits, "n_hits": len(hits),
      "closest_five": [(k, mp.nstr(v, 6)) for k, v in near],
      "expected_chance_hits": mp.nstr(len(fam) * mp.mpf("0.02") /
                                      (max(abs(v) for v in fam.values()) * 2), 4)}
res = {"C1": C1, "C2": C2, "C3": C3}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
