import QOU.Transcendental.MassTheory.CrewPartialTheta.Proposition33.SinAddIntMul

/-!
# Partial theta series of torus knots: Proposition 3.3: `ftilde_chi`

A step of `Proposition33`.

Archimedean step: T2 ftilde_chi
-/

set_option autoImplicit false

open Complex MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- The function `χ̃` is a product of two sines. -/
theorem ftilde_chi (hs : 0 < s) (ht : 0 < t) (k : ℤ) :
    ftilde (2 * s * t) ((n * t - m * s : ℤ).natAbs) (n * t + m * s) k =
      -(sin (m * k / t * π) * sin (n * k / s * π)) := by
  have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have htc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have h2 : ((-1 : ℂ) ^ k) * (-1) ^ k = 1 := by rw [← mul_zpow]; norm_num
  have h3 : ∀ x : ℂ, sin (k * π - x) = -((-1) ^ k * sin x) := fun x => by
    rw [show k * π - x = -x + k * π by ring, sin_add_int_mul, sin_neg]; ring
  have key : ∀ d : ℂ, (d = n * t - m * s ∨ d = -(n * t - m * s)) →
      (-1) ^ k * sin ((((n * t + m * s : ℕ) : ℂ) - d) * k * π / (2 * s * t : ℕ)) *
        sin ((((2 * s * t : ℕ) : ℂ) - d - (n * t + m * s : ℕ)) * k * π / (2 * s * t : ℕ)) =
      -(sin (m * k / t * π) * sin (n * k / s * π)) := by
    rintro d (rfl | rfl)
    · rw [show (((n * t + m * s : ℕ) : ℂ) - (n * t - m * s)) * k * π / (2 * s * t : ℕ) =
          m * k / t * π by push_cast; field_simp; ring,
        show ((((2 * s * t : ℕ) : ℂ) - (n * t - m * s) - (n * t + m * s : ℕ)) * k * π /
          (2 * s * t : ℕ)) = k * π - n * k / s * π by push_cast; field_simp; ring, h3]
      linear_combination (-(sin (m * k / t * π) * sin (n * k / s * π))) * h2
    · rw [show (((n * t + m * s : ℕ) : ℂ) - -(n * t - m * s)) * k * π / (2 * s * t : ℕ) =
          n * k / s * π by push_cast; field_simp; ring,
        show ((((2 * s * t : ℕ) : ℂ) - -(n * t - m * s) - (n * t + m * s : ℕ)) * k * π /
          (2 * s * t : ℕ)) = k * π - m * k / t * π by push_cast; field_simp; ring, h3]
      linear_combination (-(sin (m * k / t * π) * sin (n * k / s * π))) * h2
  refine key _ ?_
  have h := Int.natAbs_eq (n * t - m * s : ℤ)
  generalize (n * t - m * s : ℤ).natAbs = A at h
  rcases h with h | h
  · left
    have := congrArg (fun x : ℤ => (x : ℂ)) h
    push_cast at this; exact this.symm
  · right
    have := congrArg (fun x : ℤ => (x : ℂ)) h
    push_cast at this; rw [this, neg_neg]

end QOU.MassTheory.CrewPartialTheta
