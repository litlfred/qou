import BraidKnotOctonion.StaircaseHookMultiset
import BraidKnotOctonion.MarkovConventionD

/-!
# The staircase block carries no Markov trace at `z = q³/(q²+1)`

The staircase `δ_k = (k, k−1, …, 1)` has `k(k+1)/2` cells and, for `k ≥ 3`, a third row. At
`z = q³/(q²+1)` the Ocneanu weight of a diagram with a third row is zero. So a shell element
supported on the staircase block of `H_{3A}` has trace zero for every `A ≥ 2`.

For the magic numbers `A` the block is rarely there at all: `3A` is the size of a staircase
only for `A = 2` (`k = 3`) and `A = 126` (`k = 27`).
-/

namespace QOU.MassTheory.StaircaseShellWeight

open QOU.BraidKnot.HookSum QOU.SchurWeyl

/-- Among the magic numbers, `3A` is triangular exactly for `2` and `126`. -/
theorem magic_triangular_iff {A : ℕ} (hA : A ∈ [2, 8, 20, 28, 50, 82, 126]) :
    (∃ k, k * (k + 1) = 2 * (3 * A)) ↔ A = 2 ∨ A = 126 := by
  constructor
  · rintro ⟨k, hk⟩
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hA
    have hk28 : k < 28 := by
      by_contra h
      have : 28 * 29 ≤ k * (k + 1) := Nat.mul_le_mul (by omega) (by omega)
      omega
    rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> interval_cases k <;> omega
  · rintro (rfl | rfl)
    · exact ⟨3, rfl⟩
    · exact ⟨27, rfl⟩

/-- A staircase with at least three rows has weight zero at `z = q³/(q²+1)`. -/
theorem staircase_weight_eq_zero {R : Type*} [CommRing R] {q : R} (hq : IsUnit (q ^ 2 + 1))
    {k : ℕ} (hk : 3 ≤ k) :
    ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (staircaseYD k) = 0 :=
  ocneanuWeight_conventionD_eq_zero_of_three_rows_ring q hq _ (by rw [staircaseYD_rowLen]; omega)

/-- **The shell expression is zero.** If the staircase `δ_k` has `3A` cells and `A ≥ 2`, then
`C · y · χ · t⁻¹ = 0`, whatever the coefficient `C`, the character value `χ` and the inverse
trace `t⁻¹`. -/
theorem shell_expression_eq_zero {R : Type*} [CommRing R] {q : R} (hq : IsUnit (q ^ 2 + 1))
    {A k : ℕ} (hA : 2 ≤ A) (hk : k * (k + 1) = 2 * (3 * A)) (C chi tinv : R) :
    C * ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) (staircaseYD k) * chi * tinv = 0 := by
  have h3 : 3 ≤ k := by
    by_contra h
    have : k * (k + 1) ≤ 2 * 3 := Nat.mul_le_mul (by omega) (by omega)
    omega
  rw [staircase_weight_eq_zero hq h3]; simp

end QOU.MassTheory.StaircaseShellWeight
