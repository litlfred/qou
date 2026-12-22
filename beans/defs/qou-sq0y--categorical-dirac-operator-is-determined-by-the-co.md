---
# qou-sq0y
$schema: bean/1.0.0
title: Categorical Dirac operator is determined by the connection, q and the Reeb derivation
status: in-progress
type: task
tags:
    - result-completeness
    - lean
created_at: 2026-12-08T00:29:36Z
updated_at: 2026-12-22T10:16:07Z
parent: qou-u3jb
---

Prove conj:categorical-dirac-operator-unique (block categorical-dirac-operator-unique). The current Lean QOU.CategoricalDirac.unique assumes every field equal and concludes by transitivity through dirac_formula, which is vacuous. Repair: add formula fields to CategoricalDiracOperator pinning nablaEndo and reeb to the connection and an interior product iota_xi (reeb = connection.nabla ≫ (fh.obj ◁ iota_xi) ≫ fh.mul); derive qinv from q via uniqueness of inverses in a commutative ring; then prove that two operators with the same connection, q and iota_xi are equal, and restate the block as a proposition.

## 2026-12-22T10:16Z thread "Drain the exposition backlog lane"

Claimed. Statement changes go to an owner card first.
