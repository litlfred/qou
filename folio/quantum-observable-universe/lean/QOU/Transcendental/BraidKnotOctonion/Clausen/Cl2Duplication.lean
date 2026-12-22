import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenDuplication
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 49 of 50: `Cl_2_duplication`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Cl_2_duplication
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **B1, series side (sorry-free).** `Cl₂(2θ) = 2·Cl₂(θ) − 2·Cl₂(π − θ)` on
    `(0, π)`, via the series↔integral bridge. -/
theorem Cl_2_duplication {θ : ℝ} (h0 : 0 < θ) (hπ : θ < π) :
    ClausenFunctionMathlibFiller.Cl_2 (2 * θ)
      = 2 * ClausenFunctionMathlibFiller.Cl_2 θ - 2 * ClausenFunctionMathlibFiller.Cl_2 (π - θ) := by
  have hpi := Real.pi_pos
  have h1 := clausen_duplication h0 hπ
  rw [clausen_eq_series (θ := 2 * θ) ⟨by linarith, by linarith⟩,
    clausen_eq_series (θ := θ) ⟨h0, by linarith⟩,
    clausen_eq_series (θ := π - θ) ⟨by linarith, by linarith⟩] at h1
  exact h1


end QOU.Knot
