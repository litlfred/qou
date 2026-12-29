import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
# The regions of a truncated tetrahedron in the coordinates of its vertices

A point has coordinates `x₀, …, x₃` in the basis of the vertices. The truncating plane at the vertex
`i` is `xᵢ = ∑ cᵢⱼ xⱼ`, and the planes `xᵢ = ∑ sᵢⱼ xⱼ` and `xᵢ = ∑ rᵢⱼ xⱼ` cut off a farther and a
nearer corner, with `s ≤ c ≤ r` and `c ≥ 1`. The indicator functions of the cones over the vertices
and over the corners add up to those of the truncated tetrahedron and of the halves of the prisms.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedRegions

variable {k : Type*} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k]

/-- `∑ aᵢⱼ xⱼ` over `j ≠ i`. -/
def off (a : Fin 4 → Fin 4 → k) (x : Fin 4 → k) (i : Fin 4) : k :=
  ∑ j, if j = i then 0 else a i j * x j

theorem off_mono {a b : Fin 4 → Fin 4 → k} {x : Fin 4 → k} (h : ∀ i j, a i j ≤ b i j)
    (hx : ∀ i, 0 ≤ x i) (i : Fin 4) : off a x i ≤ off b x i := by
  refine Finset.sum_le_sum fun j _ => ?_
  split_ifs
  · exact le_rfl
  · exact mul_le_mul_of_nonneg_right (h i j) (hx j)

/-- At most one coordinate exceeds the sum of the others. -/
theorem not_two_off {c : Fin 4 → Fin 4 → k} {x : Fin 4 → k} (hc : ∀ i j, 1 ≤ c i j)
    (hx : ∀ i, 0 ≤ x i) {i j : Fin 4} (hij : i ≠ j) (hi : off c x i < x i) : ¬ off c x j < x j := by
  intro hj
  have h1 : ∀ i j : Fin 4, i ≠ j → x j ≤ off c x i := by
    intro i j hij
    have h2 : (if j = i then 0 else c i j * x j) ≤ off c x i :=
      Finset.single_le_sum (f := fun j => if j = i then 0 else c i j * x j) (fun l _ => by
        try dsimp only
        split_ifs
        · exact le_rfl
        · exact mul_nonneg (zero_le_one.trans (hc i l)) (hx l)) (Finset.mem_univ j)
    rw [if_neg hij.symm] at h2
    exact (le_mul_of_one_le_left (hx j) (hc i j)).trans h2
  linarith [h1 i j hij, h1 j i hij.symm]

/-- **The regions.** -/
theorem indicator_regions {s c r : Fin 4 → Fin 4 → k} {x : Fin 4 → k} (hc : ∀ i j, 1 ≤ c i j)
    (hsc : ∀ i j, s i j ≤ c i j) (hcr : ∀ i j, c i j ≤ r i j) (h₁ : ∀ i, x i ≠ off s x i)
    (h₂ : ∀ i, x i ≠ off c x i) (h₃ : ∀ i, x i ≠ off r x i) :
    2 * ((if ∀ i, 0 ≤ x i then (1 : k) else 0) -
        ∑ i, if (∀ j, 0 ≤ x j) ∧ off r x i ≤ x i then 1 else 0) -
      ∑ i, ((if (∀ j, 0 ≤ x j) ∧ off s x i ≤ x i then (1 : k) else 0) -
        if (∀ j, 0 ≤ x j) ∧ off r x i ≤ x i then 1 else 0) =
    2 * (if (∀ i, 0 ≤ x i) ∧ ∀ i, x i ≤ off c x i then 1 else 0) +
      ∑ i, ((if (∀ j, 0 ≤ x j) ∧ off c x i < x i ∧ x i < off r x i then (1 : k) else 0) -
        if (∀ j, 0 ≤ x j) ∧ off s x i < x i ∧ x i < off c x i then 1 else 0) := by
  by_cases hx : ∀ i, 0 ≤ x i
  swap
  · simp [hx]
  simp only [hx, implies_true, true_and, if_true]
  have hS : (if ∀ i, x i ≤ off c x i then (1 : k) else 0) =
      1 - ∑ i, if off c x i < x i then 1 else 0 := by
    split_ifs with h
    · rw [Finset.sum_eq_zero fun i _ => if_neg (not_lt.2 (h i)), sub_zero]
    · push_neg at h
      obtain ⟨i, hi⟩ := h
      rw [Finset.sum_eq_single i (fun j _ hj => if_neg (not_two_off hc hx hj.symm hi))
        (fun h => absurd (Finset.mem_univ i) h), if_pos hi, sub_self]
  have hi : ∀ i, -(if off r x i ≤ x i then (1 : k) else 0) -
      (if off s x i ≤ x i then (1 : k) else 0) = -(2 * if off c x i < x i then (1 : k) else 0) +
        ((if off c x i < x i ∧ x i < off r x i then (1 : k) else 0) -
          if off s x i < x i ∧ x i < off c x i then 1 else 0) := by
    intro i
    have a := off_mono hsc hx i
    have b := off_mono hcr hx i
    rcases (h₁ i).lt_or_gt with e₁ | e₁ <;> rcases (h₂ i).lt_or_gt with e₂ | e₂ <;>
      rcases (h₃ i).lt_or_gt with e₃ | e₃ <;>
      first
        | (exfalso; linarith)
        | (simp only [e₁, e₂, e₃, e₁.le, e₃.le, not_le.2 e₁, not_le.2 e₃, not_lt.2 e₁.le,
            not_lt.2 e₂.le, not_lt.2 e₃.le, if_true, if_false, and_true, and_false,
            and_self]; norm_num)
  have hsum := Finset.sum_congr rfl fun (i : Fin 4) (_ : i ∈ Finset.univ) => hi i
  rw [hS]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_neg_distrib,
    ← Finset.mul_sum] at hsum ⊢
  linear_combination hsum

