import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints.ArchimedeanLimitNegOne
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative.ArchimedeanLimitNegIoo

/-!
# `ArchimedeanLimitEndpoints`, step 4 of 5: `archimedeanLimit_shifted_one`

Split from `QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 archimedeanLimit_shifted_one
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer

/-- **Shifted-index Faddeev limit at `x = 1` (Owner Default B1).**
    With the classical `(q; q)_n = ∏_{k=1}^n (1 - q^k)` partial product
    `partialProductShiftedOne q n = (q; q)_n⁻¹`, the Faddeev-rescaled log-product
    converges to `LiTwo 1` as `q → 1⁻` and `n(1 - q) → ∞`. -/
theorem archimedeanLimit_shifted_one :
    ∀ ε > (0 : ℝ),
      ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
        (1 - δ < q) ∧ (q < 1) ∧ (n : ℝ) * (1 - q) > δ⁻¹ →
          ‖(1 - q) * Real.log (partialProductShiftedOne q n) - LiTwo 1‖ < ε := by
  have rescaled_log_shiftedOne_eq_tsum {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (n : ℕ) :
      (1 - q) * Real.log (partialProductShiftedOne q n) = ∑' m : ℕ, shiftedOneTerm q n m := by
    rw [partialProductShiftedOne_eq_partialProductLocal]
    have hpos : ∀ k ∈ Finset.range n, (0 : ℝ) < 1 - q * q ^ k := by
      intro k _
      have : q * q ^ k < 1 := by
        rw [← pow_succ']
        exact pow_lt_one₀ hq0.le hq1 (Nat.succ_ne_zero k)
      linarith
    have hlt : ∀ k ∈ Finset.range n, |q * q ^ k| < 1 := by
      intro k _
      rw [← pow_succ', abs_of_pos (pow_pos hq0 (k + 1))]
      exact pow_lt_one₀ hq0.le hq1 (Nat.succ_ne_zero k)
    have hqpow : ∀ m : ℕ, q ^ (m + 1) ≠ 1 :=
      fun m => (pow_lt_one₀ hq0.le hq1 (Nat.succ_ne_zero m)).ne
    rw [partialProduct_log_eq_mseries q q n hpos hlt hqpow, ← tsum_mul_left]
    rfl
  have summable_shiftedOneTerm {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (n : ℕ) :
      Summable (shiftedOneTerm q n) := by
    have hone : Summable (fun m : ℕ => (1 : ℝ) / ((m : ℝ) + 1) ^ 2) := by
      simpa using summable_LiTwo_terms (x := 1) (by norm_num)
    refine Summable.of_nonneg_of_le (fun m => (shiftedOneTerm_bounds hq0 hq1 n m).1)
      (fun m => (shiftedOneTerm_bounds hq0 hq1 n m).2.1) hone
  intro ε hε
  have hone : Summable (fun m : ℕ => (1 : ℝ) / ((m : ℝ) + 1) ^ 2) := by
    simpa using summable_LiTwo_terms (x := 1) (by norm_num)
  have hhas : HasSum (fun m : ℕ => (1 : ℝ) / ((m : ℝ) + 1) ^ 2) (LiTwo 1) := by
    rw [LiTwo_one_eq_tsum]
    exact hone.hasSum
  obtain ⟨M, hM⟩ := Metric.tendsto_atTop.mp hhas.tendsto_sum_nat (ε / 2) (by positivity)
  have hM' := hM M le_rfl
  rw [Real.dist_eq] at hM'
  set K : ℝ := (M : ℝ) + 1
  have hK1 : (1 : ℝ) ≤ K := by simp only [K]; linarith [Nat.cast_nonneg (α := ℝ) M]
  have hK0 : 0 < K := lt_of_lt_of_le one_pos hK1
  set D : ℝ := max 1 (Real.log (4 * K / ε))
  have hD1 : (1 : ℝ) ≤ D := le_max_left _ _
  have hD0 : 0 < D := lt_of_lt_of_le one_pos hD1
  set δ : ℝ := min (min (ε / (4 * K)) (1 / D)) (1 / 2)
  have hδ0 : 0 < δ := lt_min (lt_min (by positivity) (by positivity)) (by norm_num)
  refine ⟨δ, hδ0, ?_⟩
  rintro q n ⟨hq_lo, hq1, hn⟩
  have hδ_half : δ ≤ 1 / 2 := min_le_right _ _
  have hδ_ε : δ ≤ ε / (4 * K) := le_trans (min_le_left _ _) (min_le_left _ _)
  have hδ_D : δ ≤ 1 / D := le_trans (min_le_left _ _) (min_le_right _ _)
  have hq0 : 0 < q := by linarith
  have hsum_q := summable_shiftedOneTerm hq0 hq1 n
  -- Upper bound: `(1 - q) log((q; q)_n⁻¹) ≤ LiTwo 1`
  have h_le : (1 - q) * Real.log (partialProductShiftedOne q n) ≤ LiTwo 1 := by
    rw [rescaled_log_shiftedOne_eq_tsum hq0 hq1 n, LiTwo_one_eq_tsum]
    exact hsum_q.tsum_le_tsum (fun m => (shiftedOneTerm_bounds hq0 hq1 n m).2.1) hone
  -- Lower bound via partial sum at `M`
  have h_part_le : ∑ m ∈ Finset.range M, shiftedOneTerm q n m ≤
      (1 - q) * Real.log (partialProductShiftedOne q n) := by
    rw [rescaled_log_shiftedOne_eq_tsum hq0 hq1 n]
    exact hsum_q.sum_le_tsum (Finset.range M)
      (fun m _ => (shiftedOneTerm_bounds hq0 hq1 n m).1)
  have h_fin_gap :
      (∑ m ∈ Finset.range M, (1 : ℝ) / ((m : ℝ) + 1) ^ 2) -
        ∑ m ∈ Finset.range M, shiftedOneTerm q n m ≤
        (M : ℝ) * ((1 - q) + q ^ n) := by
    rw [← Finset.sum_sub_distrib]
    calc ∑ m ∈ Finset.range M, ((1 : ℝ) / ((m : ℝ) + 1) ^ 2 - shiftedOneTerm q n m)
        ≤ ∑ _m ∈ Finset.range M, ((1 - q) + q ^ n) :=
          Finset.sum_le_sum (fun m _ => (shiftedOneTerm_bounds hq0 hq1 n m).2.2)
      _ = (M : ℝ) * ((1 - q) + q ^ n) := by simp; ring
  -- Bound `K * (1 - q) < ε / 4` and `K * q^n < ε / 4`
  have hb1 : K * (1 - q) < ε / 4 := by
    have h1q : 1 - q < δ := by linarith
    calc K * (1 - q) < K * δ := mul_lt_mul_of_pos_left h1q hK0
      _ ≤ K * (ε / (4 * K)) := mul_le_mul_of_nonneg_left hδ_ε hK0.le
      _ = ε / 4 := by field_simp
  have hb2 : K * q ^ n < ε / 4 := by
    have hqn_le : q ^ n ≤ Real.exp (-((n : ℝ) * (1 - q))) := pow_le_exp_neg_mul hq0 n
    have hlt : Real.exp (-((n : ℝ) * (1 - q))) < Real.exp (-δ⁻¹) :=
      Real.exp_lt_exp.mpr (by linarith [hn])
    have hDδinv : D ≤ δ⁻¹ := by
      rw [← one_div, le_div_iff₀ hδ0, mul_comm]
      exact (le_div_iff₀ hD0).mp hδ_D
    have hexp_le : Real.exp (-δ⁻¹) ≤ ε / (4 * K) := by
      have hy : (0 : ℝ) < 4 * K / ε := by positivity
      have hstep : Real.exp (-δ⁻¹) ≤ Real.exp (-Real.log (4 * K / ε)) :=
        Real.exp_le_exp.mpr (by linarith [le_max_right (1 : ℝ) (Real.log (4 * K / ε))])
      have hval : Real.exp (-Real.log (4 * K / ε)) = ε / (4 * K) := by
        rw [Real.exp_neg, Real.exp_log hy, inv_div]
      rwa [hval] at hstep
    calc K * q ^ n ≤ K * Real.exp (-((n : ℝ) * (1 - q))) :=
          mul_le_mul_of_nonneg_left hqn_le hK0.le
      _ < K * Real.exp (-δ⁻¹) := mul_lt_mul_of_pos_left hlt hK0
      _ ≤ K * (ε / (4 * K)) := mul_le_mul_of_nonneg_left hexp_le hK0.le
      _ = ε / 4 := by field_simp
  have hMK : (M : ℝ) * ((1 - q) + q ^ n) ≤ K * ((1 - q) + q ^ n) := by
    apply mul_le_mul_of_nonneg_right _ (by linarith [pow_nonneg hq0.le n])
    simp only [K]; linarith
  have htail : LiTwo 1 - ε / 2 < ∑ m ∈ Finset.range M, (1 : ℝ) / ((m : ℝ) + 1) ^ 2 := by
    linarith [(abs_lt.mp hM').1]
  rw [Real.norm_eq_abs, abs_lt]
  refine ⟨?_, by linarith⟩
  linarith


end QOU.Archimedean
