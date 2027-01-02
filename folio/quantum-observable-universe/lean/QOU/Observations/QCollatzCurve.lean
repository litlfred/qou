import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The curve behind the `q`-Collatz theorem, as polynomial identities

For `x² + y² = 1` put `200 t = (102 + 143 x - 45 x²) + i y (277 + 45 x)`. This is the point
`t = [2]_q` of the curve `400 t = 420 u + 159 - 134 u⁻¹ - 45 u⁻²` at `u = x + i y`. With
`A, B` the scaled real and imaginary part, `R = A² + B²` is `200² |t|²` and
`S = (A² - B² - 200 A + 200²)² + (2 A B - 200 B)²` is `200⁴ |t² - t + 1|²`. Both `R - 200²` and
`200² R - S` are `D = (1 - x)(5 x + 3)` times a factor that is positive for `-1 ≤ x`. So the sign of
`D` alone says on which side of the two boundary curves the point lies.
-/

namespace QOU.Observations.QCollatz

/-- **The two sides of the curve**, over any ordered commutative ring. -/
theorem curve_sides {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (x y A B R S D : K) (h : x ^ 2 + y ^ 2 = 1) (hA : A = 102 + 143 * x - 45 * x ^ 2)
    (hB : B = y * (277 + 45 * x)) (hR : R = A ^ 2 + B ^ 2)
    (hS : S = (A ^ 2 - B ^ 2 - 200 * A + 40000) ^ 2 + (2 * A * B - 200 * B) ^ 2)
    (hD : D = (1 - x) * (5 * x + 3)) :
    5 * D ≤ 16 ∧ -4 ≤ D ∧ R ≤ 160000 ∧
      (0 < D → 40000 * (5 + D) ≤ 5 * R ∧ 5 * S + 1600000000 * D ≤ 200000 * R) ∧
      (D < 0 → 5 * R ≤ 40000 * (5 + D) ∧ 200000 * R ≤ 5 * S + 1600000000 * D) := by
  have hB2 : B ^ 2 = (1 - x ^ 2) * (277 + 45 * x) ^ 2 := by
    rw [hB]; linear_combination (277 + 45 * x) ^ 2 * h
  have e1 : R - 40000 = D * (7560 * x + 15711) := by rw [hR, hB2, hA, hD]; ring
  have e2 : 40000 * R - S = D * (285768000 * x ^ 4 + 937364400 * x ^ 3 + 802050165 * x ^ 2
      - 385124802 * x + 433622237) := by
    have : S = (A ^ 2 - B ^ 2 - 200 * A + 40000) ^ 2 + (2 * A - 200) ^ 2 * B ^ 2 := by
      rw [hS]; ring
    rw [this, hR, hB2, hA, hD]; ring
  have hx1 : x ≤ 1 := by nlinarith [sq_nonneg y]
  have hx2 : -1 ≤ x := by nlinarith [sq_nonneg y]
  have hm : 320000000 ≤ 285768000 * x ^ 4 + 937364400 * x ^ 3 + 802050165 * x ^ 2
      - 385124802 * x + 433622237 := by
    have hx : 0 ≤ x + 1 := by linarith
    nlinarith [sq_nonneg (x ^ 2 + x), sq_nonneg (5 * x - 1), mul_nonneg (sq_nonneg x) hx,
      mul_nonneg (sq_nonneg (5 * x - 1)) hx, sq_nonneg (25 * x ^ 2 - 1),
      sq_nonneg (5 * x ^ 2 + 5 * x - 1)]
  have hl : 8000 ≤ 7560 * x + 15711 := by linarith
  have hl2 : 7560 * x + 15711 ≤ 24000 := by linarith
  have hDle : 5 * D ≤ 16 := by rw [hD]; nlinarith [sq_nonneg (5 * x - 1)]
  have hDge : -4 ≤ D := by rw [hD]; nlinarith
  revert e1 e2 hm hl hl2
  generalize 7560 * x + 15711 = l
  generalize 285768000 * x ^ 4 + 937364400 * x ^ 3 + 802050165 * x ^ 2
      - 385124802 * x + 433622237 = m
  intro e1 e2 hm hl hl2
  clear hA hB hB2 hR hS hD h hx1 hx2
  refine ⟨hDle, hDge, ?_, fun h0 => ⟨?_, ?_⟩, fun h0 => ⟨?_, ?_⟩⟩
  · rcases le_total 0 D with h0 | h0 <;> nlinarith
  all_goals nlinarith

end QOU.Observations.QCollatz
