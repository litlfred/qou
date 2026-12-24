import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.ContactChart

/-!
# Perturbed, step 5 of 9: `isContact`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 isContact
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

/-- **The perturbed form is a contact form on the sphere**: it is differentiable and nondegenerate. -/
theorem isContact : Differentiable ℝ K.α ∧ IsContact K.α := by
  refine ⟨(contDiff_form K.contDiff_m).differentiable (by simp), fun p hp => ?_⟩
  by_cases h : p.2 = 0
  · have h1 : normSq p.1 = 1 := by have := hp; simp only [sphere, mem_setOf_eq, h] at this; simpa using this
    refine ⟨⟨(I * p.1, 0), ?_, ?_⟩, fun u hu hu0 H => ?_⟩
    · simp only [Tangent, h]
      simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im, zero_re, zero_im, map_zero]
      ring
    · rw [K.α_zero h]
      rw [normSq_apply] at h1
      simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im]
      intro h2; linarith
    · rw [K.α_zero h] at hu0
      have ht := hu
      simp only [Tangent, h] at ht
      have := H (I * u.1, I * u.2) (by
        simp only [Tangent, h]
        simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im, zero_re, zero_im, map_zero] at hu0 ⊢
        linarith) (by
        rw [K.α_zero h]
        simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im, zero_re, zero_im, map_zero] at ht ⊢
        linarith)
      rw [K.dForm_zero h] at this
      have h2 : normSq u.1 + normSq u.2 = 0 := by
        rw [normSq_apply, normSq_apply]
        simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im] at this
        linarith
      have h3 := normSq_nonneg u.1
      have h4 := normSq_nonneg u.2
      exact Prod.ext (normSq_eq_zero.1 (by linarith)) (normSq_eq_zero.1 (by linarith))
  · obtain ⟨e, Z, s, he, hs, h1, rfl⟩ := exists_chart_sphere hp h
    refine ⟨⟨K.V (Z * e, s * e), ?_, ?_⟩, fun u hu hu0 H => K.contact_chart he hs h1 hu hu0 H⟩
    · rw [K.V_apply he hs h1, tangent_coords he]; exact K.tangent_V hs
    · rw [K.α_V he hs h1]; linarith [(K.ρ_mem (Z := Z) he).1]

end Perturbation

end MathlibExt.ReebSphere

end
