import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.SimplexGluing.CapChart

/-!
# SimplexGluing: the chart of the cap keeps the orientation

* `capChart_orientation`: in the coordinates `(x, y)` of the plane, the derivative of `capChart` has a positive determinant at every point inside the cap that is
  not a corner.

So the half turn of two corners in `HalfTwists.turn`, by the angle `π t` in this chart, is counterclockwise on the pillowcase for the letter `true`. For the
letter `false` the chart is taken after the reflection `(x, y) ↦ (y, x)`, and the half turn is clockwise.

Archimedean step: T3 `capChart_orientation`
-/

set_option autoImplicit false

open Real

namespace QOU.Core.SimplexGluing

/-- **The chart of the cap keeps the orientation.** -/
theorem capChart_orientation {x : ℝ × ℝ} (hx : capLevel (Pillowcase.mk x) < 0) (hc : ¬(Pillowcase.mk x).IsCorner) :
    ∃ a b c d : ℝ, 0 < a * d - b * c ∧ HasFDerivAt (fun x => (capChart (Pillowcase.mk x)).1)
      (a • ContinuousLinearMap.fst ℝ ℝ ℝ + b • ContinuousLinearMap.snd ℝ ℝ ℝ) x ∧
      HasFDerivAt (fun x => (capChart (Pillowcase.mk x)).2) (c • ContinuousLinearMap.fst ℝ ℝ ℝ + d • ContinuousLinearMap.snd ℝ ℝ ℝ) x := by
  obtain ⟨x, y⟩ := x
  have hx : cos (π * y) < 0 := hx
  have h1 : HasFDerivAt (fun p : ℝ × ℝ => π * p.1) (π • ContinuousLinearMap.fst ℝ ℝ ℝ) (x, y) := hasFDerivAt_fst.const_mul π
  have h2 : HasFDerivAt (fun p : ℝ × ℝ => π * p.2) (π • ContinuousLinearMap.snd ℝ ℝ ℝ) (x, y) := hasFDerivAt_snd.const_mul π
  refine ⟨-(π * sin (π * x) * (1 + cos (π * y) / 2)), -(π * cos (π * x) * sin (π * y) / 2), π * cos (π * x) * sin (π * y),
    π * sin (π * x) * cos (π * y), ?_, ?_, ?_⟩
  · have s1 := sin_sq_add_cos_sq (π * x)
    have s2 := sin_sq_add_cos_sq (π * y)
    have c1 := neg_one_le_cos (π * y)
    have e : -(π * sin (π * x) * (1 + cos (π * y) / 2)) * (π * sin (π * x) * cos (π * y)) -
        -(π * cos (π * x) * sin (π * y) / 2) * (π * cos (π * x) * sin (π * y)) =
        π ^ 2 * (sin (π * x) ^ 2 * ((1 + cos (π * y) / 2) * -cos (π * y)) + cos (π * x) ^ 2 * sin (π * y) ^ 2 / 2) := by ring
    rw [e]
    refine mul_pos (pow_pos pi_pos 2) ?_
    have p1 : 0 < (1 + cos (π * y) / 2) * -cos (π * y) := mul_pos (by linarith) (by linarith)
    by_cases h0 : sin (π * x) = 0
    · have h3 : sin (π * y) ≠ 0 := fun h3 => by
        obtain ⟨m, hm⟩ := sin_eq_zero_iff.1 h0
        obtain ⟨n, hn⟩ := sin_eq_zero_iff.1 h3
        refine hc ⟨m, n, congrArg _ (Prod.ext (mul_left_cancel₀ pi_ne_zero ?_) (mul_left_cancel₀ pi_ne_zero ?_))⟩
        · change π * x = π * m; rw [← hm, mul_comm]
        · change π * y = π * n; rw [← hn, mul_comm]
      have h4 : cos (π * x) ^ 2 = 1 := by rw [h0] at s1; linarith
      rw [h0, h4]
      have := pow_pos (abs_pos.2 h3) 2
      rw [sq_abs] at this
      linarith
    · have := pow_pos (abs_pos.2 h0) 2
      rw [sq_abs] at this
      have h5 := mul_nonneg (sq_nonneg (cos (π * x))) (sq_nonneg (sin (π * y)))
      have h6 := mul_pos this p1
      linarith
  · refine (h1.cos.mul ((h2.cos.mul_const (2 : ℝ)⁻¹).const_add 1)).congr_fderiv ?_
    refine ContinuousLinearMap.ext fun v => ?_
    simp
    ring
  · refine (h1.sin.mul h2.sin).congr_fderiv ?_
    refine ContinuousLinearMap.ext fun v => ?_
    simp
    ring

end QOU.Core.SimplexGluing