theorem le_off {a : Fin 4 → Fin 4 → k} {x : Fin 4 → k} (ha : ∀ i j, 0 ≤ a i j)
    (hx : ∀ i, 0 ≤ x i) {i j : Fin 4} (hij : i ≠ j) : a i j * x j ≤ off a x i := by
  have h2 : (if j = i then 0 else a i j * x j) ≤ off a x i :=
    Finset.single_le_sum (f := fun j => if j = i then 0 else a i j * x j) (fun l _ => by
      try dsimp only
      split_ifs
      · exact le_rfl
      · exact mul_nonneg (ha i l) (hx l)) (Finset.mem_univ j)
  rwa [if_neg hij.symm] at h2

/-- The truncated tetrahedron and the halves of the prisms avoid the nearer corners. -/
theorem lt_off_of_region {s c r : Fin 4 → Fin 4 → k} {x : Fin 4 → k} (hc : ∀ i j, 1 ≤ c i j)
    (hcr : ∀ i j, c i j ≤ r i j) (hs : ∀ i j, 0 ≤ s i j) (hrs : ∀ i j, r i j * s j i = 1)
    (hx : ∀ i, 0 ≤ x i) (h₃ : ∀ i, x i ≠ off r x i)
    (h : (∀ i, x i ≤ off c x i) ∨ ∃ i, x i < off r x i ∧ (off c x i < x i ∨ off s x i < x i)) :
    ∀ i, ¬ off r x i ≤ x i := by
  intro j hj
  have hj' := lt_of_le_of_ne hj (h₃ j).symm
  rcases h with h | ⟨i, hi, h | h⟩
  · exact absurd ((off_mono hcr hx j).trans_lt hj') (not_lt.2 (h j))
  · by_cases hij : i = j
    · subst hij; exact absurd hj' (not_lt.2 hi.le)
    · exact not_two_off hc hx hij h ((off_mono hcr hx j).trans_lt hj')
  · by_cases hij : i = j
    · subst hij; exact absurd hj' (not_lt.2 hi.le)
    · have h1 := le_off hs hx hij
      have h2 := le_off (fun i j => zero_le_one.trans ((hc i j).trans (hcr i j))) hx (Ne.symm hij)
      have h3 : r j i * (s i j * x j) ≤ r j i * x i :=
        mul_le_mul_of_nonneg_left (h1.trans h.le) (zero_le_one.trans ((hc j i).trans (hcr j i)))
      rw [← mul_assoc, hrs, one_mul] at h3
      exact absurd hj' (not_lt.2 (h3.trans h2))

end QOU.HyperbolicVolume.TruncatedRegions
