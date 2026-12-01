# R-TL G-assoc (route (a)): pre-registration

Lead: *"G-assoc: start route (a), multi-session is fine; push small commits, PR early."* The goal is that
`TLDiagram.comp` lands in `TLDiagram` (G-planar) and is associative with loop counts adding (G-assoc), for ALL
sizes. Today these are `decide` checks for sizes ≤ 3 or ≤ 4 (`RTL.diag_assoc_small`, `comp_closed_small`).

Library file: `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/RTL/Assoc.lean`. It is kept separate from
`Diagrams.lean` because F16 is moving their `pairsGo` lemmas into `Diagrams.lean`. It builds on F16's lemmas.

## Layers

- **L1 matching.** For a balanced word, `partner` is a fixed-point-free involution of `[0, length)` that swaps the
  ends of each arc of `pairs w`.
- **L1b non-crossing.** No two arcs (a, b), (c, d) of `pairs w` satisfy a < c < b < d (the stack discipline).
  Conversely, an involution that is fixed-point-free and non-crossing determines a balanced word by
  `decide (p < partner p)`, and `pairs` of that word recovers it.
- **L2 gluing.**
  - The walk in `compRaw` alternates `P1` and `P2` between distinct middle points, so with fuel 2m + 2 it reaches
    an outer point.
  - The endpoint map on outer points is a fixed-point-free involution.
  - The closed components of middle points are the cycles counted by `countLoops`.
- **L3 planarity.** The endpoint involution of the glued picture is non-crossing in the boundary order of the
  composite, so `comp` is `some`. This is the main combinatorial step: a crossing in the composite would force a
  crossing in d₁ or d₂.
- **L4 associativity.** For d₁, d₂, d₃, both bracketings give the endpoint involution of the 4-layer gluing.
  Their loop counts both equal the number of closed components of the 4-layer gluing, so they add.

## Decision rule

Each layer is merged as it is proved, sorry-free. A layer that turns out much harder than planned is reported to
the lead with its exact obstruction and is not papered over. The small-size `decide` checks stay as regression
tests.
