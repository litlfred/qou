import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger

/-!
# The degree of continuous maps of the 3-torus into the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusDegree`.

-- Ref: [dgkmsv2009] §2; standard properties of the Brouwer degree.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A continuous map of the 3-torus into the unit quaternions. -/
structure UMap (w : E3 → ℍ[ℝ]) : Prop where
  cont : Continuous w
  per : IsPer w
  unit : ∀ x, ‖w x‖ = 1

/-- Two maps of the 3-torus into the unit quaternions are homotopic. -/
def UHtp (w w' : E3 → ℍ[ℝ]) : Prop :=
  ∃ H : ℝ × E3 → ℍ[ℝ], Continuous H ∧ (∀ t, IsPer fun x => H (t, x)) ∧ (∀ q, ‖H q‖ = 1) ∧ (∀ x, H (0, x) = w x) ∧ ∀ x, H (1, x) = w' x

/-- `D` is the degree. -/
structure IsDegree (D : (E3 → ℍ[ℝ]) → ℤ) : Prop where
  smooth : ∀ {w : E3 → ℍ[ℝ]}, UMap w → ContDiff ℝ 1 w → (D w : ℝ) = sphDeg w
  htp : ∀ {w w' : E3 → ℍ[ℝ]}, UHtp w w' → D w = D w'
  mul : ∀ {w w' : E3 → ℍ[ℝ]}, UMap w → UMap w' → D (fun x => w x * w' x) = D w + D w'

end QOU.TripleLinking
