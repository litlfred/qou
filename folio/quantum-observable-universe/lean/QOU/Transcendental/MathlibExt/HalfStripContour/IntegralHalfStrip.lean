import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# Cauchy's theorem in a half strip

One step of the chain in `HalfStripContour.lean`.

Apply Cauchy's theorem to rectangles of growing height. The upper edge tends to zero.

Archimedean step: T3 integral_halfStrip
-/

set_option autoImplicit false

namespace Complex.HalfStrip

open Set Filter Topology MeasureTheory

/-- **Cauchy's theorem in the half strip `a ≤ Re s ≤ b`, `Im s ≥ v`.** -/
theorem integral_halfStrip {f : ℂ → ℂ} {a b v C η : ℝ} (hab : a ≤ b) (hη : 0 < η)
    (hf : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → v ≤ s.im → DifferentiableAt ℂ f s)
    (hC : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → v ≤ s.im → ‖f s‖ ≤ C * Real.exp (-(η * s.im))) :
    IntegrableOn (fun y : ℝ => f (a + y * I)) (Ioi v) ∧ IntegrableOn (fun y : ℝ => f (b + y * I)) (Ioi v) ∧
    ∫ y in Ioi v, f (b + y * I) = (∫ y in Ioi v, f (a + y * I)) + I * ∫ x in a..b, f (x + v * I) := by
  have int : ∀ c : ℝ, a ≤ c → c ≤ b → IntegrableOn (fun y : ℝ => f (c + y * I)) (Ioi v) := by
    intro c h1 h2
    have e : IntegrableOn (fun y : ℝ => C * Real.exp (-η * y)) (Ioi v) := (exp_neg_integrableOn_Ioi v hη).const_mul C
    refine Integrable.mono' e (ContinuousOn.aestronglyMeasurable (fun y hy => ?_) measurableSet_Ioi)
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun y hy => ?_))
    · have := (hf (c + y * I) (by simpa using h1) (by simpa using h2) (by simpa using (mem_Ioi.1 hy).le)).continuousAt
      exact (this.comp (f := fun y : ℝ => (c + y * I : ℂ)) (by fun_prop)).continuousWithinAt
    · simpa using hC (c + y * I) (by simpa using h1) (by simpa using h2) (by simpa using (mem_Ioi.1 hy).le)
  refine ⟨int a le_rfl hab, int b hab le_rfl, ?_⟩
  have ta := intervalIntegral_tendsto_integral_Ioi v (int a le_rfl hab) tendsto_id
  have tb := intervalIntegral_tendsto_integral_Ioi v (int b hab le_rfl) tendsto_id
  have tt : Tendsto (fun T : ℝ => ∫ x in a..b, f (x + T * I)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun T : ℝ => C * Real.exp (-(η * T)) * |b - a|) atTop (𝓝 0) := by
      simpa using ((Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hη)).const_mul C).mul_const |b - a|
    refine squeeze_zero_norm' ?_ h1
    filter_upwards [eventually_ge_atTop v] with T hT
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun x hx => ?_
    rw [uIoc_of_le hab] at hx
    simpa using hC (x + T * I) (by simpa using hx.1.le) (by simpa using hx.2) (by simpa using hT)
  have key : ∀ᶠ T : ℝ in atTop, (∫ y in v..T, f (b + y * I)) =
      (∫ y in v..T, f (a + y * I)) + I * (∫ x in a..b, f (x + v * I)) - I * ∫ x in a..b, f (x + T * I) := by
    filter_upwards [eventually_ge_atTop v] with T hT
    have := integral_boundary_rect_eq_zero_of_differentiableOn f (a + v * I) (b + T * I) (by
      intro s hs
      simp only [mem_reProdIm, add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
        add_zero, add_im, mul_im, zero_add, uIcc_of_le hab, uIcc_of_le hT] at hs
      exact (hf s hs.1.1 hs.1.2 hs.2.1).differentiableWithinAt)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
        add_zero, add_im, mul_im, zero_add, smul_eq_mul] at this
    linear_combination (-I) * this + ((∫ y in v..T, f (b + y * I)) - ∫ y in v..T, f (a + y * I)) * I_sq
  have := (ta.add_const (I * ∫ x in a..b, f (x + v * I))).sub (tt.const_mul I)
  rw [mul_zero, sub_zero] at this
  exact tendsto_nhds_unique tb (this.congr' (key.mono fun T h => h.symm))

end Complex.HalfStrip
