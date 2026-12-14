import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltedMeanThetaZero

/-!
# `YoungDiagramKernelPincerReal`, step 15 of 33: `tiltNorm_theta_zero_eq_factorial`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltNorm_theta_zero_eq_factorial
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Unconditional `tiltNorm k 0 = k!` at every `k`. -/
theorem tiltNorm_theta_zero_eq_factorial (k : ℕ) : tiltNorm k 0 = (Nat.factorial k : ℝ) := by
  rw [tiltNorm_zero_eq_tiltNormZero]
  exact QOU.BraidsAndKnots.PlancherelNormalisation.tiltNorm_zero_eq_factorial k

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
