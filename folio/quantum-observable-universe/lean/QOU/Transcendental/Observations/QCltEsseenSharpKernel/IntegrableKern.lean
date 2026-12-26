import QOU.Transcendental.Observations.QCltEsseenSharpKernel.MeasurableKern

/-!
# `QCltEsseenSharpKernel`, step 10 of 13: `integrable_kern`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integrable_kern
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem integrable_kern (hT : 0 < T) : Integrable (kern T) := by
  have hi : Integrable (fun y : ℝ => 4 * T / π * (1 + (T * y) ^ 2)⁻¹) :=
    (integrable_inv_one_add_sq.comp_mul_left' hT.ne').const_mul _
  refine hi.mono' measurable_kern.aestronglyMeasurable (Filter.Eventually.of_forall fun y => ?_)
  rw [Real.norm_of_nonneg (kern_nonneg hT y)]
  exact kern_le hT y

end QOU.Observations.QCltEsseenSharpKernel
