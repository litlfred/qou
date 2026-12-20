#!/usr/bin/env python3
"""Attack 2 (PREREGISTRATION.md, A2-P1): 6Li on the two cubic P1 graphs, 18 strands.

Generic Tait route: nucleon k owns strands 3k..3k+2. For each nucleon, bonds to earlier partners
take its lowest strands (partner ascending), bonds to later partners its highest strands (nearest
partner highest), so every strand carries exactly one bond (P1). A bond (u, v), u < v, is laid
after v's cell, transporting strand a over (or under) the strands in between, as in PR #13472.
Bonds after one block are laid shortest transport first (a descending), as in the K4 TAIT list.

Check first on K4 at 12 strands (bare must read 6). Then the prism and K3,3 with bare cells
(A2-P1: must read 9), then one cell sample (order pnpnpn, over) on each, reported as a sample.
Sparse two-row engine of PR #13807, fixed point 2^-300, no float64.
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import flint  # noqa: E402
import bond_word_cupcap_probe as B  # noqa: E402
from two_row_sparse import TwoRowSparse  # noqa: E402

flint.ctx.prec = 300
q = B.q
LN2 = (q + 1 / q).log()
CELL = {"p": B.proton, "n": B.neutron, "1": lambda k: []}
GRAPHS = {
    "K4": [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)],
    "prism": [(0, 1), (1, 2), (0, 2), (3, 4), (4, 5), (3, 5), (0, 3), (1, 4), (2, 5)],
    "K33": [(0, 3), (0, 4), (0, 5), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5)],
}


def tbond(a, b, var):
    over = var == "over"
    gs = list(range(a, b - 1))
    return ([("S" if over else "I", g) for g in gs] + [("E", b - 1)]
            + [("I" if over else "S", g) for g in reversed(gs)])


def strands(edges, A):
    port = {}
    for u in range(A):
        nb = sorted({v for e in edges for v in e if u in e and v != u})
        lo = [v for v in nb if v < u]
        hi = [v for v in nb if v > u]
        assert len(nb) <= 3, "P1 needs degree <= 3"
        for i, v in enumerate(lo):
            port[(u, v)] = 3 * u + i
        for i, v in enumerate(sorted(hi)):
            port[(u, v)] = 3 * u + 2 - i
    return port


def word(edges, order, var, bonded=True):
    A = len(order)
    port = strands(edges, A)
    after = [[] for _ in range(A)]
    if bonded:
        for blk in range(A):
            bs = sorted(((port[(u, v)], port[(v, u)]) for u, v in edges if max(u, v) == blk and u < v),
                        reverse=True)
            for a, b in bs:
                after[blk] += tbond(a, b, var)
    w = []
    for k, ch in enumerate(order):
        w += CELL[ch](3 * k) + after[k]
    return w


def L(rep, g, order, var, procs):
    t = time.time()
    tb = rep.trace(word(GRAPHS[g], order, var), processes=procs)
    tf = rep.trace(word(GRAPHS[g], order, var, False), processes=procs) if set(order) != {"1"} else None
    if tf is None:
        tf = rep.trace([], processes=procs)
    ratio = tb / tf
    v = (-ratio.log() / LN2).str(15, radius=False) if ratio > 0 else None
    print(f"{g:6s} {order} {var:5s} tau ratio = {flint.arb(ratio).str(12)}  L/ln[2] = {v}   ({time.time() - t:.0f} s)",
          flush=True)
    return {"ratio": ratio.str(15, radius=False), "L_over_ln2": v}


def main():
    out = {}
    r12 = TwoRowSparse(12, q)
    for var in ("over", "under"):
        out[f"K4 1111 {var}"] = L(r12, "K4", "1111", var, 1)
    out["K4 ppnn over (this strand rule)"] = L(r12, "K4", "ppnn", "over", 1)
    r18 = TwoRowSparse(18, q)
    for g in ("prism", "K33"):
        out[f"{g} 111111 over"] = L(r18, g, "111111", "over", 4)
    for g in ("prism", "K33"):
        out[f"{g} pnpnpn over"] = L(r18, g, "pnpnpn", "over", 4)
        (HERE / "li6_cubic_graphs.out.json").write_text(json.dumps(out, indent=1) + "\n")
    (HERE / "li6_cubic_graphs.out.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
