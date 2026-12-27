import QOU.Transcendental.MathlibExt.TwoLevelSummation.Summable.ThetaKernelAvoids

/-!
# The square of the `q`-Euler series is summable at two levels: `thetaKernel_kernelNorm_int`

A step of `Summable`.

Archimedean step: T2 thetaKernel_kernelNorm_int
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

theorem thetaKernel_kernelNorm_int {ℓ : ℂ} (hℓ : 0 < ℓ.re) (a w : ℂ) (n : ℤ) :
    (thetaKernel hℓ a).kernelNorm (w + n * ℓ) = (thetaKernel hℓ a).kernelNorm w := by
  have h : ∀ w, (thetaKernel hℓ a).kernelNorm (w + ℓ) = (thetaKernel hℓ a).kernelNorm w :=
      kernelNorm_add
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih => rw [← ih, ← h (w + ((n : ℤ) : ℂ) * ℓ)]; congr 1; push_cast; ring
  | pred n ih => rw [← ih, ← h (w + ((-(n : ℤ) - 1 : ℤ) : ℂ) * ℓ)]; congr 1; push_cast; ring

end MathlibExt.TwoLevel
