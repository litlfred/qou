import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.IsContact

/-!
# Perturbed, step 6 of 9: `isReeb`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 isReeb
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

/-- **`R` is the Reeb field of the perturbed form**, and it is differentiable. -/
theorem isReeb : Differentiable ℝ K.R ∧ IsReeb K.α K.R := by
  refine ⟨K.contDiff_R.differentiable (by simp), fun p hp => ?_⟩
  have h0 := K.half_le_α_V hp
  refine ⟨K.tangent_R p, ?_, fun v hv => ?_⟩
  · rw [K.R_eq hp, map_smul, smul_eq_mul, inv_mul_cancel₀ (by linarith)]
  · rw [K.R_eq hp, dForm_smul]
    by_cases h : p.2 = 0
    · have := (cut_eventually_zero h).self_of_nhds
      have hV : K.V p = (I * p.1, 0) := by rw [V, this, zero_smul, add_zero, h, mul_zero]
      rw [K.dForm_zero h]
      simp only [hV, map_zero, zero_mul, zero_im]
      simp only [Tangent, h, map_zero, zero_mul, zero_re, add_zero] at hv
      simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im] at hv ⊢
      linear_combination (-2 * (K.α p (I * p.1, 0))⁻¹) * hv
    · obtain ⟨e, Z, s, he, hs, h1, rfl⟩ := exists_chart_sphere hp h
      rw [K.dForm_V he hs h1 hv, mul_zero]

end Perturbation

end MathlibExt.ReebSphere

end
