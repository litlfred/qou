import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic.Ring

/-!
# Inversion factors of a word whose pattern is a pair partition

Let `V` be a fixed-point-free involution of `Fin m` (a pair partition), `i : Fin m → ℕ` a labelling
that is constant on the pairs of `V` and injective across pairs, and let the first element of each
pair carry the letter `b` and the second the letter `b⋆`. Sorting the word by label costs one factor
`C ε' ε (i l) (i k)` for every inversion `k < l`, `i l < i k`. This file regroups the product of
these factors by pairs of pairs (`inversion_prod_eq`). With

* `C ⋆ ⋆ * C 1 1 = 1`, `C ⋆ 1 * C 1 ⋆ = 1` and `C 1 1 * C ⋆ 1 = T`,

a crossing contributes `C ⋆ 1` at the two labels, a nesting contributes `C ⋆ ⋆ * C ⋆ 1` or `T`
according to the order of the labels, and two disjoint pairs contribute `1`.

-- Ref: [blitvic2012-clt] §3, eq. (28) and Fig. 5 (arXiv:1205.4003v1, pp. 8–10)
-/

namespace PairPartitionWeight

variable {m : ℕ} {R : Type*} [CommRing R]

/-- The first elements of the pairs of `V`. -/
def openers (V : Fin m → Fin m) : Finset (Fin m) := Finset.univ.filter fun w => w < V w

theorem mem_openers {V : Fin m → Fin m} {w : Fin m} : w ∈ openers V ↔ w < V w := by
  simp [openers]

theorem prod_eq_openers {V : Fin m → Fin m} (hV : ∀ k, V k ≠ k ∧ V (V k) = k) (F : Fin m → R) :
    ∏ k, F k = ∏ w ∈ openers V, F w * F (V w) := by
  rw [Finset.prod_mul_distrib, ← Finset.prod_filter_mul_prod_filter_not Finset.univ
    (fun w => w < V w) F]
  congr 1
  refine Finset.prod_bij' (fun w _ => V w) (fun w _ => V w) ?_ ?_ ?_ ?_ ?_
  · intro w hw
    have h := (Finset.mem_filter.1 hw).2
    rw [mem_openers, (hV w).2]
    exact lt_of_le_of_ne (not_lt.1 h) (hV w).1
  · intro w hw
    rw [mem_openers] at hw
    refine Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩
    rw [(hV w).2]
    exact lt_asymm hw
  · intro w _; exact (hV w).2
  · intro w _; exact (hV w).2
  · intro w _; show F w = F (V (V w)); rw [(hV w).2]

