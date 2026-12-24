import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2Series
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
# `Clausen`, step 13 of 50: `clausen_eqOn_Cl_2`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausen_eqOn_Cl_2
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Reduction (Route-B brick 2, sorry-free).** `clausen` and
    `Cl_2` agree on `(0, 2π)`: both have derivative `-log(2 sin(θ/2))` there
    (`hasDerivAt_clausen`, `hasDerivAt_Cl_2_series`) and agree at the interior
    point `θ = π` (`clausen_pi`, `Cl_2_pi`), so they are equal on the connected
    open interval by `eqOn_of_deriv_eq`. This is the constant-pinning machinery
    that turns the single derivative atom into the full series↔integral bridge. -/
theorem clausen_eqOn_Cl_2 :
    Set.EqOn clausen ClausenFunctionMathlibFiller.Cl_2 (Set.Ioo (0:ℝ) (2 * π)) := by
  have hpi := Real.pi_pos
  have hπ : π ∈ Set.Ioo (0:ℝ) (2 * π) := ⟨hpi, by linarith⟩
  refine isOpen_Ioo.eqOn_of_deriv_eq isPreconnected_Ioo
    (fun θ hθ => (hasDerivAt_clausen hθ.1 hθ.2).differentiableAt.differentiableWithinAt)
    (fun θ hθ => (hasDerivAt_Cl_2_series hθ.1 hθ.2).differentiableAt.differentiableWithinAt)
    (fun θ hθ => ?_) hπ ?_
  · rw [(hasDerivAt_clausen hθ.1 hθ.2).deriv, (hasDerivAt_Cl_2_series hθ.1 hθ.2).deriv]
  · rw [clausen_pi, ClausenFunctionMathlibFiller.Cl_2_pi]


end QOU.Knot
