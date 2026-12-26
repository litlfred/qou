#!/usr/bin/env python3
"""T1 of PREREGISTRATION.md: S = ratio * [2]^E of a cup-cap bond network at q0, in ball arithmetic.

The same tensor network as bond_network_loop_gas/network_q0.py (full Markov trace, centre-expectation
cells, route "over"), contracted pairwise with flint arb matrices at 300 bits, so each value carries a
proved error bound. The contraction order is searched on shapes only and does not affect the value.

usage: network_arb.py k4 | t1 [first last] | case '<edges json>' <labelling>
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_network_loop_gas"))
sys.path.insert(0, str(HERE.parent / "strong_deficit_cluster_cycles"))
import flint  # noqa: E402
import numpy as np  # noqa: E402
import opt_einsum as oe  # noqa: E402
import li6_cubic_graphs as G  # noqa: E402
import loop_gas_probe as P  # noqa: E402

flint.ctx.prec = 300
arb = flint.arb
q = G.q
d = q + 1 / q


def tensor(shape, entries):
    t = np.empty(shape, dtype=object)
    t.fill(arb(0))
    for k, v in entries.items():
        t[k] = arb(v)
    return t


CAP = tensor((2, 2), {(0, 1): q, (1, 0): arb(-1)})
CUP = tensor((2, 2), {(0, 1): arb(1), (1, 0): -1 / q})
MU = tensor((2, 2), {(0, 0): 1 / q, (1, 1): q})
ID = tensor((2, 2), {(0, 0): arb(1), (1, 1): arb(1)})


def outer(a, b, order):
    return np.multiply.outer(a, b).transpose(order)


E2 = outer(CAP, CUP, (0, 1, 2, 3))
ID2 = outer(ID, ID, (0, 2, 1, 3))
LETTER = {"S": q * ID2 - E2, "I": ID2 / q - E2}
E0 = outer(E2, ID, (0, 1, 4, 2, 3, 5))
E1 = outer(ID, E2, (0, 2, 3, 1, 4, 5))
ONE = outer(ID2, ID, (0, 1, 4, 2, 3, 5))


def compose(a, b):
    return pair(a, "abcdef", b, "defghi", "abcghi")


def pair(a, ia, b, ib, out):
    """Contract the indices shared by a and b with one ball matrix product."""
    sh = [i for i in ia if i in ib]
    fa, fb = [i for i in ia if i not in sh], [i for i in ib if i not in sh]
    n, k, m = 2 ** len(fa), 2 ** len(sh), 2 ** len(fb)
    x = a.transpose([ia.index(i) for i in fa + sh]).reshape(-1).tolist()
    y = b.transpose([ib.index(i) for i in sh + fb]).reshape(-1).tolist()
    z = flint.arb_mat(n, k, x) * flint.arb_mat(k, m, y)
    t = np.empty(n * m, dtype=object)
    t[:] = z.entries()
    names = fa + fb
    return t.reshape([2] * len(names)).transpose([names.index(i) for i in out])


def cell(ch):
    """alpha p3 + beta (1 - p3), with p3 the q-symmetriser on three strands."""
    al, be, _ = P.cell(ch, q)
    p = ONE + (E0 + E1) * (d / (1 - d ** 2)) + (compose(E0, E1) + compose(E1, E0)) / (d ** 2 - 1)
    return p * al + (ONE - p) * be, al, be


CELL = {c: cell(c) for c in "pn"}


def network(edges, order):
    n = 3 * len(order)
    port = G.strands(edges, len(order))
    cnt = itertools.count()
    first = [next(cnt) for _ in range(n)]
    cur = list(first)
    ts, ix = [], []
    for k, ch in enumerate(order):
        out = [next(cnt) for _ in range(3)]
        ts.append(CELL[ch][0])
        ix.append(cur[3 * k:3 * k + 3] + out)
        cur[3 * k:3 * k + 3] = out
        bs = sorted(((port[(u, v)], port[(v, u)]) for u, v in edges if v == k and u < v), reverse=True)
        for a, b in bs:
            for kind, g in G.tbond(a, b, "over"):
                old, new = cur[g:g + 2], [next(cnt), next(cnt)]
                if kind == "E":
                    ts += [CAP, CUP]
                    ix += [old, new]
                else:
                    ts.append(LETTER[kind])
                    ix.append(old + new)
                cur[g:g + 2] = new
    for i in range(n):
        ts.append(MU)
        ix.append([cur[i], first[i]])
    return ts, ix


def S(edges, order):
    """ratio * [2]^E as a ball."""
    edges = sorted(tuple(sorted(e)) for e in edges)
    ts, ix = network(edges, order)
    args = [x for t, i in zip(ts, ix) for x in (t, i)]
    paths = [oe.contract_path(*args, [], optimize=oe.RandomGreedy(max_repeats=64))
             for _ in range(4)]
    path = min(paths, key=lambda r: r[1].opt_cost)[0]
    for step in path:
        j, i = sorted(step, reverse=True)
        b, ib, a, ia = ts.pop(j), ix.pop(j), ts.pop(i), ix.pop(i)
        out = [x for x in ia + ib if (x in ia) != (x in ib)]
        ts.append(pair(a, ia, b, ib, out))
        ix.append(out)
    free = arb(1)
    for ch in order:
        _, al, be = CELL[ch]
        free *= al * (q ** 3 + q + 1 / q + 1 / q ** 3) + 2 * be * d
    return ts[0].reshape(-1)[0] / free * d ** len(edges)


def row(name, edges, order):
    s = S(edges, order)
    A = len(order)
    r = {"graph": name, "order": order, "S": s.str(60), "positive": bool(s > 0)}
    r["L/A"] = ((len(edges) - s.log() / d.log()) / A).str(30) if s > 0 else None
    print(json.dumps(r), flush=True)
    return r


def main():
    mode = sys.argv[1]
    if mode == "k4":
        k4 = list(itertools.combinations(range(4), 2))
        row("K4", k4, "ppnn")
        row("K4", k4, "nnnn")
        return
    if mode == "case":
        row("case", json.loads(sys.argv[2]), sys.argv[3])
        return
    gs = P.cubic_graphs(10)[10]
    lo, hi = (int(x) for x in sys.argv[2:4]) if len(sys.argv) > 3 else (0, len(gs))
    out = [row(i, gs[i].edges(), o) | {"edges": sorted(sorted(e) for e in gs[i].edges())}
           for i in range(lo, hi) for o in ("p" * 10, "n" * 10, "pn" * 5)]
    (HERE / f"t1.{lo}-{hi}.out.json").write_text("[\n" + ",\n".join(json.dumps(r) for r in out) + "\n]\n")


if __name__ == "__main__":
    main()
