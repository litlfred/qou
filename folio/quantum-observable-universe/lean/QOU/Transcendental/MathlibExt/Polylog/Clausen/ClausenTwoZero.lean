import QOU.Transcendental.MathlibExt.Polylog.Clausen.ClausenTwoEqCl2
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 7 of 10: `clausenTwo_zero`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T3 clausenTwo_zero
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- `Cl₂(0) = 0`. -/
@[simp] theorem clausenTwo_zero : clausenTwo 0 = 0 := by
  simp [clausenTwo]

end Polylog.Clausen
