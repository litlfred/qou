import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2TwoPiSub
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
# `Clausen`, step 16 of 50: `clausen_pi_div_three_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausen_pi_div_three_pos
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **`clausen(π/3) > 0` (saddle brick E3b, integral side, sorry-free).** On
    `(0, π/3)` the integrand `-log(2 sin(t/2))` is strictly positive
    (`2 sin(t/2) < 2 sin(π/6) = 1` by strict monotonicity of `sin`), so the
    integral is positive. -/
theorem clausen_pi_div_three_pos : 0 < clausen (π / 3) := by
  have hpi := Real.pi_pos
  unfold clausen
  apply intervalIntegral_pos_of_pos_on
    ((intervalIntegrable_log_two_sin_half 0 (π / 3)).neg)
  · intro t ht
    have h1 : 0 < Real.sin (t / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [ht.1]) (by linarith [ht.2])
    have h2 : Real.sin (t / 2) < 1 / 2 := by
      have hmono := Real.strictMonoOn_sin
        (Set.mem_Icc.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩)
        (Set.mem_Icc.mpr ⟨by linarith, by linarith⟩)
        (by linarith [ht.2] : t / 2 < π / 6)
      rwa [Real.sin_pi_div_six] at hmono
    have hlog : Real.log (2 * Real.sin (t / 2)) < 0 :=
      Real.log_neg (by linarith) (by linarith)
    simp only [Pi.neg_apply]
    linarith
  · linarith


end QOU.Knot
