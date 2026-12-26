import QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.TsumMultiples
import BraidKnotOctonion.CyclotomicCl3OrbitSum
import Mathlib.NumberTheory.ZetaValues
import MathlibExt.Polylogarithm

/-!
# `CyclotomicCl3OrbitSumReal`, step 4 of 4: `cl3_orbit_sum_real`

Split from `QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cl3_orbit_sum_real
-/


namespace QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal

open QOU.BraidKnot.CyclotomicCl3OrbitSum


theorem cl3_orbit_sum_real (N : ℕ) (hN : 1 ≤ N) :
    ∑ k ∈ Finset.Ico 1 N, ∑' m : ℕ, Real.cos (2 * Real.pi * k * m / N) / (m : ℝ) ^ 3
      = cl3OrbitSumPredicted N (∑' m : ℕ, 1 / (m : ℝ) ^ 3) := by
  have hs : ∀ k : ℕ, Summable (fun m : ℕ => Real.cos (2 * Real.pi * k * m / N) / (m : ℝ) ^ 3) := by
    intro k
    refine summable_inv_cube.of_norm_bounded ?_
    intro m
    rw [Real.norm_eq_abs, abs_div, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (m : ℝ) ^ 3)]
    rw [one_div]
    exact div_le_div_of_nonneg_right (Real.abs_cos_le_one _) (by positivity) |>.trans_eq (by ring)
  rw [← Summable.tsum_finsetSum (fun k _ => hs k)]
  have hrange : ∀ m : ℕ, ∑ k ∈ Finset.Ico 1 N, Real.cos (2 * Real.pi * k * m / N) / (m : ℝ) ^ 3
      = (N : ℝ) * (if N ∣ m then 1 / (m : ℝ) ^ 3 else 0) - 1 / (m : ℝ) ^ 3 := by
    intro m
    rw [← Finset.sum_div]
    have h := sum_cos_roots_real N m hN
    rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega)] at h
    simp only [Nat.cast_zero, mul_zero, zero_mul, zero_div, Real.cos_zero] at h
    have h' : ∑ k ∈ Finset.Ico 1 N, Real.cos (2 * Real.pi * k * m / N)
        = (if N ∣ m then (N : ℝ) else 0) - 1 := by
      rw [← h]; simp
    rw [h']
    split_ifs <;> ring
  simp_rw [hrange]
  have hs2 : Summable (fun m : ℕ => if N ∣ m then 1 / (m : ℝ) ^ 3 else 0) := by
    refine summable_inv_cube.of_nonneg_of_le (fun m => ?_) (fun m => ?_)
    · split_ifs <;> positivity
    · split_ifs <;> [exact le_rfl; positivity]
  rw [Summable.tsum_sub (hs2.mul_left _) summable_inv_cube, tsum_mul_left,
    tsum_multiples N hN]
  rw [cl3OrbitSumPredicted, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have hN0 : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  field_simp
  ring


end QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
