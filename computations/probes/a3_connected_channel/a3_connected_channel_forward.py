#!/usr/bin/env python3
"""Forward test of the preregistered connected-channel rule at A = 5, 6 (numeric, mpmath 50 dps).
Same rule as a3_connected_channel_probe.py; arithmetic over the proton-pin value of q, not Q(q).
Cross-checked against the exact probe at A = 2, 3, 4."""
import json
import sys
from functools import lru_cache
from pathlib import Path

import mpmath as mm
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parents[1]), str(HERE.parents[2] / "qou-mass/src/qou_mass/_internal")]
set_compute_dps(50)
from q_parameter import Q_MP  # noqa: E402
from experimental_constants import M_E_MEV  # noqa: E402

q = mm.mpf(Q_MP)
h = q - 1 / q
z = q**3 / (q**2 + 1)


def smul(w, i):
    w = list(w); w[i], w[i + 1] = w[i + 1], w[i]; return tuple(w)


def length(w):
    return sum(1 for a in range(len(w)) for b in range(a + 1, len(w)) if w[a] > w[b])


def mul_T(x, i):
    out = {}
    for w, c in x.items():
        ws = smul(w, i)
        if w[i] < w[i + 1]:
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[ws] = out.get(ws, 0) + c
    return out


@lru_cache(maxsize=None)
def tr_T(w):
    n = len(w)
    if n == 1:
        return mm.mpf(1)
    p = w.index(n - 1)
    if p == n - 1:
        return tr_T(tuple(w[:-1]))
    v = w
    for i in range(p, n - 1):
        v = smul(v, i)
    x = {tuple(v[:-1]): mm.mpf(1)}
    for i in range(n - 3, p - 1, -1):
        x = mul_T(x, i)
    return z * sum(c * tr_T(u) for u, c in x.items())


def support(w):
    # generator s_i is in the support iff w does not preserve {0..i}
    return {i for i in range(len(w) - 1) if max(w[: i + 1]) > i}


def qint(x):
    return (q**x - q**(-x)) / (q - 1 / q)


def run(A):
    c = list(range(A - 1))
    x = {tuple(range(A)): mm.mpf(1)}
    for i in c * (A + 1):
        x = mul_T(x, i)
    full = set(range(A - 1))
    conn = sum(v * tr_T(w) for w, v in x.items() if support(w) == full)
    C = conn / z ** (A - 1)
    j = mm.mpf(3 * A) / 2
    Ep = mm.mpf(str(M_E_MEV)) * qint(j) * qint(j + 1) / 3
    return C, Ep, Ep * C


if __name__ == "__main__":
    res = {}
    for A in range(2, 7):
        C, Ep, B = run(A)
        res[A] = {"C_A": mm.nstr(C, 15), "E_plus_MeV": mm.nstr(Ep, 12), "B_MeV": mm.nstr(B, 12)}
        print(A, res[A], flush=True)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {"schema": "witness/v1", "scriptFile": "computations/probes/a3_connected_channel/a3_connected_channel_forward.py",
                "audit_only": True, "free_parameters": 0, "q0Anchor": "proton", "convention": "D",
                "reads_measured_values": False, "result": res}
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    Path(__file__).with_name("a3_connected_channel_forward.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_json_default) + "\n")
