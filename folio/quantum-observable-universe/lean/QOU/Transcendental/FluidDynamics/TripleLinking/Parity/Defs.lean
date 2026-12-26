import QOU.Transcendental.FluidDynamics.TripleLinking.MilnorMap
import QOU.Transcendental.FluidDynamics.TripleLinking.PairCompare
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift

/-!
# The comparison of two links is even: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- `G` is homotopic to `w G' w̄` for a map `w` of an even degree. -/
def EvTw (D : (E3 → ℍ[ℝ]) → ℤ) (G G' : E3 → ℍ[ℝ]) : Prop := ∃ n, 2 ∣ n ∧ IsConjTwist D G G' n

end QOU.TripleLinking

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- A closed curve off `X` and `Y`. -/
structure OffLoop (X Y : ℝ → S3) (r : ℤ) (c : ℝ → S3) (p q : ℤ) : Prop where
  per : PerCurve c
  off : ∀ s, c s ∈ Off X Y
  degs : LoopDegs X Y r c p q

end QOU.TripleLinking
