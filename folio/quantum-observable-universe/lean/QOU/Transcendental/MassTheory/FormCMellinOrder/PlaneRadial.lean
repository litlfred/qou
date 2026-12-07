import QOU.Transcendental.MassTheory.FormCMellinOrder.MellinOrderUnique

/-!
# `FormCMellinOrder`, step 4 of 14: `plane_radial`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 plane_radial
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- The Euclidean norm on `ℝ²`, written out. -/
noncomputable def planeNorm (p : ℝ × ℝ) : ℝ := √(p.1 ^ 2 + p.2 ^ 2)

/-- **Radial reduction.** `∫_{ℝ²} g(|p|) dp = 2π ∫₀^∞ r g(r) dr`: the density of states of the
plane is `2π r dr`, linear in `|p|`. -/
theorem plane_radial (g : ℝ → ℝ) :
    ∫ p : ℝ × ℝ, g (planeNorm p) = 2 * π * ∫ r in Ioi (0 : ℝ), r * g r := by
  rw [← integral_comp_polarCoord_symm]
  have hcongr : ∫ p in polarCoord.target, p.1 • g (planeNorm (polarCoord.symm p)) =
      ∫ p in polarCoord.target, p.1 * g p.1 := by
    refine setIntegral_congr_fun polarCoord.open_target.measurableSet fun p hp => ?_
    have hp1 : 0 < p.1 := by
      rw [polarCoord_target] at hp
      exact hp.1
    simp only [polarCoord_symm_apply, smul_eq_mul, planeNorm]
    congr 2
    have h : (p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2 = p.1 ^ 2 := by
      have := Real.cos_sq_add_sin_sq p.2
      linear_combination p.1 ^ 2 * this
    rw [h, Real.sqrt_sq hp1.le]
  rw [hcongr, polarCoord_target]
  have := setIntegral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun r : ℝ => r * g r) (fun _ : ℝ => (1 : ℝ)) (Ioi (0 : ℝ)) (Ioo (-π) π)
  simp only [mul_one] at this
  rw [Measure.volume_eq_prod, this, setIntegral_const, smul_eq_mul, mul_one,
    Real.volume_real_Ioo_of_le (by linarith [pi_pos])]
  ring

end FormCMellinOrder
end QOU.Archimedean
