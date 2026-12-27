import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.LaplaceExpPowMul

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `integrable_exp_pow_mul`

A step of `Kernel`.

Archimedean step: T2 integrable_exp_pow_mul
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem integrable_exp_pow_mul {w : ℂ} (hw : w ∈ L.D) {h : ℂ → ℂ} (hh : L.Bdd h) (n : ℕ) :
    Integrable (fun s => L.K (L.ω s - w) * (Complex.exp (L.ω s) ^ n * h (L.ω s))) μ := by
  refine ((integrable_K_mul (L.D_add w hw n) hh).const_mul
    (Complex.exp L.ℓ ^ (n * (n - 1) / 2) * Complex.exp w ^ n)).congr (.of_forall fun s => ?_)
  simp only
  rw [← mul_assoc, ← mul_assoc, K_mul_exp_nat]

end LaplaceKernel

end MathlibExt.TwoLevel
