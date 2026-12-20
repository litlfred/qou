import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoSummable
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
# `ComplexDilogarithm`, step 4 of 23: `cLiTwoCoeff_summable`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoCoeff_summable
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- The standard-indexed series is summable on the open unit disc. -/
theorem cLiTwoCoeff_summable {z : ℂ} (hz : ‖z‖ < 1) :
    Summable fun n : ℕ => cLiTwoCoeff n * z ^ n := by
  refine Summable.of_norm_bounded (g := fun n : ℕ => ‖z‖ ^ n) ?_ ?_
  · exact summable_geometric_of_lt_one (norm_nonneg z) hz
  · intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · have hk : (1 : ℝ) ≤ ‖(n : ℂ)‖ ^ 2 := by
        rw [Complex.norm_natCast]
        have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
        nlinarith
      simp only [cLiTwoCoeff, hn.ne', if_false, norm_mul, norm_inv, norm_pow]
      calc (‖(n : ℂ)‖ ^ 2)⁻¹ * ‖z‖ ^ n
          ≤ 1 * ‖z‖ ^ n := by
            gcongr
            exact inv_le_one_of_one_le₀ hk
        _ = ‖z‖ ^ n := one_mul _


end QOU.MathlibExt
