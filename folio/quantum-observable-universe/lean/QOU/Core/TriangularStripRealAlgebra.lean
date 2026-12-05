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

end QOU.MassTheory.MTower.KenyonChainKron

