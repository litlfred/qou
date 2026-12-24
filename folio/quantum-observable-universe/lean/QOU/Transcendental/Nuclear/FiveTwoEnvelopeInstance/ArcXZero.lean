import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.AbsArgSumYpairFst

/-!
# `FiveTwoEnvelopeInstance`, step 19 of 61: `arcX_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 arcX_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `arcX 0 = 1`. Needed because the transport starts at `φ = 0`, where `VSide`
is unavailable (`vSide_of_root` carries `x.im ≠ 0`) and every `x`-dependent
quantity collapses. -/
theorem arcX_zero : arcX 0 = 1 := by simp [arcX]

end QOU.QBeta.FiveTwoDeformedSaddle
