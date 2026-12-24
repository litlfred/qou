import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonUpper

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `pentagon_lower`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- **The second pentagon instance**, the mirror of `pentagon_upper`. -/
theorem pentagon_lower :
    cRogersL (S.t : ℂ) + cRogersL ((starRingEnd ℂ) S.a) + cRogersL S.B3
      + cRogersL (1 - S.a⁻¹) + cRogersL S.B3⁻¹ = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  have h := pentagonSum_eq_pi_sq_div_two S.ht0 S.ht1 S.mem_conj_a
  unfold pentagonSum at h
  rw [S.one_sub_inv_a, ← S.inv_B3, S.B3_eq]
  linear_combination h

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
