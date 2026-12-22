---
# qou-sq0y
$schema: bean/1.0.0
title: Categorical Dirac operator is determined by the connection, q and the Reeb derivation
status: completed
type: task
tags:
    - result-completeness
    - lean
created_at: 2026-12-08T00:29:36Z
updated_at: 2026-12-22T16:52:27Z
parent: qou-u3jb
---

Prove conj:categorical-dirac-operator-unique (block categorical-dirac-operator-unique). The current Lean QOU.CategoricalDirac.unique assumes every field equal and concludes by transitivity through dirac_formula, which is vacuous. Repair: add formula fields to CategoricalDiracOperator pinning nablaEndo and reeb to the connection and an interior product iota_xi (reeb = connection.nabla ≫ (fh.obj ◁ iota_xi) ≫ fh.mul); derive qinv from q via uniqueness of inverses in a commutative ring; then prove that two operators with the same connection, q and iota_xi are equal, and restate the block as a proposition.

## 2026-12-22T10:16Z thread "Drain the exposition backlog lane"

Claimed. Statement changes go to an owner card first.

## 2026-12-22T10:22Z thread "Drain the exposition backlog lane"

Lean proof ready, not yet in a PR: /mnt/project-files/exposition-lane/batch2/categorical-dirac-operator-unique.lean (`QOU.CategoricalDirac.unique_of_contraction`, compiled against the structure copied from main because the cached library is older). It derives q⁻¹, the Reeb term and the Dirac morphism from (∇, N, q, ι). The connection term N stays part of the data, so the statement should say so. Needs an owner card.

## 2026-12-22T11:05Z thread "Drain the exposition backlog lane"

Statement and narrative proof drafted beside the Lean in /mnt/project-files/exposition-lane/batch2/ (categorical-dirac-operator-unique*.md). Waiting for the owner's card on opening the PR (posted 2026-12-22).

## 2026-12-22T16:52Z thread "Drain the exposition backlog lane"

Done. PR 17282 merged to main (41b799307f, owner card 2026-12-22 14:46Z). The block is now a proposition with a compiled Lean proof, an explanatory narrative proof and a recorded agreement verdict.
