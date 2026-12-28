import QOU.Transcendental.MathlibExt.CyclicPoch.Defs

/-!
# The functional equation of `upperLog`

Archimedean step: T3 upperLog_add_one
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex Finset

/-- `upperLog (z + 1) = upperLog z + log (1 - q^{z+1})`: the shift moves each term of the sum to the next one. -/
theorem upperLog_add_one {N : ℕ} (hN : N ≠ 0) (z : ℂ) :
    upperLog N (z + 1) = upperLog N z + log (1 - cexp (2 * Real.pi * I / N * (z + 1))) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have h1 := sum_range_succ (fun k : ℕ => tau N (z + (k + 1))) N
  have h2 := sum_range_succ' (fun k : ℕ => tau N (z + (k + 1))) N
  have hq : Q N (z + (N + 1)) = Q N (z + 1) := by
    rw [Q, Q, show 2 * Real.pi * I / N * (z + (N + 1)) = 2 * Real.pi * I / N * (z + 1) + 2 * Real.pi * I by field_simp; ring, exp_add,
      exp_two_pi_mul_I, mul_one]
  have h3 : tau N (z + (N + 1)) = tau N (z + 1) + log (1 - cexp (2 * Real.pi * I / N * (z + 1))) := by
    rw [tau, tau, hq, ← Q]
    field_simp; ring
  have h4 : upperLog N (z + 1) = ∑ k ∈ range N, tau N (z + ((k + 1 : ℕ) + 1)) := by
    unfold upperLog; refine sum_congr rfl fun k _ => ?_
    push_cast; congr 1; ring
  rw [h4]
  simp only [Nat.cast_zero, zero_add] at h2
  unfold upperLog
  linear_combination h1 - h2 + h3

end QOU.MathlibExt.CyclicPoch
