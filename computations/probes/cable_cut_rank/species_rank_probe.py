#!/usr/bin/env python3
"""H4s of PREREGISTRATION.md (addendum 2): cut ranks of the sequential-capture cells with the
nucleon blocks restricted to the physical proton / neutron words (issue #12702, qou-sv7h).

The species tensor T[s_0, ..., s_{A-1}], s in {p, n}, is computed directly (2^A cells through
`hecke_tl.atom_program`), and flattened at every prefix cut and every bipartition. Exact: fmpq at
q = 3/2 where asked, nmod (p = 2^61 - 1) at the rational proton pin and a fixed random q.

Usage: species_rank_probe.py A [A ...] [--fields Q3/2,p:pin,p:rand] [--workers K]
"""
from __future__ import annotations

import itertools
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import json
import multiprocessing as mpool
import os
import sys
import time

import cable_cut_rank_probe as C

F, T, flint = C.F, C.T, C.flint
HERE = C.HERE
BLK = {0: F.proton(0), 1: F.neutron(0)}


def _cell(args):
    field, A, variant, idx = args
    R = C.ring(field)
    v, _ = T.sweep_trace(C.fill(C.program(A, "sequential capture", variant), [BLK[s] for s in idx]), R)
    return idx, (int(v) if field != "Q3/2" else (int(v.p), int(v.q)))


def main():
    As = []
    for a in sys.argv[1:]:
        if not a.isdigit():
            break
        As.append(int(a))
    fields = (sys.argv[sys.argv.index("--fields") + 1].split(",") if "--fields" in sys.argv
              else ["p:pin", "p:rand"])
    workers = int(sys.argv[sys.argv.index("--workers") + 1]) if "--workers" in sys.argv else 4
    path = os.path.join(HERE, "species-cut-rank.witness.json")
    out = json.load(open(path)) if os.path.exists(path) else {
        "issue": 12702, "bean": "qou-sv7h", "hypothesis": "H4s (PREREGISTRATION.md addendum 2)",
        "p": str(C.P), "blocks": "production proton / neutron words (hecke_flint)", "rows": []}
    with mpool.Pool(workers) as pool:
        for A in As:
            for variant in ("over", "under"):
                for field in fields:
                    t = time.time()
                    jobs = [(field, A, variant, idx) for idx in itertools.product((0, 1), repeat=A)]
                    Tt = dict(pool.imap_unordered(_cell, jobs))
                    secs = round(time.time() - t, 1)
                    cache = {}

                    def rk(S):
                        S = tuple(sorted(S))
                        Sc = tuple(k for k in range(A) if k not in S)
                        key = min(S, Sc)
                        if key not in cache:
                            cache[key] = C.rank(field, Tt, A, list(key), 2)
                        return cache[key]
                    prefix = {J: rk(range(J + 1)) for J in range(A - 1)}
                    bip = max(rk(S) for s in range(1, A // 2 + 1)
                              for S in itertools.combinations(range(A), s))
                    row = {"A": A, "variant": variant, "field": field, "cells": 2**A,
                           "elapsed_seconds": secs, "prefix_cut_rank": {str(J): r for J, r in prefix.items()},
                           "max_rank_over_bipartitions": bip,
                           "best_order_max_prefix_rank": C.best_order_width(A, rk) if A <= 8 else None}
                    out["rows"] = [r for r in out["rows"] if (r["A"], r["variant"], r["field"]) != (A, variant, field)]
                    out["rows"].append(row)
                    C.log(f"species A={A} {variant} {field}: prefix {list(prefix.values())} "
                          f"best order {row['best_order_max_prefix_rank']} max bip {bip} ({secs}s)")
                    _awj(path, q0_stamped(out, "proton"), indent=1)


if __name__ == "__main__":
    main()
