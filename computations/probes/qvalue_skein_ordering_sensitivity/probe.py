#!/usr/bin/env python3
"""Does the skein Q-value depend on the nucleon ordering?  Preregistered: PREREGISTRATION.md.

Self-contained re-implementation of the chain of computations/spectral_decomposition_qvalue_d.py
(crossing coefficients pp (1,0), nn (1,-h), pn (1,-h/2); T(c,d) = [[c h + d, c],[c, d]];
M_i = prod_{j>i} T(type_i, type_j)), convention D at the proton pin, 70 dps, no float64.
Scope (a): measurement only; no ordering is selected by its residual.

Run: PYTHONPATH=tools/qou-substrate/python python3 -u computations/probes/qvalue_skein_ordering_sensitivity/probe.py
"""
import json
import random
from pathlib import Path

import mpmath as mp

from qou_substrate.constants import q_at, _E_MEV
from qou_substrate.precision import fmt, set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps(70)
Q0 = q_at(70)
HA = Q0 - 1 / Q0
HBAR_Q = 1 - 1 / Q0
LN_Q = mp.log(Q0)
M_E = mp.mpf(_E_MEV.value_str)
Z_D = Q0**3 / (Q0**2 + 1)

NUCLEI = [(1, 2, "3H", "0.01861"), (6, 8, "14C", "0.15648"), (27, 33, "60Co", "0.31817"),
          (38, 52, "90Sr", "0.54590"), (55, 82, "137Cs", "0.51400"), (83, 127, "210Bi", "1.16270")]


def coeffs(a, b):
    if a == "p" and b == "p":
        return mp.mpf(0)
    if a == "n" and b == "n":
        return -HA
    return -HA / 2


def ln_p(seq, readout):
    """sum_i ln|V_i| over the chain; T(1,d) = d I + S, S = [[h,1],[1,0]]."""
    acc = mp.mpf(0)
    A = len(seq)
    for i in range(A - 1):
        m00, m01, m10, m11 = mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(1)
        for j in range(i + 1, A):
            d = coeffs(seq[i], seq[j])
            t00, t01, t10, t11 = HA + d, mp.mpf(1), mp.mpf(1), d
            m00, m01, m10, m11 = (m00 * t00 + m01 * t10, m00 * t01 + m01 * t11,
                                  m10 * t00 + m11 * t10, m10 * t01 + m11 * t11)
        V = Z_D * m10 + m11 if readout == "second_row" else Z_D * m00 + m10
        if V != 0:
            acc += mp.log(abs(V))
    return acc


def qbare(par, dau, readout):
    return abs(ln_p(dau, readout) - ln_p(par, readout)) / LN_Q * HBAR_Q * M_E / 3


def alt(Z, N):
    s, p, n = [], Z, N
    while p and n:
        s += ["p", "n"]; p -= 1; n -= 1
    return s + ["p"] * p + ["n"] * n


def last_n_to_p(seq):
    s = list(seq)
    k = max(i for i, t in enumerate(s) if t == "n")
    s[k] = "p"
    return s


def main():
    rng = random.Random(20261219)
    out = {"prereg": "PREREGISTRATION.md", "q0_anchor": "proton", "convention": "D", "rows": []}
    refuted = False
    for Z, N, name, qexp in NUCLEI:
        orders = {"pn": (["p"] * Z + ["n"] * N, ["p"] * (Z + 1) + ["n"] * (N - 1)),
                  "np": (["n"] * N + ["p"] * Z, ["n"] * (N - 1) + ["p"] * (Z + 1)),
                  "alt": (alt(Z, N), alt(Z + 1, N - 1))}
        for k in range(10):
            s = ["p"] * Z + ["n"] * N
            rng.shuffle(s)
            orders[f"rand{k}"] = (s, last_n_to_p(s))
        row = {"nucleus": name, "Q_exp_MeV": qexp}
        for ro in ("second_row", "first_column_main"):
            vals = {k: qbare(p, d, ro) for k, (p, d) in orders.items()}
            lo, hi = min(vals.values()), max(vals.values())
            spread = hi / lo - 1 if lo != 0 else mp.inf
            row[ro] = {"Q_bare_MeV": {k: mp.nstr(v, 12) for k, v in vals.items()},
                       "min_MeV": mp.nstr(lo, 12), "max_MeV": mp.nstr(hi, 12),
                       "rel_spread": mp.nstr(spread, 6),
                       "production_pn_residual_pct": mp.nstr((vals["pn"] / mp.mpf(qexp) - 1) * 100, 6)}
            if ro == "second_row" and spread >= mp.mpf("1e-30"):
                refuted = True
            print(f"{name:6s} {ro:18s} pn={mp.nstr(vals['pn'],8)} min={mp.nstr(lo,8)} "
                  f"max={mp.nstr(hi,8)} spread={mp.nstr(spread,4)} resid_pn={row[ro]['production_pn_residual_pct']}%",
                  flush=True)
        out["rows"].append(row)
    out["H1_ordering_invariant"] = "refuted" if refuted else "holds"
    print("H1:", out["H1_ordering_invariant"])
    Path(__file__).with_name("result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
