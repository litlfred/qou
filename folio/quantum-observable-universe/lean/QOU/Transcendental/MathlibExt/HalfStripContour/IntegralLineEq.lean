import QOU.Transcendental.MathlibExt.HalfStripContour.IntegralHalfStrip
import Mathlib.MeasureTheory.Measure.Lebesgue.Integral

/-!
# Moving a vertical line of integration

Cauchy's theorem in the upper and in the lower half of the strip. The two horizontal edges at height `0` cancel.

Archimedean step: T3 integral_line_eq
-/

set_option autoImplicit false

namespace Complex.HalfStrip

open Set Filter Topology MeasureTheory

/-- **A function that decays exponentially in a closed vertical strip has the same integral over both edges.** -/
theorem integral_line_eq {f : ℂ → ℂ} {a b C η : ℝ} (hab : a ≤ b) (hη : 0 < η)
    (df : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → DifferentiableAt ℂ f s)
    (bd : ∀ x y : ℝ, a ≤ x → x ≤ b → ‖f (x + y * I)‖ ≤ C * Real.exp (-(η * |y|))) :
    Integrable (fun y : ℝ => f (b + y * I)) ∧ ∫ y : ℝ, f (a + y * I) = ∫ y : ℝ, f (b + y * I) := by
  obtain ⟨u1, u2, u3⟩ := integral_halfStrip (f := f) (v := 0) (C := C) hab hη (fun s s1 s2 _ => df s s1 s2)
    (fun s s1 s2 s3 => by have := bd s.re s.im s1 s2; rwa [re_add_im, abs_of_nonneg s3] at this)
  obtain ⟨w1, w2, w3⟩ := integral_halfStrip (f := fun s => f (-s)) (a := -b) (b := -a) (v := 0) (C := C) (by linarith) hη
    (fun s s1 s2 _ => (df (-s) (by simp; linarith) (by simp; linarith)).comp s (f := fun s : ℂ => -s) (by fun_prop))
    (fun s s1 s2 s3 => by
      have := bd (-s).re (-s).im (by simp; linarith) (by simp; linarith)
      rwa [re_add_im, neg_im, abs_neg, abs_of_nonneg s3] at this)
  have neg_line : ∀ c y : ℝ, -(((-c : ℝ) : ℂ) + y * I) = c + ((-y : ℝ) : ℂ) * I := fun c y => by push_cast; ring
  simp only [neg_line] at w1 w2 w3
  have lo : ∀ c : ℝ, IntegrableOn (fun y : ℝ => f (c + ((-y : ℝ) : ℂ) * I)) (Ioi 0) →
      IntegrableOn (fun y : ℝ => f (c + y * I)) (Iic 0) := by
    intro c hc
    simpa using (integrableOn_Iic_iff_integrableOn_Iio (b := (0 : ℝ))).2
      ((integrable_indicator_iff measurableSet_Iio).1 (by
        have h2 := ((integrable_indicator_iff measurableSet_Ioi).2 hc).comp_neg
        refine h2.congr (Eventually.of_forall fun y => ?_)
        by_cases hy : y < 0 <;> simp [indicator, hy]))
  have sp : ∀ c : ℝ, IntegrableOn (fun y : ℝ => f (c + ((-y : ℝ) : ℂ) * I)) (Ioi 0) →
      IntegrableOn (fun y : ℝ => f (c + y * I)) (Ioi 0) →
      ∫ y : ℝ, f (c + y * I) = (∫ y in Ioi (0 : ℝ), f (c + ((-y : ℝ) : ℂ) * I)) + ∫ y in Ioi (0 : ℝ), f (c + y * I) := by
    intro c h1 h2
    rw [← intervalIntegral.integral_Iic_add_Ioi (lo c h1) h2,
      integral_comp_neg_Ioi (0 : ℝ) fun y : ℝ => f (c + y * I), neg_zero]
  refine ⟨?_, ?_⟩
  · rw [← integrableOn_univ, ← Iic_union_Ioi (a := (0 : ℝ))]; exact (lo b w1).union u2
  · rw [sp a w2 u1, sp b w1 u2, u3, w3]
    have : ∫ x in (-b)..(-a), f (-(x + ((0 : ℝ) : ℂ) * I)) = ∫ x in a..b, f (x + ((0 : ℝ) : ℂ) * I) := by
      have e := intervalIntegral.integral_comp_neg (a := -b) (b := -a) fun x : ℝ => f (x + ((0 : ℝ) : ℂ) * I)
      rw [neg_neg, neg_neg] at e
      rw [← e]
      refine intervalIntegral.integral_congr fun x _ => ?_
      simp
    rw [this]; ring

end Complex.HalfStrip
