import QOU.Transcendental.QCalculus.CanonicalProductGrowth.DifferentiableCanonicalProductOfSummableInvPow

/-!
# `CanonicalProductGrowth`, step 12 of 14: `multipliable_canonicalProduct_rpow`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 multipliable_canonicalProduct_rpow
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-! ## (C) Borel's order bound -/

/-- Multipliability under the `σ`-summability hypothesis. -/
theorem multipliable_canonicalProduct_rpow {a : ℕ → ℂ} (p : ℕ) {σ : ℝ}
    (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable (fun n => ‖a n‖ ^ (-σ))) (z : ℂ) :
    Multipliable (fun n => weierstrassFactor p (z / a n)) := by
  have hev : ∀ᶠ n in Filter.atTop,
      ‖weierstrassFactor p (z / a n) - 1‖ ≤ ‖z‖ ^ σ * ‖a n‖ ^ (-σ) := by
    filter_upwards [eventually_le_norm ha hσ0 hs ‖z‖] with n hn
    have hpos : 0 < ‖a n‖ := norm_pos_iff.mpr (ha n)
    have h1 : ‖z / a n‖ ≤ 1 := by rw [norm_div]; exact (div_le_one hpos).mpr hn
    rw [← norm_div_rpow]
    exact norm_weierstrassFactor_sub_one_le_rpow p hσ0.le hσp h1
  have key : Summable (fun n => weierstrassFactor p (z / a n) - 1) :=
    Summable.of_norm_bounded_eventually_nat (hs.mul_left _) hev
  simpa using Complex.multipliable_one_add_of_summable key

end QOU.Mathlib.CanonicalProductGrowth
