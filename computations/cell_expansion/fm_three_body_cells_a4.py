#!/usr/bin/env python3
"""Literal three- and four-body cells of the corpus Fujita-Miyazawa 2pi-exchange 3N force
(computations/nuclear/fujita_miyazawa_3n_and_bbn_qvalues_probe.py, bean qou-w7a1, Conditional,
zero-fit, selected = none). Read from its witness; every arm reported, none chosen.

W_3N(K3) is the 3N energy of the triangle (A = 3) and W_3N(K4) that of the tetrahedron (A = 4, four
triples). Literal cells: triangle = W(K3); tetrahedron = W(K4) - 4 W(K3). The target is the literal
remainder after one-pion-exchange pairs (ope_pair_cells_a4.py): AME2020 enters only there.
"""
from __future__ import annotations

import json
from pathlib import Path

_HERE = Path(__file__).resolve().parent
W = _HERE.parent / "nuclear" / "fujita-miyazawa-3n-and-bbn-qvalues.witness.json"


def main() -> int:
    d = json.loads(W.read_text())["data"]
    base = float(d["qou_zero_fit_fujita_miyazawa_constants"]["B_4He_unspliced_simplicial_MeV"])
    lit = json.loads((_HERE / "literal_cells_a4.out.json").read_text())["data"]
    out = {"B_4He_base_production": base, "arms": {}}
    L = ["Fujita-Miyazawa 3N force: literal cells (MeV), all arms, none chosen.",
         f"Literal data cells for comparison: triangle pnn {lit['pnn']:.3f}, ppn {lit['ppn']:.3f}; "
         f"tetrahedron {lit['ppnn']:.3f}.", ""]
    for name, a in d["zero_fit_fujita_miyazawa_and_bbn_arms"].items():
        k3, k4 = float(a["W_3N_K3_MeV"]), float(a["W_3N_K4_MeV"])
        tri, tet = k3, k4 - 4 * k3
        out["arms"][name] = {"triangle": tri, "tetrahedron": tet,
                             "share_of_pnn_triangle": tri / lit["pnn"], "share_of_ppn_triangle": tri / lit["ppn"]}
        L.append(f"- {name:44s} triangle {tri:6.3f} ({100 * tri / lit['pnn']:4.1f} % of pnn, "
                 f"{100 * tri / lit['ppn']:4.1f} % of ppn); tetrahedron {tet:+7.3f}")
    L += ["", f"The probe's 4He 'closure' adds W(K4) to production's 4He ({base:.3f} MeV), whose face and",
          "tetrahedron cells are production weights, not derived cells (sections 5-7)."]
    (_HERE / "fm_three_body_cells_a4.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "fm_three_body_cells_a4.out.json").write_text(json.dumps(out, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
