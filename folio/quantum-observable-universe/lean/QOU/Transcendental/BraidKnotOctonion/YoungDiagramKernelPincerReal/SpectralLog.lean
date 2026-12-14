import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.LogHookProdEqSumCells

/-!
# `YoungDiagramKernelPincerReal`, step 27 of 33: `spectral_log`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 spectral_log
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Spectral instance `φ = ln`: `Σ_v ln(v)·N_v = ln ∏h` per diagram. -/
theorem spectral_log (k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    ∑ v ∈ Finset.range (2 * k + 1), Real.log v * (hookCount l v : ℝ)
      = Real.log (hookProd l) := by
  have hsort := (partsOf_facts k l hl).2.2
  rw [hookSpectrum_sum k l hl (fun v => Real.log v),
    log_hookProd_eq_sum_cells l hsort]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
