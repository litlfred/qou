import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.KMulExp

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `laplace_exp_mul`

A step of `Kernel`.

Archimedean step: T2 laplace_exp_mul
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

/-- `x σ L = L ξ`. -/
theorem laplace_exp_mul (h : ℂ → ℂ) (w : ℂ) :
    L.laplace (fun u => Complex.exp u * h u) w = Complex.exp w * L.laplace h (w + L.ℓ) := by
  simp only [laplace, ← integral_const_mul, ← mul_assoc, K_mul_exp]

end LaplaceKernel

end MathlibExt.TwoLevel
