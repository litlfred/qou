import Mathlib.Algebra.Order.Ring.Abs

/-!
# QOU.Experimental.local_substrate_q

Canonical Lean declaration for content block referenced by
`qou:QOU.Experimental.local_substrate_q`, stated over any ordered commutative ring
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ` imports).
-/

namespace QOU.Experimental

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Substrate data for the `local_substrate_q` claim over an ordered commutative ring `R`:
the substrate parameter `q`, its locally measured value `q_measured`, and the
measurement uncertainty `Δq > 0`. -/
class LocalSubstrateQContext (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- The substrate parameter `q : R`. -/
  q : R
  /-- Measured value of `q` at the local observable universe. -/
  q_measured : R
  /-- Measurement uncertainty `Δq`. -/
  Δq : R
  /-- The uncertainty is strictly positive. -/
  Δq_pos : 0 < Δq

/-- **Content statement** (from manuscript), named as a `Prop`:
`|q − q_measured| ≤ Δq`. -/
-- Ref: [leitner2026] quantum-observable-universe/information-theory/local-substrate-q.ts
def LocalAetherQ (ctx : LocalSubstrateQContext R) : Prop :=
    |ctx.q - ctx.q_measured| ≤ ctx.Δq

@[deprecated LocalAetherQ (since := "2026-11-27")]
abbrev LocalSubstrateQ := @LocalAetherQ

end QOU.Experimental
