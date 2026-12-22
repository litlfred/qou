import QOU.Transcendental.MassTheory.ObtuseTiling
import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesObtuse

/-!
# `ObtuseTiling`, step 2 of 4: `circlePoint_add_two_pi`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 circlePoint_add_two_pi
-/


namespace QOU.Archimedean.HyperbolicVolume

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory


/-- `circlePoint` is `2π`-periodic — the step that turns the third relabelled
vertex `t + 2γ + 2α + 2β` back into the first. -/
theorem circlePoint_add_two_pi (R a : ℝ) :
    circlePoint R (a + 2 * π) = circlePoint R a := by
  simp [circlePoint, Real.cos_add_two_pi, Real.sin_add_two_pi]


end QOU.Archimedean.HyperbolicVolume
