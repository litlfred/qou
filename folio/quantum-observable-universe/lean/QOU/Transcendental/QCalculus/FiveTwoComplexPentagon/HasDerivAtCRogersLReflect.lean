import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonLower

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `hasDerivAt_cRogersL_reflect`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **`L(z) + L(1−z)` has vanishing derivative** — identically, with no branch
condition. This is the Rogers normalisation's whole point. -/
theorem hasDerivAt_cRogersL_reflect {z : ℂ} (hz : z ∈ rogersDomain) :
    HasDerivAt (fun w : ℂ => cRogersL w + cRogersL (1 - w)) 0 z := by
  have hz' : (1 : ℂ) - z ∈ rogersDomain := one_sub_mem_rogersDomain_iff.mpr hz
  have h0 : z ≠ 0 := ne_zero_of_mem_rogersDomain hz
  have h1 : (1 : ℂ) - z ≠ 0 := one_sub_ne_zero_of_mem_rogersDomain hz
  have hinner : HasDerivAt (fun w : ℂ => 1 - w) (-1) z := by
    simpa using (hasDerivAt_const z (1 : ℂ)).fun_sub (hasDerivAt_id' z)
  have d1 := hasDerivAt_cRogersL_of_mem hz
  have d2 := hasDerivAt_cRogersL_comp hinner hz'
  refine (d1.add d2).congr_deriv ?_
  rw [show (1 : ℂ) - (1 - z) = z by ring]
  field_simp
  ring

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
