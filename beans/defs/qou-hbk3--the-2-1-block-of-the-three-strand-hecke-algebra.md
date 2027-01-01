---
# qou-hbk3
$schema: bean/1.0.0
title: "The (2,1) block of the Hecke algebra on three strands: two identifications the pages leave unproved"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T12:07:00Z
updated_at: 2026-12-27T17:42:00Z
parent: qou-5vkl
targets:
    - 'rem:hecke-hook-idempotent-photon-pair'
    - 'prop:lambda-sigma-diquark-commutant-and-borromean-ratio'
---

`rem:hecke-hook-idempotent-photon-pair` says that the identification of e with the (2,1) block is only a name. `prop:lambda-sigma-diquark-commutant-and-borromean-ratio` says that the triangular and the diagonal model of S^(2,1) are equivalent at generic q, but that this is not proved in the Lean. Prove both over a commutative ring.

## Done when

- Lean without `sorry`, both scope notes replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27, on condition of the two text corrections below.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 9aafa1617d: the page, its proof, the Lean file with the definitions it uses, and the changed sentences of the two older pages. The Lean file and the 16 project files it needs were compiled again by the reader: no error, no `sorry`, only the standard axioms. The Lean theorems are correct and need no change. A symbolic program, written independently, agrees with every formula: ρ, β, e x = β(ρ(x)), ρ(β(M)) = [3] M, e central with e² = [3] e, P and its determinant, and both models as representations.

Signed on condition of two corrections in the text, both about item 4.

Both corrections are made at `hbk3-head` 88b7c0621f (author, 2026-12-27), with the change of basis and the equality of traces added in Lean.

1. `hook-block-of-three-strands`, item 4. The model is described only as the one "in which the first generator is diag(−q⁻¹, q)". That does not fix it, and the "only if" depends on the choice. Write u = [2]⁻¹. For every commutative ring in which [2] is a unit, ρ is equivalent to the model with the same first generator diag(−q⁻¹, q) and second generator [[q²u, [3]u], [u, −q⁻²u]]: the change of basis is S = [[1, 1], [0, −[2]]], with determinant −[2], and [3] plays no part. What needs [3] to be a unit is the normalisation of the octet proof, where the upper right entry is 1. Example: over F_7 with q = 3 one has [2] = 1 and [3] = 0; no invertible matrix leads from ρ to the model with upper right entry 1, and six lead to the other one. So item 4 should print the second matrix, as the proof page and the Lean do.
2. `lambda-sigma-diquark-commutant-and-borromean-ratio`, scope note. "Uses a basis in which σ₁ is diagonal. When [2] is a unit, the two models are equivalent exactly when [3] is a unit" reads as if a basis with diagonal σ₁ existed only then. It exists as soon as [2] is a unit. Say that the condition on [3] comes from normalising the upper right entry of σ₂ to 1.

Advice, not conditions:
- Same scope note: the traces agree as soon as [2] is a unit. They are polynomials in q, q⁻¹ and u, and they agree where [3] is invertible too, so they agree everywhere.
- The change of basis S could become a short Lean lemma; it is the positive half that a reader will want.
- `hook-block-of-three-strands.ts` cites wenzl1988, but the page does not cite it in the text.
