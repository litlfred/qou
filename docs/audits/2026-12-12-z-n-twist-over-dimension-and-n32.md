# z_N = twist / dimension, and N32 as the ribbon choice (2026-12-12)

**Preregistration (scope (a)).** Claim to test, before running: the Markov stabilisation factor
`z_N = q^N/[N]` equals (quantum partial trace of σ) ÷ (loop value [N]), and the opposite kink gives
`z_N − (q − q⁻¹) = q^{−N}/[N]`. Failure would leave N34's z_N a Reading.

**Literature.** Standard: quantum partial trace and twist for U_q(sl_N) (Reshetikhin–Turaev; Turaev, *Quantum invariants of knots and 3-manifolds*), Jones' Markov trace on the Hecke algebra. Not re-derived from scratch.

## Result (positive, conditional on the sl_N decomposition)
- With `V⊗V = Sym² ⊕ Alt²`, σ = q P_sym − q⁻¹ P_alt, quantum dimensions `[N][N+1]/[2]`, `[N][N−1]/[2]`:
  `ptr(σ) = (q[N+1] − q⁻¹[N−1])/[2]·… = q^N` (the twist θ). Lean: `kink_identity`,
  `q[N+1] − q⁻¹[N−1] = q^N [2]`.
- Markov trace normalised so `tr(β⊗1) = tr(β)` gives `z_N = θ/dim = q^N/[N]`. For N=2 this is q³/(q²+1), the corpus value.
- Opposite kink: `[N](z − (q − q⁻¹)) = q^{−N}` (`opposite_kink`), so `z_N − h = z_N(q⁻¹)`, matching the earlier numerical identity (N=2 symbolic, N=3 numeric) for all N.
- Exact rational check at q = 11/10, N = 2..5: both identities hold.

So z_N is not a free Reading once the rank N (N46) and the two-summand decomposition are given.

## N32 (mirror versus dual)
In a ribbon category the dual V* has the same twist as V (θ_{V*} = θ_V). The mirror word (σ → σ⁻¹, q → q⁻¹) has twist `q^{−N}` = θ⁻¹. So the antiparticle-as-mirror reading identifies the antiparticle with the reversed-braiding object, **not** with the dual V*. N32 is therefore the choice "antiparticle = mirror, not dual". Stated, not proved in Lean (needs the ribbon axiom). Scope (a): constrains the route, excludes nothing.

## Lean
`QOU/PreTranscription/T2KinkTwistDimension.lean`: `qn`, `qn_mul_h`, `kink_identity`, `opposite_kink`; lean-direct exit 0, axioms propext, Quot.sound. Generic commutative ring with q·qi = 1. No instance, no wiring.

Register edit (N34 Reading, N46 merge, N32 wording) waits for the owner.

## Twist normalisation: corpus remark versus the kink identity (open item for the owner)
`rem:sqrt-q-ribbon-structure` states θ_V = q^{1/2}·id on the defining SU_q(2) representation, with no normalisation given. The kink identity gives, for σ with Hecke eigenvalues q, −q⁻¹ (the corpus Hecke relation σ² = hσ + 1), θ = q^N, so θ = q² for N = 2.
- Rescaling σ by a constant c scales the kink by c. The standard SU_q(2) R-matrix is q^{-1/2}σ, giving θ = q^{3/2} for N = 2.
- Neither q² nor q^{3/2} equals the remark's q^{1/2}. They differ by q^{3/2} and q respectively, so a pure rescaling of σ does not reconcile them, and the remark's value may include a central or determinant factor, or be a different convention for q.
- The remark is unsourced as written. I have **not** edited it. This is one item for the owner: which normalisation of σ and of θ the paper adopts, and whether `rem:sqrt-q-ribbon-structure` should state q^{3/2} (standard) or q² (Hecke), or give its convention.
- No number in the corpus depends on this: z_N uses θ/[N] under the Hecke normalisation, and z₂ = q³/(q²+1) matches the corpus.
