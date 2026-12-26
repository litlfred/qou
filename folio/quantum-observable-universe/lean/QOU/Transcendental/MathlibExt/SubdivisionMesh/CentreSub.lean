import QOU.Transcendental.MathlibExt.SubdivisionMesh.CoordCentre

/-!
# SubdivisionMesh: `centre_sub`

* `centre_sub`: the distance of the centre to the other vertices, and conversely.

Archimedean step: T3 `centre_sub`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

/-- The distance of the centre to the other vertices, and conversely. -/
theorem centre_sub (v : Fin (m + 1) → simplex.{u} n) {δ : ℝ}
    (h : ∀ a b i, coord (v a) i - coord (v b) i ≤ δ) (j : Fin (m + 1)) (i : Fin (n + 1)) :
    coord (v j) i - coord (centre n m v) i ≤ m / (m + 1) * δ ∧
      coord (centre n m v) i - coord (v j) i ≤ m / (m + 1) * δ := by
  have p : (0 : ℝ) < m + 1 := by positivity
  have c := coord_centre v i
  have s (f : Fin (m + 1) → ℝ) (h0 : f j = 0) (h1 : ∀ a, f a ≤ δ) : ∑ a, f a ≤ m * δ := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j), h0, zero_add]
    refine (Finset.sum_le_card_nsmul _ _ δ fun a _ => h1 a).trans ?_
    simp [Finset.card_erase_of_mem]
  have s1 := s (fun a => coord (v j) i - coord (v a) i) (sub_self _) fun a => h _ _ _
  have s2 := s (fun a => coord (v a) i - coord (v j) i) (sub_self _) fun a => h _ _ _
  rw [Finset.sum_sub_distrib, ← c] at s1 s2
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_add,
    Nat.cast_one] at s1 s2
  rw [div_mul_eq_mul_div, le_div_iff₀ p, le_div_iff₀ p]
  constructor <;> linarith

end TopCat
