/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.AreaFormulaCount
import QOU.Transcendental.MathlibExt.LintegralToSphere
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import BraidKnotOctonion.AlternatingThree
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar


/-!
# The area formula for maps from the plane to the unit sphere

Let `u` be a map from a measurable set `U` of the plane into the unit sphere `S²` of Euclidean
`ℝ³`, differentiable on `U` with derivative `u'`. Then, for the surface measure `σ` on `S²`
(Mathlib's `Measure.toSphere` of volume, of total mass `4π`),

`∫⁻ v ∂σ, #(U ∩ u⁻¹ {v}) = ∫⁻ p in U, |det (u p, ∂₁u p, ∂₂u p)|`,

the determinant being the volume form of the standard basis applied to the three vectors

(`lintegral_toSphere_encard_eq_lintegral_abs_det`): integrating over the sphere the number of
points of `U` that `u` sends to each direction gives the integral of the Jacobian of `u`, the
triple product of `u` with its two partial derivatives. The same theorem bounds the surface measure of the set of directions that `u` reaches by that integral, so a map whose Jacobian vanishes almost everywhere on `U` (for instance on a null set `U`) reaches only a null set of directions. For the Gauss map of a pair of points on a
closed curve this is the step from the average number of crossings of a projection to an integral
over the torus.

The proof is the cone over `u`: the map `G (r, p) = r • u p` on `(0, 1) × U` has Jacobian
`r² · det (u, ∂₁u, ∂₂u)` and sends `(r, p)` to the point at distance `r` in direction `u p`, so the
number of its preimages of `y` in the unit ball is the number of preimages of `y / ‖y‖` under `u`.
The area formula with multiplicity (`lintegral_encard_preimage_eq_lintegral_abs_det_fderiv`) turns
the ball integral of that count into the integral of the Jacobian, Fubini splits off
`∫₀¹ r² dr = 1/3`, and the sphere integral of a function constant along rays is `3` times its ball
integral (`lintegral_toSphere_eq_mul_lintegral_ball`).

Archimedean step: T3 lintegral_toSphere_encard_eq_lintegral_abs_det

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace MathlibExt

open MeasureTheory Set Metric
open scoped ENNReal

/-- **The area formula for a map from the plane to the unit sphere.** -/
theorem lintegral_toSphere_encard_eq_lintegral_abs_det
    {U : Set (ℝ × ℝ)} (hU : MeasurableSet U) {u : ℝ × ℝ → EuclideanSpace ℝ (Fin 3)}
    {u' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] EuclideanSpace ℝ (Fin 3))}
    (hu : ∀ p ∈ U, HasFDerivWithinAt u (u' p) U p) (hn : ∀ p ∈ U, ‖u p‖ = 1) :
    ∫⁻ v, ((U ∩ u ⁻¹' {(v : EuclideanSpace ℝ (Fin 3))}).encard : ℝ≥0∞)
        ∂(volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere =
      ∫⁻ p in U, ENNReal.ofReal
        |(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![u p, u' p (1, 0), u' p (0, 1)]| ∧
    (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
        {v | (v : EuclideanSpace ℝ (Fin 3)) ∈ u '' U} ≤
      ∫⁻ p in U, ENNReal.ofReal
        |(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![u p, u' p (1, 0), u' p (0, 1)]| := by
  -- coordinates `x ↦ (x₀, (x₁, x₂))`, a volume-preserving measurable equivalence
  let Φ : EuclideanSpace ℝ (Fin 3) ≃ᵐ ℝ × (ℝ × ℝ) :=
    (EuclideanSpace.measurableEquiv (Fin 3)).trans
      ((MeasurableEquiv.piFinSuccAbove (fun _ => ℝ) 0).trans
        (MeasurableEquiv.prodCongr (MeasurableEquiv.refl ℝ) MeasurableEquiv.finTwoArrow))
  have hΦ : MeasurePreserving Φ := by
    have h1 := volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 0
    have h2 := (MeasurePreserving.id (volume : Measure ℝ)).prod (volume_preserving_finTwoArrow ℝ)
    exact (h2.comp h1).comp (EuclideanSpace.volume_preserving_measurableEquiv (Fin 3))
  have hΦx : ∀ x, Φ x = (x 0, (x 1, x 2)) := fun _ => rfl
  let pr : ∀ i : Fin 3, EuclideanSpace ℝ (Fin 3) →L[ℝ] ℝ := fun i =>
    PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin 3 => ℝ) i
  let π : EuclideanSpace ℝ (Fin 3) →L[ℝ] ℝ × ℝ := (pr 1).prod (pr 2)
  have hπ : ∀ x, π x = (x 1, x 2) := fun _ => rfl
  -- the cone over `u`
  let W : Set (EuclideanSpace ℝ (Fin 3)) := Φ ⁻¹' (Ioo 0 1 ×ˢ U)
  have hW : MeasurableSet W := Φ.measurable (measurableSet_Ioo.prod hU)
  have hmemW : ∀ x, x ∈ W ↔ x 0 ∈ Ioo 0 1 ∧ π x ∈ U := fun x => by
    simp only [W, mem_preimage, hΦx, mem_prod, hπ]
  let G : EuclideanSpace ℝ (Fin 3) → EuclideanSpace ℝ (Fin 3) := fun x => x 0 • u (π x)
  let G' : EuclideanSpace ℝ (Fin 3) → (EuclideanSpace ℝ (Fin 3) →L[ℝ] EuclideanSpace ℝ (Fin 3)) :=
    fun x => x 0 • (u' (π x)).comp π + (pr 0).smulRight (u (π x))
  have hG : ∀ x ∈ W, HasFDerivWithinAt G (G' x) W x := fun x hx => by
    have h1 : HasFDerivWithinAt (fun y => u (π y)) ((u' (π x)).comp π) W x :=
      (hu _ ((hmemW x).mp hx).2).comp x π.hasFDerivWithinAt fun y hy => ((hmemW y).mp hy).2
    exact (pr 0).hasFDerivWithinAt.smul h1
  have hdet : ∀ x, (G' x).det = x 0 ^ 2 *
      (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![u (π x), u' (π x) (1, 0), u' (π x) (0, 1)] := fun x => by
    have h := (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det_comp (G' x : _ →ₗ[ℝ] _)
      (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis
    rw [Module.Basis.det_self, mul_one] at h
    have e : (⇑(G' x : _ →ₗ[ℝ] _) ∘ ⇑(EuclideanSpace.basisFun (Fin 3) ℝ).toBasis) =
        ![(1 : ℝ) • u (π x), x 0 • u' (π x) (1, 0), x 0 • u' (π x) (0, 1)] := by
      funext j
      fin_cases j <;> simp [G', hπ, pr, EuclideanSpace.single_apply, Prod.mk_zero_zero]
    rw [ContinuousLinearMap.det, ← h, e, QOU.MathlibExt.alternatingThree_smul]
    ring
  obtain ⟨hmeas, harea⟩ := lintegral_encard_preimage_eq_lintegral_abs_det_fderiv
    (volume : Measure (EuclideanSpace ℝ (Fin 3))) hW hG
  -- the number of preimages under the cone map
  let ψ : EuclideanSpace ℝ (Fin 3) → ℝ≥0∞ := fun y => ((U ∩ u ⁻¹' {‖y‖⁻¹ • y}).encard : ℝ≥0∞)
  have hcount : ∀ y, ((W ∩ G ⁻¹' {y}).encard : ℝ≥0∞) = (ball 0 1).indicator ψ y := fun y => by
    have key : ∀ x ∈ W ∩ G ⁻¹' {y}, x 0 = ‖y‖ ∧ u (π x) = ‖y‖⁻¹ • y := by
      rintro x ⟨hxW, hxy⟩
      obtain ⟨h0, hU'⟩ := (hmemW x).mp hxW
      have hG : x 0 • u (π x) = y := hxy
      have hny : ‖y‖ = x 0 := by
        rw [← hG, norm_smul, hn _ hU', mul_one, Real.norm_of_nonneg h0.1.le]
      refine ⟨hny.symm, ?_⟩
      rw [hny, ← hG, smul_smul, inv_mul_cancel₀ h0.1.ne', one_smul]
    have hinj : InjOn π (W ∩ G ⁻¹' {y}) := by
      intro x hx x' hx' he
      ext i
      fin_cases i
      · exact (key x hx).1.trans (key x' hx').1.symm
      · exact congrArg Prod.fst he
      · exact congrArg Prod.snd he
    rw [← hinj.encard_image]
    by_cases hy : y ∈ ball (0 : EuclideanSpace ℝ (Fin 3)) 1
    · rw [indicator_of_mem hy]
      congr 2
      ext p
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨((hmemW x).mp hx.1).2, (key x hx).2⟩
      · rintro ⟨hp, hpu⟩
        have hpu' : u p = ‖y‖⁻¹ • y := hpu
        have hy0 : y ≠ 0 := by
          rintro rfl
          have := hn p hp
          rw [hpu', smul_zero, norm_zero] at this
          exact zero_ne_one this
        let x : EuclideanSpace ℝ (Fin 3) := WithLp.toLp 2 ![‖y‖, p.1, p.2]
        refine ⟨x, ⟨(hmemW x).mpr ⟨⟨norm_pos_iff.mpr hy0, mem_ball_zero_iff.mp hy⟩, hp⟩, ?_⟩, rfl⟩
        change ‖y‖ • u p = y
        rw [hpu', smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hy0), one_smul]
    · rw [indicator_of_notMem hy]
      have he : W ∩ G ⁻¹' {y} = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx => hy (by
        rw [mem_ball_zero_iff, ← (key x hx).1]
        exact ((hmemW x).mp hx.1).1.2)
      rw [he]
      simp
  have hhom : ∀ x ≠ 0, ψ (‖x‖⁻¹ • x) = ψ x := fun x hx => by
    have h1 : ‖‖x‖⁻¹ • x‖ = 1 := by
      rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]
    simp only [ψ, h1, inv_one, one_smul]
  have hcount' : (fun y => ((W ∩ G ⁻¹' {y}).encard : ℝ≥0∞)) = (ball 0 1).indicator ψ :=
    funext hcount
  rw [hcount'] at hmeas harea
  have hψ : AEMeasurable ψ ((volume : Measure (EuclideanSpace ℝ (Fin 3))).restrict (ball 0 1)) :=
    (aemeasurable_indicator_iff measurableSet_ball).mp hmeas
  have hsph := lintegral_toSphere_eq_mul_lintegral_ball
    (volume : Measure (EuclideanSpace ℝ (Fin 3))) ψ hψ hhom
  rw [lintegral_indicator measurableSet_ball] at harea
  -- the right-hand side by Fubini
  let D : ℝ × ℝ → ℝ := fun p => (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.det ![u p, u' p (1, 0), u' p (0, 1)]
  have hr : ∫⁻ r in Ioo (0 : ℝ) 1, ENNReal.ofReal (r ^ 2) = ENNReal.ofReal (1 / 3) := by
    rw [← ofReal_integral_eq_lintegral_ofReal
      ((continuous_pow 2).integrableOn_Icc.mono_set Ioo_subset_Icc_self)
      (Filter.Eventually.of_forall fun r => sq_nonneg r),
      ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le zero_le_one, integral_pow]
    norm_num
  have hrhs : ∫⁻ x in W, ENNReal.ofReal |(G' x).det| =
      ENNReal.ofReal (1 / 3) * ∫⁻ p in U, ENNReal.ofReal |D p| := by
    let g : ℝ × (ℝ × ℝ) → ℝ≥0∞ := fun b => ENNReal.ofReal (b.1 ^ 2) * ENNReal.ofReal |D b.2|
    have hpt : ∀ x, ENNReal.ofReal |(G' x).det| = g (Φ x) := fun x => by
      simp only [g, hdet, abs_mul, abs_sq, ENNReal.ofReal_mul (sq_nonneg _), hΦx, D, hπ]
    simp_rw [hpt]
    have hgΦ : AEMeasurable (fun x => g (Φ x)) (volume.restrict W) := by
      simp_rw [← hpt]
      exact (ENNReal.measurable_ofReal.comp (continuous_abs.measurable.comp
        ContinuousLinearMap.continuous_det.measurable)).comp_aemeasurable (aemeasurable_fderivWithin volume hW hG)
    have hg : AEMeasurable g (volume.restrict (Ioo 0 1 ×ˢ U)) := by
      rw [← (hΦ.restrict_preimage_emb Φ.measurableEmbedding _).map_eq]
      exact Φ.measurableEmbedding.aemeasurable_map_iff.mpr hgΦ
    rw [hΦ.setLIntegral_comp_preimage_emb Φ.measurableEmbedding g]
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict] at hg ⊢
    rw [lintegral_prod _ hg]
    simp only [g]
    simp_rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    rw [lintegral_mul_const _ (by fun_prop), hr]
  have h3 : (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) : ℝ≥0∞) * ENNReal.ofReal (1 / 3) = 1 := by
    rw [finrank_euclideanSpace_fin, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by norm_num)]
    norm_num
  have hsph' : ∫⁻ v, ψ v ∂(volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere =
      ∫⁻ v, ((U ∩ u ⁻¹' {(v : EuclideanSpace ℝ (Fin 3))}).encard : ℝ≥0∞)
        ∂(volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere := by
    refine lintegral_congr fun v => ?_
    simp only [ψ, norm_eq_of_mem_sphere v, inv_one, one_smul]
  refine ⟨by rw [← hsph', hsph, harea, hrhs, ← mul_assoc, h3, one_mul], ?_⟩
  -- the set of directions hit: its cone lies in the image of the cone map
  have himg := addHaar_image_le_lintegral_abs_det_fderiv
    (volume : Measure (EuclideanSpace ℝ (Fin 3))) hW hG
  rw [hrhs] at himg
  have hmp := (volume : Measure (EuclideanSpace ℝ (Fin 3))).measurePreserving_homeomorphUnitSphereProd
  have hν : (Measure.volumeIoiPow (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) - 1))
      (Iio ⟨1, mem_Ioi.mpr one_pos⟩) = ENNReal.ofReal (1 / 3) := by
    rw [Measure.volumeIoiPow_apply_Iio, finrank_euclideanSpace_fin]
    norm_num
  have hsub : (homeomorphUnitSphereProd (EuclideanSpace ℝ (Fin 3))) ⁻¹'
        ({v : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 | (v : EuclideanSpace ℝ (Fin 3)) ∈ u '' U} ×ˢ
          Iio (⟨1, mem_Ioi.mpr one_pos⟩ : Ioi (0 : ℝ))) ⊆
      ((↑) : ({0}ᶜ : Set (EuclideanSpace ℝ (Fin 3))) → EuclideanSpace ℝ (Fin 3)) ⁻¹' (G '' W) := by
    rintro x ⟨⟨p, hp, hpu⟩, hr⟩
    have hx : (x : EuclideanSpace ℝ (Fin 3)) ≠ 0 := x.2
    have hpu' : u p = ‖(x : EuclideanSpace ℝ (Fin 3))‖⁻¹ • (x : EuclideanSpace ℝ (Fin 3)) := hpu
    have hr' : ‖(x : EuclideanSpace ℝ (Fin 3))‖ < 1 := hr
    refine ⟨WithLp.toLp 2 ![‖(x : EuclideanSpace ℝ (Fin 3))‖, p.1, p.2],
      (hmemW _).mpr ⟨⟨norm_pos_iff.mpr hx, hr'⟩, hp⟩, ?_⟩
    change ‖(x : EuclideanSpace ℝ (Fin 3))‖ • u p = x
    rw [hpu', smul_inv_smul₀ (norm_ne_zero_iff.mpr hx)]
  have key : (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
        {v | (v : EuclideanSpace ℝ (Fin 3)) ∈ u '' U} * ENNReal.ofReal (1 / 3) ≤
      (∫⁻ p in U, ENNReal.ofReal |D p|) * ENNReal.ofReal (1 / 3) := by
    rw [← hν, ← Measure.prod_prod, ← hmp.map_eq,
      (Homeomorph.measurableEmbedding _).map_apply]
    refine (measure_mono hsub).trans ?_
    rw [(MeasurableEmbedding.subtype_coe (measurableSet_singleton _).compl).comap_apply,
      hν, mul_comm]
    exact (measure_mono (image_preimage_subset _ _)).trans himg
  exact (ENNReal.mul_le_mul_right (by norm_num) ENNReal.ofReal_ne_top).mp key

end MathlibExt
