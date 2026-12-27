/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# A product of integer polynomials that is smaller than one

Let `r ∈ [0, 2)`, `L = r²` and `|T| ≤ 2 r³`, and suppose that `D = 8 - 6 L + T` is not negative. With `P = 4 L³ - T²`,

  `(D² P)² |L - 1|⁷ |L - 2|³ |L - 3| |L² - 3 L + 1|³ |L³ - 5 L² + 6 L - 1| < 1`.

The first factor is at most `16/27 g³ r³` and at most `4 g² r⁶`, where `g = 2 (2 - r)² (1 + r)` is the largest value of `D` for
the given `r`. So the claim is about one variable, and it is checked on the 1024 cells of length `1/512`.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

/-- The largest value of `8 - 6 r² + T` for `|T| ≤ 2 r³`. -/
def gq (x : ℚ) : ℚ := 2 * (2 - x) ^ 2 * (1 + x)

/-- The bound of the product on the cell `[x, y]`. -/
def cellBound (x y : ℚ) : ℚ :=
  (min (16 / 27 * gq x ^ 3 * y ^ 3) (4 * gq x ^ 2 * y ^ 6)) ^ 2 * (max |x ^ 2 - 1| |y ^ 2 - 1|) ^ 7 *
    (max |x ^ 2 - 2| |y ^ 2 - 2|) ^ 3 * (max |x ^ 2 - 3| |y ^ 2 - 3|) *
    (max |x ^ 4 - 3 * y ^ 2 + 1| |y ^ 4 - 3 * x ^ 2 + 1|) ^ 3 *
    (max |x ^ 6 - 5 * y ^ 4 + 6 * x ^ 2 - 1| |y ^ 6 - 5 * x ^ 4 + 6 * y ^ 2 - 1|)

theorem cellBound_lt : ∀ i ∈ List.range 1024, cellBound (i / 512) ((i + 1) / 512) < 1 := by
  decide +kernel

theorem abs_le_cell {a z b : ℝ} (h1 : a ≤ z) (h2 : z ≤ b) : |z| ≤ max |a| |b| := abs_le_max_abs_abs h1 h2

/-- The first factor, by the two bounds. -/
theorem first_factor_le {r T : ℝ} (hr : 0 ≤ r) (hT1 : -(2 * r ^ 3) ≤ T) (hT2 : T ≤ 2 * r ^ 3)
    (hD : 0 ≤ 8 - 6 * r ^ 2 + T) :
    (8 - 6 * r ^ 2 + T) ^ 2 * (4 * (r ^ 2) ^ 3 - T ^ 2) ≤
      min (16 / 27 * (2 * (2 - r) ^ 2 * (1 + r)) ^ 3 * r ^ 3) (4 * (2 * (2 - r) ^ 2 * (1 + r)) ^ 2 * r ^ 6) := by
  obtain ⟨d, hd⟩ : ∃ d, d = 8 - 6 * r ^ 2 + T := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = 2 * r ^ 3 - T := ⟨_, rfl⟩
  have hg : 2 * (2 - r) ^ 2 * (1 + r) = d + w := by rw [hd, hw]; ring
  have hP : 4 * (r ^ 2) ^ 3 - T ^ 2 = w * (4 * r ^ 3 - w) := by rw [hw]; ring
  have hd0 : 0 ≤ d := by rw [hd]; exact hD
  have hw0 : 0 ≤ w := by rw [hw]; linarith
  have hw4 : w ≤ 4 * r ^ 3 := by rw [hw]; linarith
  have hr3 : 0 ≤ r ^ 3 := by positivity
  rw [hg, hP, ← hd]
  refine le_min ?_ ?_
  · have h1 : d ^ 2 * w ≤ 4 / 27 * (d + w) ^ 3 := by
      have : 4 / 27 * (d + w) ^ 3 - d ^ 2 * w = (d - 2 * w) ^ 2 * (4 * d + w) / 27 := by ring
      have h2 : 0 ≤ (d - 2 * w) ^ 2 * (4 * d + w) / 27 := by positivity
      linarith
    calc d ^ 2 * (w * (4 * r ^ 3 - w)) = (d ^ 2 * w) * (4 * r ^ 3 - w) := by ring
      _ ≤ (4 / 27 * (d + w) ^ 3) * (4 * r ^ 3) := by
          apply mul_le_mul h1 (by linarith) (by linarith) (by positivity)
      _ = 16 / 27 * (d + w) ^ 3 * r ^ 3 := by ring
  · have h1 : w * (4 * r ^ 3 - w) ≤ 4 * r ^ 6 := by nlinarith [sq_nonneg (w - 2 * r ^ 3)]
    have h2 : d ^ 2 ≤ (d + w) ^ 2 := by gcongr; linarith
    calc d ^ 2 * (w * (4 * r ^ 3 - w)) ≤ (d + w) ^ 2 * (4 * r ^ 6) :=
          mul_le_mul h2 h1 (mul_nonneg hw0 (by linarith)) (by positivity)
      _ = 4 * (d + w) ^ 2 * r ^ 6 := by ring

