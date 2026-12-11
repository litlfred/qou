#!/usr/bin/env python3
"""Literal Möbius cells for A <= 4: measured bindings vs the exact cup–cap trace.

def:cell-term applied literally: O(T) is the binding of the isolated
sub-nucleus T. For the data, O = AME2020 binding, with O(pp) = O(nn) = 0
(no bound system). For the trace, O(T) is the P1 trace of T; one bond reads
exactly one bond for every label pair (trace_single_bond_labels.py), so the
trace's pp and nn pair cells equal its pn cell, and the trace cells of
trace_cells_a4.py are already literal. Production's Coulomb (exactly two-body,
c = q0^2) is subtracted from every pp pair of the trace so both sides carry
Coulomb. AME2020 values are comparison targets only; nothing is fitted.

Cells are typed by charge content: pair pn/pp/nn, triangle ppn (3He) /
pnn (3H), tetrahedron ppnn (4He).
"""
from __future__ import annotations

import json
from pathlib import Path

_HERE = Path(__file__).resolve().parent


def main() -> int:
    import nuclear_cell_terms as N
    ame = {k: float(v) for k, v in N.ame_table().items()}
    B = lambda z, n: ame.get((z, n), 0.0)   # unbound pp, nn -> 0
    # literal data cells (composition Möbius)
    d = {}
    d["pn"] = B(1, 1); d["pp"] = B(2, 0); d["nn"] = B(0, 2)
    d["pnn"] = B(1, 2) - d["pn"] * 2 - d["nn"]
    d["ppn"] = B(2, 1) - d["pn"] * 2 - d["pp"]
    d["ppnn"] = B(2, 2) - 4 * d["pn"] - d["pp"] - d["nn"] - 2 * d["pnn"] - 2 * d["ppn"]

    a4 = json.loads((_HERE / "trace_cells_a4.out.json").read_text())
    nuc = (_HERE / "nuclear_cell_terms.out.md").read_text()
    import re
    coul_pp = float(re.search(r"### Z=2 N=2 .*Coulomb = (\S+) MeV", nuc).group(1))  # one pp pair, two-body
    out = {"data": d, "coulomb_pp_pair": coul_pp, "trace": {}, "missing": {}}
    mult = {"pn": 4, "pp": 1, "nn": 1, "pnn": 2, "ppn": 2, "ppnn": 1}   # cells inside 4He
    L = ["Literal Möbius cells, A <= 4 (MeV). Data: AME2020 with B(pp) = B(nn) = 0.",
         f"Trace: exact P1 cup–cap trace, pp pair minus production Coulomb {coul_pp:.4f}.", ""]
    for var in ("over", "under"):
        t = {"pn": a4["b2"], "nn": a4["b2"], "pp": a4["b2"] - coul_pp,
             "pnn": a4[var]["b3_3H"], "ppn": a4[var]["b3_3He"] - 0.0, "ppnn": a4[var]["b4_4He"]}
        m = {k: d[k] - t[k] for k in d}
        out["trace"][var], out["missing"][var] = t, m
        by_rank = {2: sum(mult[k] * m[k] for k in ("pn", "pp", "nn")),
                   3: sum(mult[k] * m[k] for k in ("pnn", "ppn")), 4: m["ppnn"]}
        out["missing"][var + "_4He_by_rank"] = by_rank
        L.append(f"{var}: cell (data / trace / missing)")
        for k in ("pn", "pp", "nn", "pnn", "ppn", "ppnn"):
            L.append(f"- {k:5s} {d[k]:8.4f} / {t[k]:8.4f} / {m[k]:+8.4f}")
        L.append(f"- 4He missing by rank: pairs {by_rank[2]:+.3f}, triangles {by_rank[3]:+.3f}, "
                 f"tetrahedron {by_rank[4]:+.3f}; total {sum(by_rank.values()):+.3f}")
        L.append("")
    (_HERE / "literal_cells_a4.out.md").write_text("\n".join(L))
    (_HERE / "literal_cells_a4.out.json").write_text(json.dumps(out, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
