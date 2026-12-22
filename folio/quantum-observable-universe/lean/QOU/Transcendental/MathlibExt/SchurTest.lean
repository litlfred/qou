/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Integral.MeanInequalities
import Mathlib.MeasureTheory.Measure.Prod

/-!
# Schur's test in `L²`

A nonnegative kernel whose integral in each variable is at most `C` defines an operator of norm at
most `C` on `L²`. The square of `∫ v K` is at most `(∫ v² K)(∫ K)` by the Cauchy–Schwarz
inequality, and the order of integration can be exchanged.

Archimedean step: T3 `lintegral_sq_kernel_le`
-/

namespace MathlibExt

open MeasureTheory ENNReal

/-- **Schur's test** for a nonnegative kernel on `L²`. -/
theorem lintegral_sq_kernel_le {α : Type*} [MeasurableSpace α] {μ : Measure α} [SFinite μ]
    {K : α → α → ℝ≥0∞} (hK : Measurable (Function.uncurry K)) {v : α → ℝ≥0∞}
    (hv : AEMeasurable v μ) {C : ℝ≥0∞} (h₁ : ∀ y, ∫⁻ x, K x y ∂μ ≤ C)
    (h₂ : ∀ x, ∫⁻ y, K x y ∂μ ≤ C) :
    ∫⁻ y, (∫⁻ x, v x * K x y ∂μ) ^ 2 ∂μ ≤ C ^ 2 * ∫⁻ x, v x ^ 2 ∂μ := by
  have hKy : ∀ y, Measurable fun x => K x y := fun y => hK.comp measurable_prodMk_right
  have sq : ∀ a : ℝ≥0∞, (a ^ (1 / 2 : ℝ)) ^ (2 : ℝ) = a := fun a => by
    rw [← ENNReal.rpow_mul]; norm_num
  have cs : ∀ y, (∫⁻ x, v x * K x y ∂μ) ^ 2 ≤ C * ∫⁻ x, v x ^ 2 * K x y ∂μ := by
    intro y
    have hr : Measurable fun x => K x y ^ (1 / 2 : ℝ) := (hKy y).pow_const _
    have h := ENNReal.lintegral_mul_le_Lp_mul_Lq μ Real.HolderConjugate.two_two
      (hv.mul hr.aemeasurable) hr.aemeasurable
    have e1 : ∀ x, (((fun x => v x * K x y ^ (1 / 2 : ℝ)) * fun x => K x y ^ (1 / 2 : ℝ)) x)
        = v x * K x y := by
      intro x
      simp only [Pi.mul_apply]
      rw [mul_assoc, ← ENNReal.rpow_add_of_nonneg _ _ (by norm_num) (by norm_num)]
      norm_num
    have e2 : ∀ x, (v x * K x y ^ (1 / 2 : ℝ)) ^ (2 : ℝ) = v x ^ 2 * K x y := by
      intro x
      rw [ENNReal.mul_rpow_of_nonneg _ _ (by norm_num), sq, ENNReal.rpow_two]
    simp only [Pi.mul_apply] at h
    simp only [Pi.mul_apply] at e1
    simp_rw [e1, e2, sq] at h
    calc _ ≤ ((∫⁻ x, v x ^ 2 * K x y ∂μ) ^ (1 / 2 : ℝ) * (∫⁻ x, K x y ∂μ) ^ (1 / 2 : ℝ)) ^ 2 :=
          pow_le_pow_left' h 2
      _ = (∫⁻ x, v x ^ 2 * K x y ∂μ) * ∫⁻ x, K x y ∂μ := by
          rw [mul_pow, ← ENNReal.rpow_two, ← ENNReal.rpow_two, sq, sq]
      _ ≤ C * ∫⁻ x, v x ^ 2 * K x y ∂μ := by
          rw [mul_comm]; exact mul_le_mul_right' (h₁ y) _
  have hswap : AEMeasurable (Function.uncurry fun y x => v x ^ 2 * K x y) (μ.prod μ) := by
    refine AEMeasurable.mul ?_ (hK.comp measurable_swap).aemeasurable
    exact (hv.pow_const 2).comp_quasiMeasurePreserving Measure.quasiMeasurePreserving_snd
  calc _ ≤ ∫⁻ y, C * ∫⁻ x, v x ^ 2 * K x y ∂μ ∂μ := lintegral_mono cs
    _ = C * ∫⁻ y, ∫⁻ x, v x ^ 2 * K x y ∂μ ∂μ :=
        lintegral_const_mul'' _ hswap.lintegral_prod_right'
    _ = C * ∫⁻ x, ∫⁻ y, v x ^ 2 * K x y ∂μ ∂μ := by rw [lintegral_lintegral_swap hswap]
    _ = C * ∫⁻ x, v x ^ 2 * ∫⁻ y, K x y ∂μ ∂μ := by
        congr 1
        exact lintegral_congr fun x =>
          lintegral_const_mul _ (hK.comp measurable_prodMk_left)
    _ ≤ C * ∫⁻ x, v x ^ 2 * C ∂μ := by
        gcongr with x; exact h₂ x
    _ = C ^ 2 * ∫⁻ x, v x ^ 2 ∂μ := by
        rw [lintegral_mul_const'' _ (hv.pow_const 2), pow_two, mul_assoc, mul_comm _ C]

end MathlibExt
