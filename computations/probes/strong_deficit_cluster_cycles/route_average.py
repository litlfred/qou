#!/usr/bin/env python3
"""Route (port-assignment) average of the 4He and 6Li cycle terms, by one trace per labelling.

A port assignment decides which of a nucleon's three strands carries which bond. Changing it is
the same as conjugating that nucleon's cell c by a permutation braid beta on its three strands
(insert beta^{-1} beta on the bond side). Define the route average of a cell as

    c_bar = (1/6) sum_{w in S_3} beta_w c beta_w^{-1}     (a Reading, not derived)

with two arms for the lift: positive (beta_w = T_w, S letters) and negative (beta_w = T_w^{-1},
I letters). The trace is linear in each cell, so tau(word with c_bar in every slot) is EXACTLY the
average over all 6^A assignments: one contraction replaces 1296 (4He) or 46656 (6Li) traces.
The free trace is unchanged (tau(beta c beta^{-1}) = tau(c)).

Labelling averages (uniform, primary q^{2 inv}) as in cluster_coefficients.labelled_avg, then
-log/ln[2]_q. Spin-1/2 network of spin_network_trace.py; mpmath, no float64.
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
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
sys.path.insert(0, str(HERE))
import bond_word_cupcap_probe as B  # noqa: E402
import li6_cubic_graphs as G  # noqa: E402
from spin_network_trace import SpinNetwork  # noqa: E402

NET = SpinNetwork(mp.mpf(B.q.mid().str(80, radius=False)))
Q = NET.q
LN2 = mp.log(NET.two)
PERMS = [[], [0], [1], [0, 1], [1, 0], [0, 1, 0]]  # reduced words of S_3 on local generators


def letter_tensors(kind):
    if kind == "E":
        return np.einsum("ab,cd->abcd", NET.cap, NET.cup)
    return NET.coef[kind] * NET.id4 - NET.e


def local(word):
    """3-strand operator of a word on local generators 0,1 as a tensor T[in0,in1,in2,out0,out1,out2]."""
    cnt = itertools.count()
    first = [next(cnt) for _ in range(3)]
    cur = list(first)
    args = []
    for kind, g in word:
        a, b = cur[g], cur[g + 1]
        na, nb = next(cnt), next(cnt)
        args += [letter_tensors(kind), [a, b, na, nb]]
        cur[g], cur[g + 1] = na, nb
    if not args:
        t = np.einsum("ad,be,cf->abcdef", *[np.eye(2, dtype=object) * mp.mpf(1)] * 3)
        return t
    return oe.contract(*args, first + cur, optimize="greedy")


def cell_avg(ch, lift):
    c = [(k, g) for k, g in G.CELL[ch](0)]
    if lift == "none":
        return local(c)
    up, dn = ("S", "I") if lift == "positive" else ("I", "S")
    tot = None
    for w in PERMS:
        beta = [(up, g) for g in w]
        binv = [(dn, g) for g in reversed(w)]
        t = local(beta + c + binv)
        tot = t if tot is None else tot + t
    return tot / 6


def trace(edges, order, cells, bonded=True):
    A = len(order)
    port = G.strands(edges, A)
    n = 3 * A
    cnt = itertools.count()
    first = [next(cnt) for _ in range(n)]
    cur = list(first)
    args = []
    after = [[] for _ in range(A)]
    if bonded:
        for blk in range(A):
            bs = sorted(((port[(u, v)], port[(v, u)]) for u, v in edges if max(u, v) == blk and u < v),
                        reverse=True)
            for a, b in bs:
                after[blk] += G.tbond(a, b, "over")
    for k, ch in enumerate(order):
        if ch != "1":
            ins = cur[3 * k:3 * k + 3]
            outs = [next(cnt) for _ in range(3)]
            args += [cells[ch], ins + outs]
            cur[3 * k:3 * k + 3] = outs
        for kind, g in after[k]:
            a, b = cur[g], cur[g + 1]
            if kind == "E":
                na, nb = next(cnt), next(cnt)
                args += [NET.cap, [a, b], NET.cup, [na, nb]]
            else:
                na, nb = next(cnt), next(cnt)
                args += [letter_tensors(kind), [a, b, na, nb]]
            cur[g], cur[g + 1] = na, nb
    for i in range(n):
        args += [NET.mu, [cur[i], first[i]]]
    val = oe.contract(*args, [], optimize=oe.RandomGreedy(max_repeats=64))
    return mp.mpf(np.asarray(val).item()) / NET.two ** n


def inv(p):
    return sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])


def L_avg(graph, ref, lift):
    edges = G.GRAPHS[graph]
    cells = {ch: cell_avg(ch, lift) for ch in "pn"}
    vals = {}
    for order in set(itertools.permutations(ref)):
        tb = trace(edges, order, cells)
        tf = trace(edges, order, cells, bonded=False)
        vals[order] = tb / tf
    out = {"per_labelling": {"".join(o): mp.nstr(v, 15) for o, v in sorted(vals.items())}}
    for arm in ("uniform", "primary"):
        num = den = mp.mpf(0)
        for p in itertools.permutations(range(len(ref))):
            w = Q ** (2 * inv(p)) if arm == "primary" else mp.mpf(1)
            num += w * vals[tuple(ref[i] for i in p)]
            den += w
        r = num / den
        out[arm] = {"ratio": mp.nstr(r, 15), "L_over_ln2": mp.nstr(-mp.log(r) / LN2, 12) if r > 0 else None}
    return out


def main():
    res = {}
    # checks: bare cells give exactly the bond count; lift "none" reproduces the fixed-route value
    for g, A in (("K4", 4), ("prism", 6)):
        o = "1" * A
        r = trace(G.GRAPHS[g], o, {}) / trace(G.GRAPHS[g], o, {}, bonded=False)
        res[f"{g} bare L/ln2"] = mp.nstr(-mp.log(r) / LN2, 15)
        print(g, "bare", res[f"{g} bare L/ln2"], flush=True)
    for g, ref in (("K4", "ppnn"), ("prism", "pppnnn")):
        for lift in ("none", "positive", "negative"):
            t = time.time()
            res[f"{g} {ref} {lift}"] = v = L_avg(g, ref, lift)
            print(g, ref, lift, "uniform", v["uniform"], "primary", v["primary"],
                  f"({time.time() - t:.0f} s)", flush=True)
            (HERE / "route_average.out.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
