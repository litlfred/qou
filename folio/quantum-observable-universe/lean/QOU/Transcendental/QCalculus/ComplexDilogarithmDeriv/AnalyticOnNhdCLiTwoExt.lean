import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.DifferentiableOnCLiTwoExt
import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 7 of 8: `analyticOnNhd_cLiTwoExt`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 analyticOnNhd_cLiTwoExt
-/

namespace QOU.MathlibExt
open Complex MeasureTheory Metric Set Interval

/-- **`cLiTwoExt` is analytic on `ℂ ∖ [1,∞)`.**

This is the statement `qou-clx8` set out to prove: the integral definition really
*is* the analytic continuation, not merely a function agreeing with the series on
the disc. -/
theorem analyticOnNhd_cLiTwoExt : AnalyticOnNhd ℂ cLiTwoExt notCut := by
  refine DifferentiableOn.analyticOnNhd ?_ isOpen_notCut
  exact differentiableOn_cLiTwoExt

end QOU.MathlibExt
