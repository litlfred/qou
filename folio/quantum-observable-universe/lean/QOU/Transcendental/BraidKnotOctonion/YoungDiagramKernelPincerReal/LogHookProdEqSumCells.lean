import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltNonneg
import MathlibExt.ListSorted

/-!
# `YoungDiagramKernelPincerReal`, step 26 of 33: `log_hookProd_eq_sum_cells`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 log_hookProd_eq_sum_cells
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- `ln ∏h` as a cell-set sum of hook logs (`hookProd_eq_prod_cells` + `Real.log_prod`). -/
theorem log_hookProd_eq_sum_cells (l : List ℕ) (hs : l.Sorted (· ≥ ·)) :
    Real.log (hookProd l) = ∑ p ∈ cells l, Real.log (hookLen l p) := by
  rw [hookProd_eq_prod_cells l]
  show Real.log ((∏ p ∈ cells l, hookLen l p : ℕ) : ℝ) = _
  rw [Nat.cast_prod]
  exact Real.log_prod _ _ fun p hp => by
    exact_mod_cast (hookLen_pos l hs p hp).ne'

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
