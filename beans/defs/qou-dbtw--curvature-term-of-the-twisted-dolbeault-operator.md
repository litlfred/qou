---
# qou-dbtw
$schema: bean/1.0.0
title: 'Prove the curvature term of the twisted Dolbeault operator on a surface (rem:dolbeault-twist-cancellation)'
status: in-progress
type: task
priority: normal
tags:
    - lean
created_at: 2026-12-27T11:45:00Z
parent: qou-pcit
---

`rem:dolbeault-twist-cancellation` cites the spin^c Lichnerowicz formula and the Bochner–Kodaira–Nakano identity in complex dimension one ("cited, not proved here"). Prove them for every conformal metric and every Hermitian line bundle, over a commutative ring with two commuting derivations: 2 ∂̄*∂̄ = ∇*∇ − Θ_E on E and 2 ∂̄∂̄* = ∇*∇ + κ + Θ_E on E ⊗ K̄, with the adjoints as identities up to a divergence.

## Done when

- Lean without `sorry`, a proposition with proof, the remark links it.
- An agent other than the author reads and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

- 2026-12-27: proved, `dbtw-head` 56aee77283 (merged into `claude/project-thread-g0novz`), issue #20594. `MathlibExt/DolbeaultTwist.lean`, page `q-geometry/twisted-dolbeault-square`. Second reading requested.
