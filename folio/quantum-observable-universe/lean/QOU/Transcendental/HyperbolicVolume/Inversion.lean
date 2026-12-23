import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- Euclidean 3-space. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- `ℂ × ℝ` as Euclidean 3-space: `(z, t) ↦ (Re z, Im z, t)`. -/
noncomputable def toE3L : (ℂ × ℝ) ≃ₗ[ℝ] E3 where
  toFun p := WithLp.toLp 2 ![p.1.re, p.1.im, p.2]
  invFun x := (⟨x 0, x 1⟩, x 2)
  map_add' p q := by ext i; fin_cases i <;> simp
  map_smul' c p := by ext i; fin_cases i <;> simp
  left_inv p := by simp
  right_inv x := by ext i; fin_cases i <;> simp

/-- The same map as a continuous linear equivalence. -/
noncomputable def toE3 : (ℂ × ℝ) ≃L[ℝ] E3 := toE3L.toContinuousLinearEquiv

@[simp] theorem toE3_apply (p : ℂ × ℝ) : toE3 p = WithLp.toLp 2 ![p.1.re, p.1.im, p.2] := rfl

theorem norm_toE3_sq (p : ℂ × ℝ) : ‖toE3 p‖ ^ 2 = ‖p.1‖ ^ 2 + p.2 ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity), Fin.sum_univ_three]
  simp [Complex.sq_norm, Complex.normSq_apply]; ring

