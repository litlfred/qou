#!/usr/bin/env python3
"""Möbius cells (A <= 4) of the corpus's only pair-level cost outside the bonds:
the Pauli-ladder kinetic symmetry term K(Z,N) = -a_kin (N-Z)^2 / A
(computations/probes/asymmetry_pairing_residual, P1; a_kin = eps_F/3, conditional on the
corpus radius law, an underived step). Read from its witness; nothing fitted; AME not read.
"""
from __future__ import annotations

import json
from fractions import Fraction
from itertools import combinations
from pathlib import Path

_HERE = Path(__file__).resolve().parent
W = _HERE.parent / "probes" / "asymmetry_pairing_residual" / "pauli-ladder.witness.json"


def main() -> int:
    a = float(json.loads(W.read_text())["P1_a_kin_MeV"])
    K = lambda z, n: 0.0 if z + n == 0 else -a * (n - z) ** 2 / (z + n)
    labels = {"p": (1, 0), "n": (0, 1), "pn": (1, 1), "pp": (2, 0), "nn": (0, 2),
              "pnn": (1, 2), "ppn": (2, 1), "ppnn": (2, 2)}
    cells = {}
    for name in labels:
        # Möbius over sub-multisets of labelled sites
        sites = list(name)
        phi = 0.0
        for k in range(len(sites) + 1):
            for T in combinations(range(len(sites)), k):
                z = sum(sites[i] == "p" for i in T); n = len(T) - z
                phi += (-1) ** (len(sites) - k) * K(z, n)
        cells[name] = phi
    L = [f"Pauli-ladder kinetic term, a_kin = {a:.4f} MeV (conditional on the corpus radius law).", ""]
    L += [f"- cell {k:5s} {v:+9.4f} MeV" for k, v in cells.items()]
    L += ["", "Literal target from literal_cells_a4: pair pn −0.73, pp −2.80, nn −2.95; one-site cells 0.",
          "The term is a bulk Fermi-gas cost: it has one-site cells (-a_kin), a pn pair cell of +2 a_kin,",
          "and alternating cells of a_kin*4/3 at ranks 3 and 4: the wrong structure, and an order too large."]
    (_HERE / "pauli_ladder_cells_a4.out.md").write_text("\n".join(L) + "\n")
    (_HERE / "pauli_ladder_cells_a4.out.json").write_text(json.dumps({"a_kin": a, "cells": cells}, indent=1) + "\n")
    print("\n".join(L))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
