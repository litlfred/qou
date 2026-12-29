#!/usr/bin/env python3
"""T3-T4 at q = 1 (exact rationals; p and n cells coincide there, w = -1/3) and the K3, K4 cell terms."""
import json
from fractions import Fraction as Fr
from pathlib import Path
import networkx as nx
import loop_gas_probe as P
import mpmath as mp
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

w1 = P.cell("p", Fr(1))[2]
assert w1 == P.cell("n", Fr(1))[2] == Fr(-1, 3)
l2 = lambda x: mp.log(mp.mpf(x.numerator) / x.denominator, 2)
out = {"graphs": {}, "cells": {}, "ladders": {}}
S1 = lambda G: P.S(P.cycles(G), {v: w1 for v in G}, 3)
for n, gs in P.cubic_graphs(10).items():
    rows = sorted(((G.number_of_edges() - l2(S1(G))) / n, str(S1(G))) for G in gs)
    out["graphs"][n] = {"count": len(rows), "max L/A": mp.nstr(rows[-1][0], 10), "S at max": rows[-1][1],
                        "min L/A": mp.nstr(rows[0][0], 10)} if rows else {"count": 0}
f3 = -l2(S1(nx.complete_graph(3)))
f4 = -l2(S1(nx.complete_graph(4)))
out["cells"] = {"triangle term (bonds)": mp.nstr(f3, 12), "square": mp.nstr(-l2(S1(nx.cycle_graph(4))), 12),
                "K4 excess over 6 bonds": mp.nstr(f4, 12), "Mobius tetrahedron term": mp.nstr(f4 - 4 * f3, 12),
                "pentagon": mp.nstr(-l2(S1(nx.cycle_graph(5))), 12)}
for k in (3, 4, 5, 6, 7):
    G = nx.circular_ladder_graph(k)
    out["ladders"][2 * k] = mp.nstr((3 * k - l2(S1(G))) / (2 * k), 10)
out["bound 3/(2 ln 2)"] = mp.nstr(3 / (2 * mp.log(2)), 12)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
(Path(__file__).parent / "graphs_q1.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
