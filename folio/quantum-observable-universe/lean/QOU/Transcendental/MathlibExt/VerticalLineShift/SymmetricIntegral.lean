/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Tactic

/-!
# The symmetric integral of `1/(α + iy)`

The integral over `[-T, T]` keeps only the even part `α/(α² + y²)`, whose integral over `ℝ` is `±π`.

Archimedean step: T3 `tendsto_integral_inv_add_mul_I`
-/

set_option autoImplicit false

namespace Complex

open MeasureTheory Set Filter Topology intervalIntegral

/-- **Symmetric integral of `1/(α + iy)` along a vertical line**: it tends to `π` for `α > 0` and to `-π`
for `α < 0`. -/
theorem tendsto_integral_inv_add_mul_I {α : ℝ} (hα : α ≠ 0) :
    Tendsto (fun T : ℝ => ∫ y in (-T)..T, ((α : ℂ) + y * I)⁻¹) atTop
      (𝓝 ((SignType.sign α : ℝ) * Real.pi : ℝ)) := by
  have hne : ∀ {α : ℝ}, α ≠ 0 → ∀ y : ℝ, (α : ℂ) + y * I ≠ 0 := fun hα y h =>
    hα (by simpa using congrArg re h)
  have hpos : ∀ {α : ℝ}, 0 < α →
      Tendsto (fun T : ℝ => ∫ y in (-T)..T, ((α : ℂ) + y * I)⁻¹) atTop (𝓝 (Real.pi : ℂ)) := by
    intro α hα
    have hint : Integrable fun y : ℝ => (1 + (α⁻¹ * y) ^ 2)⁻¹ :=
      (integrable_inv_one_add_sq.comp_mul_left' (inv_ne_zero hα.ne'))
    have hval : ∫ y : ℝ, (1 + (α⁻¹ * y) ^ 2)⁻¹ = α * Real.pi := by
      rw [Measure.integral_comp_mul_left (fun x : ℝ => (1 + x ^ 2)⁻¹) α⁻¹,
        integral_univ_inv_one_add_sq]
      simp [abs_of_pos hα]
    have hlim : Tendsto (fun T : ℝ => ∫ y in (-T)..T, (1 + (α⁻¹ * y) ^ 2)⁻¹) atTop
        (𝓝 (α * Real.pi)) := by
      rw [← hval]
      exact intervalIntegral_tendsto_integral hint tendsto_neg_atTop_atBot tendsto_id
    have heq : ∀ T : ℝ, ∫ y in (-T)..T, ((α : ℂ) + y * I)⁻¹
        = ((α⁻¹ * ∫ y in (-T)..T, (1 + (α⁻¹ * y) ^ 2)⁻¹ : ℝ) : ℂ) := by
      intro T
      have hneg : ∫ y in (-T)..T, ((α : ℂ) + y * I)⁻¹
          = ∫ y in (-T)..T, ((α : ℂ) - y * I)⁻¹ := by
        have := integral_comp_neg (a := -T) (b := T) (fun y : ℝ => ((α : ℂ) + y * I)⁻¹)
        rw [neg_neg] at this
        rw [← this]
        refine integral_congr fun y _ => ?_
        simp [sub_eq_add_neg]
      have hc1 : IntervalIntegrable (fun y : ℝ => ((α : ℂ) + y * I)⁻¹) volume (-T) T := (Continuous.inv₀ (f := fun y : ℝ => (α : ℂ) + y * I) (by fun_prop)
        (hne hα.ne')).intervalIntegrable (μ := volume) (-T) T
      have hc2 : IntervalIntegrable (fun y : ℝ => ((α : ℂ) - y * I)⁻¹) volume (-T) T := by
        refine Continuous.intervalIntegrable (Continuous.inv₀ (by fun_prop) fun y => ?_) _ _
        have := hne hα.ne' (-y)
        simpa [sub_eq_add_neg] using this
      have h2 : (2 : ℂ) * ∫ y in (-T)..T, ((α : ℂ) + y * I)⁻¹
          = 2 * ((α⁻¹ * ∫ y in (-T)..T, (1 + (α⁻¹ * y) ^ 2)⁻¹ : ℝ) : ℂ) := by
        rw [two_mul]; nth_rewrite 2 [hneg]
        rw [← integral_add hc1 hc2, ofReal_mul, ← intervalIntegral.integral_ofReal,
          ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
        refine integral_congr fun y _ => ?_
        have h1 := hne hα.ne' y
        have h3 : (α : ℂ) - y * I ≠ 0 := by
          have := hne hα.ne' (-y)
          simpa [sub_eq_add_neg] using this
        have hα' : (α : ℂ) ≠ 0 := ofReal_ne_zero.2 hα.ne'
        have h4 : (1 + ((α : ℂ)⁻¹ * y) ^ 2) ≠ 0 := by
          have : (0 : ℝ) < 1 + (α⁻¹ * y) ^ 2 := by positivity
          exact_mod_cast this.ne'
        have h5 : (α : ℂ) ^ 2 + y ^ 2 = (α + y * I) * (α - y * I) := by
          ring_nf; rw [I_sq]; ring
        have h6 : 1 + ((α : ℂ)⁻¹ * y) ^ 2 = (α : ℂ)⁻¹ ^ 2 * ((α + y * I) * (α - y * I)) := by
          rw [← h5]; field_simp
        push_cast
        rw [h6]
        field_simp
        ring
      exact mul_left_cancel₀ two_ne_zero h2
    simp_rw [heq]
    have := (continuous_ofReal.tendsto _).comp (hlim.const_mul α⁻¹)
    rw [show α⁻¹ * (α * Real.pi) = Real.pi by field_simp] at this
    exact this
  rcases lt_or_gt_of_ne hα with h | h
  · rw [sign_neg h]
    have h1 := (hpos (neg_pos.2 h)).neg
    simp only [SignType.coe_neg_one, neg_mul, one_mul, ofReal_neg]
    refine h1.congr fun T => ?_
    have := integral_comp_neg (a := -T) (b := T) (fun y : ℝ => ((α : ℂ) + y * I)⁻¹)
    rw [neg_neg] at this
    rw [← this, ← intervalIntegral.integral_neg]
    refine integral_congr fun y _ => ?_
    simp only [ofReal_neg]
    rw [← inv_neg]; congr 1; ring
  · rw [sign_pos h]
    simpa using hpos h

end Complex
