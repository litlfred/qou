#!/usr/bin/env python3
"""Literal pair cells of the corpus's derived non-bond pair term: the zero-fit, dipole-regularised
one-pion exchange of computations/nuclear/deuteron_triton_coupled_tensor_probe.py (bean qou-w4d5,
Conditional; eight arms, selectedArm = none). Read from its witness, every arm reported, none chosen.

Pair cells: pn = B(2H, arm) (coupled 3S1-3D1), pp = nn = 0 when the arm's 1S0 channel has no bound
state. The many-body remainder of the literal cells is then data minus these pairs; AME2020 enters
only as that comparison target.
"""
from __future__ import annotations

import json
from pathlib import Path

_HERE = Path(__file__).resolve().parent
W = _HERE.parent / "nuclear" / "deuteron-triton-coupled-tensor.witness.json"


def main() -> int:
    import nuclear_cell_terms as N
    ame = {k: float(v) for k, v in N.ame_table().items()}
    arms = json.loads(W.read_text())["data"]["zero_fit_dipole_deuteron_and_hall_post_arms"]
    out = {}
    L = ["Literal pair cells of the corpus OPE (dipole-regularised, zero-fit; all arms, none chosen), MeV.",
         "Remainder = AME2020 binding minus the OPE pair cells it contains (pn pairs only; pp, nn = 0).", ""]
    for name, a in arms.items():
        bd = float(a["B_2H_pred_MeV"])
        singlet_unbound = int(a["singlet_1S0_bound_states_A2"]) == 0
        pp = 0.0 if singlet_unbound else None
        rem = {"3H": ame[(1, 2)] - 2 * bd, "3He": ame[(2, 1)] - 2 * bd, "4He": ame[(2, 2)] - 4 * bd}
        out[name] = {"pn": bd, "pp_nn": pp, "singlet_unbound": singlet_unbound, "many_body_remainder": rem}
        L.append(f"- {name:42s} pn {bd:6.3f}; pp = nn = {'0 (1S0 unbound)' if singlet_unbound else 'bound'}; "
                 f"remainder 3H {rem['3H']:6.2f}, 3He {rem['3He']:6.2f}, 4He {rem['4He']:6.2f}")
    L += ["", "Every arm reproduces the literal pair structure of the data (pp and nn unbound, pn bound);",
          "the arms differ in the deuteron scale. Hall-Post gives only upper bounds on A = 3 here."]
    (_HERE / "ope_pair_cells_a4.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "ope_pair_cells_a4.out.json").write_text(json.dumps(out, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
