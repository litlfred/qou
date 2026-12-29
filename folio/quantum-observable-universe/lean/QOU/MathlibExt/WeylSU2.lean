/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Tactic.Ring


/-!
# Weyl integration for SU(2), algebraically

Tier A (`MathlibExt`) staging file; no `QOU.*` import, no physical input, generic over a
commutative ring `R`.  There is no analytic integration: the Haar integral of a Weyl-invariant
class function is the constant term of `f · (1 - z⁻²)` on Laurent polynomials in the torus
variable `z`.  Proved here: the character telescoping `χ_n (1 - z⁻²) = zⁿ - z^{-n-2}`
(`chi_mul_denominator`) and orthonormality `∫ χ_m χ_n = δ_{mn}` (`haar_chi_mul_chi`).
SU(3) is a separate file.
-/

set_option autoImplicit false
namespace WeylSU2
open Finset

variable (R : Type*) [CommRing R]

/-- Laurent polynomials in the maximal-torus variable `z` of SU(2): the character ring. -/
abbrev Lau := AddMonoidAlgebra R ℤ

/-- `z ^ k`. -/
noncomputable def zp (k : ℤ) : Lau R := AddMonoidAlgebra.single k 1

variable {R}
theorem zp_mul (a b : ℤ) : zp R a * zp R b = zp R (a + b) := by
  simp [zp, AddMonoidAlgebra.single_mul_single]

variable (R)
/-- Character of the `(n+1)`-dimensional irreducible representation. -/
noncomputable def chi (n : ℕ) : Lau R := ∑ k ∈ range (n + 1), zp R ((n : ℤ) - 2 * k)

/-- Constant term. -/
noncomputable def ct (f : Lau R) : R := f.coeff 0

/-- The (one-sided) Weyl-integration functional: `∫_{SU(2)} f = CT[f · (1 - z⁻²)]` for symmetric
`f` (the symmetric form `CT[f (1-z²)(1-z⁻²)/2]` agrees on Weyl-invariant `f`). -/
noncomputable def haar (f : Lau R) : R := ct R (f * (1 - zp R (-2)))

variable {R}

/-- Telescoping: `χ_n (1 - z⁻²) = zⁿ - z^{-n-2}`. -/
theorem chi_mul_denominator (n : ℕ) :
    chi R n * (1 - zp R (-2)) = zp R n - zp R (-(n : ℤ) - 2) := by
  have h : ∀ k : ℕ, zp R ((n : ℤ) - 2 * k) * (1 - zp R (-2)) =
      zp R ((n : ℤ) - 2 * k) - zp R ((n : ℤ) - 2 * ((k + 1 : ℕ) : ℤ)) := by
    intro k
    rw [mul_sub, mul_one, zp_mul]
    congr 2
    push_cast; ring
  rw [chi, Finset.sum_mul]
  simp_rw [h]
  have := Finset.sum_range_sub' (fun k : ℕ => zp R ((n : ℤ) - 2 * k)) (n + 1)
  rw [this]
  simp only [Nat.cast_zero, mul_zero, sub_zero]
  congr 2
  push_cast; ring

theorem coeff_chi (m : ℕ) (j : ℤ) :
    (chi R m).coeff j = ((range (m + 1)).filter (fun k : ℕ => (m : ℤ) - 2 * k = j)).card := by
  unfold chi zp
  rw [Finset.card_filter]
  push_cast
  rw [AddMonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [AddMonoidAlgebra.coeff_single, Finsupp.single_apply]


theorem card_filter_eq (m : ℕ) (j : ℤ) :
    ((range (m + 1)).filter (fun k : ℕ => (m : ℤ) - 2 * k = j)).card =
      if ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = j then 1 else 0 := by
  split_ifs with h
  · obtain ⟨k, hk, hkj⟩ := h
    rw [Finset.card_eq_one]
    refine ⟨k, ?_⟩
    ext x
    simp only [mem_filter, mem_range, mem_singleton]
    constructor
    · rintro ⟨_, hx⟩
      omega
    · rintro rfl
      exact ⟨by omega, hkj⟩
  · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro x hx hxj
    exact h ⟨x, by simpa [Nat.lt_succ_iff] using hx, hxj⟩

theorem ct_mul_zp (f : Lau R) (a : ℤ) : ct R (f * zp R a) = f.coeff (-a) := by
  simp [ct, zp, AddMonoidAlgebra.coeff_mul_single_apply]

/-- Orthonormality of the SU(2) characters under the Weyl integration functional. -/
theorem haar_chi_mul_chi (m n : ℕ) :
    haar R (chi R m * chi R n) = if m = n then 1 else 0 := by
  have h1 : haar R (chi R m * chi R n) =
      (chi R m).coeff (-(n : ℤ)) - (chi R m).coeff ((n : ℤ) + 2) := by
    have hsub : ∀ a b : Lau R, ct R (a - b) = ct R a - ct R b := fun a b => by
      simp only [ct, AddMonoidAlgebra.coeff_sub, Finsupp.sub_apply]
    rw [haar, mul_assoc, chi_mul_denominator, mul_sub, hsub, ct_mul_zp, ct_mul_zp]
    congr 2
    ring
  rw [h1, coeff_chi, coeff_chi, card_filter_eq, card_filter_eq]
  by_cases hmn : m = n
  · subst hmn
    have e1 : ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = -(m : ℤ) := ⟨m, le_rfl, by ring⟩
    have e2 : ¬ ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = (m : ℤ) + 2 := by
      rintro ⟨k, _, hk⟩; omega
    simp [e1, e2]
  · rw [if_neg hmn]
    by_cases hlt : n < m ∧ (m + n) % 2 = 0
    · have e1 : ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = -(n : ℤ) := ⟨(m + n) / 2, by omega, by omega⟩
      have e2 : ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = (n : ℤ) + 2 :=
        ⟨(m - n - 2) / 2, by omega, by omega⟩
      simp [e1, e2]
    · have e1 : ¬ ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = -(n : ℤ) := by
        rintro ⟨k, hk, hk2⟩; omega
      have e2 : ¬ ∃ k : ℕ, k ≤ m ∧ (m : ℤ) - 2 * k = (n : ℤ) + 2 := by
        rintro ⟨k, hk, hk2⟩; omega
      simp [e1, e2]

end WeylSU2
