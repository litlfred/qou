import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.CovLnFEqNegCovLnHooks

/-!
# `YoungDiagramKernelPincerReal`, step 24 of 33: `covLnF_nonpos_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 covLnF_nonpos_iff
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **Leg [A2] in hook form**: `Cov₂(ln f, ω₃) ≤ 0 ↔ 0 ≤ Cov₂(ln ∏h, ω₃)` — the anti-correlation
of dimension with spread is exactly the *positive* correlation of total log-hook with spread. The
open [A2] target, restated on the hook statistic. (The pointwise-in-`s` Frullani attack on it is
refuted for `n ≥ 29`; the surviving routes are integral-level cancellation and the
moment-skeleton / even-hook-power lead.) -/
theorem covLnF_nonpos_iff (k : ℕ) : covLnF k ≤ 0 ↔ 0 ≤ covLnHooks k := by
  rw [covLnF_eq_neg_covLnHooks]
  constructor <;> intro h <;> linarith

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
