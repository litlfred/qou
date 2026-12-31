import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Abel

/-!
# The double sum of the nine-part split telescopes

If each term of a double sum is a box term plus differences in the first, the second and both
indices, the double sum is the sum of the box terms plus the differences across the whole range
(`sum_telescope`).

Stated over any additive commutative group.
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

/-- **The nine-part split telescopes over a grid.** -/
lemma sum_telescope {R : Type*} [AddCommGroup R] (Λ B F G H : ℕ → ℕ → R)
    (h : ∀ i j, Λ i j = B i j + (F i (j + 1) - F i j) + (G (i + 1) j - G i j) +
      (H (i + 1) (j + 1) - H (i + 1) j - H i (j + 1) + H i j)) (N₁ N₂ : ℕ) :
    ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ i j =
      ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, B i j +
        ∑ i ∈ Finset.range N₁, (F i N₂ - F i 0) + ∑ j ∈ Finset.range N₂, (G N₁ j - G 0 j) +
        (H N₁ N₂ - H N₁ 0 - H 0 N₂ + H 0 0) := by
  have e1 : ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ i j =
      ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, B i j +
        ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, (F i (j + 1) - F i j) +
        ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, (G (i + 1) j - G i j) +
        ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂,
          (H (i + 1) (j + 1) - H (i + 1) j - H i (j + 1) + H i j) := by
    simp only [h, ← Finset.sum_add_distrib]
  have hF : ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, (F i (j + 1) - F i j) =
      ∑ i ∈ Finset.range N₁, (F i N₂ - F i 0) :=
    Finset.sum_congr rfl fun i _ => Finset.sum_range_sub (F i) N₂
  have hG : ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, (G (i + 1) j - G i j) =
      ∑ j ∈ Finset.range N₂, (G N₁ j - G 0 j) := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun j _ => Finset.sum_range_sub (fun i => G i j) N₁
  have hH : ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂,
      (H (i + 1) (j + 1) - H (i + 1) j - H i (j + 1) + H i j) =
        H N₁ N₂ - H N₁ 0 - H 0 N₂ + H 0 0 := by
    have e : ∀ i, ∑ j ∈ Finset.range N₂, (H (i + 1) (j + 1) - H (i + 1) j - H i (j + 1) + H i j) =
        (H (i + 1) N₂ - H i N₂) - (H (i + 1) 0 - H i 0) := fun i => by
      rw [← Finset.sum_range_sub (fun j => H (i + 1) j - H i j) N₂]
      exact Finset.sum_congr rfl fun j _ => by abel
    simp only [e, Finset.sum_sub_distrib, Finset.sum_range_sub (fun i => H i N₂),
      Finset.sum_range_sub (fun i => H i 0)]
    abel
  rw [e1, hF, hG, hH]

end MathlibExt.KhesinClosed
