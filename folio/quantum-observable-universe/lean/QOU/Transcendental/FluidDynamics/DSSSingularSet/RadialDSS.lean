import QOU.Transcendental.FluidDynamics.DSSSingularSet.Defs
import Mathlib.Tactic

/-!
# `DSSSingularSet`: `isBackwardDSS_radial`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 isBackwardDSS_radial
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Witness: `u(t, x) = (x - x₀) / (|x - x₀|² + (T - t))` is backward discretely self-similar for
every factor. -/
theorem isBackwardDSS_radial (L T : ℝ) (hL : 0 < L) (x₀ : E) :
    IsBackwardDSS (fun t x => (‖x - x₀‖ ^ 2 + (T - t))⁻¹ • (x - x₀)) L T x₀ := by
  intro t ht y
  have : 0 < ‖y‖ ^ 2 + (T - t) := by have := sub_pos.2 ht; positivity
  simp only [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hL.le, sub_sub_cancel, smul_smul]
  congr 1
  rw [show (L * ‖y‖) ^ 2 + L ^ 2 * (T - t) = L ^ 2 * (‖y‖ ^ 2 + (T - t)) by ring]
  field_simp

end QOU.FluidDynamics.DSSSingularSet
