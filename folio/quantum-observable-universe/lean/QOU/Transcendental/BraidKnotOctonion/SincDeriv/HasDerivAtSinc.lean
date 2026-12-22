import QOU.Transcendental.BraidKnotOctonion.SincDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `SincDeriv`, step 2 of 4: `hasDerivAt_sinc`

Split from `QOU.Transcendental.BraidKnotOctonion.SincDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_sinc
-/


namespace QOU.Knot

open Real Filter Topology


/-- **`sinc` is differentiable away from `0`**, with the quotient-rule
    derivative `(x·cos x − sin x)/x²`. -/
theorem hasDerivAt_sinc {x : ℝ} (hx : x ≠ 0) :
    HasDerivAt Real.sinc ((x * Real.cos x - Real.sin x) / x ^ 2) x := by
  have hquot : HasDerivAt (fun y => Real.sin y / y)
      ((Real.cos x * x - Real.sin x * 1) / x ^ 2) x :=
    (Real.hasDerivAt_sin x).div (hasDerivAt_id x) hx
  have hval : (Real.cos x * x - Real.sin x * 1) / x ^ 2
      = (x * Real.cos x - Real.sin x) / x ^ 2 := by ring
  rw [hval] at hquot
  exact hquot.congr_of_eventuallyEq (sinc_eventuallyEq hx)


end QOU.Knot
