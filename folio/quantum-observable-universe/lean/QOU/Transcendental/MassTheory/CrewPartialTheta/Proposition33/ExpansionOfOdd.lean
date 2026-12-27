import QOU.Transcendental.MassTheory.CrewPartialTheta.Proposition33.SqrtCancel

/-!
# Partial theta series of torus knots: Proposition 3.3: `expansion_of_odd`

A step of `Proposition33`.

Archimedean step: T2 expansion_of_odd
-/

set_option autoImplicit false

open Complex MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- The expansion for odd `s`. -/
theorem expansion_of_odd (hst : s.Coprime t) (hs : Odd s) (ht : 0 < t) (k : ℤ) :
    -(sin (m * k / t * π) * sin (n * k / s * π)) = -(Real.sqrt (s * t / 8) : ℂ) *
      ∑ p ∈ pairs₁ s t, smat s t (n, m) p * chi ℂ s t p.1 p.2 k := by
  have hs0 : 0 < s := hs.pos
  have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hs0.ne'
  have htc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have hz : ∀ (a : ℕ) (j : ℤ), sin ((a * j : ℤ) * π : ℂ) = 0 := fun a j => sin_int_mul_pi _
  by_cases h1 : (s : ℤ) ∣ k
  · rw [Finset.sum_eq_zero fun p hp => ?_, mul_zero, neg_eq_zero]
    · obtain ⟨j, rfl⟩ := h1
      rw [show (n * (s * j : ℤ) / s * π : ℂ) = (n * j : ℤ) * π by
        push_cast; field_simp, hz, mul_zero]
    · simp only [pairs₁, Finset.mem_product, Finset.mem_Icc] at hp
      rw [chi_eq_zero_of_dvd hst (by omega) (by omega) h1, mul_zero]
  by_cases h2 : (t : ℤ) ∣ k
  · rw [Finset.sum_eq_zero fun p hp => ?_, mul_zero, neg_eq_zero]
    · obtain ⟨j, rfl⟩ := h2
      rw [show (m * (t * j : ℤ) / t * π : ℂ) = (m * j : ℤ) * π by
        push_cast; field_simp, hz, zero_mul]
    · simp only [pairs₁, Finset.mem_product, Finset.mem_Icc] at hp
      rw [← chi_swap, chi_eq_zero_of_dvd hst.symm (by omega) (by omega) h2, mul_zero]
  obtain ⟨⟨⟨n', m'⟩, u, v⟩, hx, hk⟩ := exists_signedSum₁ hst hs ht h1 h2
  rw [sum_chi₁ hst (smat s t (n, m)) hx hk, sines_at hs0 ht hk, smat]
  linear_combination ((-1) ^ (n * m' + m * n') * (v : ℤ) *
    (sin (n * n' * t / s * π) * sin (m * m' * s / t * π)) : ℂ) * sqrt_cancel hs0 ht

end QOU.MassTheory.CrewPartialTheta
