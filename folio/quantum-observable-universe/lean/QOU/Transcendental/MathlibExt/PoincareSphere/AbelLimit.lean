/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.SummationByParts
import QOU.Transcendental.MathlibExt.PoincareSphere.SecondDifference
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The limit of `∑ C n e^{-s n²}` for a periodic sequence of mean `0`

Let `C : ℕ → ℂ` have period `K` and `∑_{n < K} C n = 0`. Then `∑ C n e^{-s n²}` tends to
`-(1/K) ∑_{n < K} n C n` as `s ↓ 0`.

After two summations by parts the difference to the limit is a sum of bounded terms times the second
differences of `e^{-s n²}`, which are small in the mean.

Archimedean step: T3 tendsto_tsum_exp_sq (convergence of the partial sums, and the limit in `s`).
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Finset Filter Topology

/-- **The Gaussian means of a periodic sequence of mean `0`.** -/
theorem tendsto_tsum_exp_sq {C : ℕ → ℂ} {K : ℕ} (hK : 0 < K) (hC : ∀ n, C (n + K) = C n)
    (h0 : ∑ j ∈ range K, C j = 0) :
    (∀ s : ℝ, 0 < s → Summable fun n : ℕ => C n * (Real.exp (-s * (n : ℝ) ^ 2) : ℂ)) ∧
    Tendsto (fun s : ℝ => ∑' n : ℕ, C n * (Real.exp (-s * (n : ℝ) ^ 2) : ℂ)) (𝓝[>] 0)
      (𝓝 (-(∑ n ∈ range K, (n : ℂ) * C n) / K)) := by
  have hKc : (K : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hK.ne'
  have hbd : ∀ f : ℕ → ℂ, (∀ n, f (n + K) = f n) → ∃ b : ℝ, 0 ≤ b ∧ ∀ n, ‖f n‖ ≤ b := fun f hf =>
    ⟨∑ j ∈ range K, ‖f j‖, sum_nonneg fun _ _ => norm_nonneg _, fun n => by
      rw [← Function.Periodic.map_mod_nat (f := f) hf n]
      exact single_le_sum (f := fun j => ‖f j‖) (fun _ _ => norm_nonneg _)
        (mem_range.mpr (Nat.mod_lt n hK))⟩
  obtain ⟨m, hm⟩ : ∃ m, m = -(∑ n ∈ range K, (n : ℂ) * C n) / K := ⟨_, rfl⟩
  have hP := sum_range_add_period hC h0
  have hDper : ∀ i, (∑ j ∈ range (i + K + 1), C j) - m = (∑ j ∈ range (i + 1), C j) - m := fun i => by
    rw [add_right_comm, hP]
  have hD0 : ∑ i ∈ range K, ((∑ j ∈ range (i + 1), C j) - m) = 0 := by
    rw [sum_sub_distrib, sum_partial_sums h0, sum_const, card_range, nsmul_eq_mul, hm,
      mul_div_cancel₀ _ hKc, sub_self]
  have hQ := sum_range_add_period hDper hD0
  obtain ⟨b, hb0, hb⟩ := hbd C hC
  obtain ⟨p, hp0, hp⟩ := hbd (fun n => ∑ j ∈ range n, C j) hP
  obtain ⟨q, hq0, hq⟩ :=
    hbd (fun n => ∑ i ∈ range n, ((∑ j ∈ range (i + 1), C j) - m)) hQ
  obtain ⟨B, hB0, hB⟩ := sum_second_difference_le
  have hgeo : ∀ s : ℝ, 0 < s → ∀ n : ℕ, Real.exp (-s * (n : ℝ) ^ 2) ≤ Real.exp (-s) ^ n := by
    intro s hs n
    rw [← Real.exp_nat_mul]
    refine Real.exp_le_exp.mpr ?_
    have h1 : (n : ℝ) ≤ (n : ℝ) ^ 2 := by exact_mod_cast Nat.le_self_pow two_ne_zero n
    nlinarith
  have hlt : ∀ s : ℝ, 0 < s → Real.exp (-s) < 1 := fun s hs => Real.exp_lt_one_iff.mpr (by linarith)
  have hsum : ∀ s : ℝ, 0 < s → Summable fun n : ℕ => C n * (Real.exp (-s * (n : ℝ) ^ 2) : ℂ) :=
    fun s hs => Summable.of_norm_bounded
      ((summable_geometric_of_lt_one (Real.exp_pos _).le (hlt s hs)).mul_left b) fun n => by
        rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
        exact mul_le_mul (hb n) (hgeo s hs n) (Real.exp_pos _).le hb0
  refine ⟨hsum, ?_⟩
  rw [← hm]
  have hmain : ∀ s : ℝ, 0 < s → s ≤ 1 / 4 →
      ‖∑' n : ℕ, C n * (Real.exp (-s * (n : ℝ) ^ 2) : ℂ) - m‖ ≤ q * (B * s ^ (1 / 4 : ℝ)) := by
    intro s hs hs4
    let φ : ℕ → ℂ := fun n => (Real.exp (-s * (n : ℝ) ^ 2) : ℂ)
    have hφn : ∀ n, ‖φ n‖ ≤ Real.exp (-s) ^ n := fun n => by
      simp only [φ]
      rw [Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
      exact hgeo s hs n
    have hφ0 : φ 0 = 1 := by simp [φ]
    have hpow := tendsto_pow_atTop_nhds_zero_of_lt_one (Real.exp_pos (-s)).le (hlt s hs)
    let err : ℕ → ℂ := fun M => m * (-φ M) + (∑ j ∈ range M, C j) * φ M
      + (∑ i ∈ range M, ((∑ j ∈ range (i + 1), C j) - m)) * (φ M - φ (M + 1))
    have herr : Tendsto err atTop (𝓝 0) := by
      have hbound : ∀ M, ‖err M‖ ≤ (‖m‖ + p + 2 * q) * Real.exp (-s) ^ M := fun M => by
        have hr0 : 0 ≤ Real.exp (-s) ^ M := by positivity
        have h1 : ‖φ (M + 1)‖ ≤ Real.exp (-s) ^ M :=
          (hφn _).trans (pow_le_pow_of_le_one (Real.exp_pos _).le (hlt s hs).le M.le_succ)
        have h2 : ‖φ M - φ (M + 1)‖ ≤ 2 * Real.exp (-s) ^ M :=
          (norm_sub_le _ _).trans (by linarith [hφn M])
        refine (norm_add₃_le).trans ?_
        rw [norm_mul, norm_mul, norm_mul, norm_neg]
        have a1 := mul_le_mul_of_nonneg_left (hφn M) (norm_nonneg m)
        have a2 := mul_le_mul (hp M) (hφn M) (norm_nonneg _) hp0
        have a3 := mul_le_mul (hq M) h2 (norm_nonneg _) hq0
        linarith
      refine squeeze_zero_norm hbound ?_
      simpa using hpow.const_mul (‖m‖ + p + 2 * q)
    have hpart := (hsum s hs).hasSum.tendsto_sum_nat
    have hdiff := (hpart.sub herr).sub_const m
    rw [sub_zero] at hdiff
    refine le_of_tendsto hdiff.norm (Eventually.of_forall fun M => ?_)
    have hid := sum_mul_by_parts_twice C φ m M
    rw [hφ0] at hid
    have hid2 : (∑ n ∈ range M, C n * (Real.exp (-s * (n : ℝ) ^ 2) : ℂ)) - err M - m
        = ∑ n ∈ range M, (∑ i ∈ range (n + 1), ((∑ j ∈ range (i + 1), C j) - m)) *
          (φ n - φ (n + 1) - (φ (n + 1) - φ (n + 1 + 1))) := by
      linear_combination hid
    rw [hid2]
    refine (norm_sum_le _ _).trans ?_
    refine le_trans (sum_le_sum fun n _ => ?_) (le_of_eq_of_le (mul_sum _ _ _).symm
      (mul_le_mul_of_nonneg_left (hB s hs hs4 M) hq0))
    rw [norm_mul]
    refine mul_le_mul (hq _) (le_of_eq ?_) (norm_nonneg _) hq0
    simp only [φ]
    rw [← Complex.ofReal_sub, ← Complex.ofReal_sub, ← Complex.ofReal_sub, Complex.norm_real,
      Real.norm_eq_abs]
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hlim : Tendsto (fun s : ℝ => q * (B * s ^ (1 / 4 : ℝ))) (𝓝[>] 0) (𝓝 0) := by
    have h1 : Tendsto (fun s : ℝ => s ^ (1 / 4 : ℝ)) (𝓝 0) (𝓝 ((0 : ℝ) ^ (1 / 4 : ℝ))) :=
      (Real.continuousAt_rpow_const 0 (1 / 4) (Or.inr (by norm_num))).tendsto
    rw [Real.zero_rpow (by norm_num)] at h1
    simpa using ((h1.const_mul B).const_mul q).mono_left nhdsWithin_le_nhds
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hlim
  filter_upwards [Ioc_mem_nhdsGT (show (0 : ℝ) < 1 / 4 by norm_num)] with s hs
  exact hmain s hs.1 hs.2

end MathlibExt.PoincareSphere
