import QOU.Transcendental.Nuclear.FiveTwoRootLabelling
import QOU.Nuclear.FiveTwoEnvelopeAlgebra
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Transcendental.Nuclear.FiveTwoPairSaddle
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReCLiTwoExt
import QOU.Transcendental.QuantumGroup.ArgLikeArg

/-!
# `FiveTwoEnvelopeInstance`, step 1 of 61: `vSide_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 vSide_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex Set QOU.MathlibExt

/-! ### 1. `VSide` at the concrete branches -/

theorem vSide_Yreal {φ : ℝ} (h : Real.sin φ ≠ 0) : VSide (arcX φ) (Yreal φ) :=
  vSide_of_root (arcX_normSq φ) (by rw [arcX_im]; exact h)
    (curve_Yreal (arcX_normSq φ) (arcX_re φ))

end QOU.QBeta.FiveTwoDeformedSaddle
