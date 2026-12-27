---
# qou-brcp
$schema: bean/1.0.0
title: "H^3 modulo the Borromean group is homeomorphic to the complement of the closed braid (s0 s1^-1)^3"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T16:15:00Z
updated_at: 2026-12-27T16:15:00Z
---

`prop:borromean-octahedral-tiling` proves the tiling and the faithful representation, and cites Thurston for the homeomorphism of H^3/Gamma with the complement of the rings.

Lean on main has two gluings of eight tetrahedra: `BorromeanGluing.bGluing` (gives H^3/Gamma) and `BorromeanComplement.octGluing` (gives the complement of the closed braid). A program shows that they are not isomorphic. But octGluing has a placement in H^3 with the same group Gamma: the octahedra over the squares with corners 1, i, -1, -i and with the same corners moved by 1+i, with pairings that are words in the meridians.

## Done when

- Lean: octGluing placed in H^3 satisfies Poincare's conditions, its pairings generate Gamma.
- Lean: H^3 -> complement of the closed braid is a quotient map whose fibres are the orbits of Gamma, and the volume is 8G.
- The page states this instead of citing it.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.
