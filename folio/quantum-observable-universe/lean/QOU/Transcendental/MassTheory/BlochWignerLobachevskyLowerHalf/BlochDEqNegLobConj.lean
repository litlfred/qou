import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# `BlochWignerLobachevskyLowerHalf`, step 1 of 2: `blochD_eq_neg_lob_conj`

Split from `QOU.Transcendental.MassTheory.BlochWignerLobachevskyLowerHalf` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevskyLowerHalf.lean`.

Archimedean step: T3 blochD_eq_neg_lob_conj
-/

open Complex

namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

/-- Below the real axis, `D` is minus the Λ-sum at the conjugate point. -/
theorem blochD_eq_neg_lob_conj {z : ℂ} (hz : z.im < 0) :
    blochD z = -BlochWigner_lob ((starRingEnd ℂ) z) := by
  have hc : 0 < ((starRingEnd ℂ) z).im := by rw [conj_im]; linarith
  have h := blochD_conj ((starRingEnd ℂ) z)
  rw [Complex.conj_conj] at h
  rw [h, blochD_eq_lob hc]

end QOU.Archimedean.FiveTermProof
