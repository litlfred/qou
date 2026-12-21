import QOU.Transcendental.Observations.QCltEsseenSharpKernel.KernLe

/-!
# `QCltEsseenSharpKernel`, step 9 of 13: `measurable_kern`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 measurable_kern
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem measurable_kern : Measurable (kern T) := by
  unfold kern
  exact Measurable.ite (measurableSet_singleton 0) measurable_const (by fun_prop)

end QOU.Observations.QCltEsseenSharpKernel
