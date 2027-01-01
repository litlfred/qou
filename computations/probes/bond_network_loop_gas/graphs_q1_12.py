#!/usr/bin/env python3
"""T3 at A = 12, q = 1: L/A over all connected simple cubic graphs (exact S, w = -1/3)."""
import json
from fractions import Fraction as Fr
from pathlib import Path
import mpmath as mp
import loop_gas_probe as P
import networkx as nx
import numpy as np
import opt_einsum as oe
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

# integer vertex tensor 3*W on edge labels {0, 1, 2, 3}: W(0,0,0) = 1, W(0,i,i) = w = -1/3
T = np.zeros((4, 4, 4), dtype=np.int64)
T[0, 0, 0] = 3
for i in (1, 2, 3):
    T[0, i, i] = T[i, 0, i] = T[i, i, 0] = -1


def S(G):
    """Exact: 3^A S is an integer below 2^63 for A <= 12."""
    idx = {frozenset(e): k for k, e in enumerate(G.edges())}
    args = []
    for v in G:
        args += [T, [idx[frozenset((v, u))] for u in G[v]]]
    return Fr(int(oe.contract(*args, [], optimize="greedy")), 3 ** len(G))


for H in (nx.complete_graph(4), nx.circular_ladder_graph(3), nx.petersen_graph()):
    assert S(H) == P.S(P.cycles(H), {v: Fr(-1, 3) for v in H}, 3)


def simple_children(level):
    """Every connected simple cubic graph on n+2 vertices from cubic multigraphs on n (H-insertion on two
    distinct edges; inserting on one edge gives a double edge or a loop). Dedup by exact S, WL hash, isomorphism."""
    buckets = {}
    for g in level:
        E = list(g.edges(keys=True))
        n = len(g)
        for i in range(len(E)):
            for j in range(i + 1, len(E)):
                h = g.copy()
                (u, v, k), (x, y, m) = E[i], E[j]
                h.remove_edges_from([(u, v, k), (x, y, m)])
                h.add_edges_from([(u, n), (n, v), (x, n + 1), (n + 1, y), (n, n + 1)])
                s = nx.Graph(h)
                if s.number_of_edges() != h.number_of_edges() or any(a == b for a, b in h.edges()):
                    continue
                key = nx.weisfeiler_lehman_graph_hash(s, iterations=3)
                tri = tuple(sorted(tuple(sorted(d.values())) for d in
                                   (nx.single_source_shortest_path_length(s, v) for v in s)))
                L = buckets.setdefault((key, tri), [])
                if not any(nx.faster_could_be_isomorphic(s, t) and nx.is_isomorphic(s, t) for t in L):
                    L.append(s)
    return [s for L in buckets.values() for s in L]


def multigraphs(nmax):
    level = [nx.MultiGraph([(0, 1)] * 3), nx.MultiGraph([(0, 0), (0, 1), (1, 1)])]
    for n in range(2, nmax, 2):
        level = P.children(level, n)
    return level


gs = simple_children(multigraphs(10))
rows = sorted((S(G), sorted(map(list, G.edges()))) for G in gs)
l = lambda s: mp.nstr((18 - mp.log(mp.mpf(s.numerator) / s.denominator, 2)) / 12, 10)
out = {"count": len(rows), "max L/A": l(rows[0][0]), "S at max": str(rows[0][0]), "edges at max": rows[0][1], "min L/A": l(rows[-1][0])}
print(json.dumps(out, default=_mpf_strict_json_default))
(Path(__file__).parent / "graphs_q1_12.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
