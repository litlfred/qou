---
# qou-dbtw
$schema: bean/1.0.0
title: 'Prove the curvature term of the twisted Dolbeault operator on a surface (rem:dolbeault-twist-cancellation)'
status: completed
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
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

- 2026-12-27: proved, `dbtw-head` 56aee77283 (merged into `claude/project-thread-g0novz`), issue #20594. `MathlibExt/DolbeaultTwist.lean`, page `q-geometry/twisted-dolbeault-square`. Second reading requested.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 56aee77283: the new page and its proof, `DolbeaultTwist.lean`, and the two changed remarks. The Lean file was not recompiled by the reader. Signed without a condition.

1. Signs and factors. For ρ|dz|², K = −(1/2ρ)·4∂̄∂ log ρ = −2ρ⁻¹∂̄∂ log ρ, and −1 on the half-plane. |dx|² = |dy|² = 1/ρ, so |dz̄|² = 2/ρ. The Chern curvature is F = ∂̄∂ log h dz̄∧dz with dz̄∧dz = 2i dx∧dy, so iF = −2∂̄∂ log h dx∧dy = Θ_E times the area form, and the integral is 2π deg E. For E = K⁻¹ this is Gauss–Bonnet; on the round sphere the program gives degree 2.
2. Connections. (∂log h, 0) is the Chern connection. On K̄ the Levi-Civita connection has ∇dz̄ = −∂̄log ρ dz̄⊗dz̄, so the product is (∂log h, −∂̄log ρ). Both satisfy ∂H = (a + b̄)H with H = h and H = 2h/ρ. Both adjoint identities in item 4 are right, with the signs in the proof.
3. Closing paragraph. With R = 2κ, half of κ ∓ Θ_det is ¼R ∓ ½Θ_det, and these are −Θ_E and κ + Θ_E. For E² = K both are ½κ, which is −½ at κ = −1. The remark is right: for the twist L on top of the canonical structure the term on functions is −Θ_L, which vanishes exactly when L is flat, so the old "exactly the trivial one" was false and the new sentence is true. The remark's c(F_L) agrees, since the determinant line gains L². The other remark ("unless L is flat") agrees too.

Independent program, symbolic with arbitrary real log ρ, log h and arbitrary complex sections: both lines of item 1, the formula for κ, the adjoint of ∂̄, and the adjoint identity for ∇ on E and on E ⊗ K̄, all hold.

Advice, not a condition: "flat" in the last sentence of the page and in the remark means that the given Hermitian (Chern) connection of L is flat, not only that deg L = 0. One word, "with its Hermitian connection", would rule out the second reading.

- 2026-12-27: PR opened after the owner card of 11:32 UTC.

2026-12-27: merged in PR 20606 (68cef8824f).
