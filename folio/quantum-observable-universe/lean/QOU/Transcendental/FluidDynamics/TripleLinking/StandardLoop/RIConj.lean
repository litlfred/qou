import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `rI_conj`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `rI_conj`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma rI_conj (θ A φ : ℝ) : rotIQ θ * sphPt A φ * star (rotIQ θ) = sphPt A (φ + 2 * θ) := by
  ext
  · simp [rotIQ, ui, circ, sphPt]; ring
  · simp [rotIQ, ui, circ, sphPt]; linear_combination cos A * cos_sq_add_sin_sq θ
  · simp [rotIQ, ui, circ, sphPt, cos_add, cos_two_mul', sin_two_mul]; ring
  · simp [rotIQ, ui, circ, sphPt, sin_add, cos_two_mul', sin_two_mul]; ring

end QOU.TripleLinking
