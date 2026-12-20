import QOU.Transcendental.QCalculus.ComplexDilogarithm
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
# `ComplexDilogarithm`, step 2 of 23: `cLiTwo_term_norm_le`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_term_norm_le
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- Each term is dominated by `‖z‖^(k+1)`, since `1/(k+1)² ≤ 1`. -/
theorem cLiTwo_term_norm_le (z : ℂ) (k : ℕ) :
    ‖z ^ (k + 1) / ((k : ℂ) + 1) ^ 2‖ ≤ ‖z‖ ^ (k + 1) := by
  have hk : (1 : ℝ) ≤ ‖((k : ℂ) + 1) ^ 2‖ := by
    have : ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) := by push_cast; ring
    rw [this, ← Nat.cast_pow, Complex.norm_natCast]
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr (by positivity)
  rw [norm_div, norm_pow]
  calc ‖z‖ ^ (k + 1) / ‖((k : ℂ) + 1) ^ 2‖
      ≤ ‖z‖ ^ (k + 1) / 1 := by gcongr
      _ = ‖z‖ ^ (k + 1) := by ring


end QOU.MathlibExt
