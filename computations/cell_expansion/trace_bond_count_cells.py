#!/usr/bin/env python3
# polynomial_q_not_applicable: pure combinatorics (bond counts); the energy unit E0 ln[2]_q is quoted, not used.
"""Leading-order cup–cap trace cell terms on every FCC shape (owner tap 2026-12-11 16:27Z,
"Derive it from the trace").

Corpus facts used (PR 13472, computations/probes/cupcap_cycle_term/): under port rule P1 (each quark
strand carries at most one bond, so a nucleon carries at most three) a routing whose strand graph is
a matching reads exactly (number of bonds) · ln[2]_q on bare cells, for every strand choice and either
transport; nucleon cells dress this by at most a few per cent (K3: 0.004–0.031 ln[2]_q per triangle;
⁴He: 6 ln[2] bare, 5.90–5.99 dressed).

Premise (stated, not derived here): the ground state takes a routing with the most bonds, so the
leading-order trace observable on a cluster S is E0 ln[2]_q · ν3(S), where ν3(S) is the largest number
of nearest-neighbour bonds inside S with every nucleon in at most three of them. ν3 depends only on the
shape: it is charge-blind. Its Möbius cell terms (QOU.Core.CellExpansion) are computed exactly, in
units of one bond, for all 1,368 connected FCC shapes with at most six sites.
"""
from __future__ import annotations

import json
import sys
from collections import Counter
from itertools import combinations
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
from fcc_shapes import adj, is_clique, lattice_animals  # noqa: E402
from mobius_cells import CellExpansion  # noqa: E402


def nu3(pts) -> int:
    pts = list(pts)
    edges = [(i, j) for i in range(len(pts)) for j in range(i + 1, len(pts)) if adj(pts[i], pts[j])]
    best = 0
    # largest edge subset with max degree <= 3 (shapes have at most 12 edges)
    for k in range(len(edges), -1, -1):
        if k <= best:
            break
        for sub in combinations(edges, k):
            deg = Counter()
            for u, v in sub:
                deg[u] += 1; deg[v] += 1
            if max(deg.values(), default=0) <= 3:
                return k
    return best


def main() -> int:
    animals = lattice_animals(6)
    lines = ["Leading-order trace cell terms, in units of one bond (E0 ln[2]_q = 2.953 MeV).", ""]
    summary = {}
    octa = None
    for size, shapes in animals.items():
        vals = Counter()
        nonzero = 0
        for shape in shapes:
            pts = [p for p, _ in shape]
            ce = CellExpansion(lambda S, pts=pts: nu3([pts[i] for i in S]))
            v = ce.phi(frozenset(range(len(pts))))
            vals[v] += 1
            if v != 0:
                nonzero += 1
            if size == 6 and not is_clique(pts):
                # the octahedron: six sites, every site adjacent to four others
                d = [sum(adj(p, q) for q in pts if q != p) for p in pts]
                if all(x == 4 for x in d):
                    octa = (v, nu3(pts), sum(d) // 2)
        summary[size] = {"shapes": len(shapes), "nonzero": nonzero, "values": dict(sorted(vals.items()))}
        lines.append(f"- size {size}: {len(shapes)} shapes, {nonzero} with a nonzero cell; values (bonds: count) "
                     f"{dict(sorted(vals.items()))}")
    if octa:
        lines += ["", f"Octahedron: cell term {octa[0]} bonds; nu3 = {octa[1]} of its {octa[2]} edges."]
    (_HERE / "trace_bond_count_cells.out.md").write_text("\n".join(lines) + "\n")
    (_HERE / "trace_bond_count_cells.out.json").write_text(json.dumps({"summary": summary, "octahedron": octa}, indent=1))
    print("\n".join(lines))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
