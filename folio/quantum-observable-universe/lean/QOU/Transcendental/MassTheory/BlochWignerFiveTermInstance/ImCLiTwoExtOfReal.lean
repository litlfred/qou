import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtDNZ

/-!
# `BlochWignerFiveTermInstance`, step 6 of 24: `im_cLiTwoExt_ofReal`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 im_cLiTwoExt_ofReal
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-- `Im Li₂(t) = 0` for real `t ≤ 1`: the integrand is real. -/
theorem im_cLiTwoExt_ofReal {t : ℝ} (ht : t ≤ 1) : (cLiTwoExt (t : ℂ)).im = 0 := by
  unfold cLiTwoExt
  have hcongr : Set.EqOn (fun z : ℝ => Complex.log (1 - (t : ℂ) * (z : ℂ)) / (z : ℂ))
      (fun z : ℝ => ((Real.log (1 - t * z) / z : ℝ) : ℂ)) (Set.uIcc 0 1) := by
    intro z hz
    rw [Set.uIcc_of_le zero_le_one] at hz
    have hpos : 0 ≤ 1 - t * z := by
      rcases le_total 0 t with h | h
      · nlinarith [hz.1, hz.2]
      · nlinarith [hz.1, hz.2]
    simp only
    rw [show (1 : ℂ) - (t : ℂ) * (z : ℂ) = ((1 - t * z : ℝ) : ℂ) by push_cast; ring,
      ← Complex.ofReal_log hpos]
    push_cast; ring
  rw [intervalIntegral.integral_congr hcongr, intervalIntegral.integral_ofReal]
  simp

end QOU.Archimedean.FiveTermProof
