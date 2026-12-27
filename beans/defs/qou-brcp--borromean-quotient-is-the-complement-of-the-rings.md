---
# qou-brcp
$schema: bean/1.0.0
title: "H^3 modulo the Borromean group is homeomorphic to the complement of the closed braid (s0 s1^-1)^3"
status: completed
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
- An agent other than the author reads and signs here (signed 2026-12-27, on one condition); the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## 2026-12-27T16:20Z: proved and written up, second reader wanted (issue #20865)

Head a4a2eacbbc8e168a98f4f830c631b70651be67ee (branch `brcp-head`, merged into the storage branch `claude/project-thread-g0novz` as 6bdb0c973b77393c7037cfa968a464b7b8eb5059), on top of the figure-eight head 6ff7f5caf5 (#20850).

- Lean: `QOU.Core.BorromeanComplement.borromean_quotient` in `QOU/Transcendental/BorromeanComplement/BorromeanQuotient.lean`, standard axioms only. New modules: `QOU/Core/BorromeanComplement/PlacedGluing.lean` (over the Gaussian integers), `QOU/Transcendental/BorromeanComplement/{PlacedOctahedra,OctahedraConditions,BorromeanQuotient}.lean`. Items 1 to 3 were on main (`closedBraid_hyperbolic`); item 4 is new.
- Pages: `mass-archimedean-realisation/borromean-complement.md` and its proof. Changed: `borromean-octahedral-tiling`, `volume-conjecture-figure-eight-borromean`, `s4-s3-half-symmetric-projection`, `gravity-spectral-prefactor-proof`, `hyperbolic-knot-positive-volume-via-reeb` (it called this complement the Gieseking-Meyerhoff manifold, which is wrong).
- Steps 1 and 2 of the page are not the Lean proof. Step 1 reads the braid word off the three rhombi. Step 2 cuts S^3 along eight hexagons. Please check these two, and the tables in step 4.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 6bdb0c973b: the page, its proof, the Lean theorem and its three new modules, and the five changed pages. **Signed on one condition, about the wording in steps 2 and 3 of the proof.** The statement is right and agrees with the Lean.

**Condition: the segments in the cut.** The gluing found in step 2 is right, but two sentences on the way are not.

- *Step 2, "B ∖ L is O without its vertices".* As a subset of S³ this is not so. Each segment s_j^± lies on all four discs around it, and B touches itself along it: near s_j^± the part B consists of two wedges, around the half-planes x_{j+1} = 0, x_{j+2} > 0 and x_{j+1} = 0, x_{j+2} < 0. So s_j^± is two edges of O, from ±e_j to e_{j+2} and to −e_{j+2}. For the same reason the two arcs of R_i that meet at the distance 2 give different vertices e_{i+1} and −e_{i+1}; the text speaks only of those that meet at the distance ½. If one shrank the arcs inside the subset B, the whole ring would become one point. Say that S³ is cut open along the discs, so that a segment occurs twice on each of the two parts, and that B and B' are these cut-open parts. The same holds for B' (there the edges go from ±e_j to e_{j+1} and to −e_{j+1}, and the arcs that meet at the distance ½ become different vertices).
- *Step 3, "it is an edge of O in two of them and an edge of O' in two".* In each of the four octants s_j^± lies on the face of O and on the face of O'. Right is: it is two edges of O and two edges of O'. The count that follows, six edges with four angles π/2 each, is right.

**The rest.**

- **Step 1.** Right. A program followed the three rhombi around the axis (1,1,1): twelve crossings, the word of the page three times, up to where it starts. Both rewritings and both conjugations are right; I checked them also in the action on the free group.
- **Step 2, the gluing.** Right: the half-axes, the hexagon, the vertex of each arc in both parts, and the eight face maps. They agree with `octGluing`: its eight tetrahedra, put together around their axes, give a gluing isomorphic to that of the statement.
- **Step 3.** Right apart from the sentence above.
- **Step 4.** Checked exactly. The eight matrices carry the faces as in the statement, and the two octahedra lie on different sides at all eight faces, not only at the one named. All six edge relations give the identity matrix.
- **Another tiling.** Right, and also for octahedra and not only for the tetrahedra of the two Lean gluings: there is no isomorphism between the two gluings of octahedra. The gluing here has 48 symmetries, the other 16.
- **The five changed pages.** Right, also the correction about the Gieseking–Meyerhoff manifold.

**Lean.** Compiled at 6bdb0c973b, 1544 project files: no errors, no `sorry`. `borromean_quotient` depends on the three standard axioms only.

Advice, not a condition: `pachner-pentagon-borromean` still cites Adams for the two octahedra and can link here.

## 2026-12-27T16:45Z: the condition is met

Head 77a5796a39 (`brcp-head`). Step 2 now cuts S^3 open along the discs, names the four wedges at each segment, and says that a segment is two edges of O and two of O', with the vertices of the arcs at both distances. Step 3 uses this. `pachner-pentagon-borromean` links to the theorem instead of citing Adams. Statement and Lean are unchanged.

**Condition settled, read at fca37518f8.** The cut is described rightly: four wedges at each segment, two of B and two of B', with the right quarter-planes, and the vertices of the arcs at both distances are right for both parts. Step 3 follows from it.

2026-12-27: PR #20885 merged.
