import QOU.Transcendental.MathlibExt.KhesinClosed.GridFilling.SumLoopEqZero

/-!
# Filling a contractible loop by small cells

Let `n P Q` be numbers attached to pairs of near points of a dense set, such that the sum around
every small cell vanishes. Then the sum along a fine subdivision of a contractible loop vanishes
(`sum_loop_eq_zero`). For numbers with a defect `w` on the cells, the sum along the loop is the sum
of the defects of the cells of the filling (`sum_loop_eq`). The number of cells is the same for all
loops near a given one.

Archimedean step: T1 exists_subdivision continuity of the homotopy on the unit square
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M]

/-- A fine subdivision of `[0, 1]` that avoids a finite set. -/
lemma exists_subdivision {Z : Set ℝ} (hZ : Z.Finite) (h0 : (0 : ℝ) ∉ Z) (h1 : (1 : ℝ) ∉ Z) {ρ : ℝ}
    (hρ : 0 < ρ) : ∃ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 ∧ t K = 1 ∧ (∀ j, t j ∈ Icc (0 : ℝ) 1) ∧
      (∀ j < K, t j < t (j + 1) ∧ dist (t (j + 1)) (t j) < ρ) ∧ ∀ j, t j ∉ Z := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < ρ / 2 by linarith)
  let r : ℝ := 1 / ((N : ℝ) + 1)
  have hr : 0 < r := by positivity
  have hrN : r * ((N : ℝ) + 1) = 1 := by simp only [r]; field_simp
  have key : ∀ j : ℕ, ∃ s : ℝ, s ∉ Z ∧ (j = 0 → s = 0) ∧ (N + 1 ≤ j → s = 1) ∧
      (0 < j → j < N + 1 → |s - j * r| < r / 4) := fun j => by
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · exact ⟨0, h0, fun _ => rfl, fun h => by omega, fun h => by omega⟩
    by_cases hj' : N + 1 ≤ j
    · exact ⟨1, h1, fun h => by omega, fun _ => rfl, fun _ h => by omega⟩
    · have hd : Dense Zᶜ := hZ.countable.dense_compl ℝ
      obtain ⟨s, hs, hsZ⟩ := hd.exists_mem_open Metric.isOpen_ball
        ⟨j * r, Metric.mem_ball_self (show 0 < r / 4 by linarith)⟩
      exact ⟨s, hs, fun h => by omega, fun h => absurd h hj', fun _ _ => hsZ⟩
  choose t ht0 ht1 ht2 ht3 using key
  have hb : ∀ j ≤ N + 1, |t j - j * r| < r / 4 := fun j hj => by
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [ht1 0 rfl]; simpa using hr
    rcases hj.lt_or_eq with h | rfl
    · exact ht3 j hj0 h
    · have : ((N + 1 : ℕ) : ℝ) * r = 1 := by push_cast; linarith
      rw [ht2 _ le_rfl, this, sub_self, abs_zero]; linarith
  refine ⟨N + 1, t, ht1 0 rfl, ht2 _ le_rfl, fun j => ?_, fun j hj => ?_, ht0⟩
  · rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [ht1 0 rfl]; exact ⟨le_rfl, zero_le_one⟩
    rcases Nat.lt_or_ge j (N + 1) with h | h
    · have a1 := abs_lt.1 (hb j h.le)
      have a2 : (1 : ℝ) ≤ j := by exact_mod_cast hj0
      have a3 : (j : ℝ) + 1 ≤ N + 1 := by exact_mod_cast h
      constructor <;> nlinarith
    · rw [ht2 j h]; exact ⟨zero_le_one, le_rfl⟩
  · have a1 := abs_lt.1 (hb j hj.le)
    have a2 := abs_lt.1 (hb (j + 1) hj)
    push_cast at a2
    have a3 : ((j : ℝ) + 1) * r = j * r + r := by ring
    rw [a3] at a2
    have a4 : r < ρ / 2 := hN
    refine ⟨by linarith, ?_⟩
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith

end MathlibExt.KhesinClosed
