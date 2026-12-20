#!/usr/bin/env python3
"""Bond types other than the cup-cap, the port rule P1 relaxed, and the q-ILP weighting.

Preregistered question (thread "Derive strong deficit and light-nuclei cycles", 2026-12-13):
which two-strand bond operators does the geometry allow, which one does the corpus q-ILP rule
pick, and does relaxing P1 (each quark strand carries at most one bond) change the 4He / 6Li
readouts?

Bond letters on strands (a, b), transported to adjacent strands by S letters and back by I:
    E  = e (cup-cap, the ruled bond)        S = q - e   (positive crossing)
    I  = q^-1 - e (negative crossing)       SS = S^2    F = [2] - e (symmetric projector)
In the two-row (TL) quotient every two-strand bond operator is alpha + beta e, so the types form
a one-parameter family up to scale.

q-ILP (docs/audits/2026-12-04-q-ilp-partition-function.md): weight q^(-cost), cost = crossings.
Ruling A: the minimum-cost state is the ground state (E, cost 0). The Z-average over the binding
types {E: 0, S: 1, I: 1} is probe B, reported as a labelled comparison only.

mpmath at 60 digits via qou_substrate.precision; no float64. Readout L = -log(ratio)/ln[2]_q;
MeV = L * E0 ln[2]_q with E0 ln[2]_q = 2.9532388 MeV.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
import time
from pathlib import Path

import mpmath as mp
import numpy as np
import opt_einsum as oe

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import route_average as R  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
NET = R.NET
Q = R.Q
TWO = NET.two
UNIT_MEV = mp.mpf("2.9532388")
NET.coef["F"] = TWO

QILP_W = {"E": mp.mpf(1), "S": 1 / Q, "I": 1 / Q}
_Z = sum(QILP_W.values())
ALPHA = (QILP_W["S"] * Q + QILP_W["I"] / Q) / _Z
BETA = (QILP_W["E"] - QILP_W["S"] - QILP_W["I"]) / _Z

LETTERS = {"E": ["E"], "S": ["S"], "I": ["I"], "SS": ["S", "S"], "F": ["F"], "Z": ["Z"]}


def tensor(kind):
    if kind == "Z":
        return ALPHA * NET.id4 + BETA * NET.e
    return R.letter_tensors(kind)


def bondword(a, b, kind):
    gs = list(range(a, b - 1))
    return [("S", g) for g in gs] + [(k, b - 1) for k in LETTERS[kind]] + [("I", g) for g in reversed(gs)]


def trace(n_nuc, order, bonds, cells):
    """bonds: list of (after_block, a, b, kind) with strands a < b."""
    n = 3 * n_nuc
    cnt = itertools.count()
    first = [next(cnt) for _ in range(n)]
    cur = list(first)
    args = []
    for k in range(n_nuc):
        ch = order[k]
        if ch != "1":
            ins = cur[3 * k:3 * k + 3]
            outs = [next(cnt) for _ in range(3)]
            args += [cells[ch], ins + outs]
            cur[3 * k:3 * k + 3] = outs
        for blk, a, b, kind in bonds:
            if blk != k:
                continue
            for let, g in bondword(a, b, kind):
                x, y = cur[g], cur[g + 1]
                nx, ny = next(cnt), next(cnt)
                if let == "E":
                    args += [NET.cap, [x, y], NET.cup, [nx, ny]]
                else:
                    args += [tensor(let), [x, y, nx, ny]]
                cur[g], cur[g + 1] = nx, ny
    for i in range(n):
        args += [NET.mu, [cur[i], first[i]]]
    v = oe.contract(*args, [], optimize=oe.RandomGreedy(max_repeats=64))
    return mp.mpf(np.asarray(v).item()) / TWO ** n


def readout(ratio):
    if ratio <= 0:
        return {"L": None, "MeV": None, "ratio": mp.nstr(ratio, 10)}
    L = -mp.log(ratio) / R.LN2
    return {"L": mp.nstr(L, 10), "MeV": mp.nstr(L * UNIT_MEV, 8), "ratio": mp.nstr(ratio, 12)}


def L(n, order, bonds, cells):
    return readout(trace(n, order, bonds, cells) / trace(n, order, [], cells))


def graph_bonds(edges, A, kind, port):
    bs = []
    for blk in range(A):
        pairs = sorted(((port[(u, v)], port[(v, u)]) for u, v in edges if max(u, v) == blk and u < v), reverse=True)
        bs += [(blk, min(a, b), max(a, b), kind) for a, b in pairs]
    return bs


def ports_mod3(edges, A):
    port = {}
    for u in range(A):
        nb = sorted({v for e in edges for v in e if u in e and v != u})
        for i, v in enumerate(nb):
            port[(u, v)] = 3 * u + (i % 3)
    return port


def uniform_avg(A, ref, bs, cells):
    vals = [trace(A, o, bs, cells) / trace(A, o, [], cells) for o in sorted(set(itertools.permutations(ref)))]
    return readout(sum(vals) / len(vals))


def main():
    t0 = time.time()
    cells = {ch: R.cell_avg(ch, "positive") for ch in "pn"}
    K4 = R.G.GRAPHS["K4"]
    out = {"qilp_bond": {"alpha": mp.nstr(ALPHA, 15), "beta": mp.nstr(BETA, 15)}}
    out["single_bond"] = {k: {o: L(2, o, [(1, 2, 3, k)], cells) for o in ("11", "pn")} for k in ("E", "S", "I", "SS", "F", "Z")}
    k4p = R.G.strands(K4, 4)
    out["K4_one_type"] = {k: {o: L(4, o, graph_bonds(K4, 4, k, k4p), cells) for o in ("1111", "ppnn", "pnpn")}
                          for k in ("E", "S", "I", "SS", "F")}
    out["uniform_label_avg"] = {}
    for k in ("E", "Z"):
        for g, A, ref in (("K4", 4, "ppnn"), ("prism", 6, "pppnnn")):
            bs = graph_bonds(R.G.GRAPHS[g], A, k, R.G.strands(R.G.GRAPHS[g], A))
            out["uniform_label_avg"][f"{k}_{g}"] = {"bare": L(A, "1" * A, bs, cells), "cells": uniform_avg(A, ref, bs, cells)}
    out["p1_relaxed"] = {
        "shared_strand_path_bare": L(3, "111", [(1, 2, 4, "E"), (2, 4, 6, "E")], cells),
        "separate_strands_path_bare": L(3, "111", [(1, 2, 3, "E"), (2, 5, 6, "E")], cells),
        "double_bond_same_strands": L(2, "11", [(1, 2, 3, "E"), (1, 2, 3, "E")], cells),
        "strand2_to_3_and_4": L(2, "11", [(1, 2, 3, "E"), (1, 2, 4, "E")], cells),
    }
    for n in (4, 5):
        E = [(i, j) for i in range(n) for j in range(i + 1, n)]
        bs = graph_bonds(E, n, "E", ports_mod3(E, n))
        out["p1_relaxed"][f"K{n}_mod3_bare"] = L(n, "1" * n, bs, cells)
        out["p1_relaxed"][f"K{n}_mod3_cells_{('pn' * 3)[:n]}"] = L(n, ("pn" * 3)[:n], bs, cells)
    out["seconds"] = str(round(time.time() - t0))
    (HERE / "bond_types_qilp.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    lines = [f"{sec}: {json.dumps(v, default=_mpf_strict_json_default)}" for sec, v in out.items()]
    (HERE / "bond_types_qilp.out.txt").write_text("\n".join(lines) + "\n")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
