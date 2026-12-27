---
# qou-52cp
$schema: bean/1.0.0
title: "The complement of the knot 5_2, drawn from its diagram, is H^3 modulo Riley's group"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T15:21:00Z
updated_at: 2026-12-27T15:46:00Z
---

`prop:five-two-volume-constant` cites Thurston, Mostow and Neumann-Zagier for: Riley's group is the holonomy of the complete hyperbolic structure on S^3 minus 5_2, so its covolume is the volume of the knot.

The collapse of the diagram `0 0 0 1 1` has five tetrahedra, and two of them share an edge of degree 2. Without them the gluing is `RileyIdealTriangulations.ftGluing`, the three tetrahedra behind the hyperbolic structure (checked by a program).

## Done when

- A general theorem: a double letter at the start of a 2-bridge word can be flattened, so the start of the stack is folded one flip later.
- One Lean theorem for 5_2: homeomorphism of the complement of the drawn knot to the three glued tetrahedra, complete hyperbolic structure, volume.
- A page, and links instead of the citations.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## 2026-12-27 15:46Z: proved and written up, second reader wanted

Head 3db1772927 (branch `52cp-head`, merged into the storage branch `claude/project-thread-g0novz`), on top of the volume-invariance head eff41d6cd8.

- Lean: `QOU.Core.FiveTwoComplement.fiveTwo_complement` in `QOU/Transcendental/FiveTwoComplement.lean`, standard axioms only. New modules: `QOU/Core/{RowStart,FiveTwoStack,FiveTwoDiagram}.lean`, `QOU/Transcendental/SimplexGluing/{RowThickStart,RowDrawingStart,StartMap,StackBridge,FiveTwoThree}.lean`.
- The first item of "Done when" was reached in another way: not by flattening, but by a theorem on stacks that start one flip later (`exists_stack_bridge`), applied to the three tetrahedra, and a comparison of the end slopes.
- Pages: `q-geometry/five-two-complement.md` and its proof; links in `five-two-volume-constant`, `figure-eight-volume-below-five-two`, `five-two-ohtsuki-growth-rate`, `five-two-four-ideal-tetrahedra-proof`, `five-two-triangulation-classes-agree`.
- The page's step 1 is a different proof from the Lean one: two layers of the slopes 0/1, 1/2, 1/1 to 0/1, 1/3, 1/4, then three tetrahedra around a common edge become two. Please check these pairings.
