import QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB

/-!
# `FiveTwoBranchPinnedB`, step 2 of 8: `im_div_otherRoots_snd_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoBranchPinnedB` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 im_div_otherRoots_snd_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- The mirror of `im_mul_otherRoots_fst_neg`: `Im(y₃/x) > 0` once `c < 0`. -/
theorem im_div_otherRoots_snd_pos {c t : ℝ} (hc : c ≤ 1) (hcneg : c < 0)
    (ht0 : 0 < t) (ht1 : t < 1)
    (hp : unitCubic c t = 0) {x : ℂ} (hxre : x.re = c) (hxim : 0 < x.im)
    (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) :
    0 < ((otherRoots (t - 2 * c) (t ^ 2 - 2 * c * t + 2 * c + 1)).2 / x).im := by
  set β := t - 2 * c with hβdef
  set γ := t ^ 2 - 2 * c * t + 2 * c + 1 with hγdef
  have hconst := gamma_rel hp
  have hγpos : 0 < γ := by rw [hγdef]; nlinarith
  rw [div_im_of_normSq_one hxnorm]
  unfold otherRoots
  split_ifs with h
  · have hW := W_nonneg_of_disc_nonneg hc ht0 ht1 hp h
    have hb := beta_rel hp
    have ht1t : 0 < t * (1 - t) := by nlinarith
    have hβ0 : 0 < β := by
      rcases lt_or_eq_of_le (by nlinarith : (0:ℝ) ≤ β) with hlt | heq
      · exact hlt
      · exfalso; rw [← heq] at h; nlinarith
    have hsnn : 0 ≤ Real.sqrt (β ^ 2 - 4 * γ) := Real.sqrt_nonneg _
    have hroot : (-β - Real.sqrt (β ^ 2 - 4 * γ)) / 2 < 0 := by linarith
    simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, zero_sub, neg_pos]
    exact mul_neg_of_neg_of_pos hroot hxim
  · have h' : (0 : ℝ) ≤ 4 * γ - β ^ 2 := by linarith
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
    have hcb : c * b < 0 := mul_neg_of_neg_of_pos hcneg hb0
    simp only [Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im]
    rw [hxre]
    nlinarith [hkey, hcb]

end QOU.QBeta.FiveTwoDeformedSaddle
