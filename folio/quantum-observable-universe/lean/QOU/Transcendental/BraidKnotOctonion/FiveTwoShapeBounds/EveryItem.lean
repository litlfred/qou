import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeIm
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeRe

/-!
# The shape of `5₂`: every item

Serves `prop:five-two-shape-bounds`. The items are proved one by one in the modules of this folder;
here they are stated together, with the facts of the proof (the real root is unique, and
`t |y₁|² = 1`).

Archimedean step: T3 five_two_shape_every_item
-/

namespace QOU.Knot.FiveTwoShapeBounds
open QOU.Knot.FiveTwoVolume

/-- **`prop:five-two-shape-bounds`, every item.** `t = realRoot` is the only real root of
`g = X³ − 2X² + 3X − 1`; the shape is `y₁ = (2 − t)/2 + (√(3t² − 4t + 8)/2) i`, a root of `g`;
`2/5 < t < 9/20`, `31/40 < Re y₁ < 4/5`, `13/10 < Im y₁ < 33/25`; the radicand lies in
`(34/5, 69/10)`; `t |y₁|² = 1` and `|y₁| > 1`. -/
theorem five_two_shape_every_item :
    (∀ x : ℝ, x ^ 3 - 2 * x ^ 2 + 3 * x - 1 = 0 ↔ x = realRoot) ∧
    fiveTwoShape = ((2 - realRoot) / 2 : ℝ) +
      (Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8) / 2 : ℝ) * Complex.I ∧
    fiveTwoShape ^ 3 - 2 * fiveTwoShape ^ 2 + 3 * fiveTwoShape - 1 = 0 ∧
    (2 / 5 < realRoot ∧ realRoot < 9 / 20) ∧
    (31 / 40 < fiveTwoShape.re ∧ fiveTwoShape.re < 4 / 5) ∧
    (13 / 10 < fiveTwoShape.im ∧ fiveTwoShape.im < 33 / 25) ∧
    (34 / 5 < 3 * realRoot ^ 2 - 4 * realRoot + 8 ∧
      3 * realRoot ^ 2 - 4 * realRoot + 8 < 69 / 10) ∧
    realRoot * Complex.normSq fiveTwoShape = 1 ∧
    1 < ‖fiveTwoShape‖ := by
  have hc := realRoot_spec.2.2
  have h1 := fiveTwoRootData.two_lt_five_t
  have h2 := fiveTwoRootData.twenty_t_lt_nine
  dsimp only [fiveTwoRootData] at h1 h2
  have hrad : 0 ≤ 3 * realRoot ^ 2 - 4 * realRoot + 8 := by nlinarith [sq_nonneg (3 * realRoot - 2)]
  have hs := Real.sq_sqrt hrad
  have hform : fiveTwoShape = ((2 - realRoot) / 2 : ℝ) +
      (Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8) / 2 : ℝ) * Complex.I := by
    rw [← fiveTwoShape_re, ← fiveTwoShape_im]; exact (Complex.re_add_im _).symm
  have hn : 1 < Complex.normSq fiveTwoShape := fiveTwoShape_normSq_gt_one
  refine ⟨fun x => ⟨fun h => ?_, fun h => h ▸ hc⟩, hform, saddle.cubic_a,
    ⟨by linarith, by linarith⟩, fiveTwoShape_re_bounds, fiveTwoShape_im_bounds,
    ⟨by nlinarith, by nlinarith⟩, ?_, ?_⟩
  · have hf : (x - realRoot) * (x ^ 2 + x * realRoot + realRoot ^ 2 - 2 * (x + realRoot) + 3) = 0 := by
      linear_combination h - hc
    refine sub_eq_zero.1 ((mul_eq_zero.1 hf).resolve_right ?_)
    nlinarith [sq_nonneg (x + realRoot - 4 / 3), sq_nonneg (x - realRoot)]
  · rw [Complex.normSq_apply, fiveTwoShape_re, fiveTwoShape_im]
    linear_combination (realRoot / 4) * hs + hc
  · rw [Complex.normSq_eq_norm_sq] at hn
    exact lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) (by rw [one_pow]; exact hn)

end QOU.Knot.FiveTwoShapeBounds
