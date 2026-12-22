import QOU.MassTheory.MTower.TriangularStrip
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.MTower.TriangularStripReal`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.MTower.TriangularStripReal`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

/-- On the matching curve with `m² > 0`, `xy < 1`. -/
theorem tri_curve_xy_lt_one {m2 x y : ℝ} (hm : 0 < m2) (hx : 0 < x)
    (h : 2 * (x + y) ^ 2 = m2 * (1 - x * y)) : x * y < 1 := by
  by_contra hc
  push_neg at hc
  have h1 : m2 * (1 - x * y) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hm.le (by linarith)
  have hy : 0 < y := by
    by_contra hy; push_neg at hy; nlinarith
  have h2 : 0 < (x + y) ^ 2 := by positivity
  linarith

/-- **P2, square strip.** One cross edge per side forces the angle: the positive solution of
`2t² = m²` is unique. -/
theorem square_angle_unique {m2 t t' : ℝ} (ht : 0 < t) (ht' : 0 < t')
    (h : 2 * t ^ 2 = m2) (h' : 2 * t' ^ 2 = m2) : t = t' := by
  have : (t - t') * (t + t') = 0 := by nlinarith
  rcases mul_eq_zero.mp this with e | e
  · linarith
  · linarith

/-- **P2, given the root.** The matching curve `2(x + y)² = m²(1 − xy)` is the quadratic
`2x² + Bx + (2y² − m²) = 0` in `x`, with `B = (4 + m²)y`. Suppose `4x₀ + B ≥ 0` is a square root
of its discriminant `B² − 8(2y² − m²)`. For `y ≥ 0` and `2y² < m²` the constant term is negative,
so the roots have opposite signs and `x₀` is the only positive point of the curve. Any ordered
commutative ring will do; only the existence of the square root needs more. -/
theorem tri_curve_exists_unique_of_sq {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {m2 y x₀ : K} (hm : 0 < m2) (hy : 0 ≤ y) (hym : 2 * y ^ 2 < m2)
    (h0 : 0 ≤ 4 * x₀ + (4 + m2) * y)
    (hr : (4 * x₀ + (4 + m2) * y) ^ 2 = ((4 + m2) * y) ^ 2 - 8 * (2 * y ^ 2 - m2)) :
    ∃! x : K, 0 < x ∧ 2 * (x + y) ^ 2 = m2 * (1 - x * y) := by
  have hB : 0 ≤ (4 + m2) * y := by positivity
  have hx₀ : 0 < x₀ := by nlinarith
  have hc : 2 * (x₀ + y) ^ 2 = m2 * (1 - x₀ * y) := by
    refine mul_left_cancel₀ (show (8 : K) ≠ 0 by norm_num) ?_
    linear_combination hr
  refine ⟨x₀, ⟨hx₀, hc⟩, ?_⟩
  rintro x ⟨hx, hx2⟩
  -- the two equations differ by `(x − x₀)(2(x + x₀) + B) = 0`
  have h : (x - x₀) * (2 * (x + x₀) + (4 + m2) * y) = 0 := by linear_combination hx2 - hc
  rcases mul_eq_zero.mp h with h | h
  · linarith
  · exfalso; linarith

end QOU.MassTheory.MTower.KenyonChainKron

