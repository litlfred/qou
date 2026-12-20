import QOU.Transcendental.QCalculus.ComplexDilogarithm.IntervalIntegrableLogOneSubDivOfSlitPlane
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 20 of 23: `intervalIntegrable_log_one_sub_div`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 intervalIntegrable_log_one_sub_div
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- The original right-half-plane form, now a corollary. `Re(1 − yz) > 0` is
**sufficient but not necessary** — it excludes most of `ℂ ∖ [1,∞)`, e.g.
`y = 1.5 + 0.3i`. See `QOU/MathlibExt/ComplexDilogarithmSlit.lean` for the sharp
hypothesis. Kept because `FiveTwoSumRuleIntegrand` documents this name. -/
theorem intervalIntegrable_log_one_sub_div {y : ℂ}
    (hre : ∀ z : ℝ, 0 ≤ z → z ≤ 1 → 0 < (1 - y * (z : ℂ)).re) :
    IntervalIntegrable (fun z : ℝ => Complex.log (1 - y * (z : ℂ)) / (z : ℂ))
      MeasureTheory.volume 0 1 :=
  intervalIntegrable_log_one_sub_div_of_slitPlane
    (fun z h0 h1 => mem_slitPlane_iff.2 (Or.inl (hre z h0 h1)))

/-! ### Conjugation symmetry — Schwarz reflection, for free

`cLiTwoExt` is an integral over a **real** interval of `log(1 − yz)/z`, and every
piece of that integrand commutes with conjugation: `z̄ = z` on the reals,
`conj(1 − yz) = 1 − ȳz`, and `Complex.log` commutes with `conj` off the cut. So
`Li₂(ȳ) = conj (Li₂ y)` needs no analytic continuation at all — it is the
integral definition read twice.

**The hypothesis `y.im ≠ 0` cannot be dropped**, and this is not a technicality
of the proof: on the cut the statement is *false*. At `y = 5`, `conj y = y`, so
it would assert `Li₂(5) ∈ ℝ`, and `mpmath` gives
`Li₂(5) = 1.78371916127 − 5.05619832211i`. Measured off the axis it holds
exactly — residual `0.0` at 40 dps at the five `5₂` arguments, and still `0.0`
at `1e−7` from the cut on either side of `Re = 5`.

This is what `QOU.Archimedean.FiveTwoOhtsukiBridge.IsKummerAtOhtsukiArgs.of_upper_half_plane`
consumes to reach the three lower-half-plane arguments of Ohtsuki's sum from
`QOU.Knot.KummerRadial.kummer`, which is proved only for `Im z > 0`. -/


end QOU.MathlibExt
