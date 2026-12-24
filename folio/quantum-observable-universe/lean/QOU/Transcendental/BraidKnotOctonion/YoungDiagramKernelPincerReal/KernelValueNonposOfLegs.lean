import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltedMeanZeroOfLeTwenty

/-!
# `YoungDiagramKernelPincerReal`, step 9 of 33: `kernelValue_nonpos_of_legs`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 kernelValue_nonpos_of_legs
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **The conditional kernel bound (capstone, hypothesis-free)**: the two pincer legs close the
covariance-kernel conjecture at level `k` — `kernelValue k ≤ 0` is *derived* from
`KernelPincerLegs k` through the positivity of the tilted partition function (dimension
positivity now *proved*, `YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf`) and the `θ = 1`
bridge. Providing the (currently absent) instance for all `k` is exactly the open problem. -/
theorem kernelValue_nonpos_of_legs (k : ℕ) [KernelPincerLegs k] (hk : 1 ≤ k) :
    kernelValue k ≤ 0 := by
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hZ := tiltNorm_pos k 1 hk hf
  have hg := tiltedMean_one_nonpos k
  have hW : tiltOmega k 1 ≤ 0 := by
    have h2 : tiltOmega k 1 = tiltedMean k 1 * tiltNorm k 1 := by
      unfold tiltedMean
      rw [div_mul_cancel₀ _ (ne_of_gt hZ)]
    rw [h2]
    have h3 := mul_le_mul_of_nonneg_right hg (le_of_lt hZ)
    simpa using h3
  rw [tiltOmega_one_eq_kernelValue k hf] at hW
  exact_mod_cast hW

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
