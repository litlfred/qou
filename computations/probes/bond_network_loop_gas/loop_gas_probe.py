#!/usr/bin/env python3
"""T1-T5 of PREREGISTRATION.md: saturated cup-cap bond network with central cells as an O([3]) loop gas.

w = (beta - alpha)[4] / ([3](alpha[4] + 2 beta[2])), alpha = cell on V_{3/2}, beta = half its trace on the
2-dimensional block. S(G) = sum over disjoint-cycle subgraphs of prod_C [3] prod_{v in C} w_v;
L(G) = |E| - log_[2] S(G). Exact rationals at q = 1, mpmath (60 digits) at q0. Nothing wired.
"""
from __future__ import annotations

import itertools
import json
import sys
from collections import Counter
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
import mpmath as mp  # noqa: E402
import networkx as nx  # noqa: E402
import bond_word_cupcap_probe as B  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps(60)
q0 = mp.mpf(B.q.mid().str(80, radius=False))
WORD = {"p": B.proton(0), "n": B.neutron(0)}


def qn(k, q):
    return sum(q ** (k - 1 - 2 * i) for i in range(k))


def cell(ch, q):
    d = q + 1 / q
    one = q / q
    e = {0: ((d, one), (0 * one, 0 * one)), 1: ((0 * one, 0 * one), (one, d))}
    c = {"S": q, "I": 1 / q, "A": d / 2}
    m = ((one, 0 * one), (0 * one, one))
    al = one
    for k, g in WORD[ch]:
        t = tuple(tuple((c[k] if i == j else 0 * one) - e[g][i][j] for j in range(2)) for i in range(2))
        m = tuple(tuple(sum(m[i][l] * t[l][j] for l in range(2)) for j in range(2)) for i in range(2))
        al *= c[k]
    be = (m[0][0] + m[1][1]) / 2
    w = (be - al) * qn(4, q) / (qn(3, q) * (al * qn(4, q) + 2 * be * d))
    return al, be, w


def cycles(G):
    """All simple cycles as frozensets of vertices with multiplicity (undirected)."""
    out = []
    for c in nx.simple_cycles(G):
        out.append(frozenset(c))
    return list(Counter(out).items())


def S(cyc, w, n3):
    """Sum over sets of pairwise disjoint cycles."""
    items = []
    for vs, mult in cyc:
        x = n3 * mult
        for v in vs:
            x = x * w[v]
        items.append((vs, x))

    def rec(i, used):
        tot = 1
        for j in range(i, len(items)):
            if not (items[j][0] & used):
                tot = tot + items[j][1] * rec(j + 1, used | items[j][0])
        return tot
    return rec(0, frozenset())


def children(level, n):
    """All cubic multigraphs on n+2 vertices by H-insertion, up to isomorphism."""
    buckets = {}
    for g in level:
        E = list(g.edges(keys=True))
        for i, j in itertools.combinations_with_replacement(range(len(E)), 2):
            h = g.copy()
            a, b = n, n + 1
            u, v, k = E[i]
            h.remove_edge(u, v, k)
            if i != j:
                x, y, m = E[j]
                h.remove_edge(x, y, m)
                h.add_edges_from([(u, a), (a, v), (x, b), (b, y), (a, b)])
                cand = [h]
            else:
                h2 = h.copy()
                h.add_edges_from([(u, a), (a, b), (a, b), (b, v)])
                h2.add_edges_from([(u, a), (a, v), (a, b), (b, b)])
                cand = [h, h2]
            for c in cand:
                s = nx.Graph()
                s.add_nodes_from(c)
                for x, y in c.edges():
                    s.add_edge(x, y, m=c.number_of_edges(x, y))
                key = nx.weisfeiler_lehman_graph_hash(s, edge_attr="m", iterations=4)
                L = buckets.setdefault(key, [])
                if not any(nx.is_isomorphic(s, t, edge_match=lambda p, r: p["m"] == r["m"]) for t, _ in L):
                    L.append((s, c))
    return [c for L in buckets.values() for _, c in L]


def cubic_graphs(nmax):
    """Connected simple cubic graphs up to nmax vertices. Multigraphs (loops too) are kept as
    intermediates, since H-insertion reaches every connected cubic graph only through them."""
    level = [nx.MultiGraph([(0, 1)] * 3), nx.MultiGraph([(0, 0), (0, 1), (1, 1)])]
    res = {}
    for n in range(2, nmax, 2):
        level = children(level, n)
        res[n + 2] = [nx.Graph(g) for g in level
                      if not any(g.number_of_edges(u, v) > 1 or u == v for u, v in g.edges())]
    return res


def main():
    out = {}
    W1 = {c: cell(c, Fr(1)) for c in "pn"}
    W0 = {c: cell(c, q0) for c in "pn"}
    out["T1"] = {c: {"q=1": [str(x) for x in W1[c]], "q0": [mp.nstr(x, 25) for x in W0[c]]} for c in "pn"}
    print(json.dumps(out["T1"], indent=1, default=_mpf_strict_json_default))
    n3, d0 = qn(3, q0), qn(2, q0)
    log = lambda x, d: mp.log(mp.mpf(x.numerator) / x.denominator if isinstance(x, Fr) else x) / mp.log(d)

    def L(G, lab, W, n, d):
        s = S(cycles(G), {v: W[lab[i]][2] for i, v in enumerate(sorted(G))}, n)
        return s, (G.number_of_edges() - log(s, d) if s > 0 else None)
    K4, pr = nx.complete_graph(4), nx.circular_ladder_graph(3)
    out["T2"] = {}
    for nm, G, lab in (("K4", K4, "ppnn"), ("prism", pr, "pppnnn")):
        s, l = L(G, lab, W0, n3, d0)
        s1, l1 = L(G, lab, W1, 3, 2)
        out["T2"][nm] = {"S_q0": mp.nstr(s, 20), "L_q0": mp.nstr(l, 12), "S_1": str(s1), "L_1": mp.nstr(l1, 12) if l1 is not None else None}
    print(json.dumps(out["T2"], indent=1, default=_mpf_strict_json_default))
    (HERE / "stage1.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
