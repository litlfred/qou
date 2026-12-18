import QOU.Transcendental.MathlibExt.Polylog.Clausen.ClausenTwoNeg
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 10 of 10: `Cl_2_pi_div_two_eq_catalan_series`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T2 Cl_2_pi_div_two_eq_catalan_series
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Corpus Catalan carrier.** The corpus's `ClausenFunctionMathlibFiller.Catalan_constant`
(`= Cl_2(π/2)`) is the Catalan series `Σ_{m≥0} (−1)^m/(2m+1)²`. -/
theorem Cl_2_pi_div_two_eq_catalan_series :
    ClausenFunctionMathlibFiller.Catalan_constant = ∑' m : ℕ, (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2 := by
  rw [ClausenFunctionMathlibFiller.catalan_constant_eq_cl_2_pi_over_2, ← clausenTwo_eq_Cl_2,
    clausenTwo_pi_div_two]

end Polylog.Clausen
