#!/usr/bin/env python3
"""F2b (per-labelling transparency defect) and F2c (q scan) for the bonded alpha word.

Preregistered in PREREGISTRATION.md, section "Follow-ups", before this file ran.
Reuses alpha_double_braiding.py; the q scan rebinds the spin network at q0^{1/2}, q0, q0^2
(a mathematical scan only). mpmath at 60 digits, no float64.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path

import mpmath as mp

import alpha_double_braiding as AD
from spin_network_trace import SpinNetwork

HERE = Path(__file__).resolve().parent
RA, G = AD.RA, AD.G


def rebind(q):
    net = SpinNetwork(q)
    RA.NET, RA.Q = net, net.q
    AD.NET, AD.Q = net, net.q


def word_dist(order, lift, bonded=True):
    edges = G.GRAPHS["K4"]
    cells = {c: RA.cell_avg(c, lift) for c in "pn"}
    chi = AD.sectors(lambda t: AD.trace_mu(edges, order, cells, AD.mu_t(t), bonded), 12)
    return AD.dist(chi)[0]


def nuc_dist(c, lift):
    cell = RA.cell_avg(c, lift)
    return AD.dist(AD.sectors(lambda t: AD.cell_trace_mu(cell, AD.mu_t(t)), 3))[0]


def main():
    q0 = AD.Q
    out = {"F2b": {}, "F2c": {}}
    print("F2b: per labelling, q = q0", flush=True)
    worst = mp.mpf(0)
    for lift in ("none", "positive", "negative"):
        pp, pn = nuc_dist("p", lift), nuc_dist("n", lift)
        for order in sorted(set(itertools.permutations("ppnn"))):
            p = word_dist(order, lift)
            daa, dap, dan = AD.delta(p, p), AD.delta(p, pp), AD.delta(p, pn)
            worst = max(worst, abs(daa), abs(dap), abs(dan))
            key = f"{lift}_{''.join(order)}"
            out["F2b"][key] = {"p0": mp.nstr(p[0], 10), "d_aa": mp.nstr(daa, 10),
                               "d_ap": mp.nstr(dap, 10), "d_an": mp.nstr(dan, 10)}
            print(f"  {key}: p0={mp.nstr(p[0], 6)} d_aa={mp.nstr(daa, 6)} d_ap={mp.nstr(dap, 6)} "
                  f"d_an={mp.nstr(dan, 6)}", flush=True)
    out["F2b_max_abs_delta"] = mp.nstr(worst, 10)
    out["F2b_pass"] = bool(worst < mp.mpf("0.05"))
    print(f"F2b max |delta| = {mp.nstr(worst, 6)}; pass = {worst < mp.mpf('0.05')}", flush=True)
    print("F2c: q scan, bonded no-lift alpha word (uniform labelling average)", flush=True)
    for name, q in (("q0^(1/2)", mp.sqrt(q0)), ("q0", q0), ("q0^2", q0 ** 2)):
        rebind(q)
        orders = sorted(set(itertools.permutations("ppnn")))
        edges = G.GRAPHS["K4"]
        cells = {c: RA.cell_avg(c, "none") for c in "pn"}
        chi = AD.sectors(lambda t: sum(AD.trace_mu(edges, o, cells, AD.mu_t(t)) for o in orders) / len(orders), 12)
        p = AD.dist(chi)[0]
        d = AD.delta(p, p)
        out["F2c"][name] = {"q": mp.nstr(q, 15), "ln_q": mp.nstr(mp.log(q), 10), "p0": mp.nstr(p[0], 10),
                            "d_aa": mp.nstr(d, 10), "d_aa_over_lnq2": mp.nstr(d / mp.log(q) ** 2, 10)}
        print(f"  {name}: ln q={mp.nstr(mp.log(q), 6)} p0={mp.nstr(p[0], 6)} d_aa={mp.nstr(d, 6)} "
              f"d/ln^2q={mp.nstr(d / mp.log(q) ** 2, 6)}", flush=True)
    (HERE / "alpha_followups.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
