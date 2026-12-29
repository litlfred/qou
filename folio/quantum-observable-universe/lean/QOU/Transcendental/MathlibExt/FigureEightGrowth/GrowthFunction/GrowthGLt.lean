import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.GrowthGMaxGt

/-!
# The growth function on the imaginary axis: `growthG_lt`

A step of `GrowthFunction`.

Archimedean step: T3 growthG_lt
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

theorem growthG_lt {y : ℝ} (h0 : 0 ≤ y) (h2 : y ≤ 2 * Real.pi)
    (hy : y ≠ 2 * Real.pi - saddleAngle u) :
    growthG u y < growthG u (2 * Real.pi - saddleAngle u) := by
  have hm := saddleAngle_mem hu hu1
  have hpi := Real.pi_pos
  have hM := growthG_max_gt hu hu1
  have hneg : ∀ t, 0 ≤ t → t ≤ saddleAngle u → growthG u t ≤ 0 := fun t h3 h4 => by
    have := (growthG_anti hu hu1).antitoneOn ⟨le_rfl, hm.1.le⟩ ⟨h3, h4⟩ h3
    rwa [growthG_zero hu] at this
  have hm2 := hm.2
  rcases le_total y (saddleAngle u) with h | h
  · have := hneg y h0 h
    have : 0 < 2 * Real.pi * u := by positivity
    linarith
  · rcases lt_or_gt_of_ne hy with h3 | h3
    · exact growthG_mono hu hu1 ⟨h, h3.le⟩ ⟨by linarith, le_rfl⟩ h3
    · have e := growthG_reflect u (2 * Real.pi - y)
      rw [sub_sub_cancel] at e
      rw [e, growthG_reflect u (saddleAngle u)]
      have := growthG_anti hu hu1 (a := 2 * Real.pi - y) (b := saddleAngle u)
        ⟨by linarith, by linarith⟩ ⟨hm.1.le, le_rfl⟩ (by linarith)
      linarith

end MathlibExt.FigureEightGrowth
