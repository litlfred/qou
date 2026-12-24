---
# qou-ga2n
$schema: bean/1.0.0
title: Prove the braiding acts by scalars and satisfies the Hecke relation (braiding-eigenvalue-extraction)
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:26:44Z
updated_at: 2026-12-22T16:52:27Z
parent: qou-u3jb
---

Conjecture conj:braiding-eigenvalue-extraction-conjecture (block braiding-eigenvalue-extraction-conjecture, split from prop:braiding-eigenvalue-extraction). Would be proved by Lean that connects the braiding c_{V,V} of a braided category to its eigenvalues: in a semisimple setting where End(V⊗V) is two-dimensional, c acts by scalars λ₊ on S²V and λ₋ on Λ²V ≅ 1, the operator T = τ(c) satisfies (T − q)(qT + 1) = 0 with q = λ₊ in the Hecke normalisation λ₊λ₋ = −1, and c² = id forces q = 1 (deriving it, not assuming λ₊ = 1). Build on QOU.spectral_decomposition_of_braiding in braiding-eigenvalue-extraction.lean.

## 2026-12-22T10:16Z thread "Drain the exposition backlog lane"

Claimed. Statement changes go to an owner card first.

## 2026-12-22T10:22Z thread "Drain the exposition backlog lane"

Lean proof ready, not yet in a PR: /mnt/project-files/exposition-lane/batch2/braiding-eigenvalue-extraction-conjecture.lean (`QOU.BraidingHeckeCat.braiding_hecke`, compiles, no sorry). Over any commutative ring, if End(S), End(L) are scalars and there are no maps between S and L, every endomorphism of S ⊞ L acts by scalars a, b; ab = -1 gives the Hecke relation, also after any linear functor. Finding: the last clause of the conjecture is false. c² = id gives q² = 1, not q = 1; -1 on S and +1 on L is a counterexample (`neg_one_occurs`). Needs an owner card for the corrected statement.

## 2026-12-22T11:05Z thread "Drain the exposition backlog lane"

Statement and narrative proof drafted beside the Lean in /mnt/project-files/exposition-lane/batch2/ (braiding-hecke-relation*.md). Waiting for the owner's card on opening the PR (posted 2026-12-22).

## 2026-12-22T16:52Z thread "Drain the exposition backlog lane"

Done. PR 17282 merged to main (41b799307f, owner card 2026-12-22 14:46Z). The block is now a proposition with a compiled Lean proof, an explanatory narrative proof and a recorded agreement verdict.
