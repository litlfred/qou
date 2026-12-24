import QOU.Transcendental.ExpSum.EulerMaclaurin
import Mathlib.Analysis.PSeries

/-!
# Uniform Fourier truncation of `P₂`

`|P₂(t) − (1/π²) ∑_{n≤H} cos(2πnt)/n²| ≤ 2/(π²(H+1))` for every real `t`, from the Fourier series of
the Bernoulli polynomial `B₂` (Mathlib's `hasSum_one_div_nat_pow_mul_cos`) and the tail bound
`∑_{H<n<M} 1/n² ≤ 2/(H+1)`.

Archimedean step: T3 P2_trunc
-/

open Real Finset

namespace QOU.EulerMaclaurin



set_option maxHeartbeats 1000000 in
/-- **Uniform Fourier truncation of `P₂`.** -/
theorem P2_trunc (t : ℝ) (H : ℕ) :
    |Pk 2 t - (1 / π ^ 2) * ∑ n ∈ range (H + 1), 1 / (n : ℝ) ^ 2 * Real.cos (2 * π * n * t)| ≤
      2 / (π ^ 2 * (H + 1)) := by
  have bernoulliFun_two : ∀ (x : ℝ), bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
    intro x
    simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]
    ring
  have hx : Int.fract t ∈ Set.Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg t, (Int.fract_lt_one t).le⟩
  have hs := hasSum_one_div_nat_pow_mul_cos (k := 1) one_ne_zero hx
  have hcos : ∀ n : ℕ, Real.cos (2 * π * n * Int.fract t) = Real.cos (2 * π * n * t) := by
    intro n
    rw [Int.fract, show 2 * π * n * (t - ⌊t⌋) = 2 * π * n * t - ((n * ⌊t⌋ : ℤ) : ℝ) * (2 * π) by
      push_cast; ring, Real.cos_sub_int_mul_two_pi]
  simp only [mul_one, hcos] at hs
  have hval : ((-1 : ℝ) ^ (1 + 1) * (2 * π) ^ 2 / 2 / ((Nat.factorial 2 : ℕ) : ℝ) *
      (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 2)).eval (Int.fract t)) =
      π ^ 2 * Pk 2 t := by
    rw [Pk, bernoulliFun]; norm_num [Nat.factorial]; left; ring
  rw [hval] at hs
  set f : ℕ → ℝ := fun n => 1 / (n : ℝ) ^ 2 * Real.cos (2 * π * n * t)
  have hT := hs.tendsto_sum_nat
  have hbound : ∀ M, H + 1 ≤ M →
      |∑ n ∈ range M, f n - ∑ n ∈ range (H + 1), f n| ≤ 2 / (H + 1) := by
    intro M hM
    rw [← Finset.sum_Ico_eq_sub _ hM]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have : ∑ n ∈ Ico (H + 1) M, |f n| ≤ ∑ n ∈ Ioo H M, ((n : ℝ) ^ 2)⁻¹ := by
      rw [show Ioo H M = Ico (H + 1) M by ext n; simp only [mem_Ioo, mem_Ico]; omega]
      refine sum_le_sum fun n _ => ?_
      simp only [f, abs_mul, one_div, abs_inv, abs_pow, Nat.abs_cast]
      exact mul_le_of_le_one_right (by positivity) (Real.abs_cos_le_one _)
    exact this.trans (by have := sum_Ioo_inv_sq_le (α := ℝ) H M; push_cast at this ⊢; exact this)
  have hlim : |π ^ 2 * Pk 2 t - ∑ n ∈ range (H + 1), f n| ≤ 2 / (H + 1) := by
    have hc : Filter.Tendsto (fun M => |∑ n ∈ range M, f n - ∑ n ∈ range (H + 1), f n|)
        Filter.atTop (nhds |π ^ 2 * Pk 2 t - ∑ n ∈ range (H + 1), f n|) :=
      ((hT.sub_const _).abs)
    exact le_of_tendsto hc (Filter.eventually_atTop.2 ⟨H + 1, hbound⟩)
  have hπ : 0 < π ^ 2 := by positivity
  rw [show Pk 2 t - (1 / π ^ 2) * ∑ n ∈ range (H + 1), f n =
      (π ^ 2 * Pk 2 t - ∑ n ∈ range (H + 1), f n) / π ^ 2 by field_simp]
  rw [abs_div, abs_of_pos hπ, div_le_iff₀ hπ]
  calc |π ^ 2 * Pk 2 t - ∑ n ∈ range (H + 1), f n| ≤ 2 / (H + 1) := hlim
    _ = 2 / (π ^ 2 * (H + 1)) * π ^ 2 := by field_simp

end QOU.EulerMaclaurin
