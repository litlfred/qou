import QOU.Transcendental.BraidKnotOctonion.SincDeriv.HasDerivAtSincZero
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `SincDeriv`, step 4 of 4: `differentiable_sinc`

Split from `QOU.Transcendental.BraidKnotOctonion.SincDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiable_sinc
-/


namespace QOU.Knot

open Real Filter Topology


/-- **`sinc` is differentiable everywhere.** -/
theorem differentiable_sinc : Differentiable ℝ Real.sinc := by
  intro x
  rcases eq_or_ne x 0 with rfl | hx
  · exact hasDerivAt_sinc_zero.differentiableAt
  · exact (hasDerivAt_sinc hx).differentiableAt


end QOU.Knot
