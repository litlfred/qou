import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `norm_ring3_sub`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `norm_ring3_sub`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

lemma norm_ring3_sub (x₀ N M : E3) {ρ : ℝ} (hρ : 0 ≤ ρ) (s : ℝ) : ‖ring3 x₀ N M ρ s - x₀‖ ≤ ρ * (‖N‖ + ‖M‖) := by
  have : ring3 x₀ N M ρ s - x₀ = (ρ * cos (π + 2 * π * s)) • N + (ρ * sin (π + 2 * π * s)) • M := by unfold ring3; abel
  rw [this, mul_add]
  refine (norm_add_le _ _).trans (add_le_add ?_ ?_) <;> rw [norm_smul, norm_mul, Real.norm_of_nonneg hρ]
  · exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hρ (abs_cos_le_one _)) (norm_nonneg _)
  · exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right hρ (abs_sin_le_one _)) (norm_nonneg _)

end QOU.TripleLinking
