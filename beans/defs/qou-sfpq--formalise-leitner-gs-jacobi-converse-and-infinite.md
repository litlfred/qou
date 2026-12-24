---
# qou-sfpq
$schema: bean/1.0.0
title: Formalise Leitner GS Jacobi converse and infinite-basis PBW
status: completed
type: task
priority: normal
created_at: 2026-12-12T02:44:18Z
updated_at: 2026-12-22T18:35:37Z
parent: qou-1o8n
---

PR 13708 narrowed jacobi-gs, pbw, pbw-corollary to finite basis (>=2) and the Jacobi=>GS direction. Open: converse (thesis proof gap, erratum E3.7) and infinite basis. Lean: LiePBW.lean prop_3_2_1_of_jacobi, cor_3_2_2_pbw.


## 2026-12-22, backlog lane 2 (evening)

Claimed 2026-12-22 (thread Work the backlog, lane 2 of 3 (evening)).


## 2026-12-22, backlog lane 2 (evening)

Proved on branch lane2-markov-weights (be0299be6c), waiting for the owner card. Leitner2005/RingTheory/GroebnerShirshov/{OrderedNormalForm,OrderedBasis,PBW}.lean: Leitner2005.Thesis.prop_3_2_1 (both directions, any linearly ordered basis, finite or infinite, any commutative ring), Leitner2005.Thesis.cor_3_2_2 (non-decreasing monomials are a basis of the enveloping algebra, presented as free algebra modulo relations) and U_universal (its universal property). Axioms propext, Classical.choice, Quot.sound. Statements and written proofs of prop:jacobi-gs and cor:pbw restored to any basis. In the text only: U(g) and S(g) isomorphic as modules. Close when merged.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). `Leitner2005.Thesis.prop_3_2_1` and `cor_3_2_2` are on main, both directions, any linearly ordered basis, and are the lean.refs, leanok. Closed.
