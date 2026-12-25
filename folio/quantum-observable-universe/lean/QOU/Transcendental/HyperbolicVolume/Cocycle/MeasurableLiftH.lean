import QOU.Transcendental.HyperbolicVolume.Cocycle.VolCochainSmulH

set_option autoImplicit false

/-!
# The straight volume cocycle: `measurable_liftH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `measurable_liftH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-! ### The cocycle identity -/

theorem measurable_liftH : Measurable liftH := by
  have hF : Continuous fun q : ℂ × ℝ => ((‖q.1‖ ^ 2 + q.2 ^ 2 : ℝ), q.1, (1 : ℝ)) := by fun_prop
  have h : liftH = (fun q : ℂ × ℝ => ((‖q.1‖ ^ 2 + q.2 ^ 2 : ℝ), q.1, (1 : ℝ))) ∘ H3.coords := by
    funext p; rfl
  rw [h]; exact hF.measurable.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable

end QOU.HyperbolicVolume
