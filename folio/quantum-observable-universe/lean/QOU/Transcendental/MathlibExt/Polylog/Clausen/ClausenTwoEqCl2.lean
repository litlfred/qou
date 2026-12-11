import QOU.Transcendental.MathlibExt.Polylog.Clausen.SinSeriesEqJonquiereShape
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BernoulliFunLowDegree

/-!
# `Clausen`, step 6 of 10: `clausenTwo_eq_Cl_2`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Clausen.lean`, which holds step 1.

Archimedean step: T3 clausenTwo_eq_Cl_2
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-- **Reconciliation:** `clausenTwo` is the corpus's `ClausenFunctionMathlibFiller.Cl_2`
(`Σ_{k≥0} sin((k+1)θ)/(k+1)²`). -/
theorem clausenTwo_eq_Cl_2 (θ : ℝ) : clausenTwo θ = ClausenFunctionMathlibFiller.Cl_2 θ := by
  unfold clausenTwo ClausenFunctionMathlibFiller.Cl_2
  rw [(summable_clausenTwo θ).tsum_eq_zero_add]
  simp

end Polylog.Clausen
