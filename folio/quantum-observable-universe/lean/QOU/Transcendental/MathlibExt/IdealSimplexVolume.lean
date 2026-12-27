import QOU.Transcendental.MathlibExt.IdealSimplexVolume.ContinuousOnCubeVolume

/-!
# The volume integral of a simplex in three dimensions

The volume of a hyperbolic simplex is an integral over the unit cube whose integrand depends only on the
ten values of the quadratic form and its polar form at the vertices. The integral converges, and is a
continuous function of these ten values, also when vertices are ideal, that is when the quadratic form
vanishes there.

Archimedean step: T3 `MathlibExt.IdealSimplex.cubeVolume_eq`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- For vertices inside, the volume is an iterated integral. -/
theorem cubeVolume_eq {m : Fin 10 → ℝ} (h : ∀ i, 0 < m i) :
    cubeVolume m = ∫ r in (0 : ℝ)..1, ∫ s in (0 : ℝ)..1, ∫ t in (0 : ℝ)..1, volKernel m (r, s, t) := by
  have hq : ∀ x ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, 0 < simplexQuad m x := by
    rintro ⟨r, s, t⟩ ⟨hr, hs, ht⟩
    obtain ⟨r0, r1⟩ : (0 : ℝ) ≤ r ∧ r ≤ 1 := hr
    obtain ⟨s0, s1⟩ : (0 : ℝ) ≤ s ∧ s ≤ 1 := hs
    obtain ⟨t0, t1⟩ : (0 : ℝ) ≤ t ∧ t ≤ 1 := ht
    exact simplexQuad_pos h r0 r1 s0 s1 t0 t1
  have hc : ContinuousOn (volKernel m) (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := by
    refine ContinuousOn.div (by fun_prop) ?_ fun x hx => pow_ne_zero 2 (hq x hx).ne'
    exact ((continuous_simplexQuad.comp (Continuous.prodMk_right m)).pow 2).continuousOn
  have hi : IntegrableOn (volKernel m) (Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1) :=
    (hc.integrableOn_compact (isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc))).mono_set
      (prod_mono Ioc_subset_Icc_self (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self))
  have hae : (openCube : Set (ℝ × ℝ × ℝ)) =ᵐ[volume] Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1 :=
    Measure.set_prod_ae_eq Ioo_ae_eq_Ioc (Measure.set_prod_ae_eq Ioo_ae_eq_Ioc Ioo_ae_eq_Ioc)
  rw [cubeVolume, setIntegral_congr_set hae, Measure.volume_eq_prod, setIntegral_prod _ hi,
    intervalIntegral.integral_of_le zero_le_one]
  refine setIntegral_congr_fun measurableSet_Ioc fun r hr => ?_
  have hi' : IntegrableOn (fun y : ℝ × ℝ => volKernel m (r, y)) (Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1) := by
    refine ContinuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc) ?_ |>.mono_set
      (prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
    exact hc.comp (by fun_prop) fun y hy => ⟨Ioc_subset_Icc_self hr, hy⟩
  change ∫ y in Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1, volKernel m (r, y) = _
  rw [Measure.volume_eq_prod, setIntegral_prod _ hi', intervalIntegral.integral_of_le zero_le_one]
  refine setIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
  exact (intervalIntegral.integral_of_le zero_le_one).symm

end MathlibExt.IdealSimplex
