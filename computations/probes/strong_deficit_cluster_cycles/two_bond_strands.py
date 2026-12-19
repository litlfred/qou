#!/usr/bin/env python3
"""Strands carrying two bonds: K5 port layouts and bonds between two alpha clusters (8Be).

Follows bond_types_qilp.py (port rule P1 relaxed, cup-cap bonds, route-averaged positive-lift
cells). Two questions:

1. K5 with every strand allowed two bonds: over random port layouts (each nucleon's four
   neighbours on its three strands, at most two per strand), how often is the pnpnp trace ratio
   positive, so that a readout exists?
2. 8Be as two K4 alpha clusters (P1 layout inside each) plus k = 0..4 bonds between them, each
   on a strand that already carries one bond. Readout against 2 x the same-model alpha, since the
   observed 8Be is 0.092 MeV unbound relative to two alphas (AME2020), not as an accuracy score.

mpmath at 60 digits via qou_substrate.precision; no float64.
"""
from __future__ import annotations

import collections
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import random
import time
from pathlib import Path

import mpmath as mp

import bond_types_qilp as T
import route_average as R

HERE = Path(__file__).resolve().parent


def k5_layouts(cells, n_layouts=40, seed=7):
    n = 5
    E = [(i, j) for i in range(n) for j in range(i + 1, n)]
    rng = random.Random(seed)
    counts = collections.Counter()
    examples = {}
    for _ in range(n_layouts):
        port, pat = {}, []
        for u in range(n):
            nb = [v for v in range(n) if v != u]
            while True:
                m = [rng.randrange(3) for _ in nb]
                if max(m.count(s) for s in range(3)) <= 2:
                    break
            pat.append(m)
            for v, s in zip(nb, m):
                port[(u, v)] = 3 * u + s
        bs = T.graph_bonds(E, n, "E", port)
        r = T.trace(n, "pnpnp", bs, cells) / T.trace(n, "pnpnp", [], cells)
        key = mp.nstr(r, 9)
        counts[key] += 1
        examples.setdefault(key, {"layout": pat, "readout": T.readout(r)})
    return [{"count": c, "ratio": k, **examples[k]} for k, c in counts.most_common()]


def be8(cells):
    K4 = R.G.GRAPHS["K4"]
    p4 = R.G.strands(K4, 4)
    edges = K4 + [(u + 4, v + 4) for u, v in K4]
    port = dict(p4)
    port.update({(u + 4, v + 4): s + 12 for (u, v), s in p4.items()})
    inter_all = [(3, 4), (2, 5), (1, 6), (0, 7)]
    out = {}
    for k in range(5):
        inter = inter_all[:k]
        po = dict(port)
        for u, v in inter:
            po[(u, v)] = 3 * u
            po[(v, u)] = 3 * v + 2
        bs = T.graph_bonds(edges + inter, 8, "E", po)
        out[str(k)] = {o: T.readout(T.trace(8, o, bs, cells) / T.trace(8, o, [], cells))
                       for o in ("11111111", "ppnnppnn", "pnpnpnpn")}
    return out


def main():
    t0 = time.time()
    cells = {ch: R.cell_avg(ch, "positive") for ch in "pn"}
    out = {"K5_layouts_pnpnp": k5_layouts(cells), "Be8_two_alphas_k_inter_bonds": be8(cells)}
    out["seconds"] = str(round(time.time() - t0))
    (HERE / "two_bond_strands.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    lines = [f"{k}: {json.dumps(v, default=_mpf_strict_json_default)}" for k, v in out.items()]
    (HERE / "two_bond_strands.out.txt").write_text("\n".join(lines) + "\n")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
