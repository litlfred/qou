"""sequential_capture_quadruple_probe.py: size-4 same-receiver cumulant and the shape of the
all-orders Kotecký–Preiss bound (exploratory; preregistered round 9 in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-04).

A = 5, order pnpnp, both transports. T4 = {(0,4),(1,4),(2,4),(3,4)}: all 16 subset traces exact over
Q[h, z], evaluated exactly at the proton-pin q0 with z = z_D. K(T) as in the cluster probe.
  Q1  |K(T4)-1| < max over the four triples of |K-1|
  Q2  c4/c3 <= c3/c2
  Q3  geometric model S(A) = ctri 2(A-2) + (c2/rho)(exp(rho(A-2)) - 1), rho = max(c3/c2, c4/c3);
      A_max (S <= 1/(3e)) is below round 5's 452
ctri is taken from round 5 (A = 4 triangle maximum, sequential-capture-smallness.witness.json).
"""
from __future__ import annotations

import itertools
import json
import math
import os
import time
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
_v = {"__name__": "scv_lib", "__file__": os.path.join(HERE, "sequential_capture_variance_probe.py")}
exec(open(os.path.join(HERE, "sequential_capture_variance_probe.py")).read().split("if __name__")[0], _v)
F, trace, ev, q0_exact = _v["F"], _v["trace"], _v["ev"], _v["q0_exact"]
T0 = time.time()
ORDER, A = "pnpnp", 5
n = 3 * A - 2
T4 = [(0, 4), (1, 4), (2, 4), (3, 4)]


def run(variant, h0, z0):
    val = {}
    for k in range(5):
        for U in itertools.combinations(T4, k):
            val[U] = ev(trace(n, F.atom_word(ORDER, list(U), variant, start=1)), h0, z0)
            print(f"[{time.time() - T0:7.1f}s] {variant} {U} done", flush=True)

    def K(T):
        out = Fraction(1)
        for k in range(len(T) + 1):
            for U in itertools.combinations(T, k):
                r = val[U] / val[()]
                out = out * r if (len(T) - k) % 2 == 0 else out / r
        return out

    mags = {}
    for m in (2, 3, 4):
        mags[m] = max(abs(K(T) - 1) for T in itertools.combinations(T4, m))
    return mags


if __name__ == "__main__":
    q0, q0src = q0_exact()
    h0, z0 = q0 - 1 / q0, q0 ** 3 / (q0 ** 2 + 1)
    sm = json.load(open(os.path.join(HERE, "sequential-capture-smallness.witness.json")))
    ctri = float(sm["checks"]["ctri"])
    thr = 1 / (3 * math.e)
    out = {}
    for v in ("over", "under"):
        mg = run(v, h0, z0)
        c2, c3, c4 = (float(mg[m]) for m in (2, 3, 4))
        rho = max(c3 / c2, c4 / c3)
        S = lambda A: ctri * 2 * (A - 2) + (c2 / rho) * math.expm1(rho * (A - 2))
        Amax = 2
        while S(Amax + 1) <= thr and Amax < 10 ** 6:
            Amax += 1
        out[v] = {"c2": f"{c2:.4e}", "c3": f"{c3:.4e}", "c4": f"{c4:.4e}",
                  "c3_over_c2": f"{c3 / c2:.4e}", "c4_over_c3": f"{c4 / c3:.4e}",
                  "Q1": bool(c4 < c3), "Q2": bool(c4 / c3 <= c3 / c2),
                  "A_max_KP_geometric": Amax, "Q3": bool(Amax < 452)}
        print(v, out[v], flush=True)
    with open(os.path.join(HERE, "sequential-capture-quadruple.witness.json"), "w") as fh:
        json.dump({"q0Anchor": "proton", "q0Source": q0src, "description": __doc__.strip(),
                   "engine": "python-flint exact Q[h, z], exact rational evaluation", "exploratory": True,
                   "results": out}, fh, indent=1)
