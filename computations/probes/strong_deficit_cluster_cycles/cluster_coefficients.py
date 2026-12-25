#!/usr/bin/env python3
"""Attack 1 (PREREGISTRATION.md): clique cluster coefficients c3, c4 of the cup-cap bond network.

Same words as PR #13472 (k3_port_rule.py, he4_port_rule.py): ruled bond e = q - sigma, port rule
P1, Tait routes, two-row Convention-D Markov trace. Evaluated with the sparse engine of PR #13807
(fixed point 2^-300, no float64). L = -ln(tau(bonded)/tau(free)) / ln[2]_q, in bonds.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
sys.path.insert(0, str(HERE.parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
import bond_word_cupcap_probe as B  # noqa: E402
from two_row_sparse import TwoRowSparse  # noqa: E402

flint.ctx.prec = 300
q = B.q
LN2 = (q + 1 / q).log()
CELL = {"p": B.proton, "n": B.neutron, "1": lambda k: []}


def tbond(a, b, var):
    over = var == "over"
    gs = list(range(a, b - 1))
    return ([("S" if over else "I", g) for g in gs] + [("E", b - 1)]
            + [("I" if over else "S", g) for g in reversed(gs)])


def k3_word(order, a, b, var, bonded=True):
    w = []
    for k, ch in enumerate(order):
        w += CELL[ch](3 * k)
        if bonded and k == 1:
            w += [("E", 2)]
        if bonded and k == 2:
            w += [("E", 5)] + tbond(a, b, var)
    return w


TAIT = [(1, 2, 3), (2, 5, 6), (2, 1, 7), (3, 8, 9), (3, 4, 10), (3, 0, 11)]


def k4_word(order, var, bonded=True):
    after = [[] for _ in range(4)]
    if bonded:
        for blk, a, b in TAIT:
            after[blk] += tbond(a, b, var)
    w = []
    for k, ch in enumerate(order):
        w += CELL[ch](3 * k) + after[k]
    return w


R9, R12 = TwoRowSparse(9, q), TwoRowSparse(12, q)


def L(rep, wb, wf):
    return -(rep.trace(wb) / rep.trace(wf)).log() / LN2


def inv(p):
    return sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])


def labelled_avg(ref, fn):
    """uniform and primary (q^{2 inv}) averages of tau-ratio over labellings, then -log."""
    out = {}
    perms = list(itertools.permutations(range(len(ref))))
    vals = {}
    for p in perms:
        order = "".join(ref[i] for i in p)
        if order not in vals:
            vals[order] = fn(order)
    for arm in ("uniform", "primary"):
        num = flint.arb(0); den = flint.arb(0)
        for p in perms:
            w = q ** (2 * inv(p)) if arm == "primary" else flint.arb(1)
            num += w * vals["".join(ref[i] for i in p)]; den += w
        out[arm] = mp.mpf((-(num / den).log() / LN2).mid().str(40, radius=False))
    return out


def main():
    res = {"P0": {}, "K3": {}, "K4": {}}
    # A1-P0: bare cells
    for a, b in itertools.product((0, 1), (7, 8)):
        for var in ("over", "under"):
            v = L(R9, k3_word("111", a, b, var), k3_word("111", a, b, var, False))
            res["P0"][f"K3 a={a} b={b} {var}"] = v.mid().str(15, radius=False)
    for var in ("over", "under"):
        v = L(R12, k4_word("1111", var), k4_word("1111", var, False))
        res["P0"][f"K4 {var}"] = v.mid().str(15, radius=False)
    for k, v in res["P0"].items():
        print("P0", k, v, flush=True)

    def k3_ratio(var):
        def f(order):
            s = flint.arb(0)
            for a, b in itertools.product((0, 1), (7, 8)):
                s += R9.trace(k3_word(order, a, b, var)) / R9.trace(k3_word(order, a, b, var, False))
            return s / 4
        return f

    def k4_ratio(var):
        return lambda order: R12.trace(k4_word(order, var)) / R12.trace(k4_word(order, var, False))

    for var in ("over", "under"):
        for comp in ("ppp", "ppn", "pnn", "nnn"):
            a = labelled_avg(comp, k3_ratio(var))
            res["K3"][f"{comp} {var}"] = {k: v - 3 for k, v in a.items()}
            print("c3", comp, var, {k: mp.nstr(v - 3, 6) for k, v in a.items()}, flush=True)
        for comp in ("pppp", "pppn", "ppnn", "pnnn", "nnnn"):
            a = labelled_avg(comp, k4_ratio(var))
            res["K4"][f"{comp} {var}"] = {k: v - 6 for k, v in a.items()}
            print("L4-6", comp, var, {k: mp.nstr(v - 6, 6) for k, v in a.items()}, flush=True)

    # Moebius: c4 = (L4 - 6) - sum over the 4 faces of c3(face composition)
    summ = {}
    for var in ("over", "under"):
        for arm in ("uniform", "primary"):
            c3 = {c: res["K3"][f"{c} {var}"][arm] for c in ("ppp", "ppn", "pnn", "nnn")}
            c4 = {}
            for comp in ("pppp", "pppn", "ppnn", "pnnn", "nnnn"):
                faces = ["".join(sorted(f, key="pn".index)) for f in itertools.combinations(comp, 3)]
                c4[comp] = res["K4"][f"{comp} {var}"][arm] - sum(c3[f] for f in faces)
            w3 = {"ppp": 1, "ppn": 3, "pnn": 3, "nnn": 1}
            w4 = {"pppp": 1, "pppn": 4, "ppnn": 6, "pnnn": 4, "nnnn": 1}
            cb3 = sum(w3[c] * c3[c] for c in w3) / 8
            cb4 = sum(w4[c] * c4[c] for c in w4) / 16
            n = lambda x: mp.nstr(x, 15)  # noqa: E731
            summ[f"{var} {arm}"] = {"c3": {k: n(v) for k, v in c3.items()}, "c4": {k: n(v) for k, v in c4.items()},
                                    "c3bar": n(cb3), "c4bar": n(cb4)}
            print("SUMMARY", var, arm, f"c3bar={mp.nstr(cb3, 6)} c4bar={mp.nstr(cb4, 6)}", flush=True)
    res["summary"] = summ
    for blk in ("K3", "K4"):
        res[blk] = {k: {a: mp.nstr(x, 15) for a, x in d.items()} for k, d in res[blk].items()}
    (HERE / "cluster_coefficients.out.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
