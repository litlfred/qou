import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.BranchLower

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `pentagon_upper`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- **The first pentagon instance**, in the capstone's shape. -/
theorem pentagon_upper :
    cRogersL (S.t : ℂ) + cRogersL S.a + cRogersL S.A3
      + cRogersL (1 - ((starRingEnd ℂ) S.a)⁻¹) + cRogersL S.A3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  have h := pentagonSum_eq_pi_sq_div_two S.ht0 S.ht1 S.mem_a
  unfold pentagonSum at h
  rw [S.one_sub_inv_conj, ← S.inv_A3]
  show cRogersL (S.t : ℂ) + cRogersL S.a
      + cRogersL ((1 - (S.t : ℂ)) / (1 - S.a * (S.t : ℂ)))
      + cRogersL (1 - S.a * (S.t : ℂ))
      + cRogersL ((1 - S.a) / (1 - S.a * (S.t : ℂ))) = _
  linear_combination h

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
