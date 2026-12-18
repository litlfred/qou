import QOU.Transcendental.MathlibExt.Polylog.Clausen.ClausenTwoPi
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 9 of 10: `clausenTwo_neg`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T3 clausenTwo_neg
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- `Cl₂` is odd: `Cl₂(−θ) = −Cl₂(θ)`. -/
theorem clausenTwo_neg (θ : ℝ) : clausenTwo (-θ) = -clausenTwo θ := by
  unfold clausenTwo
  rw [← tsum_neg]
  congr 1
  ext n
  rw [mul_neg, Real.sin_neg, neg_div]

end Polylog.Clausen
