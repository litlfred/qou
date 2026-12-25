import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.BigOperators.Intervals

open LaurentPolynomial Finset

/-!
# Clebsch–Gordan for sl₂ at the level of formal characters (bean qou-6fz0)

Ring-first (Laurent polynomials over ℤ). Covers the character identity the narrative
proof of `prop:su2-clebsch-gordan` uses (Fulton–Harris, Lecture 11, §11.2); it does not
formalise the representation isomorphism or the Sym²/Λ² placement.
-/

namespace QOU.CG

/-- `chi n = x^n + x^(n-2) + … + x^(-n)`, the formal character of the spin-`n/2`
irreducible representation of `sl₂` (equivalently of `SU(2)`). -/
noncomputable def chi (n : ℕ) : LaurentPolynomial ℤ :=
  ∑ i ∈ range (n + 1), T ((n : ℤ) - 2 * i)

/-- Weyl numerator: `(x - x⁻¹) * chi n = x^(n+1) - x^(-(n+1))`. -/
theorem weyl (n : ℕ) :
    (T 1 - T (-1)) * chi n = T ((n : ℤ) + 1) - T (-((n : ℤ) + 1)) := by
  unfold chi
  rw [mul_sum]
  have h : ∀ i ∈ range (n + 1), (T 1 - T (-1) : LaurentPolynomial ℤ) * T ((n : ℤ) - 2 * i)
      = T ((n : ℤ) + 1 - 2 * i) - T ((n : ℤ) + 1 - 2 * ((i + 1 : ℕ) : ℤ)) := by
    intro i _
    rw [sub_mul, ← T_add, ← T_add]
    congr 2 <;> push_cast <;> ring_nf
  rw [sum_congr rfl h, sum_range_sub' (fun i : ℕ => (T ((n : ℤ) + 1 - 2 * (i : ℤ)) : LaurentPolynomial ℤ))]
  congr 2 <;> push_cast <;> ring_nf

instance : IsDomain (LaurentPolynomial ℤ) := inferInstance

theorem T_one_sub_ne : (T 1 - T (-1) : LaurentPolynomial ℤ) ≠ 0 := by
  intro h
  have h2 : (T 1 : LaurentPolynomial ℤ) = T (-1) := sub_eq_zero.1 h
  have := congrArg (fun p : LaurentPolynomial ℤ => p.coeff 1) h2
  simp [LaurentPolynomial.T, - LaurentPolynomial.single_eq_C_mul_T, Finsupp.single_apply] at this

/-- Clebsch–Gordan for `sl₂`, character level: for `m ≤ n = m + d`,
`χ_m χ_{m+d} = Σ_{j=0}^{m} χ_{2m+d-2j}`, each summand once. -/
theorem clebsch_gordan (m d : ℕ) :
    chi m * chi (m + d) = ∑ j ∈ range (m + 1), chi (2 * m + d - 2 * j) := by
  apply mul_left_cancel₀ T_one_sub_ne
  have key : (T 1 - T (-1) : LaurentPolynomial ℤ) * (chi m * chi (m + d))
      = chi m * (T (((m + d : ℕ) : ℤ) + 1) - T (-(((m + d : ℕ) : ℤ) + 1))) := by
    rw [← weyl]; ring
  rw [key, mul_sum]
  have h : ∀ j ∈ range (m + 1), (T 1 - T (-1) : LaurentPolynomial ℤ) * chi (2 * m + d - 2 * j)
      = T (((2 * m + d - 2 * j : ℕ) : ℤ) + 1) - T (-(((2 * m + d - 2 * j : ℕ) : ℤ) + 1)) :=
    fun j _ => weyl _
  rw [sum_congr rfl h]
  unfold chi
  rw [sum_mul, sum_sub_distrib]
  have e1 : ∀ i ∈ range (m + 1), (T ((m : ℤ) - 2 * i) : LaurentPolynomial ℤ) * T (((m + d : ℕ) : ℤ) + 1)
      = T (((2 * m + d - 2 * i : ℕ) : ℤ) + 1) := by
    intro i hi
    have := mem_range.1 hi
    rw [← T_add]; congr 1; push_cast [Nat.cast_sub (by omega : 2 * i ≤ 2 * m + d)]; ring
  have e2 : ∑ i ∈ range (m + 1), (T ((m : ℤ) - 2 * i) : LaurentPolynomial ℤ) * T (-(((m + d : ℕ) : ℤ) + 1))
      = ∑ i ∈ range (m + 1), T (-(((2 * m + d - 2 * i : ℕ) : ℤ) + 1)) := by
    rw [← sum_range_reflect]
    refine sum_congr rfl fun i hi => ?_
    have := mem_range.1 hi
    rw [← T_add]; congr 1
    push_cast [Nat.cast_sub (by omega : 2 * i ≤ 2 * m + d), Nat.cast_sub (by omega : i ≤ m)]
    ring
  simp_rw [mul_sub]
  rw [sum_sub_distrib, sum_congr rfl e1, e2]

end QOU.CG
