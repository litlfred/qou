/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.MeasurePreservingCoord

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `lintegral_coord`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem lintegral_coord {G : ℝ × ℝ × ℂ → ℝ≥0∞} (hG : Measurable G) :
    ∫⁻ v : Fin 4 → ℝ, G (coord v) = ∫⁻ u : ℝ, ∫⁻ w : ℝ, ∫⁻ z : ℂ, G (u, w, z) := by
  rw [measurePreserving_coord.lintegral_comp hG, Measure.volume_eq_prod, lintegral_prod _ hG.aemeasurable]
  refine lintegral_congr fun u => ?_
  have m : Measurable fun y : ℝ × ℂ => G (u, y) := hG.comp measurable_prodMk_left
  rw [Measure.volume_eq_prod, lintegral_prod _ m.aemeasurable]

end MathlibExt.LightCone
