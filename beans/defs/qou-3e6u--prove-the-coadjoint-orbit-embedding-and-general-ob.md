---
# qou-3e6u
$schema: bean/1.0.0
title: Prove the coadjoint-orbit embedding and general observability for fiber-adjoint-involution
status: in-progress
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:26:57Z
updated_at: 2026-12-22T10:20:37Z
parent: qou-u3jb
---

Conjecture conj:fiber-adjoint-involution-conjecture (split from prop:fiber-adjoint-involution). Would be proved by Lean showing that under the self-duality A ≅ A^∨ of the Frobenius pairing, σ embeds P(V) into Ad(A) as the coadjoint orbit of a highest-weight vector (image a single orbit, bijection onto it), and that Hom(1, Ad(A)) = 0 for any group G acting irreducibly and non-trivially on Ad(A) (Schur), not only for sl2 via exists_axiom_2_observability.

## 2026-12-22T09:52Z thread "Drain the exposition backlog lane"

Claimed with qou-pbgp, qou-1byl, qou-m3ui, qou-fps7 (one Lean batch). Statement changes go to an owner card first.

## 2026-12-22T10:20Z thread "Drain the exposition backlog lane"

Proved in Lean and restated as a result in PR #17149 (issue #17141, owner card 2026-12-22 'Open one PR with all seven', DR-1162). Close when it merges.
