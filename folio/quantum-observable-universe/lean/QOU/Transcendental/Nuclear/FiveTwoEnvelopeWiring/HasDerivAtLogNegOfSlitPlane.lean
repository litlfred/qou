import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 2 of 10: `hasDerivAt_log_neg_of_slitPlane`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_log_neg_of_slitPlane
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- Route 1: `−y` off the cut. The generic case. -/
theorem hasDerivAt_log_neg_of_slitPlane {Y : ℝ → ℂ} {Y' : ℂ} {s : ℝ}
    (hY : HasDerivAt Y Y' s) (hy0 : Y s ≠ 0) (hslit : -Y s ∈ Complex.slitPlane) :
    HasDerivAt (fun u => Complex.log (-Y u)) (Y' / Y s) s := by
  have := (Complex.hasDerivAt_log hslit).comp s hY.neg
  have heq : (-Y s)⁻¹ * -Y' = Y' / Y s := by field_simp
  rwa [heq] at this


end QOU.QBeta.FiveTwoDeformedSaddle
