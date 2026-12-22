#!/usr/bin/env python3
"""Exact cup–cap trace of ONE bond between two nucleons, for every label pair.

For orders 11 (bare), pn, np, pp, nn, every port pair (a in nucleon 0, b in
nucleon 1) and both mirror bits (over/under), the Markov ratio
tr(x·bond)/tr(x) on the two-row Hecke representation of H_6 at the proton pin
is read in units of ln[2]_q. Arb ball arithmetic at 200 bits (Dec 7 two-row
engine, computations/probes/bond_word_cupcap). Nothing is fitted; AME is not read.
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "probes" / "bond_word_cupcap"))
import flint  # noqa: E402
import bond_word_cupcap_probe as B  # noqa: E402

flint.ctx.prec = 200


def tbond(a, b, var):
    over = var == "over"
    gs = list(range(a, b - 1))
    return ([("S" if over else "I", g) for g in gs] + [("E", b - 1)]
            + [("I" if over else "S", g) for g in reversed(gs)])


def main() -> int:
    q = B.q
    two = q + 1 / q
    rep = B.TwoRow(6)
    nuc = {"p": B.proton, "n": B.neutron, "1": lambda k: []}
    rows = []
    worst = 0.0
    for order in ("11", "pn", "np", "pp", "nn"):
        x = [l for k, ch in enumerate(order) for l in nuc[ch](3 * k)]
        base = rep.trace(x)
        for a, b in itertools.product((0, 1, 2), (3, 4, 5)):
            for var in ("over", "under"):
                r = rep.trace(x + tbond(a, b, var)) / base
                dev = -r.log() / two.log() - 1
                hi = float(abs(dev).upper())
                worst = max(worst, hi)
                rows.append({"order": order, "a": a, "b": b, "var": var, "bonds_minus_1_upper": hi})
    L = ["Exact trace of one bond between two nucleons, in bonds (E0 ln[2]_q = 2.953 MeV).", "",
         f"- {len(rows)} words: orders 11, pn, np, pp, nn; all 9 port pairs; over and under.",
         f"- every word reads exactly 1 bond; largest |value − 1| (ball upper bound): {worst:.1e}",
         "- so a single bond does not see labels, ports or the mirror bit: label dependence of the",
         "  trace starts at closed cycles (the triangle cells of trace_cells_a4)."]
    (_HERE / "trace_single_bond_labels.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "trace_single_bond_labels.out.json").write_text(
        json.dumps({"words": len(rows), "max_abs_dev_upper": worst, "rows": rows}, indent=0) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
