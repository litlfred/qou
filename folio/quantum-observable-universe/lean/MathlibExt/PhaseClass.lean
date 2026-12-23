/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Int.Interval
import Mathlib.Order.Interval.Finset.Defs
import MathlibExt.SignFlipResidue

/-!
# Sums over the residues with a given square
-/

set_option autoImplicit false


namespace Complex.LineResidue

variable {n : ℕ}

/-- the residues `m` modulo `2P` with `m² ≡ r` modulo `4P` -/
def phaseClass (P : ℕ) (r : ℤ) : Finset ℤ := (Finset.Ico (0 : ℤ) (2 * P)).filter fun m => (4 * P : ℤ) ∣ m ^ 2 - r

/-- multiplication by `e` permutes `phaseClass P r` when `e² ≡ 1` modulo `4P` -/
theorem phaseClass_perm {P : ℕ} (hP : 0 < P) {e : ℤ} (he : (4 * P : ℤ) ∣ e ^ 2 - 1) {M : Type*} [AddCommMonoid M] (r : ℤ) (f : ℤ → M) :
    ∑ m ∈ phaseClass P r, f (e * m % (2 * P)) = ∑ m ∈ phaseClass P r, f m := by
  have hP2 : (0 : ℤ) < 2 * P := by exact_mod_cast Nat.mul_pos two_pos hP
  have mem : ∀ m ∈ phaseClass P r, e * m % (2 * P) ∈ phaseClass P r := by
    intro m hm
    rw [phaseClass, Finset.mem_filter] at hm ⊢
    refine ⟨Finset.mem_Ico.2 ⟨Int.emod_nonneg _ hP2.ne', Int.emod_lt_of_pos _ hP2⟩, ?_⟩
    obtain ⟨a, ha⟩ := he
    obtain ⟨b, hb⟩ := hm.2
    have h1 := Int.emod_add_mul_ediv (e * m) (2 * P)
    set t := e * m / (2 * P)
    rw [eq_sub_of_add_eq h1]
    exact ⟨a * m ^ 2 + b - e * m * t + P * t ^ 2, by linear_combination m ^ 2 * ha + hb⟩
  have inv : ∀ m ∈ phaseClass P r, e * (e * m % (2 * P)) % (2 * P) = m := by
    intro m hm
    rw [phaseClass, Finset.mem_filter, Finset.mem_Ico] at hm
    rw [Int.mul_emod, Int.emod_emod_of_dvd _ (dvd_refl _), ← Int.mul_emod]
    obtain ⟨a, ha⟩ := he
    rw [show e * (e * m) = m + 2 * P * (2 * a * m) by linear_combination m * ha, Int.add_mul_emod_self_left]
    exact Int.emod_eq_of_lt hm.1.1 hm.1.2
  exact Finset.sum_nbij' (fun m => e * m % (2 * P)) (fun m => e * m % (2 * P)) mem mem inv inv fun _ _ => rfl

