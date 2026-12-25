import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtCRogersLReflect

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `cRogersL_add_one_sub`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **Complex Rogers reflection.** `L(z) + L(1−z) = π²/6` on all of
`rogersDomain` — every `z` off both real cuts, no branch hypothesis.

The constant is pinned at `z = 1/2`, where `cRogersL_ofReal` and the corpus's
real `rogersL_reflection` give it outright. -/
theorem cRogersL_add_one_sub {z : ℂ} (hz : z ∈ rogersDomain) :
    cRogersL z + cRogersL (1 - z) = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) := by
  have hbase : ((1 / 2 : ℝ) : ℂ) ∈ rogersDomain :=
    ofReal_mem_rogersDomain (by norm_num) (by norm_num)
  have hconst := isOpen_rogersDomain.is_const_of_deriv_eq_zero isPreconnected_rogersDomain
    (fun w hw => (hasDerivAt_cRogersL_reflect hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hasDerivAt_cRogersL_reflect hw).deriv) hz hbase
  rw [hconst, show (1 : ℂ) - ((1 / 2 : ℝ) : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring,
    cRogersL_ofReal (by norm_num) (by norm_num)]
  have hr := rogersL_reflection (x := (1 / 2 : ℝ)) (by norm_num) (by norm_num)
  rw [show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num] at hr
  rw [← Complex.ofReal_add, hr]

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
