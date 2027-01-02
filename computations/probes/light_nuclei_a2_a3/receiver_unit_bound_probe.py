"""receiver_unit_bound_probe.py: signs of the connected cumulants, the k = 3 receiver unit, the
bounded-degree Kotecky-Preiss window, and the complete-graph superextensive count (exploratory;
preregistered in /mnt/project-files/receiver-unit-bound/preregistration.md, 2026-12-04, U1-U5).

Cumulants as in sequential_capture_smallness_probe.py: A = 4, ppnn, over and under, exact rational
values at the proton-pin q0 with z = z_D. Every numerical input is a measured cumulant at A = 4;
the A-dependence is pure counting (Lean: QOU.MassTheory.ReceiverUnitCount).
"""
from __future__ import annotations

import itertools
import os
import time
from fractions import Fraction

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

HERE = os.path.dirname(os.path.abspath(__file__))
_s = {"__name__": "small_lib", "__file__": os.path.join(HERE, "sequential_capture_smallness_probe.py")}
exec(open(os.path.join(HERE, "sequential_capture_smallness_probe.py")).read().split('\nif __name__')[0], _s)
set_compute_dps(max(60, mp.mp.dps))
T0 = time.time()


def main():
    q0, _ = _s["q0_exact"]()
    h0, z0 = q0 - 1 / q0, q0 ** 3 / (q0 ** 2 + 1)
    BONDS, cumulant_val, kind = _s["BONDS"], _s["cumulant_val"], _s["kind"]
    rows, logs = [], {}
    for k in (2, 3):
        for T in itertools.combinations(BONDS, k):
            kd = kind(T)
            if kd == "disconnected":
                continue
            K = cumulant_val(T, h0, z0)
            logs[T] = mp.log(mp.mpf(K.numerator) / K.denominator)
            rows.append({"T": [list(b) for b in T], "kind": kd,
                         "K_minus_1": mp.nstr(mp.mpf(K.numerator) / K.denominator - 1, 12)})
            print(f"[{time.time() - T0:6.1f}s]", rows[-1], flush=True)
    U1 = all(mp.mpf(r["K_minus_1"]) > 0 for r in rows if r["kind"] in ("pair", "triangle"))
    rec3 = [b for b in BONDS if b[1] == 3]
    logu3 = sum(v for T, v in logs.items() if all(b[1] == 3 for b in T))
    pairs3 = [v for T, v in logs.items() if len(T) == 2 and all(b[1] == 3 for b in T)]
    ratio = (logu3 / 3) / (sum(pairs3) / len(pairs3))
    U2 = abs(ratio - 1) < mp.mpf("0.01")
    mag = {kd: max(abs(mp.mpf(r["K_minus_1"])) for r in rows if r["kind"] == kd)
           for kd in ("pair", "triangle", "triple")}
    c2, ct, c3 = mag["pair"], mag["triangle"], mag["triple"]
    thr = 1 / (3 * mp.e)
    S = lambda d: c2 * (d - 1) + ct * (d - 1) + c3 * mp.binomial(d - 1, 2)
    dmax = 2
    while S(dmax + 1) <= thr:
        dmax += 1
    U4 = dmax >= 400
    # complete graph, sizes 2-3 only, coherent signs: total log defect C(A,3)(c2+ct) (+ c3 C(A,4))
    tot = lambda A: mp.binomial(A, 3) * (c2 + ct) + mp.binomial(A, 4) * c3
    A1 = 3
    while tot(A1) < 1:
        A1 += 1
    U5 = 35 <= A1 <= 55
    checks = {"U1_pair_triangle_positive": bool(U1), "U2_unit_k3_ratio": mp.nstr(ratio, 10),
              "U2": bool(U2), "U4_d_max": dmax, "U4": bool(U4),
              "U5_WITHDRAWN_assumed_coherent_signs_A": A1,
              "c2": mp.nstr(c2, 6), "ctri": mp.nstr(ct, 6), "c3": mp.nstr(c3, 6),
              "per_nucleon_complete_A56": mp.nstr(tot(56) / 56, 6),
              "per_nucleon_bounded_d12": mp.nstr(mp.binomial(12, 2) * (c2 + ct) + mp.binomial(12, 3) * c3, 6)}
    print(checks)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = {"q0Anchor": "proton", "description": __doc__.strip(),
                "engine": "python-flint exact rational, logs in mpmath 60 dps",
                "exploratory": True, "checks": checks, "rows": rows}
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python-flint", q0_anchor="proton")
    atomic_write_json(os.path.join(HERE, "receiver-unit-bound.witness.json"), _payload, indent=1)


if __name__ == "__main__":
    main()
