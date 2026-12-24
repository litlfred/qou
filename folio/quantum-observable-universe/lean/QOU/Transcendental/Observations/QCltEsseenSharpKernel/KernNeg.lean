import QOU.Transcendental.Observations.QCltEsseenSharpKernel.KernNonneg

/-!
# `QCltEsseenSharpKernel`, step 6 of 13: `kern_neg`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kern_neg
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem kern_neg (y : ℝ) : kern T (-y) = kern T y := by
  unfold kern; simp [neg_eq_zero, Real.cos_neg]

end QOU.Observations.QCltEsseenSharpKernel
