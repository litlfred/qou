#!/usr/bin/env python3
"""Attack 1 coefficients redone on route-averaged cells (route_average.py; a Reading, not preregistered).

c3 = L(K3) - 3 and c4 = (L(K4) - 6) - sum_faces c3 (clique Moebius inversion, as in
cluster_coefficients.py), with every cell replaced by its S_3 route average c_bar, which equals the
exact average over all 6^A strand assignments. Same output schema as cluster_coefficients.out.json
(summary keyed "<lift> <arm>"), so band_comparison.py can read it. mpmath, no float64.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path

import mpmath as mp

import route_average as R

HERE = Path(__file__).resolve().parent
K3 = [(0, 1), (0, 2), (1, 2)]
K4 = R.G.GRAPHS["K4"]


def L_arms(edges, ref, cells):
    vals = {}
    for order in set(itertools.permutations(ref)):
        vals[order] = R.trace(edges, order, cells) / R.trace(edges, order, cells, bonded=False)
    out = {}
    for arm in ("uniform", "primary"):
        num = den = mp.mpf(0)
        for p in itertools.permutations(range(len(ref))):
            w = R.Q ** (2 * R.inv(p)) if arm == "primary" else mp.mpf(1)
            num += w * vals[tuple(ref[i] for i in p)]
            den += w
        out[arm] = -mp.log(num / den) / R.LN2
    return out


def main():
    res, summ = {}, {}
    for lift in ("positive", "negative"):
        cells = {ch: R.cell_avg(ch, lift) for ch in "pn"}
        L3 = {c: L_arms(K3, c, cells) for c in ("ppp", "ppn", "pnn", "nnn")}
        L4 = {c: L_arms(K4, c, cells) for c in ("pppp", "pppn", "ppnn", "pnnn", "nnnn")}
        for arm in ("uniform", "primary"):
            c3 = {c: L3[c][arm] - 3 for c in L3}
            c4 = {}
            for comp in L4:
                faces = ["".join(sorted(f, key="pn".index)) for f in itertools.combinations(comp, 3)]
                c4[comp] = L4[comp][arm] - 6 - sum(c3[f] for f in faces)
            w3 = {"ppp": 1, "ppn": 3, "pnn": 3, "nnn": 1}
            w4 = {"pppp": 1, "pppn": 4, "ppnn": 6, "pnnn": 4, "nnnn": 1}
            cb3 = sum(w3[c] * c3[c] for c in w3) / 8
            cb4 = sum(w4[c] * c4[c] for c in w4) / 16
            s = lambda x: mp.nstr(x, 15)  # noqa: E731
            summ[f"{lift} {arm}"] = {"c3": {k: s(v) for k, v in c3.items()},
                                     "L4_minus_6": {k: s(L4[k][arm] - 6) for k in L4},
                                     "c4": {k: s(v) for k, v in c4.items()}, "c3bar": s(cb3), "c4bar": s(cb4)}
            print(lift, arm, json.dumps(summ[f"{lift} {arm}"], default=_mpf_strict_json_default), flush=True)
    res["summary"] = summ
    (HERE / "route_average_coefficients.out.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
