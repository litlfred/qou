import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.IntegralShift

/-!
# The first transform and the expansion of the sum: `K_mul_borelTerm`

A step of `Expansion`.

Archimedean step: T2 K_mul_borelTerm
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem K_mul_borelTerm (a w : ℂ) (n : ℕ) : L.K (a - w) * borelTerm L.ℓ a n =
    (Complex.exp w ^ 2 / Complex.exp L.ℓ) ^ n *
      (fun u => L.K (u - w) * cay u) (a - (2 * n : ℕ) * L.ℓ) := by
  have hp := Complex.exp_ne_zero L.ℓ
  have h := K_mul_exp_nat (L := L) a w (2 * n)
  have e : 2 * n * (2 * n - 1) / 2 + n = 2 * n ^ 2 := by
    rw [mul_assoc, Nat.mul_div_cancel_left _ two_pos]
    rcases n with _ | n
    · rfl
    · rw [show 2 * (n + 1) - 1 = 2 * n + 1 by omega]; ring
  rw [borelTerm]
  calc _ = (Complex.exp L.ℓ ^ (2 * n ^ 2))⁻¹ * (L.K (a - w) * Complex.exp a ^ (2 * n)) *
        cay (a - (2 * n : ℕ) * L.ℓ) := by ring
    _ = _ := by
      rw [h, ← e, pow_add, div_pow, ← pow_mul,
        show a - (w + (2 * n : ℕ) * L.ℓ) = a - (2 * n : ℕ) * L.ℓ - w by ring]
      field_simp

end MathlibExt.TwoLevel.LaplaceKernel
