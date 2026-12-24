/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators

/-!
# Divisibility by the factors of a modulus
-/

set_option autoImplicit false


namespace Complex.LineResidue

variable {n : ℕ}

/-- Which `p j` divide `m` depends on `m` modulo `2 ∏ p` only. -/
theorem filter_dvd_emod (p : Fin n → ℕ) (m : ℤ) :
    (Finset.univ.filter fun j => (p j : ℤ) ∣ m % (2 * (∏ j, p j : ℕ))) = Finset.univ.filter fun j => (p j : ℤ) ∣ m := by
  refine Finset.filter_congr fun j _ => ?_
  have h : (p j : ℤ) ∣ 2 * (∏ j, p j : ℕ) := Dvd.dvd.mul_left (by exact_mod_cast Finset.dvd_prod_of_mem p (Finset.mem_univ j)) 2
  rw [Int.dvd_iff_emod_eq_zero, Int.dvd_iff_emod_eq_zero, Int.emod_emod_of_dvd _ h]

end Complex.LineResidue
