import QOU.Transcendental.QCalculus.CanonicalProductGrowth.NormWeierstrassFactorSubOneLeRpow

/-!
# `CanonicalProductGrowth`, step 9 of 14: `differentiable_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiable_canonicalProduct
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-! ## (B) The canonical product is entire -/

/-- **The canonical product is entire.** If all `aₙ ≠ 0` and `∑ ‖aₙ‖^{-σ} < ∞` for
    some `0 < σ ≤ p + 1`, then `z ↦ ∏' n, Eₚ(z / aₙ)` is differentiable on `ℂ`. -/
theorem differentiable_canonicalProduct {a : ℕ → ℂ} (p : ℕ) {σ : ℝ}
    (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable (fun n => ‖a n‖ ^ (-σ))) :
    Differentiable ℂ (fun z => ∏' n, weierstrassFactor p (z / a n)) := by
  have hfun : (fun z => ∏' n, weierstrassFactor p (z / a n))
      = fun z => ∏' n, (1 + (fun n z => weierstrassFactor p (z / a n) - 1) n z) := by
    funext z; congr 1; funext n; ring
  rw [hfun]
  refine QOU.Mathlib.HadamardApplicability.differentiable_tprod_one_add ?_ ?_
  · intro n
    exact ((differentiable_weierstrassFactor p).comp
      (differentiable_id.div_const (a n))).sub_const 1
  · intro R hR
    refine ⟨fun n => R ^ σ * ‖a n‖ ^ (-σ), hs.mul_left _, ?_⟩
    filter_upwards [eventually_le_norm ha hσ0 hs R] with n hn z hz
    have hpos : 0 < ‖a n‖ := norm_pos_iff.mpr (ha n)
    have hzR : ‖z‖ < R := by simpa using hz
    have hle : ‖z / a n‖ ≤ R / ‖a n‖ := by
      rw [norm_div]; exact div_le_div_of_nonneg_right hzR.le hpos.le
    have h1 : ‖z / a n‖ ≤ 1 := hle.trans ((div_le_one hpos).mpr hn)
    calc ‖weierstrassFactor p (z / a n) - 1‖ ≤ ‖z / a n‖ ^ σ :=
          norm_weierstrassFactor_sub_one_le_rpow p hσ0.le hσp h1
      _ ≤ (R / ‖a n‖) ^ σ := Real.rpow_le_rpow (norm_nonneg _) hle hσ0.le
      _ = R ^ σ * ‖a n‖ ^ (-σ) := by
          rw [Real.div_rpow hR.le hpos.le, Real.rpow_neg hpos.le, div_eq_mul_inv]

end QOU.Mathlib.CanonicalProductGrowth
