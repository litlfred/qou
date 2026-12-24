import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltOmegaZeroEqSecondMomentKernel

/-!
# `YoungDiagramKernelPincerReal`, step 7 of 33: `tiltedMean_zero_of_secondMomentKernel_eq_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltedMean_zero_of_secondMomentKernel_eq_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **The mean-zero bridge**: the ℤ-form vanishing `Σ_λ (f^λ)²·ω₃(λ) = 0` gives the scaffold's
`mean_zero` hypothesis `E₂[ω₃] = 0` outright (the quotient's numerator vanishes, so no
non-degeneracy of the normalisation is needed). -/
theorem tiltedMean_zero_of_secondMomentKernel_eq_zero (k : ℕ) (h : secondMomentKernel k = 0) :
    tiltedMean k 0 = 0 := by
  unfold tiltedMean
  rw [tiltOmega_zero_eq_secondMomentKernel, h, Int.cast_zero, zero_div]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
