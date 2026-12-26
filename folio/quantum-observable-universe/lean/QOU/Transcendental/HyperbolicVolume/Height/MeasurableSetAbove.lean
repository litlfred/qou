import QOU.Transcendental.HyperbolicVolume.Height.NormSqMulHeightDensity

set_option autoImplicit false

/-!
# The height integral over a fan: `measurableSet_above`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `measurableSet_above`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

theorem measurableSet_above (o : ℂ) (R : ℝ) {S : Set ℂ} (hS : MeasurableSet S) :
    MeasurableSet (above o R S) := by
  have e : above o R S = H3.coords ⁻¹' {x : ℂ × ℝ | x.1 ∈ S ∧ R ^ 2 ≤ ‖x.1 - o‖ ^ 2 + x.2 ^ 2} := rfl
  rw [e]
  refine H3.isOpenEmbedding_coords.continuous.measurable ((measurable_fst hS).inter ?_)
  exact measurableSet_le (f := fun _ : ℂ × ℝ => R ^ 2)
    (g := fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2) measurable_const
    ((by fun_prop : Continuous fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2).measurable)

end QOU.HyperbolicVolume
