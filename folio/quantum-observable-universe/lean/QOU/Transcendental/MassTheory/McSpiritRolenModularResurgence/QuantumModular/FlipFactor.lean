import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay

/-!
# Quantum modularity of the Eichler integral: `flip_factor`

A step of `QuantumModular`.

Archimedean step: T2 flip_factor
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The sign of the ray on the side `s`: `1` for the side that stays, `-1` for the other. -/
theorem flip_factor (c : ℤ) (m : ℕ) {s : ℝ} (hs : s = 1 ∨ s = -1) (W : ℂ) :
    cutPow c (-((m : ℝ) - 3 / 2)) * exp (((m : ℝ) - 3 / 2 : ℝ) * W) *
      exp ((((m : ℝ) - 3 / 2 : ℝ) + 1) * (π * I - (2 * Real.log |(c : ℝ)| : ℝ)) +
        ((m : ℝ) - 3 / 2 : ℝ) * (s * π * I - W)) =
      (if 0 < c then (s : ℂ) else -s) * cutPow c ((m : ℝ) + 1 / 2) := by
  have h2 : ∀ k : ℤ, exp (k * (2 * π * I)) = 1 := exp_int_mul_two_pi_mul_I
  have h3 : ∀ k : ℤ, exp (k * (2 * π * I) + π * I) = -1 := fun k => by
    rw [exp_add, h2, exp_pi_mul_I, one_mul]
  have h4 : ((-1 : ℝ) : ℂ) = -1 := by push_cast; rfl
  rw [cutPow, cutPow, ← exp_add, ← exp_add]
  rcases hs with rfl | rfl <;> split_ifs with h
  · rw [ofReal_one]
    conv_rhs => rw [← h2 (m - 1), ← exp_add]
    congr 1; push_cast; ring
  · rw [ofReal_one, ← h3 (-1), ← exp_add]; congr 1; push_cast; ring
  · rw [h4]
    conv_rhs => rw [← h3 0, ← exp_add]
    congr 1; push_cast; ring
  · rw [h4, neg_neg]
    conv_rhs => rw [← h2 (1 - m), ← exp_add]
    congr 1; push_cast; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
