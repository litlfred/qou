import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.SumLogNuV

/-!
# `YoungDiagramKernelPincerReal`, step 29 of 33: `covLnF_nonpos_iff_nu_log`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 covLnF_nonpos_iff_nu_log
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **Leg [A2] in pure ν-form (capstone)**: `Cov₂(ln f, ω₃) ≤ 0 ↔ Σ_v ln(v)·ν_v ≥ 0`. The open
kernel leg is exactly: *the mean-zero (`sum_nuV_eq_zero`), positive-second-moment
(`sum_sq_nuV_nonneg`) signed measure `ν` has nonnegative log moment.* -/
theorem covLnF_nonpos_iff_nu_log (k : ℕ) :
    covLnF k ≤ 0 ↔ 0 ≤ ∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v := by
  rw [sum_log_nuV]
  exact covLnF_nonpos_iff k

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
