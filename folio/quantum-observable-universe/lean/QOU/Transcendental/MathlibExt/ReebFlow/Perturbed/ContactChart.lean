import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.DFormV

/-!
# Perturbed, step 4 of 9: `contact_chart`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 contact_chart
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

theorem contact_chart (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) {u : E}
    (hu : Tangent (Z * e, s * e) u) (h0 : K.α (Z * e, s * e) u = 0)
    (H : ∀ v, Tangent (Z * e, s * e) v → K.α (Z * e, s * e) v = 0 →
      dForm K.α (Z * e, s * e) u v = 0) : u = 0 := by
  obtain ⟨a, τ, σ, rfl⟩ := exists_coords he Z hs.ne' u
  rw [tangent_coords he] at hu
  rw [K.α_apply he hs h] at h0
  have hρ : 0 < K.ρ (e, Z) := by linarith [(K.ρ_mem (Z := Z) he).1]
  have hs0 := hs.ne'
  set d := a - τ * K.Y (e, Z) with hd
  set c : ℝ := -(conj Z * (I * d)).im / K.ρ (e, Z) with hc
  set b := I * d + c * K.Y (e, Z) with hb
  have ht : (conj Z * b).re + s * (-(conj Z * b).re / s) = 0 := by field_simp; ring
  have h1 := H _ ((tangent_coords (τ := c) he).2 ht) (by
    rw [K.α_apply he hs h, hb]
    have : c * K.ρ (e, Z) = -(conj Z * (I * d)).im := by rw [hc]; field_simp
    rw [ρ] at this
    simp only [mul_im, mul_re, add_re, add_im, conj_re, conj_im, ofReal_re, ofReal_im, I_re, I_im]
      at this ⊢
    linear_combination this)
  rw [K.dForm_α he hs h hu ht, ← hd, show b - c * K.Y (e, Z) = I * d by rw [hb]; ring] at h1
  have h2 : normSq d = 0 := by
    rw [normSq_apply]
    simp only [mul_im, mul_re, conj_re, conj_im, I_re, I_im] at h1
    linarith
  have h3 : a = τ * K.Y (e, Z) := sub_eq_zero.1 (normSq_eq_zero.1 h2)
  have h4 : τ * K.ρ (e, Z) = 0 := by
    rw [ρ]
    rw [h3] at h0
    simp only [mul_im, mul_re, conj_re, conj_im, ofReal_re, ofReal_im] at h0 ⊢
    linear_combination h0
  have h5 : τ = 0 := (mul_eq_zero.1 h4).resolve_right hρ.ne'
  rw [h5] at h3
  have h6 : a = 0 := by rw [h3]; simp
  rw [h6] at hu
  have h7 : σ = 0 := by
    have : s * σ = 0 := by simpa using hu
    exact (mul_eq_zero.1 this).resolve_left hs0
  rw [h5, h6, h7]; simp

end Sphere

end Perturbation

end MathlibExt.ReebSphere

end
