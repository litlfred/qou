---
# qou-ff52
$schema: bean/1.0.0
title: "Four ideal tetrahedra for the 5_2 complement: tiling of H^3 under Riley's group"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T07:22:34Z
updated_at: 2026-12-27T07:22:34Z
parent: qou-5vkl
---

The remark of `prop:pre-archimedean-five-two-bloch-class` cites Thurston for the triangulation of the 5₂ complement by four ideal tetrahedra of shapes θ, ε, ε, θ. Issue #20490.

Found by one 2–3 move from the three-tetrahedron gluing `ftGluing`; its edge equations are exactly the two rows of item 3 on that page. Related: qou-yvyd (layered triangulation from the Farey word; its fold is a search result. This item doesn't claim that the two gluings are the same).

Lean: `QOU/Core/FiveTwoFourTetrahedra.lean`, `QOU/Transcendental/MassTheory/FiveTwoFourTetrahedra/{ShapePos,AngleSums,Conditions,Tiling}.lean`; main statement `four_tetrahedra_tile`.

## Done when

- Lean without `sorry`; page and remark changed.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Issue #20490. Proved in Lean, page written, on ref e235f021d1 (patch: project files, round5/four-tetrahedra/ff52.patch). Waits for the second reader.
