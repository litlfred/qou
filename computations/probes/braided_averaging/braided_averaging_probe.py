#!/usr/bin/env python3
"""Relabelling-averaged connected channel (bean qou-3q7t). Preregistration: PREREGISTRATION.md (this dir),
committed before any number. AUDIT ONLY, zero fit, nothing wired. mpmath 50 dps at the proton pin.

C̄_A(W) = Σ_v μ(v) tr_D(P_conn(T_v W T_v^{-1})) / tr_D(T_c); μ = q^{2ℓ}/[A]_{q²}! (primary) or 1/A! (arm u).
Trace, projection and E+(A) exactly as ../a3_connected_channel/a3_connected_channel_forward.py."""
import json
import sys
from pathlib import Path

import mpmath as mm
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)  # raise precision before any mpf is built
from qou_substrate.witness import (
    WitnessBuilder as _WB_prov,
    _mpf_strict_json_default as _mpf_json_default,
    atomic_write_json,
)

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent / "a3_connected_channel"), str(HERE.parents[1]),
                str(HERE.parents[2] / "qou-mass/src/qou_mass/_internal")]
import a3_connected_channel_forward as F  # noqa: E402  (same q, h, z, tr_T, support, qint)

q, h, z = F.q, F.h, F.z


def rmul(x, i):            # x * T_i
    return F.mul_T(x, i)


def rmul_inv(x, i):        # x * T_i^{-1} = x*T_i - h x
    y = F.mul_T(x, i)
    for w, c in x.items():
        y[w] = y.get(w, 0) - h * c
    return y


def lmul(x, i):            # T_i * x ; s_i∘w swaps values i, i+1
    out = {}
    for w, c in x.items():
        ws = tuple(i + 1 if a == i else i if a == i + 1 else a for a in w)
        if w.index(i) < w.index(i + 1):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[ws] = out.get(ws, 0) + c
    return out


def word_elem(A, letters):
    x = {tuple(range(A)): mm.mpf(1)}
    for i in letters:
        x = rmul(x, i)
    return x


def conn_trace(x, A):
    full = set(range(A - 1))
    return sum(c * F.tr_T(w) for w, c in x.items() if F.support(w) == full)


def averaged(A, letters):
    W = word_elem(A, letters)
    norm = z ** (A - 1)                      # tr_D(T_c)
    seen = {tuple(range(A)): (W, 0)}
    frontier = [tuple(range(A))]
    while frontier:                          # BFS: v -> s_i v, length increasing
        nxt = []
        for v in frontier:
            X, l = seen[v]
            for i in range(A - 1):
                sv = tuple(i + 1 if a == i else i if a == i + 1 else a for a in v)
                if sv in seen or v.index(i) > v.index(i + 1):
                    continue
                seen[sv] = (rmul_inv(lmul(X, i), i), l + 1)
                nxt.append(sv)
        frontier = nxt
    num_p = den_p = num_u = mm.mpf(0)
    for v, (X, l) in seen.items():
        t = conn_trace(X, A) / norm
        wgt = q ** (2 * l)
        num_p += wgt * t; den_p += wgt; num_u += t
    single = conn_trace(W, A) / norm
    full = sum(c * F.tr_T(w) for w, c in W.items()) / norm
    return single, num_p / den_p, num_u / len(seen), full


def words(A):
    c = list(range(A - 1))
    return {"c^(A+1)": c * (A + 1), "Delta2_s1": c * A + [0],
            "chain": sum(([i] * 3 for i in range(A - 1)), [])}


if __name__ == "__main__":
    res = {}
    for A in range(2, 7):
        j = mm.mpf(3 * A) / 2
        Ep = mm.mpf(str(F.M_E_MEV)) * F.qint(j) * F.qint(j + 1) / 3
        res[A] = {"E_plus_MeV": mm.nstr(Ep, 12)}
        for name, L in words(A).items():
            s, p, u, f = averaged(A, L)
            res[A][name] = {k: mm.nstr(v, 12) for k, v in
                            {"C_single": s, "C_avg_primary": p, "C_avg_uniform": u, "C_full_trace": f,
                             "B_single_MeV": Ep * s, "B_avg_primary_MeV": Ep * p,
                             "B_avg_uniform_MeV": Ep * u}.items()}
            print(A, name, res[A][name], flush=True)
    wit = {
        "schema": "witness/v1",
        "scriptFile": "computations/probes/braided_averaging/braided_averaging_probe.py",
        "audit_only": True,
        "free_parameters": 0,
        "q0Anchor": "proton",
        "convention": "D",
        "reads_measured_values": False,
        "result": res,
    }
    _WB_prov.stamp_staleness_metadata(wit, script_path=__file__, engine=None)
    atomic_write_json(
        Path(__file__).with_name("braided_averaging_probe.witness.json"),
        wit,
        indent=1,
        ensure_ascii=True,
        default=_mpf_json_default,
    )
