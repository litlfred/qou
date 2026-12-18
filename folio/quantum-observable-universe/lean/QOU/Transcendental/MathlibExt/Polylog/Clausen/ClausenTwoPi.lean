import QOU.Transcendental.MathlibExt.Polylog.Clausen.ClausenTwoZero
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 8 of 10: `clausenTwo_pi`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T2 clausenTwo_pi
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- `Cl₂(π) = 0`. -/
@[simp] theorem clausenTwo_pi : clausenTwo π = 0 := by
  rw [clausenTwo_eq_Cl_2, ClausenFunctionMathlibFiller.Cl_2_pi]

end Polylog.Clausen
