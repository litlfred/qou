import QOU.Transcendental.FluidDynamics.DSSSingularSet.Defs
import Mathlib.Tactic

/-!
# `DSSSingularSet`: `scaleCriticalBound_radial`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 scaleCriticalBound_radial
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Witness: the same field obeys the scale-critical bound, with `C = 1`. -/
theorem scaleCriticalBound_radial (T : ℝ) (x₀ : E) :
    ScaleCriticalBound (fun t x => (‖x - x₀‖ ^ 2 + (T - t))⁻¹ • (x - x₀)) T x₀ := by
  refine ⟨1, fun t ht y => ?_⟩
  have ht' := sub_pos.2 ht
  have : 0 < ‖y‖ ^ 2 + (T - t) := by positivity
  simp only [add_sub_cancel_left, norm_smul, norm_inv, Real.norm_of_nonneg this.le]
  rw [mul_pow, inv_pow, ← mul_assoc, sq (‖y‖ ^ 2 + (T - t)), mul_inv, ← mul_assoc,
    mul_inv_cancel₀ this.ne', one_mul, inv_mul_le_iff₀ this]
  linarith

end QOU.FluidDynamics.DSSSingularSet
