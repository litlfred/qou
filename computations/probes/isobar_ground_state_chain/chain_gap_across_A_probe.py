#!/usr/bin/env python3
"""Chain isospin gap g(A) = lambda_min(T=1) - lambda_min(T=0) across even A (preregistered).

Reuses the exact-integer Hamiltonian and mpmath Lanczos of isobar_ground_state_chain_probe.
float64 is only an eigenvector seed; reported values are mpmath Ritz values with residual bounds.
"""
from __future__ import annotations

import json
import os
import sys
import time

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import isobar_ground_state_chain_probe as P  # noqa: E402

set_compute_dps(40)
HERE = os.path.dirname(os.path.abspath(__file__))
PAIRS = {6: "6He/6Li", 10: "10Be/10B", 14: "14C/14N", 18: "18O/18F"}


def sector_min(A, k):
    n, entries = P.int_matrix_4H(A, k, P.chain_edges(A))
    tres = mp.mpf(10) ** -32 if A >= 16 else mp.mpf(10) ** -36
    need_vec = n <= 20000
    lam, res, vec = P.lowest_eig_mp(n, entries, "SA", target_res=tres, return_vec=need_vec)
    T = P.total_T_of(A, k, vec) if need_vec else None
    return lam, res, T, n


def main() -> int:
    with mp.workdps(max(40, mp.mp.dps)):
        return _run_main()


def _run_main() -> int:
    rows = {}
    for A in range(2, 19, 2):
        t0 = time.time()
        l0, r0, T0, n0 = sector_min(A, A // 2)
        l1, r1, T1, n1 = sector_min(A, A // 2 - 1)
        g = l1 - l0
        rows[A] = {"lambda0": l0, "lambda1": l1, "res": max(r0, r1), "T0": T0, "T1": T1, "g": g,
                   "A_g": A * g, "dims": (n0, n1)}
        print(f"A={A:2d} dims={n0},{n1}  g={mp.nstr(g, 20)}  A*g={mp.nstr(A * g, 12)}  "
              f"res={mp.nstr(max(r0, r1), 3)}  T0={mp.nstr(T0, 6) if T0 is not None else '-'} "
              f"T1={mp.nstr(T1, 6) if T1 is not None else '-'}  {PAIRS.get(A, '')}  ({time.time() - t0:.0f}s)",
              flush=True)
    As = sorted(rows)
    ref = rows[14]["A_g"]
    checks = {
        "G3: g(2) = 1 exactly": abs(rows[2]["g"] - 1) < mp.mpf(10) ** -25,
        "G1: g(A) strictly decreasing": all(rows[As[i]]["g"] > rows[As[i + 1]]["g"] for i in range(len(As) - 1)),
        "G2: A*g within +-25% of A=14 value for A>=6": all(
            abs(rows[A]["A_g"] / ref - 1) <= mp.mpf("0.25") for A in As if A >= 6),
        "residuals < 1e-25": all(r["res"] < mp.mpf(10) ** -25 for r in rows.values()),
        "S^2: T=0 and T=1 where checked": all(
            (r["T0"] is None or abs(r["T0"]) < mp.mpf(10) ** -15) and (r["T1"] is None or abs(r["T1"] - 1) < mp.mpf(10) ** -15)
            for r in rows.values()),
    }
    # diagnostic only: local log-log slope
    print("\nlocal exponent d ln g / d ln A (diagnostic, not a model):")
    slopes = {}
    for a, b in zip(As[1:], As[2:]):
        sl = (mp.log(rows[b]["g"]) - mp.log(rows[a]["g"])) / (mp.log(b) - mp.log(a))
        slopes[f"{a}-{b}"] = sl
        print(f"  {a:2d}->{b:2d}: {mp.nstr(sl, 8)}")
    print("\nchecks:")
    for k, v in checks.items():
        print(f"  {'PASS' if v else 'FAIL'}  {k}")
    w = {"probe": "chain_gap_across_A_probe", "graph": "open chain, A sites",
         "q0Anchor": "independent",
         "q0AnchorReason": "spectrum of the integer Heisenberg chain sum t_i.t_{i+1}; no q enters",
         "rows": {str(A): {"g": mp.nstr(r["g"], 35), "A_g": mp.nstr(r["A_g"], 20), "lambda_T0": mp.nstr(r["lambda0"], 35),
                           "lambda_T1": mp.nstr(r["lambda1"], 35), "residual": mp.nstr(r["res"], 3),
                           "pair": PAIRS.get(A)} for A, r in rows.items()},
         "local_exponent_diagnostic": {k: mp.nstr(v, 12) for k, v in slopes.items()},
         "checks": checks, "fitted_parameters": 0}
    atomic_write_json(os.path.join(HERE, "chain-gap-across-A.witness.json"), w)
    return 0


if __name__ == "__main__":
    sys.exit(main())
