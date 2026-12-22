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

/-- **P2, given the square root.** Let `r ≥ 0` be a square root of the discriminant of
`2x² + (4 + m²)y·x + (2y² − m²) = 0`, which is the matching curve `2(x + y)² = m²(1 − xy)`
as a quadratic in `x`. For `y ≥ 0` and `2y² < m²` the constant term is negative, so the roots
have opposite signs and exactly one is positive, `x = (r − (4 + m²)y)/4`. Any linearly
ordered field will do; the square root is the only place where completeness could enter. -/
theorem tri_curve_exists_unique_of_sq {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {m2 y r : K} (hm : 0 < m2) (hy : 0 ≤ y) (hym : 2 * y ^ 2 < m2)
    (hr0 : 0 ≤ r) (hr : r ^ 2 = ((4 + m2) * y) ^ 2 - 8 * (2 * y ^ 2 - m2)) :
    ∃! x : K, 0 < x ∧ 2 * (x + y) ^ 2 = m2 * (1 - x * y) := by
  have hB : 0 ≤ (4 + m2) * y := by positivity
  have hBr : (4 + m2) * y < r := by nlinarith
  refine ⟨(r - (4 + m2) * y) / 4, ⟨by linarith, by linear_combination hr / 8⟩, ?_⟩
  rintro x ⟨hx, hx2⟩
  -- the difference of the two equations factors as `(x − x₀)(2(x + x₀) + (4 + m²)y) = 0`
  have h0 : (x - (r - (4 + m2) * y) / 4) *
      (2 * (x + (r - (4 + m2) * y) / 4) + (4 + m2) * y) = 0 := by
    linear_combination hx2 - hr / 8
  rcases mul_eq_zero.mp h0 with h | h
  · linarith
  · exfalso; linarith

end QOU.MassTheory.MTower.KenyonChainKron

