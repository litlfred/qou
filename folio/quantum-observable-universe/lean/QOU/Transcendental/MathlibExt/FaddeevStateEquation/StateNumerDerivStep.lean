import QOU.Transcendental.MathlibExt.FaddeevStateEquation.Defs

/-!
# `FaddeevStateEquation`, step 2 of 3: `stateNumer_deriv_step`

One archimedean step per module; the overview is in `FaddeevStateEquation.lean`.

Archimedean step: T2 stateNumer_deriv_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- The pole contributions satisfy the homogeneous relation. -/
theorem stateNumer_deriv_step {b : ℂ} (hb : 0 < b.re) (β ζ : ℂ) :
    deriv (stateNumer b (ζ + β)) 0 + deriv (stateNumer b (ζ - β)) 0 =
      2 * deriv (stateNumer b ζ) 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h1 : AnalyticAt ℂ (regExtension b) 0 :=
    AnalyticAt.comp' (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
      (regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi))
      (analyticAt_const.prod analyticAt_id)
  have h2 : DifferentiableAt ℂ (fun w : ℂ => regExtension b w ^ 2 *
      exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)))) 0 :=
    (h1.differentiableAt.pow 2).mul (by fun_prop)
  have h3 : ∀ ξ : ℂ, deriv (stateNumer b ξ) 0 =
      deriv (fun w : ℂ => regExtension b w ^ 2 *
        exp (-(Real.pi * I * (w ^ 2 - (b + b⁻¹) * w)))) 0 +
      regExtension b 0 ^ 2 * (2 * Real.pi * I * ξ) := by
    intro ξ
    have h4 : HasDerivAt (fun w : ℂ => exp (2 * Real.pi * I * ξ * w)) (2 * Real.pi * I * ξ) 0 := by
      simpa using ((hasDerivAt_id (0 : ℂ)).const_mul (2 * Real.pi * I * ξ)).cexp
    have h5 := (h2.hasDerivAt.mul h4).deriv
    simp only [mul_zero, exp_zero, mul_one, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow, sub_zero, neg_zero] at h5
    exact h5
  rw [h3, h3, h3]; ring

end Complex.Faddeev
