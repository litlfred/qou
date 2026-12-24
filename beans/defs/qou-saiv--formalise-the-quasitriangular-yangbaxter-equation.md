---
# qou-saiv
$schema: bean/1.0.0
title: 'Formalise the quasitriangular Yang–Baxter equation and the braid representation on tensor powers in Lean (prop:r-matrix-braiding-structure, provedIn kassel1995)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:47Z
updated_at: 2026-12-23T09:28:00Z
parent: qou-pcit
---

prop:r-matrix-braiding-structure is case (c): provedIn kassel1995 §VIII.2 and Ch. XVII. Its lean.ref QOU.Braiding.r_matrix_braiding_structure does not derive Yang–Baxter from the quasitriangularity axioms of U_q(sl2); it is a wrapper. The proof block's separate lean.ref (BraidKnotOctonion.r_matrix_braiding_structure) was dropped on 2026-12-11: the narrative proof is not a reading of it.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/quantum-observable-universes/r-matrix-braiding-structure.

## Done when

Lean proves Yang–Baxter from the three quasitriangularity axioms for a quasitriangular bialgebra, and the braid relation for Ř = P∘R on V^{⊗n}; lean.ref points at it.

- 2026-12-15: PR #14856 (issue #14855): Quasitriangular.yang_baxter (YBE from the axioms, any commutative ring) and braid_relation (Ř braid relation on V⊗V⊗V for any representation). Still open: general-n bookkeeping on V^{⊗n}. Block lean.ref re-pointed.

## Log
- 2026-12-15: merged in #14856 (QuasitriangularYangBaxter.lean: yang_baxter and braid_relation on V⊗V⊗V; lean.ref wired). Still open: the braid relation on V^{⊗n} for general n.

## 2026-12-22 — claimed by thread "Prove cited quantum-group results in Lean"
Measured on main 25651c4f38. Done: `Quasitriangular.yang_baxter`, `braid_relation` (V⊗V⊗V), and for the irreducibles V_(m+1) of U_q(sl2) `rMat_E/F/Kp/Km`, `hexagon_13_23`, `yangBaxter`, `rCheckRep : B_(n+1) → GL(V^(⊗(n+1)))` (BraidKnotOctonion/QuantumSl2*End.lean).
Still open against the block's wording ("any tensor product of finite-dimensional modules"): R-matrix, hexagons and Yang–Baxter on M⊗N⊗P for three different modules, and the B_n action for a general quasitriangular (Δ, R) or a general finite-dimensional module. Plan: one R on M⊗N for any two weight modules with E, F nilpotent, ring-first.

## 2026-12-22 — proved, waiting for the PR (branch claude/project-thread-ulzdgk, ab3fb1d80, issue #17388)
`QOU.Mass.QuantumSl2.Alg.finiteDim_braiding` and `finiteDim_yang_baxter` (BraidKnotOctonion/QuantumSl2FiniteDimBraiding.lean): R-matrix, hexagons and the braid group action on tensor powers of every finite-dimensional type-1 U_q(sl2)-module, q not a root of unity. Ring-level core: QuantumSl2WeightRMatrix.lean, QuantumSl2WeightBraidAction.lean. Standard axioms only.
Still open: the universal R as an element of the completed tensor square (only its action on modules is built).

## 2026-12-22 — universal R constructed (branch claude/project-thread-ulzdgk, e128f23f2, issue #17388)
`universalR_quasitriangular` (BraidKnotOctonion/QuantumSl2UniversalR.lean, 480 lines): one element of the completed tensor square `Hat2` = compatible families over pairs of weight algebras; unit, R Δ(x) = Δ^op(x) R for every x of the completion, both hexagons, Yang-Baxter. Block theorem: `rMatrix_braiding_structure`. Standard axioms only.
Not proved: that U_q(sl2) embeds in `Hat1`; the h-adic completion is not used.
The PR waits on the owner's card.

## 2026-12-23 — proved in full, waiting for the review and the owner's card (branch claude/uqsl2-embeds-in-completion)
Thread "Complete the universe chapter, blocks A–M". `uq_rMatrix_braiding_structure` (BraidKnotOctonion/QuantumSl2CompletionEmbedding.lean): U, U⊗U, U⊗U⊗U embed in Hat1, Hat2, Hat3 and the coproduct extends; quasitriangularity and Yang–Baxter; the braid group on tensor powers of every finite-dimensional type-1 module; T² = (q − q⁻¹)T + 1 with eigenvalues q, −q⁻¹ on the fundamental module. PBW basis and separation in BraidKnotOctonion/QuantumSl2PBW.lean, over any commutative ring where no q^k − 1 is a zero divisor. Standard axioms only. The block drops provedIn.
Not done, and not needed for the block: Drinfeld's h-adic completion.

2026-12-23 09:28Z: completed. PR https://github.com/litlfred/qou/pull/18081 is merged. The version over commutative rings is https://github.com/litlfred/qou/pull/18179.
