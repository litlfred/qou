import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ImDivYpairFstPosPrime

/-!
# `FiveTwoEnvelopeInstance`, step 18 of 61: `abs_argSum_Ypair_fst`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 abs_argSum_Ypair_fst
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`|argSum| < 2π` at the pair's first branch**, by the three-way dispatch.

`Re y = cos φ − t/2` with `t > 0`, so `Re y > 0` *forces* `cos φ > 0` — that is
what makes the case split three-way rather than four-way, and it is also why
`im_mul_Ypair_fst_neg`'s `cos φ < 0` is not a gap: its failure region is exactly
regime 1, where the opposite sign is what supplies the bound. -/
theorem abs_argSum_Ypair_fst {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) :
    |argSum (arcX φ) ((Ypair φ).1)| < 2 * Real.pi := by
  have hyim : 0 < ((Ypair φ).1).im := im_Ypair_fst_pos h
  have hy1 : ((Ypair φ).1).re < 1 := (re_Ypair_lt_one
      (Real.cos_le_one φ) (realRootPath_pos φ) (Ypair_conj h) (Ypair_vieta φ).1).1
  have hdiv : 0 < ((Ypair φ).1 / arcX φ).im := im_div_Ypair_fst_pos' h hlo hhi
  have hre : ((Ypair φ).1).re = Real.cos φ - realRootPath φ / 2 :=
    (re_Ypair_eq (Ypair_conj h) (Ypair_vieta φ).1).1
  have ht : 0 < realRootPath φ := realRootPath_pos φ
  have hs : 0 ≤ Real.sin φ := Real.sin_nonneg_of_nonneg_of_le_pi hlo hhi.le
  rcases lt_or_ge 0 ((Ypair φ).1).re with hp | hp
  · -- regime 1: `Re y > 0`, hence `cos φ > 0`, hence `Im(x·y) > 0`
    have hc : 0 < Real.cos φ := by rw [hre] at hp; linarith
    have hmul : 0 < (arcX φ * (Ypair φ).1).im := by
      rw [im_arcX_mul]
      have : 0 ≤ Real.sin φ * ((Ypair φ).1).re := mul_nonneg hs hp.le
      nlinarith
    exact QOU.QuantumGroup.CayleyBranchCuts.argSumθ_bound_re_pos QOU.QuantumGroup.CayleyBranchCuts.arg_argLike hy1 hyim hp hmul hdiv
  · rcases le_or_gt (Real.cos φ) 0 with hc | hc
    · -- regime 2: both terms of `Im(x·y)` carry the opposite sign
      have hmul : (arcX φ * (Ypair φ).1).im ≤ 0 := by
        rw [im_arcX_mul]
        have h1 : Real.cos φ * ((Ypair φ).1).im ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc hyim.le
        have h2 : Real.sin φ * ((Ypair φ).1).re ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hs hp
        linarith
      exact QOU.QuantumGroup.CayleyBranchCuts.argSumθ_bound_im_mul_nonpos QOU.QuantumGroup.CayleyBranchCuts.arg_argLike hy1 hyim hp hmul hdiv
    · -- regime 3: no `Im` sign is available; the identity supplies the disjunction
      have hsum : (arcX φ * (Ypair φ).1).re + ((Ypair φ).1 / arcX φ).re ≤ 0 := by
        rw [re_arcX_mul_add_div]
        nlinarith
      have hor : (arcX φ * (Ypair φ).1).re ≤ 0 ∨ ((Ypair φ).1 / arcX φ).re ≤ 0 := by
        by_contra hcon
        push_neg at hcon
        linarith [hcon.1, hcon.2]
      exact QOU.QuantumGroup.CayleyBranchCuts.argSumθ_bound_re_mul_or_div_nonpos QOU.QuantumGroup.CayleyBranchCuts.arg_argLike hy1 hyim hp hor hdiv

end QOU.QBeta.FiveTwoDeformedSaddle
