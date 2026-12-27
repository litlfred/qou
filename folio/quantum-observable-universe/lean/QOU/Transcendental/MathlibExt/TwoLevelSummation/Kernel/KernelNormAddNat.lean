import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.KernelNormNonneg

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `kernelNorm_add_nat`

A step of `Kernel`.

Archimedean step: T2 kernelNorm_add_nat
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem kernelNorm_add_nat (w : ℂ) (n : ℕ) : L.kernelNorm (w + n * L.ℓ) = L.kernelNorm w := by
  induction n with
  | zero => simp
  | succ n ih => rw [← ih, ← kernelNorm_add (w + n * L.ℓ)]; congr 1; push_cast; ring

end LaplaceKernel

end MathlibExt.TwoLevel