/-- The inversion in the unit sphere about `0`: the Poincaré extension of `w ↦ 1/w̄`. -/
noncomputable def inv3 (p : ℂ × ℝ) : ℂ × ℝ :=
  ((‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹ • p.1, (‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹ * p.2)

theorem inv3_eq (p : ℂ × ℝ) :
    inv3 p = toE3.symm (EuclideanGeometry.inversion 0 1 (toE3 p)) := by
  apply toE3.injective
  rw [ContinuousLinearEquiv.apply_symm_apply, EuclideanGeometry.inversion, dist_zero_right,
    div_pow, one_pow, norm_toE3_sq]
  simp only [vsub_eq_sub, sub_zero, vadd_eq_add, add_zero]
  ext i; fin_cases i <;>
    simp only [inv3, toE3_apply, Complex.real_smul, Complex.re_ofReal_mul, Complex.im_ofReal_mul] <;>
    simp

/-- The derivative of the inversion, in Euclidean coordinates. -/
noncomputable def invD (p : ℂ × ℝ) : E3 →L[ℝ] E3 :=
  (1 / dist (toE3 p) 0) ^ 2 • ((ℝ ∙ (toE3 p - 0))ᗮ.reflection : E3 →L[ℝ] E3)

theorem hasFDerivAt_inv3 {p : ℂ × ℝ} (hp : p ≠ 0) :
    HasFDerivAt inv3 ((toE3.symm : E3 →L[ℝ] ℂ × ℝ) ∘L invD p ∘L (toE3 : ℂ × ℝ →L[ℝ] E3)) p := by
  have hx : toE3 p ≠ 0 := fun h => hp (toE3.injective (by rw [h, map_zero]))
  have e : inv3 = fun q => toE3.symm (EuclideanGeometry.inversion 0 1 (toE3 q)) := funext inv3_eq
  rw [e]
  exact toE3.symm.hasFDerivAt.comp p
    ((EuclideanGeometry.hasFDerivAt_inversion (c := (0 : E3)) (R := 1) hx).comp p
      toE3.hasFDerivAt)

theorem det_inv3 {p : ℂ × ℝ} (hp : p ≠ 0) :
    ((toE3.symm : E3 →L[ℝ] ℂ × ℝ) ∘L invD p ∘L (toE3 : ℂ × ℝ →L[ℝ] E3)).det
      = -((‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹) ^ 3 := by
  have hx : toE3 p ≠ 0 := fun h => hp (toE3.injective (by rw [h, map_zero]))
  have hconj : (((toE3.symm : E3 →L[ℝ] ℂ × ℝ) ∘L invD p ∘L (toE3 : ℂ × ℝ →L[ℝ] E3) :
      (ℂ × ℝ) →L[ℝ] (ℂ × ℝ)) : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) =
      (toE3.symm.toLinearEquiv : E3 →ₗ[ℝ] ℂ × ℝ) ∘ₗ (invD p : E3 →ₗ[ℝ] E3) ∘ₗ
        (toE3.symm.toLinearEquiv.symm : (ℂ × ℝ) →ₗ[ℝ] E3) := by
    ext q <;> rfl
  rw [ContinuousLinearMap.det, hconj, LinearMap.det_conj, invD, ContinuousLinearMap.coe_smul,
    LinearMap.det_smul]
  have hr : LinearMap.det (((ℝ ∙ (toE3 p - 0))ᗮ.reflection : E3 →L[ℝ] E3) : E3 →ₗ[ℝ] E3) = -1 := by
    have h1 : Module.finrank ℝ ((ℝ ∙ (toE3 p - 0))ᗮᗮ) = 1 := by
      rw [Submodule.orthogonal_orthogonal, finrank_span_singleton (by rw [sub_zero]; exact hx)]
    have := Submodule.det_reflection (K := (ℝ ∙ (toE3 p - 0))ᗮ)
    rw [h1, pow_one] at this
    exact this
  rw [hr, finrank_euclideanSpace_fin, dist_zero_right, div_pow, one_pow, norm_toE3_sq]
  ring

open QOU.FluidDynamics in
/-- The inversion as a map of `H³`. -/
noncomputable def invH (p : H3) : H3 :=
  ⟨(‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ • p.z, (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ * p.t,
    mul_pos (inv_pos.2 (by nlinarith [p.pos, sq_nonneg ‖p.z‖])) p.pos⟩

open QOU.FluidDynamics in
theorem coords_invH (p : H3) : H3.coords (invH p) = inv3 (H3.coords p) := rfl

theorem rho_inv3 (p : ℂ × ℝ) (hp : 0 < p.2) :
    ‖(inv3 p).1‖ ^ 2 + (inv3 p).2 ^ 2 = (‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹ := by
  have hr : 0 < ‖p.1‖ ^ 2 + p.2 ^ 2 := by nlinarith [sq_nonneg ‖p.1‖]
  simp only [inv3, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hr), mul_pow]
  field_simp

theorem inv3_inv3 (p : ℂ × ℝ) (hp : 0 < p.2) : inv3 (inv3 p) = p := by
  have hr : 0 < ‖p.1‖ ^ 2 + p.2 ^ 2 := by nlinarith [sq_nonneg ‖p.1‖]
  have h := rho_inv3 p hp
  ext
  · show (‖(inv3 p).1‖ ^ 2 + (inv3 p).2 ^ 2)⁻¹ • (inv3 p).1 = p.1
    rw [h, inv_inv, inv3, smul_smul, mul_inv_cancel₀ hr.ne', one_smul]
  · show (‖(inv3 p).1‖ ^ 2 + (inv3 p).2 ^ 2)⁻¹ * (inv3 p).2 = p.2
    rw [h, inv_inv, inv3, ← mul_assoc, mul_inv_cancel₀ hr.ne', one_mul]

theorem measurable_inv3 : Measurable inv3 := by
  unfold inv3; fun_prop

open QOU.FluidDynamics in
/-- **The inversion preserves hyperbolic volume.** -/
theorem vol_image_invH {S : Set H3} (hS : MeasurableSet S) : H3.vol (invH '' S) = H3.vol S := by
  set A := H3.coords '' S with hA
  have hAm : MeasurableSet A := H3.measurableEmbedding_coords.measurableSet_image.2 hS
  have hApos : ∀ x ∈ A, 0 < x.2 := by rintro _ ⟨q, _, rfl⟩; exact q.pos
  have hne : ∀ x ∈ A, x ≠ 0 := fun x hx h => by
    have := hApos x hx; rw [h] at this; simp at this
  have himg : H3.coords '' (invH '' S) = inv3 '' A := by
    rw [image_image, hA, image_image]; rfl
  have hB : inv3 '' A = inv3 ⁻¹' A ∩ {x | 0 < x.2} := by
    ext x; constructor
    · rintro ⟨y, hy, rfl⟩
      refine ⟨by rw [mem_preimage, inv3_inv3 y (hApos y hy)]; exact hy, ?_⟩
      show 0 < (‖y.1‖ ^ 2 + y.2 ^ 2)⁻¹ * y.2
      have := hApos y hy
      exact mul_pos (inv_pos.2 (by nlinarith [sq_nonneg ‖y.1‖])) this
    · rintro ⟨hx, hx2⟩
      exact ⟨inv3 x, hx, inv3_inv3 x hx2⟩
  have hBm : MeasurableSet (inv3 '' A) := by
    rw [hB]; exact (measurable_inv3 hAm).inter (measurableSet_lt measurable_const measurable_snd)
  have hinj : InjOn inv3 A := fun x hx y hy h => by
    rw [← inv3_inv3 x (hApos x hx), h, inv3_inv3 y (hApos y hy)]
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply, H3.measurableEmbedding_coords.comap_apply,
    himg, H3.coordVol, withDensity_apply _ hBm, withDensity_apply _ hAm,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul (volume.prod volume) hAm
      (fun x hx => (hasFDerivAt_inv3 (hne x hx)).hasFDerivWithinAt) hinj]
  refine setLIntegral_congr_fun hAm (fun x hx => ?_)
  have ht := hApos x hx
  have hr : 0 < ‖x.1‖ ^ 2 + x.2 ^ 2 := by nlinarith [sq_nonneg ‖x.1‖]
  rw [det_inv3 (hne x hx), ← ENNReal.ofReal_mul (abs_nonneg _)]
  congr 1
  rw [abs_neg, abs_of_pos (by positivity)]
  show ((‖x.1‖ ^ 2 + x.2 ^ 2)⁻¹) ^ 3 * ((((‖x.1‖ ^ 2 + x.2 ^ 2)⁻¹ * x.2)) ^ 3)⁻¹ = (x.2 ^ 3)⁻¹
  field_simp

end QOU.HyperbolicVolume
