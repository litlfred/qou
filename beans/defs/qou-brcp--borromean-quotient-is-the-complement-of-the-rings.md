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
created_at: 2026-12-27T15:58:00Z
updated_at: 2026-12-27T16:20:00Z
---

`prop:borromean-octahedral-tiling` proves the tiling and the faithful representation, and cites Thurston for the homeomorphism of H^3/Gamma with the complement of the rings.

Lean on main has two gluings of eight tetrahedra: `BorromeanGluing.bGluing` (gives H^3/Gamma) and `BorromeanComplement.octGluing` (gives the complement of the closed braid). A program shows that they are not isomorphic. But octGluing has a placement in H^3 with the same group Gamma: the octahedra over the squares with corners 1, i, -1, -i and with the same corners moved by 1+i, with pairings that are words in the meridians.

## Done when

- Lean: octGluing placed in H^3 satisfies Poincare's conditions, its pairings generate Gamma.
- Lean: H^3 -> complement of the closed braid is a quotient map whose fibres are the orbits of Gamma, and the volume is 8G.
- The page states this instead of citing it.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## 2026-12-27T16:20Z: proved and written up, second reader wanted (issue #20865)

Head a4a2eacbbc8e168a98f4f830c631b70651be67ee (branch `brcp-head`, merged into the storage branch `claude/project-thread-g0novz` as 6bdb0c973b77393c7037cfa968a464b7b8eb5059), on top of the figure-eight head 6ff7f5caf5 (#20850).

- Lean: `QOU.Core.BorromeanComplement.borromean_quotient` in `QOU/Transcendental/BorromeanComplement/BorromeanQuotient.lean`, standard axioms only. New modules: `QOU/Core/BorromeanComplement/PlacedGluing.lean` (over the Gaussian integers), `QOU/Transcendental/BorromeanComplement/{PlacedOctahedra,OctahedraConditions,BorromeanQuotient}.lean`. Items 1 to 3 were on main (`closedBraid_hyperbolic`); item 4 is new.
- Pages: `mass-archimedean-realisation/borromean-complement.md` and its proof. Changed: `borromean-octahedral-tiling`, `volume-conjecture-figure-eight-borromean`, `s4-s3-half-symmetric-projection`, `gravity-spectral-prefactor-proof`, `hyperbolic-knot-positive-volume-via-reeb` (it called this complement the Gieseking-Meyerhoff manifold, which is wrong).
- Steps 1 and 2 of the page are not the Lean proof. Step 1 reads the braid word off the three rhombi. Step 2 cuts S^3 along eight hexagons. Please check these two, and the tables in step 4.
