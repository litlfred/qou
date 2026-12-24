import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.Regular

/-!
# `WeierstrassFactorEstimate`, step 2 of 9: `weierstrassFactor_one`

Split from `QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 weierstrassFactor_one
-/


namespace WeierstrassFactorEstimate

open scoped BigOperators
open intervalIntegral


/-- **`Eₚ(1) = 0`.**  The linear factor vanishes at `1`; this is what makes the
    constant in the main estimate exactly `1`. -/
@[simp]
theorem weierstrassFactor_one (p : ℕ) : weierstrassFactor p 1 = 0 := by
  simp [weierstrassFactor]

/-! ### Step 1 — the derivative identity -/


/-! ### Step 2 — the real companion, and why its value at `1` is the whole point -/


/-- Real primary factor `Eₚ(t) = (1-t)·exp(Sₚ(t))`. -/
noncomputable def weierstrassFactorR (p : ℕ) (t : ℝ) : ℝ :=
  (1 - t) * Real.exp (expSumR p t)


end WeierstrassFactorEstimate
