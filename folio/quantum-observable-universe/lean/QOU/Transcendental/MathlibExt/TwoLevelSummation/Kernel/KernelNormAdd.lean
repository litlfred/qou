import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.LaplaceAdd

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `kernelNorm_add`

A step of `Kernel`.

Archimedean step: T2 kernelNorm_add
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem kernelNorm_add (w : ℂ) : L.kernelNorm (w + L.ℓ) = L.kernelNorm w := by
  rw [kernelNorm, kernelNorm, ← L.τ_mp.integral_comp' (g := fun s => ‖L.K (L.ω s - (w + L.ℓ))‖)]
  refine integral_congr_ae (.of_forall fun s => ?_)
  simp only [L.ω_τ]
  congr 2; ring

end LaplaceKernel

end MathlibExt.TwoLevel
