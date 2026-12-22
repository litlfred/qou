import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoCoeffSummable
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
# `ComplexDilogarithm`, step 5 of 23: `cLiTwo_eq_tsum_coeff`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_eq_tsum_coeff
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- **The two indexings agree.** `cLiTwo z = ∑' n, cₙ zⁿ` with `c` as above. -/
theorem cLiTwo_eq_tsum_coeff {z : ℂ} (hz : ‖z‖ < 1) :
    cLiTwo z = ∑' n : ℕ, cLiTwoCoeff n * z ^ n := by
  rw [(cLiTwoCoeff_summable hz).tsum_eq_zero_add]
  simp only [cLiTwoCoeff_zero, zero_mul, zero_add, cLiTwoCoeff_succ]
  unfold cLiTwo
  refine tsum_congr fun k => ?_
  rw [div_eq_inv_mul]


end QOU.MathlibExt
