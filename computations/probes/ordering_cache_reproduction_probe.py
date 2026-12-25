#!/usr/bin/env python3
"""Does any live functional reproduce ``ordering-cache.json``? (bean qou-jtge)

The 270 committed orderings were written by a Rust ground-state search that
is no longer reachable (see ``ordering_cache.py``). This probe asks whether
the corpus's own ground-state functional reproduces them.

Hypotheses, fixed before the full run (2026-12-19):

H1  Each cached ordering with A <= 16 is an exhaustive argmin of the bare
    nucleon-chain Phi_nuc (``ground_state_ordering_argmin_sweep.phi_from_ordering``)
    at the proton q0, under convention D.
H2  Every cached ordering is at least a local minimum of Phi_nuc: no single
    p<->n transposition lowers Phi_nuc by more than 1e-25.

Phi_nuc is evaluated with the O(A) count form. Phi depends on the strand
types to the right of each strand only through their counts, because all
transfer factors are polynomials in one matrix and so commute
(``QOU.MassTheory.TransferFactorCommute``). The count form is checked
against the probe's O(A^2) form before use. All arithmetic is mpmath at
40 dps. No measured value enters: q0 is the only input, and the output is
a ranking of Phi values.

Usage: python3 -u ordering_cache_reproduction_probe.py [--exhaustive-max-a 16]
"""
from __future__ import annotations

import argparse
import itertools
import json
import pathlib
import sys

_HERE = pathlib.Path(__file__).resolve().parent
sys.path[:0] = [str(_HERE), str(_HERE.parent), str(_HERE.parent / "substrate")]
import _path_bridge  # noqa: E402,F401
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

import ground_state_ordering_argmin_sweep as G  # noqa: E402

CACHE = _HERE.parent / "ordering-cache.json"


def make_phi(K):
    q, qi, c = K.q, K.qi, K.c

    def phi(o):
        A = len(o)
        npr = [0] * (A + 1)
        nnr = [0] * (A + 1)
        for i in range(A - 1, -1, -1):
            npr[i] = npr[i + 1] + (o[i] == "p")
            nnr[i] = nnr[i + 1] + (o[i] == "n")
        s = mp.mpf(0)
        for i in range(A - 1):
            a, b = npr[i + 1], nnr[i + 1]
            if o[i] == "p":
                mu_p, mu_m = q ** a * c ** b, (-qi) ** a * (-c) ** b
            else:
                mu_p, mu_m = c ** a * qi ** b, (-c) ** a * (-q) ** b
            s += mp.log(abs(K.cp * mu_p + K.cm * mu_m))
        return s

    return phi


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--exhaustive-max-a", type=int, default=16)
    args = ap.parse_args()
    set_compute_dps(60)
    TOL = mp.mpf("1e-25")
    K = G.Kernel(50)
    phi = make_phi(K)
    for w in ("nppn", "npnpnpnpnppn", "pnnpnp", "pnpnpnnnn"):
        assert abs(phi(list(w)) - G.phi_from_ordering(list(w), K)) < TOL, w

    cache = json.loads(CACHE.read_text())
    h1_pass = h1_total = 0
    h2_fail = []
    for key, v in sorted(cache.items(), key=lambda kv: (kv[1]["A"], kv[0])):
        Z, N = v["Z"], v["N"]
        A = Z + N
        o = ["p" if x else "n" for x in v["ordering"]]
        p0 = phi(o)
        if 2 <= A <= args.exhaustive_max_a:
            h1_total += 1
            vals = []
            for pos in itertools.combinations(range(A), Z):
                s = set(pos)
                vals.append(phi(["p" if i in s else "n" for i in range(A)]))
            if p0 <= min(vals) + TOL:
                h1_pass += 1
            else:
                print(f"H1 FAIL {key}")
        better = None
        for i in range(A):
            for j in range(i + 1, A):
                if o[i] == o[j]:
                    continue
                o2 = o[:]
                o2[i], o2[j] = o2[j], o2[i]
                d = p0 - phi(o2)
                if d > TOL:
                    better = (i, j, d)
                    break
            if better:
                break
        if better:
            h2_fail.append((A, key, better))

    print(f"H1: {h1_pass}/{h1_total} cached orderings with A <= "
          f"{args.exhaustive_max_a} are exhaustive argmins of Phi_nuc")
    print(f"H2: {len(cache) - len(h2_fail)}/{len(cache)} are local minima "
          f"under single p<->n swaps")
    if h2_fail:
        A0, k0, (i, j, d) = min(h2_fail)
        print(f"    smallest A that is not a local minimum: {k0} (A={A0}); "
              f"swap ({i},{j}) lowers Phi_nuc by {mp.nstr(d, 6)}")
        print(f"    largest drop: {mp.nstr(max(f[2][2] for f in h2_fail), 6)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
