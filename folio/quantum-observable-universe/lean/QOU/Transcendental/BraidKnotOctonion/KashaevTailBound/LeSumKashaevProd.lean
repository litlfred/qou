import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.SumKashaevProdLeSplit

/-!
# `KashaevTailBound`, step 16 of 22: `le_sum_kashaevProd`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 le_sum_kashaevProd
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The whole sum, from below.**  `⟨4₁⟩_N ≥ e^{−1}·m·g_{k*}` whenever
`√3·π·m² ≤ N`; taking `m ≈ √(N/(√3π))` makes that `≥ c√N·g_{k*}`.

Nearly free once the distance reindex exists: the window sum is a sub-sum of
the whole sum and every term is nonnegative.  Unlike the upper bound, this needs
NO region decomposition — dropping terms only helps. -/
theorem le_sum_kashaevProd {N m : ℕ} (hN : 6 ≤ N) (hm : m ≤ 5 * N / 6)
    (hsq : Real.sqrt 3 * π * (m : ℝ) ^ 2 ≤ N) :
    kashaevProd N (5 * N / 6) * ((m : ℝ) * Real.exp (-1))
      ≤ ∑ k ∈ Finset.range N, kashaevProd N k := by
  have hks : 5 * N / 6 < N := by
    rw [Nat.div_lt_iff_lt_mul (by norm_num)]; omega
  refine le_trans (le_sum_kashaevProd_left_of_sq hN hm hsq) ?_
  rcases Nat.eq_zero_or_pos m with hm0 | hmpos
  · subst hm0
    simpa using Finset.sum_nonneg (fun k _ => kashaevProd_nonneg N k)
  have heq : ∑ d ∈ Finset.range m, kashaevProd N (5 * N / 6 - d)
      = ∑ k ∈ Finset.Icc (5 * N / 6 - m + 1) (5 * N / 6), kashaevProd N k := by
    rw [QOU.Core.KashaevLevelProduct.sum_Icc_eq_sum_range_reflect (fun k => kashaevProd N k)
      (w := 5 * N / 6 - m + 1) (K := 5 * N / 6) (by omega)]
    -- `congr 1` here would leave a FINSET equation, which omega cannot touch;
    -- rewrite the range's argument instead
    have hr : 5 * N / 6 - (5 * N / 6 - m + 1) + 1 = m := by omega
    rw [hr]
  rw [heq]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_
    (fun k _ _ => kashaevProd_nonneg N k)
  intro k hk
  rw [Finset.mem_Icc] at hk
  rw [Finset.mem_range]
  omega

end QOU.Knot.FigureEightVolume
