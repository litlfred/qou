import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegralExpTri

/-!
# `QCltEsseenSharpKernel`, step 5 of 13: `kern_nonneg`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kern_nonneg
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem kern_nonneg (hT : 0 < T) (y : ℝ) : 0 ≤ kern T y := by
  unfold kern; have := Real.pi_pos
  split_ifs
  · positivity
  · exact div_nonneg (by linarith [Real.cos_le_one (T * y)]) (by positivity)

end QOU.Observations.QCltEsseenSharpKernel
