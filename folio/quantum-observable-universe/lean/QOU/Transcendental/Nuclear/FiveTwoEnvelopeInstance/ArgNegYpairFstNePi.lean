import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NotCutYpairFst

/-!
# `FiveTwoEnvelopeInstance`, step 24 of 61: `arg_neg_Ypair_fst_ne_pi`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 arg_neg_Ypair_fst_ne_pi
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `arg(−y) ≠ π` at the pair — `−y` has non-zero imaginary part, and
`arg_eq_pi_iff` needs it to vanish. One of `argSum_conj`'s four side conditions,
and the only one not coming from `notCut`. -/
theorem arg_neg_Ypair_fst_ne_pi {φ : ℝ} (h : pairDisc φ < 0) :
    (-(Ypair φ).1).arg ≠ Real.pi := by
  intro hpi
  have him := (Complex.arg_eq_pi_iff.1 hpi).2
  simp only [Complex.neg_im] at him
  exact absurd (neg_eq_zero.1 him) (ne_of_gt (im_Ypair_fst_pos h))

end QOU.QBeta.FiveTwoDeformedSaddle
