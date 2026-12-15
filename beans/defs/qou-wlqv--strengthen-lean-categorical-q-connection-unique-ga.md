---
# qou-wlqv
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-q-connection-unique — gauge equivariance of nabla_q'
status: in-progress
type: task
tags:
    - lean
created_at: 2026-12-08T00:28:19Z
updated_at: 2026-12-15T13:30:00Z
parent: qou-u3jb
---

QOU.CategoricalQConnection.unique is structure extensionality plus nabla_q_formula. Strengthen: prove that nabla -> nabla_q is R_q-affine and carries translation of nabla by a derivation to translation of nabla_q by a derivation (needs a Leibniz/derivation predicate on the connection data), then state the gauge-inheritance conjecture of the block conj:categorical-q-connection-gauge-inheritance as a theorem.

2026-12-15 (thread 'Strengthen seven QOU-chapter Lean proofs'): PR #14677 (issue #14676), head 491eea7b, with the merge steward. MathlibExt.QConnectionGauge: nablaQ affine (nablaQ_sub), gauge_inheritance in the commutative model. The conjecture stays a conjecture (noncommutative case open; tracking bean qou-3ovr); promoting the commutative case to its own proposition is offered to the owner on the PR. Complete when #14677 merges.
