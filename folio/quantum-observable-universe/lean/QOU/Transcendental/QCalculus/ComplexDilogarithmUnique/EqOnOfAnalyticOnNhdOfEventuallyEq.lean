import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique.EqOnCLiTwoExtHypothesesSatisfiable
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Analytic.IsolatedZeros

/-!
# `ComplexDilogarithmUnique`, step 3 of 3: `eqOn_of_analyticOnNhd_of_eventuallyEq`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmUnique` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eqOn_of_analyticOnNhd_of_eventuallyEq
-/


namespace QOU.MathlibExt

open Complex Set


/-- The same statement phrased against `cLiTwoExt` itself: two analytic functions
on `ℂ ∖ [1,∞)` agreeing near `0` agree everywhere on it. -/
theorem eqOn_of_analyticOnNhd_of_eventuallyEq {f g : ℂ → ℂ}
    (hf : AnalyticOnNhd ℂ f notCut) (hg : AnalyticOnNhd ℂ g notCut)
    (h : ∀ᶠ z in nhds (0 : ℂ), f z = g z) :
    Set.EqOn f g notCut :=
  hf.eqOn_of_preconnected_of_frequently_eq hg isPreconnected_notCut zero_mem_notCut
    (h.filter_mono nhdsWithin_le_nhds).frequently


end QOU.MathlibExt
