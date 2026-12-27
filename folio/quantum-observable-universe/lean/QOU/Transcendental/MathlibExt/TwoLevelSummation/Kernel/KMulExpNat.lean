import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.KernelNormAddNat

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `K_mul_exp_nat`

A step of `Kernel`.

Archimedean step: T2 K_mul_exp_nat
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

/-- The exponent `n(n-1)/2`. -/
theorem K_mul_exp_nat (a w : ℂ) (n : ℕ) : L.K (a - w) * Complex.exp a ^ n =
    Complex.exp L.ℓ ^ (n * (n - 1) / 2) * Complex.exp w ^ n * L.K (a - (w + n * L.ℓ)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : (n + 1) * (n + 1 - 1) / 2 = n * (n - 1) / 2 + n := by
      rw [← Finset.sum_range_id_mul_two, ← Finset.sum_range_id_mul_two,
          Nat.mul_div_cancel _ two_pos,
        Nat.mul_div_cancel _ two_pos, Finset.sum_range_succ]
    rw [pow_succ, ← mul_assoc, ih, mul_assoc, K_mul_exp, e, pow_add, Complex.exp_add,
      Complex.exp_nat_mul]
    push_cast
    rw [show w + n * L.ℓ + L.ℓ = w + (n + 1) * L.ℓ by ring]
    ring

end LaplaceKernel

end MathlibExt.TwoLevel
