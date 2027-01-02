#!/usr/bin/env python3
"""T6 (exploratory, not preregistered): full network trace at q0 with centre-expectation cells.
usage: network_q0.py <graph index> [labelling] ; graphs = connected simple cubic graphs on 8 vertices."""
import json
import sys
from pathlib import Path
import itertools
import mpmath as mp
import networkx as nx
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "strong_deficit_cluster_cycles"))
import loop_gas_probe as P  # noqa: E402
import route_average as RA  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402  (mpf JSON encoder ratchet)

RA.NET = RA.SpinNetwork(P.q0)
d = RA.NET.two


def central(ch):
    al, be, _ = P.cell(ch, P.q0)
    one = RA.local([])
    # S I = 1 on both generators, so every strand is touched and opt_einsum sees every output index
    pad = [("S", 0), ("I", 0), ("S", 1), ("I", 1)]
    m = lambda w: RA.local([("E", g) for g in w] + pad)
    p = one + d / (1 - d ** 2) * (m([0]) + m([1])) + 1 / (d ** 2 - 1) * (m([0, 1]) + m([1, 0]))
    return al * p + be * (one - p)


CELL = {c: central(c) for c in "pn"}


def L(G, order):
    E = sorted(tuple(sorted(e)) for e in G.edges())
    r = RA.trace(E, order, CELL) / RA.trace(E, order, CELL, False)
    return r, (-mp.log(r) / mp.log(d) if r > 0 else None)


if __name__ == "__main__":
    i = int(sys.argv[1])
    G = nx.complete_graph(4) if i < 0 else P.cubic_graphs(8)[8][i]
    n = len(G)
    rows = []
    orders = ("ppnn",) if i < 0 else ("pppppppp", "nnnnnnnn", "pnpnpnpn", "ppppnnnn", "nnnnpppp")
    if len(sys.argv) > 2:
        orders = (sys.argv[2],)
    for order in orders:
        r, l = L(G, order)
        rows.append({"order": order, "ratio*d^E": mp.nstr(r * d ** G.number_of_edges(), 10),
                     "L/A": mp.nstr(l / n, 8) if l is not None else None})
    out = {"graph": i, "edges": sorted(map(list, G.edges())), "rows": rows}
    print(json.dumps(out, default=_mpf_strict_json_default))
    atomic_write_json(
        HERE / f"network_q0.g{i}{'.' + sys.argv[2] if len(sys.argv) > 2 else ''}.out.json",
        out,
        indent=1,
        ensure_ascii=True,
        default=_mpf_strict_json_default,
    )
