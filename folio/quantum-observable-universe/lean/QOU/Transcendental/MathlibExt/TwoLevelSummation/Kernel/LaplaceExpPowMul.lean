import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.KMulExpNat

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `laplace_exp_pow_mul`

A step of `Kernel`.

Archimedean step: T2 laplace_exp_pow_mul
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem laplace_exp_pow_mul (h : ℂ → ℂ) (w : ℂ) (n : ℕ) :
    L.laplace (fun u => Complex.exp u ^ n * h u) w =
      Complex.exp L.ℓ ^ (n * (n - 1) / 2) * Complex.exp w ^ n * L.laplace h (w + n * L.ℓ) := by
  simp only [laplace, ← integral_const_mul, ← mul_assoc, K_mul_exp_nat]

end LaplaceKernel

end MathlibExt.TwoLevel
