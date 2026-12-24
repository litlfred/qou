import QOU.Transcendental.MathlibExt.VerticalLineShift
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.JapaneseBracket

/-!
# Moving a vertical line past a double pole

If `H` is holomorphic on the strip `a ≤ Re s ≤ b`, `a < 0 < b`, and `H(s)/s²` is integrable on both
edges and tends to `0` at both ends, then the two line integrals of `H(s)/s²` differ by `2π H'(0)`.

*Why.* `H(s)/s² = h(s)/s + H(0)/s²` with `h(s) = (H(s) − H(0))/s` holomorphic and `h(0) = H'(0)`.
The first term has a simple pole. The second has the antiderivative `−H(0)/s`, which tends to `0`,
so its integral over any vertical line is `0`.

Archimedean step: T3 integral_vertical_sub_eq_deriv
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set

namespace Complex

/-- **A vertical line moved past a double pole at `0`** picks up `2π H'(0)`. -/
theorem integral_vertical_sub_eq_deriv {H : ℂ → ℂ} {a b : ℝ} {U : Set ℂ} {B : ℝ → ℝ}
    (ha0 : a < 0) (hb0 : 0 < b) (hU : IsOpen U) (hsub : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → s ∈ U)
    (hH : DifferentiableOn ℂ H U) (hB : Tendsto B atTop (𝓝 0))
    (hbd : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → 1 ≤ |s.im| → ‖H s / s ^ 2‖ ≤ B |s.im|)
    (ha : Integrable fun y : ℝ => H (a + y * I) / (a + y * I : ℂ) ^ 2)
    (hb : Integrable fun y : ℝ => H (b + y * I) / (b + y * I : ℂ) ^ 2) :
    (∫ y : ℝ, H (b + y * I) / (b + y * I : ℂ) ^ 2) - ∫ y : ℝ, H (a + y * I) / (a + y * I : ℂ) ^ 2 =
      2 * Real.pi * deriv H 0 := by
  have hne : ∀ c : ℝ, c ≠ 0 → ∀ y : ℝ, (c + y * I : ℂ) ≠ 0 := fun c hc y h => hc (by
    have := congrArg re h; simpa using this)
  -- the integral of `1/s²`
  have hint : ∀ c : ℝ, c ≠ 0 → Integrable fun y : ℝ => ((c + y * I : ℂ) ^ 2)⁻¹ := by
    intro c hc
    have h1 : Integrable fun y : ℝ => (1 + (c⁻¹ * y) ^ 2)⁻¹ :=
      integrable_inv_one_add_sq.comp_mul_left' (inv_ne_zero hc)
    refine (h1.const_mul (c ^ 2)⁻¹).mono'
      (Continuous.aestronglyMeasurable (Continuous.inv₀ (by fun_prop)
        fun y => pow_ne_zero 2 (hne c hc y))) (Eventually.of_forall fun y => le_of_eq ?_)
    rw [norm_inv, norm_pow, ← normSq_eq_norm_sq, normSq_add_mul_I]
    field_simp
  have hzero : ∀ c : ℝ, c ≠ 0 → ∫ y : ℝ, ((c + y * I : ℂ) ^ 2)⁻¹ = 0 := by
    intro c hc
    have hd : ∀ y : ℝ, HasDerivAt (fun y : ℝ => I * (c + y * I : ℂ)⁻¹) ((c + y * I : ℂ) ^ 2)⁻¹ y := by
      intro y
      have h1 : HasDerivAt (fun s : ℂ => (c + s * I : ℂ)) I (y : ℂ) := by
        simpa using ((hasDerivAt_id (y : ℂ)).mul_const I).const_add (c : ℂ)
      refine ((h1.fun_inv (hne c hc y)).const_mul I).comp_ofReal.congr_deriv ?_
      rw [mul_div_assoc', mul_neg, I_mul_I, neg_neg, one_div]
    have hl : ∀ l : Filter ℝ, Tendsto (fun y : ℝ => |y|) l atTop →
        Tendsto (fun y : ℝ => I * (c + y * I : ℂ)⁻¹) l (𝓝 0) := by
      intro l hl
      have h2 : Tendsto (fun y : ℝ => ‖(c + y * I : ℂ)‖) l atTop :=
        tendsto_atTop_mono (fun y => by simpa using abs_im_le_norm (c + y * I : ℂ)) hl
      simpa using (tendsto_inv₀_cobounded.comp (tendsto_norm_atTop_iff_cobounded.1 h2)).const_mul I
    simpa using integral_of_hasDerivAt_of_tendsto hd (hint c hc)
      (hl _ tendsto_abs_atBot_atTop) (hl _ tendsto_abs_atTop_atTop)
  have h0U : (0 : ℂ) ∈ U := hsub 0 (by simpa using ha0.le) (by simpa using hb0.le)
  have split : ∀ s : ℂ, s ≠ 0 → dslope H 0 s / (s - (0 : ℝ)) = H s / s ^ 2 - H 0 * (s ^ 2)⁻¹ := by
    intro s hs
    rw [dslope_of_ne _ hs, slope_def_field, ofReal_zero, sub_zero]
    field_simp
  have key := integral_vertical_sub_eq_residue (h := dslope H 0) (p := 0)
    (B := fun y => B y + ‖H 0‖ * (y ^ 2)⁻¹) ha0 hb0 hU hsub
    ((differentiableOn_dslope (hU.mem_nhds h0U)).2 hH)
    (by
      have : Tendsto (fun y : ℝ => ‖H 0‖ * (y ^ 2)⁻¹) atTop (𝓝 (‖H 0‖ * 0)) :=
        (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop two_ne_zero)).const_mul _
      simpa using hB.add this)
    (fun s h1 h2 h3 => by
      have hs : s ≠ 0 := by rintro rfl; simp at h3; linarith
      rw [split s hs]
      refine (norm_sub_le _ _).trans (add_le_add (hbd s h1 h2 h3) ?_)
      rw [norm_mul, norm_inv, norm_pow]
      have : |s.im| ≤ ‖s‖ := abs_im_le_norm s
      gcongr)
    ((ha.sub ((hint a ha0.ne).const_mul (H 0))).congr
      (Eventually.of_forall fun y => (split _ (hne a ha0.ne y)).symm))
    ((hb.sub ((hint b hb0.ne').const_mul (H 0))).congr
      (Eventually.of_forall fun y => (split _ (hne b hb0.ne' y)).symm))
  simp only [split _ (hne a ha0.ne _), split _ (hne b hb0.ne' _)] at key
  rw [integral_sub hb ((hint b hb0.ne').const_mul _), integral_sub ha ((hint a ha0.ne).const_mul _),
    integral_const_mul, integral_const_mul, hzero _ ha0.ne, hzero _ hb0.ne', mul_zero, sub_zero,
    sub_zero] at key
  simpa using key

end Complex
