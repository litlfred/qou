import QOU.Transcendental.MassTheory.GammaGammaStageLadder.OnsetClosedForm

/-!
# The stage ladder in `q`: the angle form

The algebraic assertions of the 2026-11-28 nucleon-threshold audit (pure photon, Turk's-head
components, the Chebyshev form `tr M^k = C_k(t)`, the photon algebra, R1 is not Rydberg and
the closed-form edges) are in `QOU.MassTheory.GammaGammaStageLadderAlg`. This file keeps the
statements that need an angle `θ` with `t = 2 cos θ`.

`Polynomial.Chebyshev.C_two_mul_real_cos`; everything before it is the ring identity
`trace_pow_eq_chebyshev`).

1. **Cosine form.** If `t = 2 cos θ` then `tr M^k = 2 cos kθ`. So reading 3 for `V^k` is
   `cos kθ ≥ 0`.
2. **Onset.** With `θ = 2π/3 + δ`, a power `k ≡ 2 (mod 3)` is unconfined while
   `0 ≤ kδ < π/6` and on the boundary at `kδ = π/6`.
3. **No clean band.** For every `δ ∈ (0, π/3]` some `k ≡ 2 (mod 3)` has `cos kθ ≥ 0`.
4. **Closed-form onset.** At `θ = 2π/3 + π/(6k)` the power `V^k` sits on the boundary;
   at `k = 2` this is `h² = √2 − 1`.

What is *not* proved here: the bonded-pair edge `q_D` (measured only, no closed form),
any identification of a stage with a quark–gluon condensate, and any `q(t)`.

The earlier steps of this file are a chain of modules under `GammaGammaStageLadder/`, one
archimedean step each (issue #12834).

Archimedean step: T3 onset_two_eq
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-- At `k = 2` the closed form is `√2 − 1`: `−1 − 2 cos(3π/4) = √2 − 1`. -/
theorem onset_two_eq : -1 - 2 * Real.cos (2 * Real.pi / 3 + Real.pi / (6 * 2)) =
    Real.sqrt 2 - 1 := by
  have : 2 * Real.pi / 3 + Real.pi / (6 * 2) = Real.pi - Real.pi / 4 := by ring
  rw [this, Real.cos_pi_sub, Real.cos_pi_div_four]
  ring

end QOU.Mass.GammaGammaStageLadder
