import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.KernelNormAdd

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `kernelNorm_nonneg`

A step of `Kernel`.

Archimedean step: T2 kernelNorm_nonneg
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem kernelNorm_nonneg (w : ℂ) : 0 ≤ L.kernelNorm w := integral_nonneg fun _ => norm_nonneg _

end LaplaceKernel

end MathlibExt.TwoLevel
