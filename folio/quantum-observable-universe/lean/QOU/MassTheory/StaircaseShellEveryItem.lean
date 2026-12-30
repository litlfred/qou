import QOU.MassTheory.StaircaseShellWeight
import QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12

/-! # The staircase block has weight zero: the whole statement -/

set_option autoImplicit false

namespace QOU.MassTheory.StaircaseShellWeight

open Finset QOU.BraidKnot.HookSum QOU.SchurWeyl
open QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12 (cellClearedPoly)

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

/-- The numerator of `ocneanuWeight` at the cell `(i, j)` is `q² - 1` times a power of `q` times the reduced factor. -/
theorem cell_numerator {R : Type*} [CommRing R] (q z : R) (i j : ℕ) :
    q ^ (2 * i) * (q ^ 2 - 1 - q * z) + q ^ (2 * j + 1) * z
      = (q ^ 2 - 1) * q ^ (if i ≤ j then 2 * i else 2 * j + 1) * (cellClearedPoly q i j).eval z := by
  have g : ∀ n : ℕ, (∑ k ∈ Finset.range n, q ^ (2 * k)) * (q ^ 2 - 1) = q ^ (2 * n) - 1 := fun n => by
    have := geom_sum_mul (q ^ 2) n
    simpa only [← pow_mul] using this
  unfold cellClearedPoly
  split_ifs with h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    have h1 : ∑ k ∈ Finset.range d, q ^ (2 * k + 1) = q * ∑ k ∈ Finset.range d, q ^ (2 * k) := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one,
      Nat.add_sub_cancel_left, h1]
    linear_combination (-(q ^ (2 * i) * q * z)) * g d
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt (not_le.1 h)
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
      show j + m + 1 - j = m + 1 by omega, show 2 * (m + 1) - 1 = 2 * m + 1 by omega]
    linear_combination (q ^ (2 * j + 1) * z) * g (m + 1)

/-- At `(q² + 1) z = q³` the reduced numerator of a shape with at least three rows is zero, so every multiple of it is. -/
theorem reduced_numerator_eq_zero {R : Type*} [CommRing R] {q z : R} (hz : (q ^ 2 + 1) * z = q ^ 3)
    (μ : YoungDiagram) (h : (2, 0) ∈ μ.cells) :
    ∏ c ∈ μ.cells, (cellClearedPoly q c.1 c.2).eval z = 0 := by
  refine Finset.prod_eq_zero h ?_
  simp only [cellClearedPoly, show ¬ (2 : ℕ) ≤ 0 by omega, if_false, Polynomial.eval_sub, Polynomial.eval_mul,
    Polynomial.eval_C, Polynomial.eval_X, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  linear_combination -hz

/-- **The staircase block, every item.** (1) Among the numbers `2, 8, 20, 28, 50, 82, 126`, a
staircase with `3 A` cells exists only for `A = 2`, where it is `(3,2,1)`, and for `A = 126`, where
it has `27` rows. (2) Let `q² + 1` be a unit of a commutative ring, and `A ≥ 2`. The Markov weight at
`z = q³ / (q² + 1)` of every staircase with `3 A` cells is zero, and so is every product with it. The
weight is the product of the cell factors `P_(j-i)(z)` times a power `p` of `q` and the inverse `w` of
the product of the `[h]_q`; written with the denominators `q^(2h) - 1` it is `ocneanuWeight`, and
`q² - 1` cancels in every cell. -/
theorem staircase_shell_every_item :
    ((∀ A ∈ [2, 8, 20, 28, 50, 82, 126],
        (∃ k, (staircaseYD k).cells.card = 3 * A) ↔ A = 2 ∨ A = 126) ∧
      (∀ k, (staircaseYD k).cells.card = 3 * 2 ↔ k = 3) ∧
      (∀ k, (staircaseYD k).cells.card = 3 * 126 ↔ k = 27) ∧
      ∀ i, (staircaseYD 3).rowLen i = 3 - i) ∧
    ∀ {R : Type*} [CommRing R] {q z : R}, IsUnit (q ^ 2 + 1) → (q ^ 2 + 1) * z = q ^ 3 →
      (∀ i j : ℕ, q ^ (2 * i) * (q ^ 2 - 1 - q * z) + q ^ (2 * j + 1) * z
        = (q ^ 2 - 1) * q ^ (if i ≤ j then 2 * i else 2 * j + 1) * (cellClearedPoly q i j).eval z) ∧
      ∀ A k : ℕ, 2 ≤ A → (staircaseYD k).cells.card = 3 * A →
        (∏ c ∈ (staircaseYD k).cells, (cellClearedPoly q c.1 c.2).eval z = 0 ∧
          ∀ (p w C chi : R) (t : Rˣ),
            C * (p * (∏ c ∈ (staircaseYD k).cells, (cellClearedPoly q c.1 c.2).eval z) * w) * chi
              * ((t⁻¹ : Rˣ) : R) = 0) ∧
        ocneanuWeight q z (staircaseYD k) = 0 := by
  have hc : ∀ k n, (staircaseYD k).cells.card = n ↔ k * (k + 1) = 2 * n := fun k n => by
    rw [← two_mul_card_staircase]; omega
  refine ⟨⟨fun A hA => ?_, fun k => ?_, fun k => ?_, staircaseYD_rowLen 3⟩,
    fun {R} _ {q z} hq hz => ⟨cell_numerator q z, fun A k hA hk => ?_⟩⟩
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
    have h0 := reduced_numerator_eq_zero hz (staircaseYD k)
      ((mem_staircaseYD k 2 0).2 (by omega))
    refine ⟨⟨h0, fun p w C chi t => ?_⟩, ?_⟩
    · rw [h0, mul_zero, zero_mul, mul_zero, zero_mul, zero_mul]
    · rw [hz']; exact staircase_weight_eq_zero hq hk3

end QOU.MassTheory.StaircaseShellWeight
