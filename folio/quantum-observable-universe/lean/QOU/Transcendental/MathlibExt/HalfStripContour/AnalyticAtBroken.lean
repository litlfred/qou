import QOU.Transcendental.MathlibExt.HalfStripContour.IntegralHalfStrip
import QOU.Transcendental.MathlibExt.HalfStripContour.AnalyticAtIntegralExp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The broken contour represents an analytic function of the frequency

One step of the chain in `HalfStripContour.lean`.

On the lower part of the first line both factors decay. On the upper part of the second line the same
holds. The segment is compact.

Archimedean step: T3 analyticAt_broken
-/

set_option autoImplicit false

namespace Complex.HalfStrip

open Set Filter Topology MeasureTheory

/-- The integral of `E(s) e^{ζs}` along the broken line: up on `Re s = b` to the height `v`, left to
`Re s = a`, and up again. -/
noncomputable def broken (E : ℂ → ℂ) (a b v : ℝ) (ζ : ℂ) : ℂ :=
  (∫ y in Iic v, E (b + y * I) * exp (ζ * (b + y * I))) + (∫ y in Ioi v, E (a + y * I) * exp (ζ * (a + y * I))) +
    I * ∫ x in a..b, E (x + v * I) * exp (ζ * (x + v * I))

/-- **The broken integral is analytic in `ζ` for `−B < Im ζ < A` after the sign of `I`.** -/
theorem analyticAt_broken {E : ℂ → ℂ} {a b v C A B : ℝ} (hab : a ≤ b)
    (cb : ContinuousOn (fun y : ℝ => E (b + y * I)) (Iic v)) (ca : ContinuousOn (fun y : ℝ => E (a + y * I)) (Ioi v))
    (cv : ContinuousOn (fun x : ℝ => E (x + v * I)) (Icc a b))
    (hb : ∀ y : ℝ, y ≤ v → ‖E (b + y * I)‖ ≤ C * Real.exp (A * y))
    (ha : ∀ y : ℝ, v < y → ‖E (a + y * I)‖ ≤ C * Real.exp (-(B * y)))
    {ζ : ℂ} (h1 : ζ.im < A) (h2 : -B < ζ.im) : AnalyticAt ℂ (broken E a b v) ζ := by
  have re_eq : ∀ x y : ℝ, (ζ * (x + y * I)).re = ζ.re * x - ζ.im * y := fun x y => by simp
  have nle : ∀ x y : ℝ, ‖(x + y * I : ℂ)‖ ≤ |x| + |y| := fun x y => by
    refine (norm_add_le _ _).trans ?_
    simp
  have P1 : AnalyticAt ℂ (fun ζ => ∫ y in Iic v, E (b + y * I) * exp (ζ * (b + y * I))) ζ := by
    refine analyticAt_integral_exp (ε := (A - ζ.im) / 2) (by linarith) (cb.aestronglyMeasurable measurableSet_Iic)
      (by fun_prop : Continuous fun y : ℝ => (b + y * I : ℂ)).aestronglyMeasurable ?_
    obtain ⟨K, hK⟩ : ∃ K, K = ζ.re * b + (A - ζ.im) / 2 * (|b| + 2 * |v|) := ⟨_, rfl⟩
    have e : IntegrableOn (fun y : ℝ => C * Real.exp K * Real.exp ((A - ζ.im) / 2 * y)) (Iic v) :=
      (integrableOn_exp_mul_Iic (by linarith) v).const_mul _
    refine e.mono' ?_ ((ae_restrict_iff' measurableSet_Iic).2 (Eventually.of_forall fun y hy => ?_))
    · exact ((cb.norm).mul (by fun_prop)).aestronglyMeasurable measurableSet_Iic
    · rw [mem_Iic] at hy
      rw [norm_mul, norm_norm, Real.norm_eq_abs, Real.abs_exp, re_eq]
      calc _ ≤ C * Real.exp (A * y) * Real.exp (ζ.re * b - ζ.im * y + (A - ζ.im) / 2 * (|b| + (2 * |v| - y))) := by
            refine mul_le_mul (hb y hy) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le ((norm_nonneg _).trans (hb y hy))
            have : |y| ≤ 2 * |v| - y := by
              rcases abs_cases y with ⟨h, _⟩ | ⟨h, _⟩ <;> rcases abs_cases v with ⟨h', _⟩ | ⟨h', _⟩ <;> linarith
            have := (nle b y).trans (add_le_add_left this |b|)
            have := mul_le_mul_of_nonneg_left this (by linarith : 0 ≤ (A - ζ.im) / 2)
            linarith
        _ = _ := by rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add, hK]; ring_nf
  have P2 : AnalyticAt ℂ (fun ζ => ∫ y in Ioi v, E (a + y * I) * exp (ζ * (a + y * I))) ζ := by
    refine analyticAt_integral_exp (ε := (B + ζ.im) / 2) (by linarith) (ca.aestronglyMeasurable measurableSet_Ioi)
      (by fun_prop : Continuous fun y : ℝ => (a + y * I : ℂ)).aestronglyMeasurable ?_
    obtain ⟨K, hK⟩ : ∃ K, K = ζ.re * a + (B + ζ.im) / 2 * (|a| + 2 * |v|) := ⟨_, rfl⟩
    have e : IntegrableOn (fun y : ℝ => C * Real.exp K * Real.exp (-((B + ζ.im) / 2) * y)) (Ioi v) :=
      (exp_neg_integrableOn_Ioi v (by linarith)).const_mul _
    refine e.mono' ?_ ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun y hy => ?_))
    · exact ((ca.norm).mul (by fun_prop)).aestronglyMeasurable measurableSet_Ioi
    · rw [mem_Ioi] at hy
      rw [norm_mul, norm_norm, Real.norm_eq_abs, Real.abs_exp, re_eq]
      calc _ ≤ C * Real.exp (-(B * y)) * Real.exp (ζ.re * a - ζ.im * y + (B + ζ.im) / 2 * (|a| + (2 * |v| + y))) := by
            refine mul_le_mul (ha y hy) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le ((norm_nonneg _).trans (ha y hy))
            have : |y| ≤ 2 * |v| + y := by
              rcases abs_cases y with ⟨h, _⟩ | ⟨h, _⟩ <;> rcases abs_cases v with ⟨h', _⟩ | ⟨h', _⟩ <;> linarith
            have := (nle a y).trans (add_le_add_left this |a|)
            have := mul_le_mul_of_nonneg_left this (by linarith : 0 ≤ (B + ζ.im) / 2)
            linarith
        _ = _ := by rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add, hK]; ring_nf
  have P3 : AnalyticAt ℂ (fun ζ => ∫ x in a..b, E (x + v * I) * exp (ζ * (x + v * I))) ζ := by
    simp only [intervalIntegral.integral_of_le hab]
    refine analyticAt_integral_exp (ε := 1) one_pos
      ((cv.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc)
      (by fun_prop : Continuous fun x : ℝ => (x + v * I : ℂ)).aestronglyMeasurable ?_
    exact (ContinuousOn.integrableOn_Icc (cv.norm.mul (by fun_prop))).mono_set Ioc_subset_Icc_self
  exact (P1.add P2).add (analyticAt_const.mul P3)

end Complex.HalfStrip
