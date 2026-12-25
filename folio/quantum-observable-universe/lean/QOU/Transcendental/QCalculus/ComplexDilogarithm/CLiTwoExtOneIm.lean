import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtConj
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
# `ComplexDilogarithm`, step 23 of 23: `cLiTwoExt_one_im`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoExt_one_im
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- **`Li₂(1)` is real.** `cLiTwoExt_conj` cannot reach `y = 1` — it is on the
axis, where the conjugation identity is exactly what fails in general — so this
is proved the same way but from the *stronger* local fact: on `[0,1]` the
integrand `log(1 − z)/z` is real-valued outright, because `1 − z ≥ 0` there.

Stated as `.im = 0` rather than `= π²/6`: that is all the `5₂` bridge's `hone`
hypothesis needs, and it avoids importing an evaluation this file does not
prove. -/
theorem cLiTwoExt_one_im : (cLiTwoExt 1).im = 0 := by
  have hpt : ∀ z : ℝ, z ∈ Set.uIcc (0 : ℝ) 1 →
      (starRingEnd ℂ) (Complex.log (1 - (1 : ℂ) * (z : ℂ)) / (z : ℂ))
        = Complex.log (1 - (1 : ℂ) * (z : ℂ)) / (z : ℂ) := by
    intro z hz
    rw [Set.uIcc_of_le (by norm_num : (0 : ℝ) ≤ 1)] at hz
    have h1 : (1 : ℂ) - (1 : ℂ) * (z : ℂ) = ((1 - z : ℝ) : ℂ) := by push_cast; ring
    have h2 : (0 : ℝ) ≤ 1 - z := by linarith [hz.2]
    rw [h1, ← Complex.ofReal_log h2, ← Complex.ofReal_div, Complex.conj_ofReal]
  refine Complex.conj_eq_iff_im.mp ?_
  unfold cLiTwoExt
  rw [map_neg]
  refine neg_inj.mpr ?_
  rw [← intervalIntegral_conj]
  exact intervalIntegral.integral_congr hpt


end QOU.MathlibExt
