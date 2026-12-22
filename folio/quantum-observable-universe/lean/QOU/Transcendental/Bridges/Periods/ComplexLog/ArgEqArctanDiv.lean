import QOU.Transcendental.Bridges.Periods.ComplexLog
import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `ComplexLog`, step 2 of 7: `arg_eq_arctan_div`

Split from `QOU.Transcendental.Bridges.Periods.ComplexLog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_eq_arctan_div
-/


namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex


/-- For real `a > 0`, the principal argument of `a + bi` is `arctan (b/a)`. -/
theorem arg_eq_arctan_div (a b : ℝ) (ha : 0 < a) :
    arg ((a : ℂ) + (b : ℂ) * I) = Real.arctan (b / a) := by
  have hre : 0 < ((a : ℂ) + (b : ℂ) * I).re := by simpa using ha
  have habs : |arg ((a : ℂ) + (b : ℂ) * I)| < Real.pi / 2 :=
    abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre)
  have htan := tan_arg ((a : ℂ) + (b : ℂ) * I)
  simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
    add_zero, add_im, mul_im, zero_add] at htan
  rw [← htan, Real.arctan_tan (abs_lt.mp habs).1 (abs_lt.mp habs).2]


end QOU.Transcendental.Bridges.Periods.ComplexLog
