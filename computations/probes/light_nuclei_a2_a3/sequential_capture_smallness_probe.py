"""sequential_capture_smallness_probe.py: size of the connected multiplicative cumulants at q0 and a
Kotecký–Preiss check for the polymer route (exploratory; preregistered round 5 in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-03).

Cumulants K(T) as in sequential_capture_cluster_probe.py (A = 4, ppnn, over, five bonds), evaluated
exactly at the proton-pin q0 (50-digit rational) with z = z_D. Connected: one receiver, or a closed
triangle. Polymer count through a bond b = (i, r) on the complete bond graph (receiver = larger
index), an upper bound for any capture order: <= A-2 same-receiver pairs, <= 2(A-2) triangles,
<= C(A-2, 2) same-receiver triples. With magnitudes c2, ctri, c3 (A = 4 maxima, taken for every A by
the measured locality of round 4 -- an ASSUMPTION for triples),
    S(A) = c2 (A-2) + ctri 2(A-2) + c3 C(A-2, 2),
and the Kotecký–Preiss condition with a(T) = a|T| <= 3a holds if S(A) e^{3a} <= a for some a, i.e. if
S(A) <= 1/(3e) (optimal a = 1/3). Fernández–Procacci (library/arxiv-math-ph-0605041v2) only improves this.
  S1  |K(pair)-1| ~ 5e-5 and every connected triple below the pair maximum
  S2  S(A) <= 1/(3e) for every A <= 300
  S3  S(A) > 1/(3e) for some finite A (not an all-A theorem)
"""
from __future__ import annotations

import itertools
import json
import math  # float64-ok: f64 1/(3e) KP bound diagnostic and math.comb
import os
import sys
import time
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
_SUBSTRATE_PY = os.path.abspath(os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python"))
if os.path.isdir(_SUBSTRATE_PY) and _SUBSTRATE_PY not in sys.path:
    sys.path.insert(0, _SUBSTRATE_PY)
from qou_substrate.witness import q0_stamped  # noqa: E402
_src = open(os.path.join(HERE, "sequential_capture_cluster_probe.py")).read().split("rows = []")[0]
_g = {"__name__": "clu_lib", "__file__": os.path.join(HERE, "sequential_capture_cluster_probe.py")}
exec(_src, _g)
tr_of, BONDS = _g["tr_of"], _g["BONDS"]
_v = {"__name__": "scv_lib", "__file__": os.path.join(HERE, "sequential_capture_variance_probe.py")}
exec(open(os.path.join(HERE, "sequential_capture_variance_probe.py")).read().split("if __name__")[0], _v)
ev, q0_exact = _v["ev"], _v["q0_exact"]
T0 = time.time()


VAL = {}


def tr_val(U, h0, z0):
    """Exact rational value of tr(U) at (h0, z0); polynomials are never multiplied together."""
    key = tuple(U)
    if key not in VAL:
        VAL[key] = ev(tr_of(U), h0, z0)
    return VAL[key]


def cumulant_val(T, h0, z0):
    K = Fraction(1)
    for k in range(len(T) + 1):
        for U in itertools.combinations(T, k):
            r = tr_val(U, h0, z0) / tr_val((), h0, z0)
            K = K * r if (len(T) - k) % 2 == 0 else K / r
    return K


def kind(T):
    recv = {b[1] for b in T}
    if len(recv) == 1:
        return "pair" if len(T) == 2 else "triple"
    nodes = {x for b in T for x in b}
    return "triangle" if len(T) == 3 and len(nodes) == 3 else "disconnected"


if __name__ == "__main__":
    q0, q0src = q0_exact()
    h0, z0 = q0 - 1 / q0, q0 ** 3 / (q0 ** 2 + 1)
    rows, mags = [], {"pair": Fraction(0), "triangle": Fraction(0), "triple": Fraction(0)}
    for k in (2, 3):
        for T in itertools.combinations(BONDS, k):
            kd = kind(T)
            if kd == "disconnected":
                continue
            d = abs(cumulant_val(T, h0, z0) - 1)
            mags[kd] = max(mags[kd], d)
            rows.append({"T": [list(b) for b in T], "kind": kd, "abs_K_minus_1_q0": f"{float(d):.6e}"})  # float64-ok: frozen witness 6e display
            print(f"[{time.time() - T0:6.1f}s]", rows[-1], flush=True)
    c2, ctri, c3 = mags["pair"], mags["triangle"], mags["triple"]
    thr = 1 / (3 * math.e)
    S = lambda A: float(c2) * (A - 2) + float(ctri) * 2 * (A - 2) + float(c3) * math.comb(A - 2, 2)  # float64-ok: f64 KP sum bound
    Amax = 2
    while S(Amax + 1) <= thr and Amax < 10 ** 7:
        Amax += 1
    checks = {"S1": bool(4e-5 < c2 < 7e-5 and max(ctri, c3) < c2),
              "S2": bool(all(S(A) <= thr for A in range(2, 301))),
              "S3": bool(Amax < 10 ** 7),
              "c2": f"{float(c2):.4e}", "ctri": f"{float(ctri):.4e}", "c3": f"{float(c3):.4e}",  # float64-ok: frozen witness 4e display
              "S_300": f"{S(300):.4e}", "threshold_1_over_3e": f"{thr:.4e}", "A_max_KP": Amax}
    print(checks)
    payload = q0_stamped(
        {
            "q0Anchor": "proton",
            "q0Source": q0src,
            "description": __doc__.strip(),
            "engine": "python-flint exact Q[h, z], exact rational evaluation",
            "exploratory": True,
            "checks": checks,
            "rows": rows,
        },
        "proton",
    )
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(payload, script_path=__file__, engine="python-flint", q0_anchor="proton")
    with open(os.path.join(HERE, "sequential-capture-smallness.witness.json"), "w") as fh:
        json.dump(payload, fh, indent=1)