/-- **Averaging over signs in a phase class.** Let `S i m` depend on `m` modulo `2 p i`, with
`S i m + S i (-m) = 2 (C i m) (v i)`, and let `ε m` depend on the parity of `m`. Then in the sum of
`ε m ∏ S i m` over the `m` modulo `2P` with `m²` fixed modulo `4P`, every `S i m` can be replaced by `(C i m) (v i)`. -/
theorem class_sum_average {R : Type*} [CommRing R] [IsDomain R] (h2R : (2 : R) ≠ 0) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0)
    (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) (r : ℤ) {S C : Fin n → ℤ → R} {v : Fin n → R} {ε : ℤ → R}
    (hS : ∀ i m t, S i (m + 2 * p i * t) = S i m) (hC : ∀ i m t, C i (m + 2 * p i * t) = C i m)
    (hSC : ∀ i m, S i m + S i (-m) = 2 * (C i m * v i)) (hε : ∀ m t, ε (m + 2 * t) = ε m) :
    ∑ m ∈ phaseClass (∏ i, p i) r, ε m * ∏ i, S i m = ∑ m ∈ phaseClass (∏ i, p i) r, ε m * ∏ i, C i m * v i := by
  have hP : 0 < ∏ i, p i := Finset.prod_pos fun i _ => Nat.pos_of_ne_zero (hp i)
  let W : Finset (Fin n) → ℤ → R := fun J m => ε m * ∏ i, if i ∈ J then C i m * v i else S i m
  have flip : ∀ (J : Finset (Fin n)) (j : Fin n), j ∉ J → ∀ m m' : ℤ, (2 * p j : ℤ) ∣ m' + m → (∀ i, i ≠ j → (2 * p i : ℤ) ∣ m' - m) →
      W J m + W J m' = 2 * W (insert j J) m := by
    intro J j hj m m' h1 h2
    have hpar : ε m' = ε m := by
      obtain ⟨a, ha⟩ := h1
      rw [show m' = m + 2 * (p j * a - m) by linear_combination ha, hε]
    simp only [W]
    rw [hpar, ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), ← Finset.mul_prod_erase _ _ (Finset.mem_univ j),
      ← Finset.mul_prod_erase _ _ (Finset.mem_univ j), if_neg hj, if_neg hj, if_pos (Finset.mem_insert_self _ _)]
    have e1 : ∀ i ∈ Finset.univ.erase j, (if i ∈ J then C i m' * v i else S i m') = if i ∈ J then C i m * v i else S i m := by
      intro i hi
      obtain ⟨t, ht⟩ := h2 i (Finset.ne_of_mem_erase hi)
      rw [show m' = m + 2 * p i * t by linear_combination ht, hS, hC]
    have e2 : ∀ i ∈ Finset.univ.erase j, (if i ∈ insert j J then C i m * v i else S i m) = if i ∈ J then C i m * v i else S i m := fun i hi => by
      simp only [Finset.mem_insert, Finset.ne_of_mem_erase hi, false_or]
    rw [Finset.prod_congr rfl e1, Finset.prod_congr rfl e2]
    have e3 : S j m + S j m' = 2 * (C j m * v j) := by
      obtain ⟨t, ht⟩ := h1
      rw [show m' = -m + 2 * p j * t by linear_combination ht, hS, hSC]
    linear_combination (ε m * ∏ i ∈ Finset.univ.erase j, if i ∈ J then C i m * v i else S i m) * e3
  have key : ∀ J : Finset (Fin n), ∑ m ∈ phaseClass (∏ i, p i) r, W ∅ m = ∑ m ∈ phaseClass (∏ i, p i) r, W J m := by
    intro J
    induction J using Finset.induction_on with
    | empty => rfl
    | insert j J hj ih =>
      obtain ⟨e, h1, h2, h3⟩ := exists_sign p hc j
      have hd : ∀ (i : Fin n) (m : ℤ), (2 * p i : ℤ) ∣ e * m % (2 * (∏ i, p i : ℕ)) - e * m := fun i m => by
        refine (mul_dvd_mul_left 2 (by exact_mod_cast Finset.dvd_prod_of_mem p (Finset.mem_univ i))).trans
          (b := 2 * ((∏ i, p i : ℕ) : ℤ)) ?_
        exact ⟨-(e * m / (2 * ((∏ i, p i : ℕ) : ℤ))), by linear_combination Int.emod_add_mul_ediv (e * m) (2 * ((∏ i, p i : ℕ) : ℤ))⟩
      have h4 := phaseClass_perm hP h3 r (W J)
      have h5 : ∑ m ∈ phaseClass (∏ i, p i) r, (W J m + W J (e * m % (2 * (∏ i, p i : ℕ))))
          = ∑ m ∈ phaseClass (∏ i, p i) r, 2 * W (insert j J) m := Finset.sum_congr rfl fun m _ => by
        refine flip J j hj m _ ?_ fun i hi => ?_
        · have := (hd j m).add (h1.mul_right m)
          rwa [show e * m % (2 * (∏ i, p i : ℕ)) - e * m + (e + 1) * m = e * m % (2 * (∏ i, p i : ℕ)) + m by ring] at this
        · have := (hd i m).add ((h2 i hi).mul_right m)
          rwa [show e * m % (2 * (∏ i, p i : ℕ)) - e * m + (e - 1) * m = e * m % (2 * (∏ i, p i : ℕ)) - m by ring] at this
      rw [Finset.sum_add_distrib, h4, ← Finset.mul_sum] at h5
      rw [ih]; exact mul_left_cancel₀ h2R (by linear_combination h5)
  have := key Finset.univ
  simpa only [W, Finset.notMem_empty, if_false, Finset.mem_univ, if_true] using this

end Complex.LineResidue
