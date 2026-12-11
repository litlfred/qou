import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltZero

/-!
# `YoungDiagramKernelPincerReal`, step 6 of 33: `tiltOmega_zero_eq_secondMomentKernel`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 tiltOmega_zero_eq_secondMomentKernel
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **At `θ = 0` the tilted `ω₃`-sum IS the dim²-weighted content-spread total**:
`W(0) = secondMomentKernel k` (cast to `ℝ`). The ℝ-side twin of
`tiltOmega_one_eq_kernelValue`. -/
theorem tiltOmega_zero_eq_secondMomentKernel (k : ℕ) :
    tiltOmega k 0 = (secondMomentKernel k : ℝ) := by
  have hcast : ((secondMomentKernel k : ℤ) : ℝ)
      = ((partsOf k).map (fun l => ((sytDim l : ℝ)) ^ 2 * (omega3 k l : ℝ))).sum := by
    unfold secondMomentKernel
    rw [Int.cast_list_sum, List.map_map]
    refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
    simp only [Function.comp_apply]
    push_cast
    ring
  rw [hcast]
  unfold tiltOmega
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  rw [tilt_zero]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
