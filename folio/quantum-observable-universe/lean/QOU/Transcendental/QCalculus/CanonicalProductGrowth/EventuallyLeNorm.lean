import QOU.Transcendental.QCalculus.CanonicalProductGrowth.NormWeierstrassFactorLeExpRpow

/-!
# `CanonicalProductGrowth`, step 6 of 14: `eventually_le_norm`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_le_norm
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-! ## Tail control from summability of `‖aₙ‖^{-σ}` -/

/-- Summability of `‖aₙ‖^{-σ}` (`σ > 0`, all `aₙ ≠ 0`) forces `‖aₙ‖ ≥ M`
    eventually, for every `M`. -/
theorem eventually_le_norm {a : ℕ → ℂ} {σ : ℝ} (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ)
    (hs : Summable (fun n => ‖a n‖ ^ (-σ))) (M : ℝ) :
    ∀ᶠ n in Filter.atTop, M ≤ ‖a n‖ := by
  set M' := max M 1 with hM'
  have hM'pos : 0 < M' := lt_of_lt_of_le one_pos (le_max_right _ _)
  have hc : 0 < M' ^ (-σ) := Real.rpow_pos_of_pos hM'pos _
  filter_upwards [hs.tendsto_atTop_zero.eventually_lt_const hc] with n hn
  have hpos : 0 < ‖a n‖ := norm_pos_iff.mpr (ha n)
  have : M' ≤ ‖a n‖ := by
    by_contra h
    push_neg at h
    have := Real.rpow_lt_rpow_of_exponent_neg hpos h (by linarith : -σ < 0)
    linarith
  exact le_trans (le_max_left _ _) this

end QOU.Mathlib.CanonicalProductGrowth