/-- **The product is smaller than one.** -/
theorem product_lt_one {r T : ℝ} (hr : 0 ≤ r) (hr2 : r < 2) (hT1 : -(2 * r ^ 3) ≤ T) (hT2 : T ≤ 2 * r ^ 3)
    (hD : 0 ≤ 8 - 6 * r ^ 2 + T) :
    |((8 - 6 * r ^ 2 + T) ^ 2 * (4 * (r ^ 2) ^ 3 - T ^ 2)) ^ 2 * (r ^ 2 - 1) ^ 7 * (r ^ 2 - 2) ^ 3 * (r ^ 2 - 3) *
      ((r ^ 2) ^ 2 - 3 * r ^ 2 + 1) ^ 3 * ((r ^ 2) ^ 3 - 5 * (r ^ 2) ^ 2 + 6 * r ^ 2 - 1)| < 1 := by
  obtain ⟨i, hi⟩ : ∃ i, i = ⌊r * 512⌋₊ := ⟨_, rfl⟩
  have h512 : 0 ≤ r * 512 := by positivity
  have hi1 : (i : ℝ) ≤ r * 512 := hi ▸ Nat.floor_le h512
  have hi2 : r * 512 < i + 1 := hi ▸ Nat.lt_floor_add_one _
  have hi3 : i < 1024 := by
    have : (i : ℝ) < 1024 := by linarith
    exact_mod_cast this
  have hc := cellBound_lt i (List.mem_range.2 hi3)
  obtain ⟨x, hx⟩ : ∃ x : ℚ, x = i / 512 := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y : ℚ, y = (i + 1) / 512 := ⟨_, rfl⟩
  rw [← hx, ← hy] at hc
  have hx0 : (0 : ℝ) ≤ x := by rw [hx]; push_cast; positivity
  have hxr : (x : ℝ) ≤ r := by rw [hx]; push_cast; linarith
  have hry : r ≤ (y : ℝ) := by rw [hy]; push_cast; linarith
  have hc' : ((cellBound x y : ℚ) : ℝ) < 1 := by exact_mod_cast hc
  refine lt_of_le_of_lt ?_ hc'
  have hy0 : (0 : ℝ) ≤ y := hr.trans hry
  have hg : 2 * (2 - r) ^ 2 * (1 + r) ≤ 2 * (2 - (x : ℝ)) ^ 2 * (1 + x) := by
    have : 2 * (2 - (x : ℝ)) ^ 2 * (1 + x) - 2 * (2 - r) ^ 2 * (1 + r) =
        2 * (r - x) * (r * (3 - r) + x * (3 - x) - r * x) := by ring
    have h1 : 0 ≤ r * (3 - r) + x * (3 - x) - r * x := by nlinarith
    have h2 : 0 ≤ 2 * (r - x) * (r * (3 - r) + x * (3 - x) - r * x) := mul_nonneg (by linarith) h1
    linarith
  have hg0 : 0 ≤ 2 * (2 - r) ^ 2 * (1 + r) := by positivity
  have hU := first_factor_le hr hT1 hT2 hD
  have hU0 : 0 ≤ (8 - 6 * r ^ 2 + T) ^ 2 * (4 * (r ^ 2) ^ 3 - T ^ 2) :=
    mul_nonneg (sq_nonneg _) (by nlinarith)
  have hU' : (8 - 6 * r ^ 2 + T) ^ 2 * (4 * (r ^ 2) ^ 3 - T ^ 2) ≤
      min (16 / 27 * (2 * (2 - (x : ℝ)) ^ 2 * (1 + x)) ^ 3 * (y : ℝ) ^ 3) (4 * (2 * (2 - (x : ℝ)) ^ 2 * (1 + x)) ^ 2 * (y : ℝ) ^ 6) :=
    hU.trans (min_le_min (by gcongr) (by gcongr))
  have e2 : (x : ℝ) ^ 2 ≤ r ^ 2 := by gcongr
  have e2' : r ^ 2 ≤ (y : ℝ) ^ 2 := by gcongr
  have e4 : (x : ℝ) ^ 4 ≤ (r ^ 2) ^ 2 := by rw [← pow_mul]; gcongr
  have e4' : (r ^ 2) ^ 2 ≤ (y : ℝ) ^ 4 := by rw [← pow_mul]; gcongr
  have e6 : (x : ℝ) ^ 6 ≤ (r ^ 2) ^ 3 := by rw [← pow_mul]; gcongr
  have e6' : (r ^ 2) ^ 3 ≤ (y : ℝ) ^ 6 := by rw [← pow_mul]; gcongr
  rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_mul, abs_pow, abs_pow, abs_pow, abs_pow, abs_of_nonneg hU0]
  simp only [cellBound, gq]
  push_cast
  gcongr
  · exact abs_le_cell (by linarith) (by linarith)
  · exact abs_le_cell (by linarith) (by linarith)
  · exact abs_le_cell (by linarith) (by linarith)
  · exact abs_le_cell (by linarith) (by linarith)
  · exact abs_le_cell (by linarith) (by linarith)

end MathlibExt.BraidThreeDimThree
