/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.SliceCone

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `lintegral_cone`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

variable {A : Set (Fin 4 → ℝ)}

/-- **the integral over a cone in the light cone** -/
theorem lintegral_cone (hA : MeasurableSet A) (hc : ∀ v, ∀ u : ℝ, 0 < u → (u • v ∈ A ↔ v ∈ A))
    (hp : ∀ v ∈ A, 0 < v 0 ∧ 0 < form v) :
    ∫⁻ v in A, ENNReal.ofReal (Real.exp (-form v)) = ∫⁻ x : ℂ × ℝ in {x | 0 < x.2 ∧ halfRay x ∈ A}, ENNReal.ofReal ((x.2 ^ 3)⁻¹) := by
  have mF : Measurable (A.indicator fun v => ENNReal.ofReal (Real.exp (-form v))) :=
    (ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp continuous_form.measurable.neg)).indicator hA
  rw [← lintegral_indicator hA]
  have e1 : ∫⁻ v, A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) v = ∫⁻ u in Ioi (0 : ℝ),
      ∫⁻ x, kernel A u x ∂((volume : Measure ℂ).prod ((volume : Measure ℝ).restrict (Ioi 0))) := by
    have q : ∀ v, A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) v =
        A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) (back (coord v)) := fun v => by
      congr 1; funext i; fin_cases i <;> rfl
    rw [lintegral_congr q, lintegral_coord (G := fun x => A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) (back x))
      (mF.comp continuous_back.measurable), ← lintegral_indicator measurableSet_Ioi]
    refine lintegral_congr fun u => ?_
    by_cases hu : u ∈ Ioi (0 : ℝ)
    · rw [indicator_of_mem hu, slice_cone hA hc hp hu]
    · rw [indicator_of_notMem hu]
      have : ∀ w z, A.indicator (fun v => ENNReal.ofReal (Real.exp (-form v))) (back (u, w, z)) = 0 := fun w z =>
        indicator_of_notMem (fun h => hu (hp _ h).1) _
      simp only [this, lintegral_zero]
  have mS : MeasurableSet {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ A} := (measurableSet_lt measurable_const measurable_snd).inter (measurable_ray hA)
  have hμ : (volume : Measure ℂ).prod ((volume : Measure ℝ).restrict (Ioi 0)) = (volume : Measure (ℂ × ℝ)).restrict (univ ×ˢ Ioi 0) := by
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict, Measure.restrict_univ]
  rw [e1, lintegral_lintegral_swap (measurable_kernel hA).aemeasurable, ← lintegral_indicator mS, hμ,
    ← lintegral_indicator (MeasurableSet.univ.prod measurableSet_Ioi)]
  refine lintegral_congr fun x => ?_
  by_cases hx : 0 < x.2
  · rw [indicator_of_mem (show x ∈ univ ×ˢ Ioi (0 : ℝ) from ⟨trivial, hx⟩)]
    unfold kernel
    rw [lintegral_const_mul _ (by fun_prop), lintegral_radius hx]
    by_cases h : halfRay x ∈ A
    · rw [indicator_of_mem h, one_mul, indicator_of_mem (show x ∈ {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ A} from ⟨hx, h⟩)]
    · rw [indicator_of_notMem h, zero_mul, indicator_of_notMem (fun k : x ∈ {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ A} => h k.2)]
  · rw [indicator_of_notMem (fun k : x ∈ univ ×ˢ Ioi (0 : ℝ) => hx k.2), indicator_of_notMem (fun k : x ∈ {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ A} => hx k.1)]

end MathlibExt.LightCone
