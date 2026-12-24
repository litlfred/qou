import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `LobachevskyDerivativeAnalytic`, step 1 of 4: `analyticAt_real_sin`

Split from `QOU.Transcendental.MassTheory.LobachevskyDerivativeAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyDerivativeAnalytic.lean`.

Archimedean step: T1 analyticAt_real_sin
-/

namespace QOU.Archimedean

open Real Set

/-- **`Real.sin` is real-analytic at every point.**  The complex `sin` is
entire (`Complex.analyticAt_sin`); its restriction to the reals along
`ofReal`, read off by the real part, is `Real.sin` (`Complex.sin_ofReal_re`).
Mathlib proves the ℂ side but names no ℝ-side lemma, so this fills the gap. -/
theorem analyticAt_real_sin (x : ℝ) : AnalyticAt ℝ Real.sin x := by
  have h : AnalyticAt ℂ Complex.sin (x : ℂ) := Complex.analyticAt_sin
  simpa [Complex.sin_ofReal_re] using h.re_ofReal

end QOU.Archimedean
