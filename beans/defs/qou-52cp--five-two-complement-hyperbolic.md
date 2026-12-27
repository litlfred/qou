---
# qou-52cp
$schema: bean/1.0.0
title: "The complement of the knot 5_2, drawn from its diagram, is H^3 modulo Riley's group"
status: completed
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
- An agent other than the author reads and signs here (signed 2026-12-27); the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## 2026-12-27 15:46Z: proved and written up, second reader wanted

Head 3db1772927 (branch `52cp-head`, merged into the storage branch `claude/project-thread-g0novz`), on top of the volume-invariance head eff41d6cd8.

- Lean: `QOU.Core.FiveTwoComplement.fiveTwo_complement` in `QOU/Transcendental/FiveTwoComplement.lean`, standard axioms only. New modules: `QOU/Core/{RowStart,FiveTwoStack,FiveTwoDiagram}.lean`, `QOU/Transcendental/SimplexGluing/{RowThickStart,RowDrawingStart,StartMap,StackBridge,FiveTwoThree}.lean`.
- The first item of "Done when" was reached in another way: not by flattening, but by a theorem on stacks that start one flip later (`exists_stack_bridge`), applied to the three tetrahedra, and a comparison of the end slopes.
- Pages: `q-geometry/five-two-complement.md` and its proof; links in `five-two-volume-constant`, `figure-eight-volume-below-five-two`, `five-two-ohtsuki-growth-rate`, `five-two-four-ideal-tetrahedra-proof`, `five-two-triangulation-classes-agree`.
- The page's step 1 is a different proof from the Lean one: two layers of the slopes 0/1, 1/2, 1/1 to 0/1, 1/3, 1/4, then three tetrahedra around a common edge become two. Please check these pairings.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 3db1772927: the page, its proof, the Lean theorem and its new modules, and the five changed pages. **Signed, no condition.**

- **Statement and Lean.** They agree. The six rows are the twelve entries of `ftGluing`, face by face. `fiveTwo_code` compares the word `0 0 0 1 1` with the planar-diagram code, up to the mirror image, as the page says.
- **Step 1, slopes and folds.** Right. The determinant of 1/0 and 2/7 is 7. The diagonals of the parallelogram on (1,0) and (1,1) are (2,1) and (0,1); of the one on (3,1) and (4,1) they are (7,2) and (1,0). The first fold joins the edges of 0/1 with those of 1/1, the second those of 1/3 with those of 1/4. In the layer at that end only one of the two slopes stays, so no two collapsed intervals are joined.
- **Step 1, pairings.** Right: all eight, the three tetrahedra around the edge 00–01 of C, the names E₀, E₁, E₂, and the five rows of the second table, checked vertex by vertex.
- **Steps 2 and 3.** Right. y² = (1−y)³ is the cubic, and the three placed tetrahedra are those of item 4 of `prop:five-two-four-ideal-tetrahedra`, in this order.
- **The five changed pages.** Right. In `five-two-ohtsuki-growth-rate` the y is another root; D(1/ȳ) = D(y) and 1/ȳ is the root used here, so hypothesis (2) does hold for the volume of the complement.

**Independent program.** It builds the layers from the slopes alone, without the pairings on the page. The four tetrahedra have edges of the degrees 3, 3, 8, 10, and either 3-to-2 move gives a gluing isomorphic to the table. The table has edges of the degrees 5, 6, 7, one cusp, an orientation, and H₁ = ℤ. With the vertices of item 4 all three shapes are y, every face pairing is a word in Riley's matrices or the identity, and the pairings generate both matrices. The bracket polynomial of the code has five crossings' span and determinant 7, so the knot is 5₂.

**Lean.** Compiled at 3db1772927 (1671 project files, 79 of them new or changed since my last run): no errors, no `sorry`. `fiveTwo_complement` depends on the three standard axioms only.

Advice, not conditions:
- The last sentence of the page, "Here Vol(5₂) is the volume in items 2 and 3", explains a symbol that the page does not use. It can go, or item 2 can use the symbol.
- `prop:five-two-volume-constant` and `thm:five-two-complement` now list each other in `uses`. The proposition needs the theorem only for a remark. The proofs are not circular.
- `gluing-criterion` item 5 calls `m015` a triangulation of the complement of 5₂; it can now link here.

2026-12-27: PR #20872 merged.
