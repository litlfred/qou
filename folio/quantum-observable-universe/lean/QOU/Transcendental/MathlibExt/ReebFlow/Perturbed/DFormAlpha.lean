import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM

/-!
# Perturbed, step 2 of 9: `dForm_α`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 dForm_α
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

section Sphere

variable {e Z : ℂ} {s : ℝ}

/-- **The exterior derivative of the perturbed form**, in the coordinates of the chart. -/
theorem dForm_α (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) {a b : ℂ} {τ σ τ' σ' : ℝ}
    (hu : (conj Z * a).re + s * σ = 0) (hv : (conj Z * b).re + s * σ' = 0) :
    dForm K.α (Z * e, s * e) ((a + I * Z * τ) * e, (σ + I * s * τ) * e)
      ((b + I * Z * τ') * e, (σ' + I * s * τ') * e) =
      2 * (conj (a - τ * K.Y (e, Z)) * (b - τ' * K.Y (e, Z))).im := by
  have hm : HasFDerivAt K.m (fderiv ℝ K.m (Z * e, s * e)) (Z * e, s * e) :=
    (K.contDiff_m.differentiable (by simp)).differentiableAt.hasFDerivAt
  have key := std_coords (τ := τ) (τ' := τ') he hu hv
  rw [α, dForm_form hm, K.fderiv_m he hs h, K.fderiv_m he hs h, K.m_apply he hs h, K.fderiv_eq,
    K.fderiv_eq]
  have e1 : ∀ σ τ : ℝ, (conj ((s : ℂ) * e) * ((σ + I * s * τ) * e)).im = s ^ 2 * τ := fun σ τ => by
    rw [conj_mul_unit he]
    simp only [mul_re, mul_im, add_re, add_im, conj_re, conj_im, ofReal_re, ofReal_im, I_re, I_im]
    ring
  have e2 : (conj ((σ + I * s * τ) * e) * ((σ' + I * s * τ') * e)).im = s * (σ * τ' - σ' * τ) := by
    rw [conj_mul_unit he]
    simp only [mul_re, mul_im, add_re, add_im, conj_re, conj_im, ofReal_re, ofReal_im, I_re, I_im]
    ring
  simp only [e1]
  rw [← mul_add, key, e2]
  have hs0 := hs.ne'
  field_simp
  simp only [mul_im, mul_re, sub_re, sub_im, conj_re, conj_im, ofReal_re, ofReal_im]
  ring

end Sphere

end Perturbation

end MathlibExt.ReebSphere

end
