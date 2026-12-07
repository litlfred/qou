import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Uniform tail bound for deep truncations of the brane-tower product

Bean `qou-9f4h`; preregistration `docs/audits/2026-12-07-klambda-two-row-prereg.md`.

The exhaustive depth test decides every function `k : blocks → ℕ`, infinitely many, with
finitely many computed values: one option stands for all depths `k ≥ K`. That step rests on the
bound below, applied to `x_j = q^{−j} μ` for `K < j ≤ k`:

`‖Π_{j ∈ s} (1 − x_j)⁻¹ − 1‖ ≤ exp(2 Σ_{j ∈ s} ‖x_j‖) − 1` whenever every `2‖x_j‖ ≤ 1`.

So `Φ^{[≤k]}(μ) = Φ^{[≤K]}(μ) · Π_{K<j≤k}(1 − q^{−j}μ)⁻¹` lies within
`‖Φ^{[≤K]}(μ)‖ (exp(2 Σ_{j>K} ‖q^{−j}μ‖) − 1)` of `Φ^{[≤K]}(μ)` for every `k ≥ K`, and
`geom_tail_le` bounds the sum by `‖μ‖ q^{−K}/(q − 1)`. Any normed field; no measured value,
no `q₀`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.MTower.TwoRowDepth

open Finset

section Ring

variable {R : Type*} [NormedCommRing R] [NormOneClass R]

/-- **Product perturbation.** `‖Π(1 + y_i) − 1‖ ≤ Π(1 + ‖y_i‖) − 1`. -/
theorem norm_prod_one_add_sub_one_le {ι : Type*} (s : Finset ι) (y : ι → R) :
    ‖∏ i ∈ s, (1 + y i) - 1‖ ≤ ∏ i ∈ s, (1 + ‖y i‖) - 1 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [prod_insert ha, prod_insert ha]
    set P := ∏ i ∈ s, (1 + y i)
    set Q := ∏ i ∈ s, (1 + ‖y i‖)
    have hP : ‖P‖ ≤ Q := by
      calc ‖P‖ = ‖(P - 1) + 1‖ := by rw [sub_add_cancel]
        _ ≤ ‖P - 1‖ + ‖(1 : R)‖ := norm_add_le _ _
        _ ≤ (Q - 1) + 1 := by rw [norm_one]; linarith
        _ = Q := by ring
    have key : (1 + y a) * P - 1 = (P - 1) + y a * P := by ring
    rw [key]
    calc ‖(P - 1) + y a * P‖ ≤ ‖P - 1‖ + ‖y a * P‖ := norm_add_le _ _
      _ ≤ ‖P - 1‖ + ‖y a‖ * ‖P‖ := by gcongr; exact norm_mul_le _ _
      _ ≤ (Q - 1) + ‖y a‖ * Q := by gcongr
      _ = (1 + ‖y a‖) * Q - 1 := by ring

end Ring

/-- `Π(1 + a_i) ≤ exp(Σ a_i)` for nonnegative reals. -/
theorem prod_one_add_le_exp_sum {ι : Type*} (s : Finset ι) (a : ι → ℝ) (ha : ∀ i ∈ s, 0 ≤ a i) :
    ∏ i ∈ s, (1 + a i) ≤ Real.exp (∑ i ∈ s, a i) := by
  rw [Real.exp_sum]
  apply prod_le_prod
  · intro i hi; linarith [ha i hi]
  · intro i _; linarith [Real.add_one_le_exp (a i)]

section Field

variable {𝕜 : Type*} [NormedField 𝕜]

/-- **One factor.** If `2‖x‖ ≤ 1` then `‖(1 − x)⁻¹ − 1‖ ≤ 2‖x‖`. -/
theorem norm_inv_one_sub_sub_one_le (x : 𝕜) (hx : 2 * ‖x‖ ≤ 1) :
    ‖(1 - x)⁻¹ - 1‖ ≤ 2 * ‖x‖ := by
  have hlow : 1 - ‖x‖ ≤ ‖1 - x‖ := by
    have := norm_sub_norm_le (1 : 𝕜) x
    rw [norm_one] at this; linarith
  have hpos : 0 < ‖1 - x‖ := by linarith [norm_nonneg x]
  have hne : (1 : 𝕜) - x ≠ 0 := norm_pos_iff.mp hpos
  have hid : (1 - x)⁻¹ - 1 = x * (1 - x)⁻¹ := by field_simp; ring
  rw [hid, norm_mul, norm_inv]
  rw [mul_inv_le_iff₀ hpos]
  have : 1 ≤ 2 * ‖1 - x‖ := by linarith
  nlinarith [norm_nonneg x]

/-- **The tail bound.** If every `2‖x_j‖ ≤ 1`, then
`‖Π_{j∈s}(1 − x_j)⁻¹ − 1‖ ≤ exp(2 Σ_{j∈s} ‖x_j‖) − 1`. -/
theorem norm_prod_inv_sub_one_le {ι : Type*} (s : Finset ι) (x : ι → 𝕜)
    (hx : ∀ j ∈ s, 2 * ‖x j‖ ≤ 1) :
    ‖∏ j ∈ s, (1 - x j)⁻¹ - 1‖ ≤ Real.exp (2 * ∑ j ∈ s, ‖x j‖) - 1 := by
  have h1 : ∏ j ∈ s, (1 - x j)⁻¹ = ∏ j ∈ s, (1 + ((1 - x j)⁻¹ - 1)) := by
    apply prod_congr rfl; intro j _; ring
  rw [h1]
  calc ‖∏ j ∈ s, (1 + ((1 - x j)⁻¹ - 1)) - 1‖
      ≤ ∏ j ∈ s, (1 + ‖(1 - x j)⁻¹ - 1‖) - 1 := norm_prod_one_add_sub_one_le s _
    _ ≤ ∏ j ∈ s, (1 + 2 * ‖x j‖) - 1 := by
        gcongr with j hj
        exact norm_inv_one_sub_sub_one_le (x j) (hx j hj)
    _ ≤ Real.exp (∑ j ∈ s, 2 * ‖x j‖) - 1 := by
        gcongr
        exact prod_one_add_le_exp_sum s _ (fun j _ => by positivity)
    _ = Real.exp (2 * ∑ j ∈ s, ‖x j‖) - 1 := by rw [mul_sum]

end Field

/-- **Geometric tail.** For `0 ≤ r < 1`, `Σ_{j<n} r^{K+1+j} ≤ r^{K+1}/(1 − r)`; with
`r = q⁻¹` the right side is `q^{−K}/(q − 1)`. -/
theorem geom_tail_le (r : ℝ) (h0 : 0 ≤ r) (h1 : r < 1) (K n : ℕ) :
    ∑ j ∈ range n, r ^ (K + 1 + j) ≤ r ^ (K + 1) / (1 - r) := by
  have hpos : 0 < 1 - r := by linarith
  rw [le_div_iff₀ hpos]
  have hid : (∑ j ∈ range n, r ^ (K + 1 + j)) * (1 - r) = r ^ (K + 1) * (1 - r ^ n) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ, add_mul, ih]; ring
  rw [hid]
  have : 0 ≤ r ^ n := pow_nonneg h0 n
  have : 0 ≤ r ^ (K + 1) := pow_nonneg h0 _
  nlinarith

end QOU.Transcendental.MassTheory.MTower.TwoRowDepth