theorem prod_prod_symm (s : Finset (Fin m)) (H : Fin m → Fin m → R) (hH : ∀ w, H w w = 1) :
    ∏ w ∈ s, ∏ w' ∈ s, H w w' = ∏ w ∈ s, ∏ w' ∈ s, if w < w' then H w w' * H w' w else 1 := by
  have h1 : ∏ w ∈ s, ∏ w' ∈ s, H w w'
      = (∏ w ∈ s, ∏ w' ∈ s, if w < w' then H w w' else 1)
        * ∏ w ∈ s, ∏ w' ∈ s, if w' < w then H w w' else 1 := by
    rw [← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun w _ => ?_
    rw [← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun w' _ => ?_
    rcases lt_trichotomy w w' with h | rfl | h
    · rw [if_pos h, if_neg (lt_asymm h), mul_one]
    · rw [if_neg (lt_irrefl _), mul_one, hH]
    · rw [if_neg (lt_asymm h), if_pos h, one_mul]
  rw [h1, Finset.prod_comm (f := fun w w' => if w' < w then H w w' else 1),
    ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun w _ => ?_
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun w' _ => ?_
  split_ifs <;> simp

/-- The inversion factor of positions `k`, `l`, with labels `i k`, `i l` and letters `e k`, `e l`. -/
def inv (C : Bool → Bool → ℕ → ℕ → R) (k l : Fin m) (i i' : ℕ) (e e' : Bool) : R :=
  if k < l ∧ i' < i then C e' e i' i else 1

/-- The weight of two pairs `{w, z}`, `{w', z'}` with `w < w'` and labels `i ≠ i'`. -/
def weight (C : Bool → Bool → ℕ → ℕ → R) (T : R) (z w' z' : Fin m) (i i' : ℕ) : R :=
  if z < w' then 1
  else if z < z' then C true false (min i i') (max i i')
  else if i < i' then C true true i i' * C true false i i' else T

/-- The eight inversion factors between two pairs multiply to `weight`. -/
theorem eight_factors (C : Bool → Bool → ℕ → ℕ → R) (T : R)
    (h1 : ∀ i j, i < j → C true true i j * C false false i j = 1)
    (h2 : ∀ i j, i < j → C true false i j * C false true i j = 1)
    (h3 : ∀ i j, i < j → C false false i j * C true false i j = T)
    {w z w' z' : Fin m} (hw' : w' < z') (hww : w < w') (hzw : z ≠ w') (hzz : z ≠ z')
    {i i' : ℕ} (hi : i ≠ i') :
    (inv C w w' i i' false false * inv C w z' i i' false true
        * (inv C z w' i i' true false * inv C z z' i i' true true))
      * (inv C w' w i' i false false * inv C w' z i' i false true
        * (inv C z' w i' i true false * inv C z' z i' i true true))
      = weight C T z w' z' i i' := by
  have a1 : ¬ w' < w := lt_asymm hww
  have a2 : w < z' := hww.trans hw'
  have a3 : ¬ z' < w := lt_asymm a2
  unfold inv weight
  rcases lt_or_gt_of_ne hi with h | h
  · have h' := lt_asymm h
    rcases lt_or_gt_of_ne hzw with b | b
    · have b1 : ¬ z' < z := lt_asymm (b.trans hw')
      simp [h, h', a1, a3, b, b1, lt_asymm b]
    · rcases lt_or_gt_of_ne hzz with d | d
      · simp [h, h', a1, a3, b, d, lt_asymm b, lt_asymm d, h.le]
      · simp [h, h', a1, a3, b, d, lt_asymm b, lt_asymm d, mul_comm]
  · have h' := lt_asymm h
    have e1 := h1 i' i h
    have e2 := h2 i' i h
    have e3 := h3 i' i h
    rcases lt_or_gt_of_ne hzw with b | b
    · have b1 : z < z' := b.trans hw'
      simp only [h, h', hww, a2, b, b1, and_self, and_false, if_true, if_false, mul_one]
      calc _ = (C true true i' i * C false false i' i) * (C true false i' i * C false true i' i) := by
            ring
        _ = 1 := by rw [e1, e2, one_mul]
    · rcases lt_or_gt_of_ne hzz with d | d
      · simp only [h, h', hww, a2, lt_asymm b, d, and_self, and_false, false_and, if_true, if_false,
          mul_one, one_mul, min_eq_right h.le, max_eq_left h.le]
        calc _ = (C true true i' i * C false false i' i) * C true false i' i := by ring
          _ = _ := by rw [e1, one_mul]
      · simp only [h, h', hww, a2, lt_asymm b, lt_asymm d, and_self, and_false, false_and, if_true,
          if_false, mul_one]
        exact e3

/-- **The product of all inversion factors, grouped by pairs of pairs.** -/
theorem inversion_prod_eq (C : Bool → Bool → ℕ → ℕ → R) (T : R)
    (h1 : ∀ i j, i < j → C true true i j * C false false i j = 1)
    (h2 : ∀ i j, i < j → C true false i j * C false true i j = 1)
    (h3 : ∀ i j, i < j → C false false i j * C true false i j = T)
    {V : Fin m → Fin m} (hV : ∀ k, V k ≠ k ∧ V (V k) = k) (i : Fin m → ℕ) (e : Fin m → Bool)
    (hi : ∀ k l, i l = i k ↔ l = k ∨ l = V k)
    (he : ∀ w, w < V w → e w = false ∧ e (V w) = true) :
    (∏ k, ∏ l, if k < l ∧ i l < i k then C (e l) (e k) (i l) (i k) else 1)
      = ∏ w ∈ openers V, ∏ w' ∈ openers V,
          if w < w' then weight C T (V w) w' (V w') (i w) (i w') else 1 := by
  have hiV (w : Fin m) : i (V w) = i w := (hi w (V w)).2 (Or.inr rfl)
  let H : Fin m → Fin m → R := fun w w' =>
    inv C w w' (i w) (i w') false false * inv C w (V w') (i w) (i w') false true
      * (inv C (V w) w' (i w) (i w') true false * inv C (V w) (V w') (i w) (i w') true true)
  have hHH : ∀ w, H w w = 1 := fun w => by simp [H, inv]
  have step : (∏ k, ∏ l, if k < l ∧ i l < i k then C (e l) (e k) (i l) (i k) else 1)
      = ∏ w ∈ openers V, ∏ w' ∈ openers V, H w w' := by
    rw [prod_eq_openers hV]
    refine Finset.prod_congr rfl fun w hw => ?_
    rw [prod_eq_openers hV, prod_eq_openers hV, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun w' hw' => ?_
    have h := he w (mem_openers.1 hw)
    have h' := he w' (mem_openers.1 hw')
    simp only [h.1, h.2, h'.1, h'.2, hiV]
    rfl
  rw [step, prod_prod_symm _ _ hHH]
  refine Finset.prod_congr rfl fun w hw => Finset.prod_congr rfl fun w' hw' => ?_
  by_cases hlt : w < w'
  · rw [if_pos hlt, if_pos hlt]
    have hw := mem_openers.1 hw
    have hw' := mem_openers.1 hw'
    have n1 : V w ≠ w' := by
      rintro rfl
      rw [(hV w).2] at hw'
      exact lt_asymm hw hw'
    have n2 : V w ≠ V w' := fun h => hlt.ne (by rw [← (hV w).2, h, (hV w').2])
    refine eight_factors C T h1 h2 h3 hw' hlt n1 n2 fun h => ?_
    rcases (hi w w').1 h.symm with h | h
    · exact hlt.ne' h
    · exact n1 h.symm
  · rw [if_neg hlt, if_neg hlt]

end PairPartitionWeight
