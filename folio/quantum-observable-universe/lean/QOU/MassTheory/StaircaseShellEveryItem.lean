import QOU.MassTheory.StaircaseShellWeight

/-! # The staircase block has weight zero: the whole statement -/

set_option autoImplicit false

namespace QOU.MassTheory.StaircaseShellWeight

open Finset QOU.BraidKnot.HookSum QOU.SchurWeyl

/-- The staircase with `k` rows has `k (k + 1) / 2` cells. -/
theorem two_mul_card_staircase (k : ℕ) : 2 * (staircaseYD k).cells.card = k * (k + 1) := by
  have h : (staircaseYD k).cells.card = ∑ s ∈ range k, (s + 1) := by
    rw [card_eq_sum_card_fiberwise (f := fun c : ℕ × ℕ => c.1 + c.2) (t := range k)
      (fun c hc => by
        have := (mem_staircaseYD k c.1 c.2).1 (by simpa using hc)
        simpa using this)]
    exact sum_congr rfl fun s hs => staircaseYD_antidiag_card k s (mem_range.1 hs)
  rw [h]
  clear h
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, mul_add, ih]; ring

/-- **The staircase block, every item.** (1) Among the numbers `2, 8, 20, 28, 50, 82, 126`, a
staircase with `3 A` cells exists only for `A = 2`, where it is `(3,2,1)`, and for `A = 126`, where
it has `27` rows. (2) Let `q² + 1` be a unit of a commutative ring, and `A ≥ 2`. The Markov weight at
`z = q³ / (q² + 1)` of every staircase with `3 A` cells is zero, and so is every product with it. -/
theorem staircase_shell_every_item :
    ((∀ A ∈ [2, 8, 20, 28, 50, 82, 126],
        (∃ k, (staircaseYD k).cells.card = 3 * A) ↔ A = 2 ∨ A = 126) ∧
      (∀ k, (staircaseYD k).cells.card = 3 * 2 ↔ k = 3) ∧
      (∀ k, (staircaseYD k).cells.card = 3 * 126 ↔ k = 27) ∧
      ∀ i, (staircaseYD 3).rowLen i = 3 - i) ∧
    ∀ {R : Type*} [CommRing R] {q z : R}, IsUnit (q ^ 2 + 1) → (q ^ 2 + 1) * z = q ^ 3 →
      ∀ A k : ℕ, 2 ≤ A → (staircaseYD k).cells.card = 3 * A →
        ocneanuWeight q z (staircaseYD k) = 0 ∧
        ∀ (C chi : R) (t : Rˣ), C * ocneanuWeight q z (staircaseYD k) * chi * ((t⁻¹ : Rˣ) : R) = 0 := by
  have hc : ∀ k n, (staircaseYD k).cells.card = n ↔ k * (k + 1) = 2 * n := fun k n => by
    rw [← two_mul_card_staircase]; omega
  refine ⟨⟨fun A hA => ?_, fun k => ?_, fun k => ?_, staircaseYD_rowLen 3⟩,
    fun {R} _ {q z} hq hz A k hA hk => ?_⟩
  · rw [← magic_triangular_iff hA]
    exact exists_congr fun k => hc k _
  · rw [hc]
    exact ⟨fun h => by nlinarith, by rintro rfl; rfl⟩
  · rw [hc]
    refine ⟨fun h => ?_, by rintro rfl; rfl⟩
    have h1 : k < 28 := by nlinarith
    have h2 : 26 < k := by nlinarith
    omega
  · have hz' : z = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
      rw [← hz, mul_right_comm, Ring.mul_inverse_cancel _ hq, one_mul]
    have hk3 : 3 ≤ k := by
      have := (hc k _).1 hk
      by_contra h
      have : k ≤ 2 := by omega
      interval_cases k <;> omega
    have h0 : ocneanuWeight q z (staircaseYD k) = 0 := by
      rw [hz']; exact staircase_weight_eq_zero hq hk3
    exact ⟨h0, fun C chi t => by rw [h0, mul_zero, zero_mul, zero_mul]⟩

end QOU.MassTheory.StaircaseShellWeight
