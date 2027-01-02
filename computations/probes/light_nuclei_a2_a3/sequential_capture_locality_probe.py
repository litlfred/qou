"""sequential_capture_locality_probe.py: is the same-receiver pair cumulant local in A?
(exploratory; preregistered round 4 in /mnt/project-files/sequential-capture/preregistration.md,
2026-12-03).

K(T) = R(T) / (R(b1) R(b2)), R(U) = tr(Y g_U) / tr(Y), for T = {(0,2),(1,2)}, compared between
A = 3 and A = 4 with the same first three nucleons. Exact over Q[h, z]; q0 (proton pin) is read
as an exact 50-digit rational only for L4c.
  L4a  K_A3 - 1, K_A4 - 1: same h-order and leading coefficient
  L4b  K_A3 = K_A4 exactly
  L4c  at q0, z_D: |K_A4 - K_A3| / |K_A3 - 1| < 1/10
  L4d  (post hoc, not preregistered) the same with an UNTOUCHED nucleon between donors and receiver:
       A = 4 pair into nucleon 3 vs the A = 3 pair with that nucleon removed.
"""
from __future__ import annotations

import json
import os
import sys
import time
from fractions import Fraction
import mpmath as mp
from qou_substrate.witness import WitnessBuilder as _WB

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "sequential_capture_variance_probe.py")).read().split('if __name__')[0]
_g = {"__name__": "scv_lib", "__file__": os.path.join(HERE, "sequential_capture_variance_probe.py")}
exec(_src, _g)
F, trace, hol, ev, q0_exact = _g["F"], _g["trace"], _g["hol"], _g["ev"], _g["q0_exact"]
T0 = time.time()
T = [(0, 2), (1, 2)]


def _fmt_sci(val: Fraction, prec: int) -> str:
    return f"{mp.mpf(val.numerator) / mp.mpf(val.denominator):.{prec}e}"


def K(A, order, variant, T=T):
    n = 3 * A - 2
    t = lambda U: trace(n, F.atom_word(order, U, variant, start=1))
    free, a, b, ab = t([]), t([T[0]]), t([T[1]]), t(T)
    return ab * free, a * b  # K = num / den


POST_HOC = [("ppnn", [(0, 3), (2, 3)], "pnn"), ("ppnn", [(0, 3), (1, 3)], "ppn"),
            ("pnpn", [(0, 3), (2, 3)], "ppn"), ("pnpn", [(1, 3), (2, 3)], "npn")]


if __name__ == "__main__":
    q0, q0src = q0_exact()
    h0, z0 = q0 - 1 / q0, q0 ** 3 / (q0 ** 2 + 1)
    rows = []
    for o3, o4 in (("ppn", "ppnn"), ("pnp", "pnpn")):
        for v in ("over", "under"):
            n3, d3 = K(3, o3, v)
            n4, d4 = K(4, o4, v)
            k3, l3 = hol(n3 - d3)
            k4, l4 = hol(n4 - d4)
            l3n, l4n = hol(d3)[1], hol(d4)[1]  # h=0 leading of denominators
            K3 = ev(n3, h0, z0) / ev(d3, h0, z0)
            K4 = ev(n4, h0, z0) / ev(d4, h0, z0)
            exact = (n3 * d4 == n4 * d3)
            rel = abs(K4 - K3) / abs(K3 - 1)
            rows.append({"A3": o3, "A4": o4, "variant": v, "h_order_A3": int(k3), "h_order_A4": int(k4),
                         "L4a": bool(k3 == k4 and l3 * l4n == l4 * l3n), "L4b": bool(exact),
                         "K3_minus_1_q0": _fmt_sci(K3 - 1, 6), "K4_minus_1_q0": _fmt_sci(K4 - 1, 6),
                         "rel_diff_q0": _fmt_sci(rel, 4), "L4c": bool(rel < Fraction(1, 10))})
            print(f"[{time.time() - T0:6.1f}s]", rows[-1], flush=True)
    for o4, T4, o3 in POST_HOC:
        for v in ("over", "under"):
            n4, d4 = K(4, o4, v, T4)
            n3, d3 = K(3, o3, v)
            K3 = ev(n3, h0, z0) / ev(d3, h0, z0)
            rows.append({"post_hoc": True, "A4": o4, "T4": [list(b) for b in T4], "A3": o3, "variant": v,
                         "L4d": bool(n3 * d4 == n4 * d3), "K3_minus_1_q0": _fmt_sci(K3 - 1, 6)})
            print(f"[{time.time() - T0:6.1f}s]", rows[-1], flush=True)
    pre = [r for r in rows if not r.get("post_hoc")]
    checks = {k: f"{sum(r[k] for r in pre)}/{len(pre)}" for k in ("L4a", "L4b", "L4c")}
    post = [r for r in rows if r.get("post_hoc")]
    checks["L4d_post_hoc"] = f"{sum(r['L4d'] for r in post)}/{len(post)}"
    print(checks)
    _out = {"q0Anchor": "proton", "q0Source": q0src, "description": __doc__.strip(),
            "engine": "python-flint exact Q[h, z]", "exploratory": True,
            "checks": checks, "rows": rows}
    _WB.stamp_staleness_metadata(_out, script_path=__file__, engine=None)
    with open(os.path.join(HERE, "sequential-capture-locality.witness.json"), "w") as fh:
        json.dump(_out, fh, indent=1)
