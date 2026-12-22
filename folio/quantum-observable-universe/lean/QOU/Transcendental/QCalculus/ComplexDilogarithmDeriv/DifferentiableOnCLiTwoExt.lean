import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExtPrime
import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 6 of 8: `differentiableOn_cLiTwoExt`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 differentiableOn_cLiTwoExt
-/

namespace QOU.MathlibExt
open Complex MeasureTheory Metric Set Interval

/-- **`cLiTwoExt` is differentiable on `ℂ ∖ [1,∞)`.** -/
theorem differentiableOn_cLiTwoExt : DifferentiableOn ℂ cLiTwoExt notCut :=
  fun _ hw => ((hasDerivAt_cLiTwoExt hw).differentiableAt).differentiableWithinAt
end QOU.MathlibExt
