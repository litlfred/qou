import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGSecond

/-!
# The growth function on the imaginary axis

`G(y) = u y - 2 Im Li₂(e^{-u+iy})` has the derivative `log (2 cosh u - 2 cos y)`. On `[0, 2π]` it
has its
only maximum at `2π - θ`, where `cos θ = cosh u - 1/2`, and the maximum is not degenerate.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 growthG_quadratic
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo cLiTwo_one hasDerivAt_cLiTwoExt'
  continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

variable (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3)

include hu hu1

theorem growthG_quadratic : ∃ c > 0, ∀ y ∈ Icc 0 (2 * Real.pi),
    growthG u y ≤ growthG u (2 * Real.pi - saddleAngle u) - c *
        (y - (2 * Real.pi - saddleAngle u)) ^ 2 := by
  have hm := saddleAngle_mem hu hu1
  have hm2 := hm.2
  have hpi := Real.pi_pos
  have hs := growthG_second hu hu1
  set y₀ := 2 * Real.pi - saddleAngle u with hy0
  have hsin : 0 < Real.sin (saddleAngle u) := Real.sin_pos_of_pos_of_lt_pi hm.1 (by linarith)
  set q : ℝ → ℝ := fun y => (growthG u y - growthG u y₀) / (y - y₀) ^ 2 with hq
  set Q := Function.update q y₀ (-(2 * Real.sin (saddleAngle u) / 2)) with hQ
  have hcont : Continuous (growthG u) :=
    continuous_iff_continuousAt.2 fun y => (hasDerivAt_growthG hu y).continuousAt
  have hQc : ContinuousOn Q (Icc 0 (2 * Real.pi)) := by
    intro y _
    refine ContinuousAt.continuousWithinAt ?_
    rcases eq_or_ne y y₀ with rfl | hy
    · exact continuousAt_update_same.2 hs
    · refine (continuousAt_update_of_ne hy).2 ?_
      refine ContinuousAt.div (by fun_prop) (by fun_prop) ?_
      exact pow_ne_zero 2 (sub_ne_zero.2 hy)
  obtain ⟨z, hz, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 (by positivity)) hQc
  have hzneg : Q z < 0 := by
    rcases eq_or_ne z y₀ with rfl | hy
    · rw [hQ, Function.update_self]; linarith
    · rw [hQ, Function.update_of_ne hy]
      exact div_neg_of_neg_of_pos (sub_neg.2 (growthG_lt hu hu1 hz.1 hz.2 hy))
        (by have := sub_ne_zero.2 hy; positivity)
  refine ⟨-Q z, by linarith, fun y hy => ?_⟩
  rcases eq_or_ne y y₀ with rfl | h
  · simp
  · have h1 : Q y ≤ Q z := hmax hy
    rw [hQ, Function.update_of_ne h, ← hQ] at h1
    have h2 : 0 < (y - y₀) ^ 2 := by have := sub_ne_zero.2 h; positivity
    rw [hq] at h1; dsimp only at h1
    rw [div_le_iff₀ h2] at h1
    linarith

end MathlibExt.FigureEightGrowth
