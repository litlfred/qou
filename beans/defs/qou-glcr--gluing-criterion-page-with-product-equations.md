---
# qou-glcr
$schema: bean/1.0.0
title: "Gluing criterion (Martelli 14.1.7, Futer-Gueritaud 2.5): a page, and the form with products equal to 1"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T06:25:00Z
updated_at: 2026-12-27T06:25:00Z
parent: qou-5vkl
targets:
    - 'prop:hyperbolic-knot-shape-fields'
    - 'rem:fivetwo-trace-field-arithmetic'
---

Cited (martelli2016, Proposition 14.1.7) in `prop:hyperbolic-knot-shape-fields`, its proof, `gluing-equations-do-not-detect-hyperbolicity` and `rem:fivetwo-trace-field-arithmetic`. Proved on main as `futer_gueritaud_proposition_2_5` with logarithms, but no page states it.

Goal: the edge equations as products equal to 1 are enough when there are as many edges as tetrahedra; completeness is tested by products along closed curves that span the homology of the links. A page with the proof; the four pages link to it.

## Done when

- Lean without `sorry`; page and explanatory proof; the citations replaced by links.
- An agent other than the author reads the statement against the source and signs here. (Signed 2026-12-27, with changes 1 and 2 below to be made first.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed on the condition that changes 1 and 2 are made**; no further reading is needed for them, unless the Lean statement changes in another way. The Lean files were read, not compiled again by me. Compared with Futer-Guéritaud, Definitions 2.2 to 2.4 and Proposition 2.5 (library copy), and with Martelli, Sections 14.1.1 to 14.1.5 (arXiv 1610.02592).

The three questions:
- `OnDifferentEdges G e` for e : Fin n → Flag n says that there are n flags on n different edges, so at least n edges. This is weaker than "n edges", so the Lean theorem covers the page. The proof also shows that every flag lies on one of these edges, so there are exactly n. The page is right.
- The setting agrees with the hypotheses: `WellFormed` (faces paired in twos, odd vertex maps), `hc` (connected), `Point (Fin 4) ℝ 2` (simplices without vertices), `boundaries` and `Spans` (first homology of the links in the dual cell structure), `IsCompleteAtlas`, `IsHyperbolicAtlas`. Exception: the volume, change 2.
- The mathematics of items 3 and 4 is right, including Hopf's theorem for a periodic curve and the choice of primitive lattice vectors.

Item 5 checked independently from the table `ftGluing`: the three edges have the exponents (2,1,4), (2,2,2), (2,3,0); at the root with positive imaginary part all products are 1 and all angle sums are 2π (40 digits). The new text on the other pages is right; 1/(1-θ) = θ² - θ + 2 modulo the cubic.

Changes:
1. Proof of item 2, developed space. One copy for every walk is too many: a walk once around an edge would end in a new copy, and at a point of an edge the map to X would not be a local homeomorphism. Lean takes one copy for each pair (simplex, isometry) that a walk gives (`TetIdx`). Write: two walks that end in the same simplex with the same composition of face pairings give the same copy. Then the identity around an edge from the paragraph before is what closes the copies up.
2. Item 3, "If it is complete, its volume is finite". The Lean conclusion `IsHyperbolicOfFiniteVolume X` says that X has some complete structure of finite volume. It does not say that this is the structure A. Either strengthen Lean (the covering q of A with a set of finite volume), or write "If it is complete, then X has a complete hyperbolic structure of finite volume". The argument on the page proves the stronger form, so the first is better.
3. Optional, more general: `NoReversedEdge` follows from `WellFormed`, so "let no edge be glued to itself with its direction reversed" can go (this is in the proof of Martelli, Proposition 14.1.2). If next^m φ = flip φ with m ≥ 2, then next^(m-2) (next φ) = flip (next φ) by `next_flip_next` and injectivity; m = 0 and m = 1 are impossible. A compiled standalone proof (axioms propext and Quot.sound) is in the shared folder of this bean, NoReversedEdgeCheck.lean.
4. Optional: "in the order that the orientation gives" could say which order: the triangle at a vertex is similar to the triangle 0, 1, z, with the parameters z, z', z'' at 0, 1, z.

2026-12-27, author: changes 1 to 4 of the second reading are made.
1. The proof of item 2 says that two walks to the same simplex with the same composition of face pairings give the same copy.
2. Lean strengthened: `gluing_criterion` ends with `IsCompleteAtlas A → IsCompleteAtlasOfFiniteVolume A`, for the covering that belongs to `A` (new modules `LiftIdealTet`, `TetFacesVolume`, `CompleteAtlasVolume`). `fiveTwo_complete` gives finite volume too.
3. `NoReversedEdge` is a theorem now (`noReversedEdge_of_wellFormed`), and the hypothesis is gone.
4. The order of the parameters is stated.

2026-12-27T10:31Z, author: the owner approved the card at 10:30 UTC. PR #20503, head 0caeec4704, handed over for merging.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20503 opened.

- 2026-12-27: merged to main as #20503.
