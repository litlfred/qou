import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.SpectralLog

/-!
# `YoungDiagramKernelPincerReal`, step 28 of 33: `sum_log_nuV`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 sum_log_nuV
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **The ν-system's log moment is the [A2] hook covariance**:
`Σ_v ln(v)·ν_v = Cov₂(ln ∏h, ω₃)`. -/
theorem sum_log_nuV (k : ℕ) :
    ∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v = covLnHooks k := by
  rw [sum_weighted_nuV k (fun v => Real.log v),
    covStat_congr k (fun l hl => spectral_log k l hl)]
  unfold covStat covLnHooks lnHookOmegaMoment lnHookMoment
  simp only [tilt_zero_eq_tiltZero, tiltNorm_zero_eq_tiltNormZero, tiltedMean_zero_eq_tiltedMeanZero]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
