#!/usr/bin/env python3
"""Energy-unit cells of Q_beta (preregistered in PREREGISTRATION.md). Scope (a). mpmath only, no root finder."""
import json, sys, warnings, itertools
from pathlib import Path
warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps()
import derived_masses as dm
import qbeta.qbeta_e0 as e0
import qou_substrate.constants as C

mpf = mp.mpf
q = dm._q_0()
me = mpf(C.M_E_MEV_STR); mn = mpf(C.M_N_MEV_STR); mpr = mpf(C.M_P_MEV_STR)
Qt = mn - mpr - me                          # comparison number only
Qs = dm.q_beta_scored_mev(q, me)
Qm = dm.q_beta_scored_mev(q, me, normalisation="markov")
E0c = e0.canonical(q, me)
eps = Qm / E0c                              # |eps_flavour(V^3)|, Markov
hb = 1 - 1 / q                              # hbar_q
hA = q - 1 / q
z = q ** 3 / (q ** 2 + 1)
br2 = q + 1 / q
br3 = q ** 2 + 1 + q ** -2
u = q * (q + 1) / (q ** 4 + 1)
f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)

T = {"ruled 1/(1-h^2)": 1 / (1 - hb ** 2), "bar q/(q^2-q+1)": q / (q ** 2 - q + 1),
     "one-step 1/(1-h)": 1 / (1 - hb), "none": mpf(1), "1/(1+h^2)": 1 / (1 + hb ** 2)}
U = {"class m_e/f": me / f, "order-zero m_e/(q(q-1))": me / (q * (q - 1)),
     "m_e/(hA z)": me / (hA * z), "m_e/(hA z^2)": me / (hA * z ** 2)}
S = {"ruled [2]^3/3": br2 ** 3 / 3, "[2]^3/[3]": br2 ** 3 / br3, "[2]^2/[3]": br2 ** 2 / br3, "Markov 1": mpf(1)}
ref = ("ruled 1/(1-h^2)", "class m_e/f", "ruled [2]^3/3")
cells = []
for (tk, tv), (uk, uv), (sk, sv) in itertools.product(T.items(), U.items(), S.items()):
    Q = eps * tv * uv * sv
    nch = sum(a != b for a, b in zip((tk, uk, sk), ref))
    cells.append({"T": tk, "U": uk, "S": sk, "changed": nch, "Q": Q, "dev": abs(Q / Qt - 1)})
chk = [c for c in cells if c["changed"] == 0][0]
assert abs(chk["Q"] / Qs - 1) < mpf("1e-25"), "reference cell must reproduce the scored Q"
mult = [c["Q"] / Qs for c in cells]
span = mp.log(max(mult)) - mp.log(min(mult))
null_per_cell = 2 * mpf("0.01") / span
hits = [c for c in cells if c["dev"] < mpf("0.01")]
single = [c for c in hits if c["changed"] == 1]
cells.sort(key=lambda c: c["dev"])
out = {"Q_target": mp.nstr(Qt, 12), "Q_scored": mp.nstr(Qs, 12), "n_cells": len(cells),
       "log_span": mp.nstr(span, 6), "null_hits_expected": mp.nstr(len(cells) * null_per_cell, 6),
       "hits_within_1pct": len(hits), "single_change_hits": len(single),
       "best": [{k: (mp.nstr(v, 8) if isinstance(v, mp.mpf) else v) for k, v in c.items()} for c in cells[:8]],
       "markov_cell_best": [{k: (mp.nstr(v, 8) if isinstance(v, mp.mpf) else v) for k, v in c.items()}
                            for c in cells if c["S"] == "Markov 1"][:3]}
dEM = me * dm.eps_flavour_v3(q) / (3 * (q ** 2 - 1))
assert abs(dEM + mpf("0.0565059")) < mpf("1e-6"), dEM
cellsEM = [dict(c, Q=c["Q"] + dEM, dev=abs((c["Q"] + dEM) / Qt - 1)) for c in cells]
hitsEM = [c for c in cellsEM if c["dev"] < mpf("0.01")]
cellsEM.sort(key=lambda c: c["dev"])
out["backup_split_EM"] = {"Delta_EM_MeV": mp.nstr(dEM, 8), "hits_within_1pct": len(hitsEM),
    "null_hits_expected": out["null_hits_expected"],
    "best": [{k: (mp.nstr(v, 8) if isinstance(v, mp.mpf) else v) for k, v in c.items()} for c in cellsEM[:5]]}
_awj(HERE / "result.json", out, indent=1)
print(json.dumps(out, indent=1, default=_mpfj))
