#!/usr/bin/env python3
"""q-weighted route average (owner ask 2026-12-13: "q-strand weighted, like weak vertex averages").

Same as route_average.py, but the six S_3 permutation braids are weighted by q^{2s*l(w)}/[3]_{q^{2s}}!,
s = +1 or -1, l(w) the length. This is the per-crossing Gibbs weight of the weak-vertex rule
(p+/p- = q^2 per crossing, QOU/Nuclear/VertexAverageIdentities.lean qilp_weight_is_gibbs_up) and the
same weight as the primary labelling arm and the relabelling average of PR 11852. A Reading, not
derived, not preregistered. Outputs: 4He (K4) and 6Li (prism) L, plus clique coefficients in the
cluster_coefficients schema for band_comparison.py. mpmath, no float64.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path

import mpmath as mp

import route_average as R
import route_average_coefficients as C

HERE = Path(__file__).resolve().parent
UNIT = mp.mpf("2.9532388")  # E0 ln[2]_q in MeV, display only
AME = {"K4": mp.mpf("28.2957"), "prism": mp.mpf("31.9940")}


def cell_qavg(ch, lift, s):
    c = list(R.G.CELL[ch](0))
    up, dn = ("S", "I") if lift == "positive" else ("I", "S")
    tot, den = None, mp.mpf(0)
    for w in R.PERMS:
        wt = R.Q ** (2 * s * len(w))
        t = R.local([(up, g) for g in w] + c + [(dn, g) for g in reversed(w)]) * wt
        tot = t if tot is None else tot + t
        den += wt
    return tot / den


def main():
    res, summ = {}, {}
    for s in (1, -1):
        for lift in ("positive", "negative"):
            tag = f"q^{'+' if s > 0 else '-'}2l {lift}"
            cells = {ch: cell_qavg(ch, lift, s) for ch in "pn"}
            for g, ref in (("K4", "ppnn"), ("prism", "pppnnn")):
                L = C.L_arms(R.G.GRAPHS[g], ref, cells)
                for arm in ("uniform", "primary"):
                    B = L[arm] * UNIT
                    res[f"{g} {tag} {arm}"] = {"L": mp.nstr(L[arm], 12), "B_MeV": mp.nstr(B, 6),
                                               "vs_AME_pct": mp.nstr(100 * (B / AME[g] - 1), 4)}
                    print(g, tag, arm, res[f"{g} {tag} {arm}"], flush=True)
            L3 = {c: C.L_arms(C.K3, c, cells) for c in ("ppp", "ppn", "pnn", "nnn")}
            L4 = {c: C.L_arms(C.K4, c, cells) for c in ("pppp", "pppn", "ppnn", "pnnn", "nnnn")}
            for arm in ("uniform",):
                c3 = {c: L3[c][arm] - 3 for c in L3}
                c4 = {}
                for comp in L4:
                    faces = ["".join(sorted(f, key="pn".index)) for f in itertools.combinations(comp, 3)]
                    c4[comp] = L4[comp][arm] - 6 - sum(c3[f] for f in faces)
                cb3 = (c3["ppp"] + 3 * c3["ppn"] + 3 * c3["pnn"] + c3["nnn"]) / 8
                cb4 = (c4["pppp"] + 4 * c4["pppn"] + 6 * c4["ppnn"] + 4 * c4["pnnn"] + c4["nnnn"]) / 16
                n = lambda x: mp.nstr(x, 15)  # noqa: E731
                summ[f"{tag} {arm}"] = {"c3": {k: n(v) for k, v in c3.items()}, "c4": {k: n(v) for k, v in c4.items()},
                                        "c3bar": n(cb3), "c4bar": n(cb4)}
                print("coef", tag, arm, "c3bar", n(cb3), "c4bar", n(cb4), flush=True)
    (HERE / "route_average_qweighted.out.json").write_text(json.dumps({"nuclei": res, "summary": summ}, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
