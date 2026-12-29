import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.ExtensionSelfNeZero
import QOU.Transcendental.MathlibExt.FaddeevStateShift
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The constant of the residues

One step of the chain in `FigureEightResurgence.lean`.

The two shift equations at `w = 0` give the quotient of the values at `b` and `1/b`. The inversion formula
gives their product.

Archimedean step: T3 extension_self_sq
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The square of the quantum dilogarithm at `w = b`.** -/
theorem extension_self_sq {b : ℂ} (hb : 0 < b.re) : Complex.Faddeev.extension b b ^ 2 =
    -b ^ 2 * exp (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have an : ∀ β : ℂ, 0 < β.re → DifferentiableAt ℂ (fun w => Complex.Faddeev.extension b (w + β)) 0 := by
    intro β hβ
    refine (AnalyticAt.fun_comp (g := fun q : ℂ × ℂ => Complex.Faddeev.extension q.2 q.1) (f := fun w : ℂ => (w + β, b))
      (Complex.Faddeev.analyticAt_extension hb fun m n e => ?_)
      ((analyticAt_id.add analyticAt_const).prod analyticAt_const)).differentiableAt
    have e2 : β = -(m * b⁻¹ + n * b) := by
      apply mul_right_cancel₀ hb0
      rw [zero_add] at e
      rw [e]; field_simp
    have := congrArg re e2
    simp at this
    have h3 : 0 ≤ (m : ℝ) * b⁻¹.re := by positivity
    have h4 : 0 ≤ (n : ℝ) * b.re := by positivity
    rw [inv_re] at h3
    linarith
  have dE : ∀ β : ℂ, HasDerivAt (fun w => 1 - Complex.Faddeev.expMul β w) (-(2 * Real.pi * I * β)) 0 := by
    intro β
    unfold Complex.Faddeev.expMul
    have := (((hasDerivAt_id (0 : ℂ)).mul_const (2 * Real.pi * I * β)).cexp).const_sub 1
    simpa using this
  have z0 : ∀ β : ℂ, 1 - Complex.Faddeev.expMul β 0 = 0 := fun β => by simp [Complex.Faddeev.expMul]
  have d1 := (an b hb).hasDerivAt.mul (dE b⁻¹)
  have d2 := (an b⁻¹ hbi).hasDerivAt.mul (dE b)
  have ev : (fun w => Complex.Faddeev.extension b (w + b)) * (fun w => 1 - Complex.Faddeev.expMul b⁻¹ w) =ᶠ[𝓝 0]
      (fun w => Complex.Faddeev.extension b (w + b⁻¹)) * (fun w => 1 - Complex.Faddeev.expMul b w) := by
    have ne : ∀ β : ℂ, β ≠ 0 → ∀ᶠ w : ℂ in 𝓝 0, w ≠ 0 → 1 - Complex.Faddeev.expMul β w ≠ 0 := by
      intro β hβ
      have := (dE β).eventually_ne (c := 0) (neg_ne_zero.2 (mul_ne_zero two_pi_I_ne_zero hβ))
      exact eventually_nhdsWithin_iff.1 this
    filter_upwards [ne b hb0, ne b⁻¹ (inv_ne_zero hb0)] with w h1 h2
    rcases eq_or_ne w 0 with rfl | hw
    · simp [z0]
    · simp only [Pi.mul_apply]
      rw [Complex.Faddeev.extension_add hb (h1 hw), Complex.Faddeev.extension_add_inv hb (h2 hw)]; ring
  have e := (d1.congr_of_eventuallyEq ev.symm).unique d2
  simp only [z0, mul_zero, zero_add] at e
  have e2 : Complex.Faddeev.extension b b = b ^ 2 * Complex.Faddeev.extension b b⁻¹ := by
    have h2 : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
    apply mul_right_cancel₀ (mul_ne_zero h2 (inv_ne_zero hb0))
    have bb : b * b⁻¹ = 1 := mul_inv_cancel₀ hb0
    linear_combination -e + (-(b * Complex.Faddeev.extension b b⁻¹ * (2 * Real.pi * I))) * bb
  have m := Complex.Faddeev.extension_mul_extension (w := b) hb (Complex.Faddeev.not_pole hb (by linarith) (by linarith) hb.ne')
    (by rw [add_sub_cancel_left]; exact Complex.Faddeev.not_pole hb (by linarith) (by linarith) hbi.ne')
  rw [add_sub_cancel_left] at m
  have g : Complex.Faddeev.gauss b b = -exp (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) := by
    unfold Complex.Faddeev.gauss
    rw [show Real.pi * I * (b ^ 2 - (b + b⁻¹) * b + (b ^ 2 + b⁻¹ ^ 2 + 3) / 6) =
      Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6) - Real.pi * I by rw [add_mul, inv_mul_cancel₀ hb0]; ring,
      exp_sub, exp_pi_mul_I, div_neg, div_one]
  rw [g] at m
  linear_combination b ^ 2 * m + Complex.Faddeev.extension b b * e2

end QOU.QCalculus.FigureEightResurgence
