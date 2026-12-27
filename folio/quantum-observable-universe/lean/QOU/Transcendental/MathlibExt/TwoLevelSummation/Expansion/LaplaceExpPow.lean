import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.IntegrableExpPow

/-!
# The first transform and the expansion of the sum: `laplace_exp_pow`

A step of `Expansion`.

Archimedean step: T2 laplace_exp_pow
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem laplace_exp_pow {w : ℂ} (hw : w ∈ L.D) (n : ℕ) :
    L.laplace (fun u => Complex.exp u ^ n) w =
      Complex.exp L.ℓ ^ (n * (n - 1) / 2) * Complex.exp w ^ n := by
  have h := laplace_exp_pow_mul (L := L) (fun _ => 1) w n
  rw [laplace_one (L.D_add w hw n)] at h
  simpa only [mul_one] using h

end MathlibExt.TwoLevel.LaplaceKernel
