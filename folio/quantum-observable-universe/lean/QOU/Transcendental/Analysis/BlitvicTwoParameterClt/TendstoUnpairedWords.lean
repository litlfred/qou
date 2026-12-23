import MathlibExt.PairPatternWords
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.NormSumUnpairedWordsLe

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `tendsto_unpairedWords`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-- The words that are not of pair type do not contribute in the limit. -/
theorem tendsto_unpairedWords {m : ℕ} (W : (Fin m → ℕ) → ℂ) {a : ℝ} (ha : ∀ i, ‖W i‖ ≤ a)
    (h0 : ∀ i k, (∀ l, i l = i k → l = k) → W i = 0) :
    Tendsto (fun N : ℕ => ((Real.sqrt N : ℂ) ^ m)⁻¹ * ∑ i ∈ unpairedWords m N, W i) atTop (𝓝 0) := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · have : ∀ N, unpairedWords 0 N = ∅ := fun N => by
      refine Finset.filter_eq_empty_iff.2 fun i _ h => ?_
      exact h 1 (fun k => k.elim0) fun k => k.elim0
    simp [this]
  set r := (m - 1) / 2
  set C := (r : ℝ) ^ m * a
  have ha0 : 0 ≤ a := (norm_nonneg _).trans (ha fun _ => 0)
  have hs : Tendsto (fun N : ℕ => C * (Real.sqrt N)⁻¹) atTop (𝓝 0) := by
    have h1 : Tendsto (fun N : ℕ => Real.sqrt N) atTop atTop :=
      tendsto_atTop.2 fun c => by
        filter_upwards [eventually_ge_atTop ⌈c ^ 2⌉₊] with N hN
        exact Real.le_sqrt_of_sq_le ((Nat.le_ceil _).trans (Nat.cast_le.2 hN))
    have := h1.inv_tendsto_atTop.const_mul C
    rwa [mul_zero] at this
  refine squeeze_zero_norm' ?_ hs
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hsq : 1 ≤ Real.sqrt N := Real.one_le_sqrt.2 hN1
  have hpos : 0 < Real.sqrt N := lt_of_lt_of_le one_pos hsq
  have h3 : (N : ℝ) ^ r * Real.sqrt N ≤ Real.sqrt N ^ m := by
    have h4 : (N : ℝ) ^ r = Real.sqrt N ^ (2 * r) := by
      rw [pow_mul, Real.sq_sqrt (by positivity)]
    rw [h4, ← pow_succ]
    exact pow_le_pow_right₀ hsq (by omega)
  rw [norm_mul, norm_inv, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hpos]
  refine (mul_le_mul_of_nonneg_left (norm_sum_unpairedWords_le N W ha h0) (by positivity)).trans ?_
  rw [inv_mul_le_iff₀ (by positivity), ← div_eq_mul_inv, ← mul_div_assoc, le_div_iff₀ hpos]
  have hC : 0 ≤ C := by positivity
  calc (N : ℝ) ^ r * C * Real.sqrt N = (N : ℝ) ^ r * Real.sqrt N * C := by ring
    _ ≤ Real.sqrt N ^ m * C := mul_le_mul_of_nonneg_right h3 hC

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
