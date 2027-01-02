"""sequential_capture_quadruple_probe.py: size-4 same-receiver cumulant and the shape of the
all-orders Kotecký–Preiss bound (exploratory; preregistered round 9 in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-04).

A = 5, order pnpnp, both transports. T4 = {(0,4),(1,4),(2,4),(3,4)}: all 16 subset traces evaluated at
the proton-pin q0 with z = z_D, mpmath at 80 digits (hecke_numeric_mp.PointTrace). The exact polynomial
trace of the four-bond word ran out of memory (14 GB, OOM kill); the point evaluation agrees with the
exact one to 1e-79 on two smaller words (checked before this run). K(T) as in the cluster probe.
  Q1  |K(T4)-1| < max over the four triples of |K-1|
  Q2  c4/c3 <= c3/c2
  Q3  geometric model S(A) = ctri 2(A-2) + (c2/rho)(exp(rho(A-2)) - 1), rho = max(c3/c2, c4/c3);
      A_max (S <= 1/(3e)) is below round 5's 452
ctri is taken from round 5 (A = 4 triangle maximum, sequential-capture-smallness.witness.json).
"""
from __future__ import annotations

import itertools
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
_v = {"__name__": "scv_lib", "__file__": os.path.join(HERE, "sequential_capture_variance_probe.py")}
exec(open(os.path.join(HERE, "sequential_capture_variance_probe.py")).read().split("if __name__")[0], _v)
F, q0_exact = _v["F"], _v["q0_exact"]
from hecke_numeric_mp import FixedPointTrace, PointTrace  # noqa: E402
ENGINE = os.environ.get("QUAD_ENGINE", "mpf")
from mpmath import mp, mpf, nstr  # noqa: E402
sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
set_compute_dps(max(80, mp.dps))  # before any mpf is built (import-time dps ratchet)
T0 = time.time()
ORDER, A = "pnpnp", 5
n = 3 * A - 2
T4 = [(0, 4), (1, 4), (2, 4), (3, 4)]


def run(variant, h0, z0):
    P = FixedPointTrace(h0, z0) if ENGINE == "fixed" else PointTrace(h0, z0, dps=80)
    set_compute_dps(max(80, mp.dps))
    cache_path = os.path.join(HERE, f"sequential-capture-quadruple-{variant}.traces.json")
    stored = json.load(open(cache_path)) if os.path.exists(cache_path) else {}
    val = {}
    for k in range(5):
        for U in itertools.combinations(T4, k):
            key = str([list(b) for b in U])
            if key in stored:
                val[U] = mpf(stored[key])
                continue
            val[U] = P.trace(n, F.atom_word(ORDER, list(U), variant, start=1))
            stored[key] = nstr(val[U], 75)
            atomic_write_json(cache_path, stored, indent=1)
            print(f"[{time.time() - T0:7.1f}s] {variant} {U} done", flush=True)

    def K(T):
        out = mpf(1)
        for k in range(len(T) + 1):
            for U in itertools.combinations(T, k):
                r = val[U] / val[()]
                out = out * r if (len(T) - k) % 2 == 0 else out / r
        return out

    mags, signed = {}, {}
    for m in (2, 3, 4):
        for T in itertools.combinations(T4, m):
            signed[str([list(b) for b in T])] = nstr(K(T) - 1, 10)
        mags[m] = max(abs(K(T) - 1) for T in itertools.combinations(T4, m))
    return mags, signed


if __name__ == "__main__":
    q0, q0src = q0_exact()
    h0, z0 = q0 - 1 / q0, q0 ** 3 / (q0 ** 2 + 1)
    sm = json.load(open(os.path.join(HERE, "sequential-capture-smallness.witness.json")))
    ctri = mpf(sm["checks"]["ctri"])
    thr = 1 / (3 * mp.e)
    out = {}
    variants = sys.argv[1:] or ["over", "under"]
    for v in variants:
        mg, signed = run(v, h0, z0)
        c2, c3, c4 = (mg[m] for m in (2, 3, 4))
        rho = max(c3 / c2, c4 / c3)
        S = lambda A: ctri * 2 * (A - 2) + (c2 / rho) * mp.expm1(rho * (A - 2))
        Amax = 2
        while S(Amax + 1) <= thr and Amax < 10 ** 6:
            Amax += 1
        out[v] = {"c2": nstr(c2, 6), "c3": nstr(c3, 6), "c4": nstr(c4, 6),
                  "c3_over_c2": nstr(c3 / c2, 6), "c4_over_c3": nstr(c4 / c3, 6),
                  "Q1": bool(c4 < c3), "Q2": bool(c4 / c3 <= c3 / c2),
                  "A_max_KP_geometric": Amax, "Q3": bool(Amax < 452), "K_minus_1_signed": signed}
        print(v, out[v], flush=True)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {"q0Anchor": "proton", "q0Source": q0src, "description": __doc__.strip(),
                "engine": "mpmath point evaluation at 80 digits (hecke_numeric_mp.PointTrace); traces missing from the cache computed with "
                          + ("FixedPointTrace (2**-400 fixed point, agrees with PointTrace to 5e-76 on two cached under traces)" if ENGINE == "fixed" else "PointTrace"),
                "exploratory": True, "results": out}
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine=None, q0_anchor="proton")
    atomic_write_json(os.path.join(HERE, "sequential-capture-quadruple-" + "-".join(variants) + ".witness.json"),
                      _payload, indent=1)
