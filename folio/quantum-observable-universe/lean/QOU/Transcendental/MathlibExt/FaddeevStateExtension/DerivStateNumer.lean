import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs

/-!
# `FaddeevStateExtension`, step 2 of 8: `deriv_stateNumer`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 deriv_stateNumer
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- The derivative at the pole, as a function of `ζ`. -/
theorem deriv_stateNumer {b : ℂ} (hb : 0 < b.re) (ζ : ℂ) :
    deriv (stateNumer b ζ) 0 = 2 * regExtension b 0 * deriv (regExtension b) 0 +
      regExtension b 0 ^ 2 * (Real.pi * I * (b + b⁻¹ + 2 * ζ)) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h1 : AnalyticAt ℂ (regExtension b) 0 :=
    AnalyticAt.comp' (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
      (regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi))
      (analyticAt_const.prod analyticAt_id)
  have h2 : HasDerivAt (fun w : ℂ => exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))))
      (Real.pi * I * (b + b⁻¹)) 0 := by
    have := ((((hasDerivAt_id (0 : ℂ)).pow 2).sub ((hasDerivAt_id (0 : ℂ)).const_mul
      (b + b⁻¹))).const_mul (Real.pi * I)).neg.cexp
    refine this.congr_deriv ?_
    simp; ring
  have h3 : HasDerivAt (fun w : ℂ => exp (2 * Real.pi * I * ζ * w)) (2 * Real.pi * I * ζ) 0 := by
    simpa using ((hasDerivAt_id (0 : ℂ)).const_mul (2 * Real.pi * I * ζ)).cexp
  have h4 := (((h1.differentiableAt.hasDerivAt.pow 2).mul h2).mul h3).deriv
  refine Eq.trans h4 ?_
  simp
  ring

end Complex.Faddeev
