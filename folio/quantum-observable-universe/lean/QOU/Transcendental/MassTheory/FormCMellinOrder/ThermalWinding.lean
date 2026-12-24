import QOU.Transcendental.MassTheory.FormCMellinOrder.DeltaB3EqPlaneLinear

/-!
# `FormCMellinOrder`, step 10 of 14: `thermalWinding`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 thermalWinding
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Winding term of the thermal heat kernel.** For `D > 0`, `a > 0`,
`∫₀^∞ (4πs)^{−D/2} e^{−a/(4s)} ds/s = Γ(D/2) / (πa)^{D/2}`. -/
theorem thermalWinding {D a : ℝ} (hD : 0 < D) (ha : 0 < a) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-(D / 2)) * exp (-(a / (4 * s))) / s =
      Real.Gamma (D / 2) / (π * a) ^ (D / 2) := by
  set g : ℝ → ℝ := fun s => (4 * π * s) ^ (-(D / 2)) * exp (-(a / (4 * s))) / s with hg
  have hsub := integral_comp_rpow_Ioi g (p := -1) (by norm_num)
  rw [← hsub]
  have hcongr : ∫ x in Ioi (0 : ℝ), (|(-1 : ℝ)| * x ^ ((-1 : ℝ) - 1)) • g (x ^ (-1 : ℝ)) =
      ∫ x in Ioi (0 : ℝ), (4 * π) ^ (-(D / 2)) * (x ^ (D / 2 - 1) * exp (-((a / 4) * x))) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    have hx0 : 0 < x := hx
    simp only [hg, smul_eq_mul, abs_neg, abs_one, one_mul]
    rw [rpow_neg_one, Real.mul_rpow (by positivity) (by positivity),
      Real.inv_rpow hx0.le, ← Real.rpow_neg hx0.le, neg_neg]
    have e1 : -(a / (4 * x⁻¹)) = -((a / 4) * x) := by field_simp
    rw [e1]
    have e2 : x ^ ((-1 : ℝ) - 1) = x⁻¹ * x⁻¹ := by
      rw [show (-1 : ℝ) - 1 = -1 + -1 by ring, rpow_add hx0, rpow_neg_one]
    have e3 : x ^ (D / 2 - 1) = x ^ (D / 2) * x⁻¹ := by
      rw [rpow_sub hx0, rpow_one, div_eq_mul_inv]
    rw [e2, e3]
    field_simp
  rw [hcongr, integral_const_mul, mellin_moment (by positivity) (by positivity)]
  rw [Real.div_rpow (by positivity) (by norm_num), Real.mul_rpow (by positivity) ha.le,
    Real.mul_rpow (by norm_num) pi_pos.le, Real.rpow_neg (by positivity),
    Real.rpow_neg pi_pos.le]
  have h4 : (4 : ℝ) ^ (D / 2) ≠ 0 := (rpow_pos_of_pos (by norm_num) _).ne'
  have hp : π ^ (D / 2) ≠ 0 := (rpow_pos_of_pos pi_pos _).ne'
  have hA : a ^ (D / 2) ≠ 0 := (rpow_pos_of_pos ha _).ne'
  field_simp

end FormCMellinOrder
end QOU.Archimedean
