#!/usr/bin/env python3
"""Layout average for strands that carry two bonds (Reading, not derived).

two_bond_strands.py found the cell term on two-bond strands set by the port layout. The analogue
of the route average is to average the bonded trace over layouts; the free trace does not depend
on the layout, so the averaged ratio is the mean of the per-layout ratios. Exact over all layouts
where that is small (8Be with k <= 2 inter-alpha bonds: 9^k strand choices), otherwise a seeded
uniform sample, reported with its standard error.

K5: each nucleon puts its four neighbours on its three strands, at most two per strand
(54 local layouts, 54^5 joint): sampled.
8Be: two K4 alphas (P1 layout inside each) plus k bonds (3,4), (2,5), (1,6), (0,7); each bond's
end strand is any of the nucleon's three strands (all already carry one bond).

mpmath at 60 digits via qou_substrate.precision; no float64. Own random.Random, because
opt_einsum's RandomGreedy draws from the global generator.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import random
import time
from pathlib import Path

import mpmath as mp

import bond_types_qilp as T
import route_average as R

HERE = Path(__file__).resolve().parent


def stats(vals):
    n = len(vals)
    m = sum(vals) / n
    se = mp.sqrt(sum((v - m) ** 2 for v in vals) / (n * (n - 1))) if n > 1 else mp.mpf(0)
    return {"n": n, "mean_ratio": mp.nstr(m, 10), "stderr": mp.nstr(se, 4), "readout": T.readout(m),
            "negative_layouts": sum(1 for v in vals if v <= 0)}


def k5(cells, orders, n_samples, seed):
    n = 5
    E = [(i, j) for i in range(n) for j in range(i + 1, n)]
    local = [m for m in itertools.product(range(3), repeat=4) if max(m.count(s) for s in range(3)) <= 2]
    rng = random.Random(seed)
    free = {o: T.trace(n, o, [], cells) for o in orders}
    vals = {o: [] for o in orders}
    for _ in range(n_samples):
        port = {}
        for u in range(n):
            m = rng.choice(local)
            for v, s in zip([v for v in range(n) if v != u], m):
                port[(u, v)] = 3 * u + s
        bs = T.graph_bonds(E, n, "E", port)
        for o in orders:
            vals[o].append(T.trace(n, o, bs, cells) / free[o])
    return {"local_layouts": len(local), **{o: stats(v) for o, v in vals.items()}}


def be8(cells, orders, kmax, n_samples, seed):
    K4 = R.G.GRAPHS["K4"]
    p4 = R.G.strands(K4, 4)
    edges = K4 + [(u + 4, v + 4) for u, v in K4]
    port = dict(p4)
    port.update({(u + 4, v + 4): s + 12 for (u, v), s in p4.items()})
    inter_all = [(3, 4), (2, 5), (1, 6), (0, 7)]
    free = {o: T.trace(8, o, [], cells) for o in orders}
    rng = random.Random(seed)
    out = {}
    for k in range(1, kmax + 1):
        inter = inter_all[:k]
        choices = list(itertools.product(range(3), repeat=2 * k))
        if len(choices) > n_samples:
            choices = [tuple(rng.randrange(3) for _ in range(2 * k)) for _ in range(n_samples)]
        vals = {o: [] for o in orders}
        for ch in choices:
            po = dict(port)
            for (u, v), a, b in zip(inter, ch[0::2], ch[1::2]):
                po[(u, v)] = 3 * u + a
                po[(v, u)] = 3 * v + b
            bs = T.graph_bonds(edges + inter, 8, "E", po)
            for o in orders:
                vals[o].append(T.trace(8, o, bs, cells) / free[o])
        out[str(k)] = {"exact" if len(choices) == 9 ** k else "sampled": len(choices),
                       **{o: stats(v) for o, v in vals.items()}}
    return out


def main():
    t0 = time.time()
    cells = {ch: R.cell_avg(ch, "positive") for ch in "pn"}
    out = {"K5": k5(cells, ("11111", "pnpnp", "ppnnp"), 120, 11),
           "Be8": be8(cells, ("ppnnppnn",), 4, 120, 13)}
    out["seconds"] = str(round(time.time() - t0))
    (HERE / "layout_average.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    lines = [f"{k}: {json.dumps(v, default=_mpf_strict_json_default)}" for k, v in out.items()]
    (HERE / "layout_average.out.txt").write_text("\n".join(lines) + "\n")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
