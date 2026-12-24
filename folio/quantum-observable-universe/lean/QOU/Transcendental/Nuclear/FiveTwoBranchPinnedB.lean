import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ReDVdyMulEqZeroOfReal
import QOU.Core.FiveTwoBranchPinnedB

/-!
# The *other* branch integer: `Σⱼ log(1 − yⱼ/x) = −log x`: the archimedean step

The algebraic part of this module lives in `QOU.Core.FiveTwoBranchPinnedB` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `im_div_otherRoots_fst_pos` (kept with it, because their statements or proofs are analytic or use it: `im_div_otherRoots_snd_pos`, `arg_pos_real_root_div`, `sum_window_B`, `branchInt_eq_zero_of_roots_B`, `exists_int_im_eq_add`, `eq_neg_log_of_branchInt_eq_zero`, `logSumB_eq_neg_log`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 im_div_otherRoots_fst_pos

Archimedean step: T3 `im_div_otherRoots_fst_pos`. The remaining 7 statement(s) of this file are one per module in the `FiveTwoBranchPinnedB/` chain; import `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB.LogSumBEqNegLog` for all of them.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- The mirror of `im_mul_otherRoots_snd_neg`: `Im(y₂/x) > 0`. Same case split,
same two inputs. -/
theorem im_div_otherRoots_fst_pos {c t : ℝ} (hc : c ≤ 1) (ht0 : 0 < t) (ht1 : t < 1)
    (hp : unitCubic c t = 0) {x : ℂ} (hxre : x.re = c) (hxim : 0 < x.im)
    (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) :
    0 < ((otherRoots (t - 2 * c) (t ^ 2 - 2 * c * t + 2 * c + 1)).1 / x).im := by
  set β := t - 2 * c with hβdef
  set γ := t ^ 2 - 2 * c * t + 2 * c + 1 with hγdef
  have hconst := gamma_rel hp
  have hγpos : 0 < γ := by rw [hγdef]; nlinarith
  rw [div_im_of_normSq_one hxnorm]
  unfold otherRoots
  split_ifs with h
  · -- real pair: the root is negative, so `−r·x.im > 0`
    have hW := W_nonneg_of_disc_nonneg hc ht0 ht1 hp h
    have hb := beta_rel hp
    have ht1t : 0 < t * (1 - t) := by nlinarith
    have hβ0 : 0 < β := by
      rcases lt_or_eq_of_le (by nlinarith : (0:ℝ) ≤ β) with hlt | heq
      · exact hlt
      · exfalso; rw [← heq] at h; nlinarith
    have hlt : Real.sqrt (β ^ 2 - 4 * γ) < β := (Real.sqrt_lt' hβ0).mpr (by nlinarith)
    have hroot : (-β + Real.sqrt (β ^ 2 - 4 * γ)) / 2 < 0 := by linarith
    simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, zero_sub, neg_pos]
    exact mul_neg_of_neg_of_pos hroot hxim
  · -- conjugate pair: `b·c − a·s = −(s·a − c·b) > 0` by `sa_lt_cb`
    have h' : (0 : ℝ) ≤ 4 * γ - β ^ 2 := by linarith
    set b := Real.sqrt (4 * γ - β ^ 2) / 2 with hbdef
    have hb0 : 0 < b := by
      rw [hbdef]
      have : 0 < 4 * γ - β ^ 2 := by linarith
      positivity
    have hbsq : b ^ 2 = (4 * γ - β ^ 2) / 4 := by
      rw [hbdef, div_pow, Real.sq_sqrt h']; norm_num
    have hR : γ = (-β / 2) ^ 2 + b ^ 2 := by rw [hbsq]; ring
    have h1 : 2 * c * γ = 1 + 2 * (-β / 2) * γ := by rw [hβdef]; linear_combination hconst
    have h2 : 2 * (-β / 2) * (γ - 1) = γ ^ 2 - γ - 1 := by
      have hb' := beta_rel hp
      rw [hβdef, hγdef] at *
      nlinarith [hconst, hb', sq_nonneg t]
    have hkey := sa_lt_cb hb0 hxim hR (hxre ▸ h1) h2 hxnorm
    simp only [Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im]
    rw [hxre]
    nlinarith [hkey]

end QOU.QBeta.FiveTwoDeformedSaddle
