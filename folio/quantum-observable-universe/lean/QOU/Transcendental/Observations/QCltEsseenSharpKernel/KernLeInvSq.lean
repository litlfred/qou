import QOU.Transcendental.Observations.QCltEsseenSharpKernel.KernNeg

/-!
# `QCltEsseenSharpKernel`, step 7 of 13: `kern_le_inv_sq`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kern_le_inv_sq
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem kern_le_inv_sq (hT : 0 < T) {y : ℝ} (hy : y ≠ 0) : kern T y ≤ 2 / (π * T * y ^ 2) := by
  rw [kern, if_neg hy]
  have := Real.pi_pos
  gcongr
  linarith [Real.neg_one_le_cos (T * y)]

end QOU.Observations.QCltEsseenSharpKernel
