import MathlibExt.ReebSpherePerturbed

/-!
# Perturbing the standard contact form near a Reeb circle

Step 1 of 9 of `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed`: one archimedean step per module.

Archimedean step: T3 fderiv_m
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

/-- The derivative of the coefficient, in the coordinates of the chart. -/
theorem fderiv_m (he : normSq e = 1) (hs : 0 < s) (h : normSq Z + s ^ 2 = 1) (a : ℂ) (τ σ : ℝ) :
    fderiv ℝ K.m (Z * e, s * e) ((a + I * Z * τ) * e, (σ + I * s * τ) * e) =
      (τ * fderiv ℝ K.κ (e, Z) (I * e, 0) + fderiv ℝ K.κ (e, Z) (0, a)) / s ^ 2 -
        2 * K.κ (e, Z) * σ / s ^ 3 := by
  set E' : ℝ → ℂ := fun t => cexp ((t * τ : ℝ) * I) * e with hE'
  have hE0 : E' 0 = e := by simp [hE']
  have hEn : ∀ t, normSq (E' t) = 1 := fun t => by
    rw [hE', normSq_mul, he, normSq_eq_norm_sq, norm_exp_ofReal_mul_I]; norm_num
  have dE : HasDerivAt E' (I * e * τ) 0 := by
    have h1 : HasDerivAt (fun t : ℝ => ((t * τ : ℝ) : ℂ) * I) (τ * I) 0 := by
      have : HasDerivAt (fun t : ℝ => t * τ) τ 0 := by simpa using (hasDerivAt_id (0 : ℝ)).mul_const τ
      exact (this.ofReal_comp).mul_const I
    have := (h1.cexp).mul_const e
    simp only [zero_mul, ofReal_zero, exp_zero, one_mul] at this
    convert this using 1; ring
  have dZ : HasDerivAt (fun t : ℝ => Z + t * a) a 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).ofReal_comp.mul_const a).const_add Z
  have dsR : HasDerivAt (fun t : ℝ => s + t * σ) σ 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const σ).const_add s
  have ds : HasDerivAt (fun t : ℝ => ((s + t * σ : ℝ) : ℂ)) σ 0 := dsR.ofReal_comp
  set γ : ℝ → E := fun t => ((Z + t * a) * E' t, ((s + t * σ : ℝ) : ℂ) * E' t) with hγ
  have hγ0 : γ 0 = (Z * e, s * e) := by simp [hγ, hE0]
  have dγ : HasDerivAt γ ((a + I * Z * τ) * e, (σ + I * s * τ) * e) 0 := by
    have := HasDerivAt.prodMk (dZ.mul dE) (ds.mul dE)
    simp only [hE0, ofReal_zero, zero_mul, add_zero] at this
    convert this using 1
    refine Prod.ext ?_ ?_ <;> simp only <;> ring
  have hm : HasFDerivAt K.m (fderiv ℝ K.m (γ 0)) (γ 0) :=
    (K.contDiff_m.differentiable (by simp)).differentiableAt.hasFDerivAt
  have d1 := hm.comp_hasDerivAt (0 : ℝ) dγ
  have hev : (K.m ∘ γ) =ᶠ[𝓝 0] fun t => K.κ (E' t, Z + t * a) / (s + t * σ) ^ 2 := by
    have c1 : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < s + t * σ :=
      dsR.continuousAt.eventually (lt_mem_nhds (by simpa using hs))
    have c2 := dγ.continuousAt.eventually (by rw [hγ0]; exact K.m_eventually he hs h)
    filter_upwards [c1, c2] with t h1 h2
    change K.m (γ t) = _
    rw [h2]
    simp only [hγ, chart_apply (hEn t) h1, normSq_mul_unit (hEn t)]
  have dEZ : HasDerivAt (fun t : ℝ => (E' t, Z + t * a)) (I * e * τ, a) 0 := HasDerivAt.prodMk dE dZ
  have hκ : HasFDerivAt K.κ (fderiv ℝ K.κ (E' 0, Z + ((0 : ℝ) : ℂ) * a)) (E' 0, Z + ((0 : ℝ) : ℂ) * a) :=
    (K.smooth.differentiable (by simp)).differentiableAt.hasFDerivAt
  have d2 := (HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (E' t, Z + t * a)) (0 : ℝ) hκ dEZ).div
    (dsR.pow 2) (by simpa using hs.ne')
  have := (d1.congr_of_eventuallyEq hev.symm).unique d2
  rw [hγ0] at this
  rw [this]
  simp only [Function.comp_apply, Pi.pow_apply, hE0, ofReal_zero, zero_mul, add_zero]
  have hv : ((I * e * τ, a) : ℂ × ℂ) = τ • (I * e, (0 : ℂ)) + ((0 : ℂ), a) := by
    ext <;> simp <;> ring
  rw [hv, map_add, map_smul, smul_eq_mul]
  field_simp
  push_cast
  ring

end Sphere

end Perturbation

end MathlibExt.ReebSphere

end
