import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative.ArchimedeanLimitNegIoo

/-!
# `ArchimedeanLimitEndpoints`, step 2 of 5: `not_archimedeanLimit_one`

Split from `QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_archimedeanLimit_one
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer

/-- `ArchimedeanLimit 1` is false as stated: the `k = 0` factor of the denominator
    vanishes at `x = 1`. -/
theorem not_archimedeanLimit_one : ¬ ArchimedeanLimit 1 := by
  have one_le_LiTwo_one : 1 ≤ LiTwo 1 := by
    have hs := summable_LiTwo_terms (x := 1) (by norm_num)
    have h := hs.le_tsum 0 (fun j _ => by positivity)
    simpa [LiTwo] using h
  intro h
  obtain ⟨δ, hδ, hlim⟩ := h.faddeev_limit (1 / 2) (by norm_num)
  set d := min δ 1 with hd
  have hd0 : 0 < d := lt_min hδ one_pos
  have hdδ : d ≤ δ := min_le_left _ _
  obtain ⟨m, hm⟩ := exists_nat_gt (2 / (δ * d))
  set q := 1 - d / 2
  have hq1 : 1 - δ < q := by simp only [q]; linarith
  have hq2 : q < 1 := by simp only [q]; linarith
  have hn : ((m + 1 : ℕ) : ℝ) * (1 - q) > δ⁻¹ := by
    have h1q : 1 - q = d / 2 := by simp only [q]; ring
    rw [h1q]
    have hm' : (2 / (δ * d)) < ((m + 1 : ℕ) : ℝ) := by push_cast; linarith
    have := (div_lt_iff₀ (by positivity : 0 < δ * d)).1 hm'
    rw [gt_iff_lt, inv_lt_iff_one_lt_mul₀ hδ]
    nlinarith
  have key := hlim q (m + 1) ⟨hq1, hq2, hn⟩
  rw [partialProductLocal, denomPolyLocal_one_succ, inv_zero, Real.log_zero, mul_zero,
    zero_sub, norm_neg, Real.norm_eq_abs] at key
  have := one_le_LiTwo_one
  rw [abs_of_pos (by linarith)] at key
  linarith

/-! ## `x = -1`: the limit holds -/



end QOU.Archimedean
