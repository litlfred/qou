import QOU.Transcendental.Nuclear.FiveTwoArgSector.ArgPosRealRoot
import QOU.Transcendental.Nuclear.FiveTwoArgSector

/-!
# `FiveTwoArgSector`, step 5 of 6: `arg_nonneg_of_im_nonpos`

Split from `QOU.Transcendental.Nuclear.FiveTwoArgSector` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_nonneg_of_im_nonpos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-- **A root pushed into the closed lower half plane gives a nonnegative
argument.** -/
theorem arg_nonneg_of_im_nonpos {z : ℂ} (h : z.im ≤ 0) : 0 ≤ (1 - z).arg :=
  Complex.arg_nonneg_iff.mpr (by simpa using h)

end QOU.QBeta.FiveTwoDeformedSaddle
