import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.NormLaplaceLe

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `K_mul_exp`

A step of `Kernel`.

Archimedean step: T2 K_mul_exp
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

/-- `K(ω - w) e^ω = e^w K(ω - w - ℓ)`. -/
theorem K_mul_exp (a w : ℂ) : L.K (a - w) * Complex.exp a = Complex.exp w *
    L.K (a - (w + L.ℓ)) := by
  have h := L.K_add (a - (w + L.ℓ))
  rw [show a - (w + L.ℓ) + L.ℓ = a - w by ring] at h
  rw [h, mul_assoc, ← Complex.exp_add, mul_comm]
  congr 2; ring

end LaplaceKernel

end MathlibExt.TwoLevel
