/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.LinearCombination

/-!
# Seifert homology spheres: the surgery sum and its expansion
-/

set_option autoImplicit false


namespace Complex.LineResidue

variable {n : ℕ}

/-- an integer that is `-1` modulo `2p_j` and `1` modulo every other `2p_i`, with square `1` modulo `4P` -/
theorem exists_sign (p : Fin n → ℕ) (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) (j : Fin n) :
    ∃ e : ℤ, (2 * p j : ℤ) ∣ e + 1 ∧ (∀ i, i ≠ j → (2 * p i : ℤ) ∣ e - 1) ∧ (4 * ((∏ i, p i : ℕ) : ℤ)) ∣ e ^ 2 - 1 := by
  have hR : IsCoprime ((∏ i ∈ Finset.univ.erase j, p i : ℕ) : ℤ) (p j : ℤ) :=
    Nat.isCoprime_iff_coprime.2 (Nat.Coprime.prod_left fun i hi => hc (Finset.ne_of_mem_erase hi))
  obtain ⟨a, b, hab⟩ := hR
  set R : ℤ := ((∏ i ∈ Finset.univ.erase j, p i : ℕ) : ℤ) with hRd
  refine ⟨1 - 2 * a * R, ⟨b, by linear_combination -2 * hab⟩, fun i hi => ?_, ⟨-(a * b), ?_⟩⟩
  · obtain ⟨c, hcc⟩ : (p i : ℤ) ∣ R := by
      rw [hRd]; exact_mod_cast Finset.dvd_prod_of_mem p (Finset.mem_erase.2 ⟨hi, Finset.mem_univ i⟩)
    exact ⟨-(a * c), by rw [hcc]; ring⟩
  · have : ((∏ i, p i : ℕ) : ℤ) = p j * R := by
      rw [hRd, ← Finset.mul_prod_erase _ _ (Finset.mem_univ j)]; push_cast; rfl
    rw [this]; linear_combination (4 * a * R) * hab

end Complex.LineResidue
