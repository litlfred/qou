"""γγ chain: exact factorisation into receiver factors (qou-sv7h).

With hecke_tl.atom_program(lazy_c=True) the chain sweep has one live strand between nucleon
blocks, so the running state is a scalar and

    ratio(chain, order) = Π_{j=1}^{A-1} ρ(order[j]),   ρ(t) = ratio of the A = 2 nucleus "x t".

This extends the corpus product rule + locality (light_nuclei_a2_a3/a4_product_rule_probe.py,
A = 3, 4) to every order with A = 3..6. Exact fmpq at q = 3/2, both variants. The A = 14
(14C) check at q0 against the full sweep is in the binding_scale_tl_rust witness (50 digits).
Writes chain-factorization.witness.json.
"""
import itertools
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "light_nuclei_a2_a3"))
import flint  # noqa: E402

import hecke_flint as F  # noqa: E402
import hecke_tl as T  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

R = T.Ring(flint.fmpq(3, 2), flint.fmpq)
free = {k: T.sweep_trace(T.word_program(3, F.atom_word(k, [], "over")), R)[0] for k in "pn"}


def ratio(order, v):
    bonds = [(j - 1, j) for j in range(1, len(order))]
    f = flint.fmpq(1)
    for k in order:
        f *= free[k]
    return T.sweep_trace(T.atom_program(order, bonds, v, lazy_c=True), R)[0] / f


out = {"q0Anchor": "independent", "bean": "qou-sv7h", "q": "3/2 (exact fmpq)", "convention": "D (TL quotient)", "variants": {}}
for v in ("over", "under"):
    rho2 = {a + b: ratio(a + b, v) for a in "pn" for b in "pn"}
    receiver_only = rho2["pp"] == rho2["np"] and rho2["pn"] == rho2["nn"]
    n = ok = 0
    for A in range(3, 7):
        for o in map("".join, itertools.product("pn", repeat=A)):
            pred = flint.fmpq(1)
            for j in range(1, A):
                pred *= rho2[o[j - 1:j + 1]]
            n += 1
            ok += ratio(o, v) == pred
    out["variants"][v] = {"rho_depends_on_receiver_only": receiver_only,
                          "product_exact": f"{ok}/{n}", "orders": "all p/n orders, A = 3..6"}
    print(v, out["variants"][v], flush=True)
out["pass"] = all(x["product_exact"].split("/")[0] == x["product_exact"].split("/")[1]
                  and x["rho_depends_on_receiver_only"] for x in out["variants"].values())
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="flint", q0_anchor=False, q0_anchor_reason='exact fmpq algebra at q = 3/2; never reads q0')
atomic_write_json(os.path.join(HERE, "chain-factorization.witness.json"), out, indent=1, ensure_ascii=True)
print("pass", out["pass"])
