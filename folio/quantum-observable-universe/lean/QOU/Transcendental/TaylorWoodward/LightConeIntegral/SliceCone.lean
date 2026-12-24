/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.SlicePoint

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `slice_cone`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

variable {A : Set (Fin 4 → ℝ)}

theorem slice_cone (hA : MeasurableSet A) (hc : ∀ v, ∀ u : ℝ, 0 < u → (u • v ∈ A ↔ v ∈ A))
    (hp : ∀ v ∈ A, 0 < v 0 ∧ 0 < form v) {u : ℝ} (hu : 0 < u) :
    ∫⁻ w : ℝ, ∫⁻ z : ℂ, A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) (back (u, w, z)) =
      ∫⁻ x, kernel A u x ∂((volume : Measure ℂ).prod ((volume : Measure ℝ).restrict (Ioi 0))) := by
  have mF : Measurable (A.indicator fun v => ENNReal.ofReal (Real.exp (-form v))) :=
    (ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp continuous_form.measurable.neg)).indicator hA
  have m' : Measurable fun x => kernel A u x := (measurable_kernel hA).comp measurable_prodMk_left
  rw [slice mF (fun v h => indicator_of_notMem (fun k => h (hp _ k).2) _) hu, lintegral_prod _ m'.aemeasurable]
  exact lintegral_congr fun z => setLIntegral_congr_fun measurableSet_Ioi fun t ht => slice_point hc hu ht z

end MathlibExt.LightCone
