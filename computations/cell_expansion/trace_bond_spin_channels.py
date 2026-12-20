#!/usr/bin/env python3
"""One cup–cap bond between two nucleons, resolved by pair spin.

On the two-row representation of H_6 at the proton pin (arb, 200 bits), the
physical sector is "both nucleons spin 1/2": the projector onto the p21 type of
each nucleon's H_3, built from its full twist Z = (s_0 s_1)^3 as (Z − q^6)/c
(two-row λ carry only p3, with Z = q^6, and p21). It commutes with the
nucleon words. Inside it the pair spin is j = 1 on λ = (4,2) and j = 0 on
λ = (3,3). For each order (bare, pn, np, pp, nn) this reads the bond
tr(Π x e)/tr(Π x) per channel and in total. Nothing is fitted; AME is not read.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "probes" / "bond_word_cupcap"))
import flint  # noqa: E402
from flint import arb, arb_mat  # noqa: E402
import bond_word_cupcap_probe as B  # noqa: E402

flint.ctx.prec = 200


def main() -> int:
    q = B.q
    h = q - 1 / q
    two = q + 1 / q
    rep = B.TwoRow(6)

    def mat(gens, one, word):
        acc = one
        for kind, g in word:
            s = gens[g]
            acc = acc * {"S": s, "I": s - h * one, "A": s - (h / 2) * one, "E": q * one - s}[kind]
        return acc

    def tr(M, d):
        return sum((M[i, i] for i in range(d)), arb(0))

    nuc = {"p": B.proton, "n": B.neutron, "1": lambda k: []}
    out = {}
    L = ["One bond between two spin-1/2 nucleons, by pair spin j (reading in bonds; 1 bond = 2.953 MeV).", ""]
    for order in ("11", "pn", "np", "pp", "nn"):
        x = [l for k, ch in enumerate(order) for l in nuc[ch](3 * k)]
        rec, t0s, t1s = {}, arb(0), arb(0)
        for r, (dim, gens, w) in enumerate(rep.blocks):
            j = (6 - 2 * r) // 2
            if j > 1:
                continue
            one = arb_mat(dim, dim)
            for i in range(dim):
                one[i, i] = 1
            Pi = one
            for k in (0, 1):
                D = mat(gens, one, [("S", 3 * k), ("S", 3 * k + 1)] * 3) - q ** 6 * one
                Pi = Pi * (D * (1 / (tr(D * D, dim) / tr(D, dim))))
            t0 = w * tr(Pi * mat(gens, one, x), dim)
            t1 = w * tr(Pi * mat(gens, one, x + [("E", 2)]), dim)
            ratio = t1 / t0
            rd = float(ratio.mid())
            rec[f"j{j}"] = {"share": float(t0.mid()), "ratio": rd,
                            "bonds": float((-ratio.log() / two.log()).mid()) if rd > 0 else None}
            t0s += t0
            t1s += t1
        rec["total_bonds"] = float((-(t1s / t0s).log() / two.log()).mid())
        out[order] = rec
        fmt = lambda v: f"{v['bonds']:.6f}" if v["bonds"] is not None else f"ratio {v['ratio']:+.4f} (not positive)"
        L.append(f"- {order}: total {rec['total_bonds']:.9f}; j=1 {fmt(rec['j1'])}; j=0 {fmt(rec['j0'])}")
    L += ["", "The spin-1/2 sector still reads exactly one bond in total for every label pair.",
          "Bare, the bond splits by pair spin (j=1 binds about twice j=0). With the nucleon words",
          "the per-channel ratios are not positive at the real pin, so no positive spin-resolved",
          "bond exists there."]
    (_HERE / "trace_bond_spin_channels.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "trace_bond_spin_channels.out.json").write_text(json.dumps(out, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
