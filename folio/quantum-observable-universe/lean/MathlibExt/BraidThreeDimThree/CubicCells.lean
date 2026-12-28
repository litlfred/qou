/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The exceptional cubic `L³ - 5 L² + 6 L - 1`

At the three real roots `L` of this cubic, `(-4 L² + 10 L - 2)² = 4 L³`. For `T² ≤ 4 L³` and `6 L - 8 ≤ T` the number
`(T - 4 L² + 10 L - 2) (L - 1)³ (L² - 5 L + 6)` is smaller than one in absolute value. The proof checks 8192 cells: on each,
the cubic has a sign or the bound holds.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

/-- The larger of two absolute values. -/
def mabs (a b : ℚ) : ℚ := max |a| |b|

/-- The check on the cell `[x, y]`. -/
def cubicCell (x y : ℚ) : Bool :=
  decide (0 < x ^ 3 - 5 * y ^ 2 + 6 * x - 1) || decide (y ^ 3 - 5 * x ^ 2 + 6 * y - 1 < 0) ||
    decide (mabs (max (6 * x - 8) (-mabs (-4 * y ^ 2 + 10 * x - 2) (-4 * x ^ 2 + 10 * y - 2)) + (-4 * y ^ 2 + 10 * x - 2))
        (mabs (-4 * y ^ 2 + 10 * x - 2) (-4 * x ^ 2 + 10 * y - 2) + (-4 * x ^ 2 + 10 * y - 2)) *
      mabs (x - 1) (y - 1) ^ 3 * mabs (x ^ 2 - 5 * y + 6) (y ^ 2 - 5 * x + 6) < 1)

theorem cubicCell_all : ∀ a ∈ List.range 128, ∀ b ∈ List.range 64,
    cubicCell (((a * 64 + b : ℕ) : ℚ) / 2048) ((((a * 64 + b : ℕ) : ℚ) + 1) / 2048) = true := by
  decide +kernel

/-- **The bound at the roots of the cubic.** -/
theorem cubic_product_lt_one {l T : ℝ} (hl : 0 ≤ l) (hl4 : l < 4) (hq : l ^ 3 - 5 * l ^ 2 + 6 * l - 1 = 0)
    (hT : T ^ 2 ≤ 4 * l ^ 3) (hD : 6 * l - 8 ≤ T) :
    |(T + (-4 * l ^ 2 + 10 * l - 2)) * (l - 1) ^ 3 * (l ^ 2 - 5 * l + 6)| < 1 := by
  obtain ⟨i, hi⟩ : ∃ i, i = ⌊l * 2048⌋₊ := ⟨_, rfl⟩
  have hi1 : (i : ℝ) ≤ l * 2048 := hi ▸ Nat.floor_le (by positivity)
  have hi2 : l * 2048 < i + 1 := hi ▸ Nat.lt_floor_add_one _
  have hi3 : i < 8192 := by
    have : (i : ℝ) < 8192 := by linarith
    exact_mod_cast this
  have hc := cubicCell_all (i / 64) (List.mem_range.2 (by omega)) (i % 64) (List.mem_range.2 (by omega))
  rw [show i / 64 * 64 + i % 64 = i by omega] at hc
  obtain ⟨x, hx⟩ : ∃ x : ℚ, x = i / 2048 := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y : ℚ, y = (i + 1) / 2048 := ⟨_, rfl⟩
  rw [← hx, ← hy] at hc
  have hx0 : (0 : ℝ) ≤ x := by rw [hx]; push_cast; positivity
  have hxl : (x : ℝ) ≤ l := by rw [hx]; push_cast; linarith
  have hly : l ≤ (y : ℝ) := by rw [hy]; push_cast; linarith
  have e2 : (x : ℝ) ^ 2 ≤ l ^ 2 := by gcongr
  have e2' : l ^ 2 ≤ (y : ℝ) ^ 2 := by gcongr
  have e3 : (x : ℝ) ^ 3 ≤ l ^ 3 := by gcongr
  have e3' : l ^ 3 ≤ (y : ℝ) ^ 3 := by gcongr
  have he : (-4 * l ^ 2 + 10 * l - 2) ^ 2 = 4 * l ^ 3 := by linear_combination (16 * l - 4) * hq
  have hTe : |T| ≤ |-4 * l ^ 2 + 10 * l - 2| := sq_le_sq.1 (by rw [he]; exact hT)
  simp only [cubicCell, Bool.or_eq_true, decide_eq_true_eq] at hc
  rcases hc with (hc | hc) | hc
  · have h : ((0 : ℚ) : ℝ) < ((x ^ 3 - 5 * y ^ 2 + 6 * x - 1 : ℚ) : ℝ) := Rat.cast_lt.2 hc
    push_cast at h
    linarith
  · have h : ((y ^ 3 - 5 * x ^ 2 + 6 * y - 1 : ℚ) : ℝ) < ((0 : ℚ) : ℝ) := Rat.cast_lt.2 hc
    push_cast at h
    linarith
  · have h := (Rat.cast_lt (K := ℝ)).2 hc
    refine lt_of_le_of_lt ?_ (h.trans_eq Rat.cast_one)
    simp only [mabs]
    push_cast
    have hE : |-4 * l ^ 2 + 10 * l - 2| ≤ max |-4 * (y : ℝ) ^ 2 + 10 * x - 2| |-4 * (x : ℝ) ^ 2 + 10 * y - 2| :=
      abs_le_max_abs_abs (by linarith) (by linarith)
    have hT1 := (abs_le.1 (hTe.trans hE)).1
    have hT2 := (abs_le.1 (hTe.trans hE)).2
    have h3 : max (6 * (x : ℝ) - 8) (-max |-4 * (y : ℝ) ^ 2 + 10 * x - 2| |-4 * (x : ℝ) ^ 2 + 10 * y - 2|) ≤ T :=
      max_le (by linarith) hT1
    rw [abs_mul, abs_mul, abs_pow]
    gcongr
    · exact abs_le_max_abs_abs (by linarith) (by linarith)
    · exact abs_le_max_abs_abs (by linarith) (by linarith)
    · exact abs_le_max_abs_abs (by linarith) (by linarith)

end MathlibExt.BraidThreeDimThree
