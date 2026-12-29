import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.KernelBound
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-!
# A function on `ℝ³` as the integral of its gradient against `z / (4π|z|³)`

For `f` of class `C¹` with compact support on Euclidean `ℝ³`,
`f y = ∫ (4π)⁻¹ |z|⁻³ Df(y - z) z dz` (`integral_kernel_fderiv`).

Proof in polar coordinates `z = r ω`: the factor `r²` of the volume cancels the kernel up to
`(4π)⁻¹`, and what is left on each ray is `-d/dr f(y - r ω)`, whose integral over `(0, ∞)` is
`f y`. The unit sphere has area `4π`.

Archimedean step: T2 polar coordinates and the fundamental theorem of calculus on rays
-/

open MeasureTheory Filter Topology Set Real

namespace MathlibExt.AsymptoticLinking

/-- Euclidean `ℝ³`. -/
abbrev Eu3 := EuclideanSpace ℝ (Fin 3)

lemma finrank_eu3 : Module.finrank ℝ Eu3 = 3 := by simp

lemma area_sphere : (volume : Measure Eu3).toSphere.real univ = 4 * π := by
  rw [Measure.toSphere_real_apply_univ, finrank_eu3, Measure.real,
    InnerProductSpace.volume_ball_of_dim_odd (k := 1) (by simp)]
  simp [Nat.doubleFactorial]
  rw [ENNReal.toReal_ofReal (by positivity)]
  ring

/-- The kernel `(4π)⁻¹ |z|⁻²` is integrable on every ball about the origin. -/
lemma integrableOn_kernel (R : ℝ) :
    IntegrableOn (fun z : Eu3 => (4 * π)⁻¹ * ‖z‖⁻¹ ^ 2) (Metric.ball 0 R) := by
  rcases le_or_gt R 0 with hR | hR
  · rw [Metric.ball_eq_empty.2 hR]; exact integrableOn_empty
  have hm : Measurable fun z : Eu3 => (4 * π)⁻¹ * ‖z‖⁻¹ ^ 2 := by fun_prop
  refine ⟨hm.aestronglyMeasurable, ?_⟩
  rw [hasFiniteIntegral_iff_ofReal (Eventually.of_forall fun z => by positivity),
    QOU.FluidDynamics.DeTurckGluck.lintegral_ball_kernel hR]
  exact ENNReal.ofReal_lt_top

/-- Polar coordinates for a function that need not be radial. -/
lemma integral_polar {F : Eu3 → ℝ} (hF : Integrable F) :
    ∫ z, F z = ∫ ω : Metric.sphere (0 : Eu3) 1,
      (∫ r in Ioi (0 : ℝ), r ^ 2 * F (r • (ω : Eu3))) ∂(volume : Measure Eu3).toSphere := by
  have hmp := (volume : Measure Eu3).measurePreserving_homeomorphUnitSphereProd
  have hme := (homeomorphUnitSphereProd Eu3).measurableEmbedding
  rw [finrank_eu3] at hmp
  let Φ : Metric.sphere (0 : Eu3) 1 × Ioi (0 : ℝ) → ℝ := fun p => F (p.2.1 • (p.1 : Eu3))
  have hΦ : ∀ x : ({(0 : Eu3)}ᶜ : Set Eu3), Φ (homeomorphUnitSphereProd Eu3 x) = F x := by
    intro x
    have hx : ‖(x : Eu3)‖ ≠ 0 := norm_ne_zero_iff.2 x.2
    simp only [Φ, homeomorphUnitSphereProd_apply_snd_coe, homeomorphUnitSphereProd_apply_fst_coe]
    rw [smul_smul, mul_inv_cancel₀ hx, one_smul]
  have hint : Integrable Φ ((volume : Measure Eu3).toSphere.prod (Measure.volumeIoiPow 2)) := by
    rw [← hmp.integrable_comp_emb hme]
    have h1 : Integrable (fun x : ({(0 : Eu3)}ᶜ : Set Eu3) => F x)
        ((volume : Measure Eu3).comap (↑)) :=
      (integrableOn_iff_comap_subtypeVal (measurableSet_singleton _).compl).1 hF.integrableOn
    exact h1.congr (Eventually.of_forall fun x => (hΦ x).symm)
  calc ∫ z, F z = ∫ x : ({(0 : Eu3)}ᶜ : Set Eu3), F x ∂((volume : Measure Eu3).comap (↑)) := by
        rw [integral_subtype_comap (measurableSet_singleton _).compl, restrict_compl_singleton]
    _ = ∫ p, Φ p ∂((volume : Measure Eu3).toSphere.prod (Measure.volumeIoiPow 2)) := by
        rw [← hmp.integral_comp hme]
        exact integral_congr_ae (Eventually.of_forall fun x => (hΦ x).symm)
    _ = _ := by
        rw [integral_prod _ hint]
        refine integral_congr_ae (Eventually.of_forall fun ω => ?_)
        simp only [Measure.volumeIoiPow, ENNReal.ofReal]
        rw [integral_withDensity_eq_integral_smul
            ((measurable_subtype_coe.pow_const _).real_toNNReal),
          integral_subtype_comap measurableSet_Ioi
            fun a : ℝ => Real.toNNReal (a ^ 2) • F (a • (ω : Eu3))]
        refine setIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
        change (Real.toNNReal (r ^ 2) : ℝ) • F (r • (ω : Eu3)) = _
        rw [Real.coe_toNNReal _ (sq_nonneg r), smul_eq_mul]

variable {f : Eu3 → ℝ}

lemma integrable_kernel_fderiv (hf : ContDiff ℝ 1 f) (hs : HasCompactSupport f) (y : Eu3) :
    Integrable fun z : Eu3 => (4 * π)⁻¹ * ‖z‖⁻¹ ^ 3 * fderiv ℝ f (y - z) z := by
  have hdc : Continuous (fderiv ℝ f) := hf.continuous_fderiv (by simp)
  obtain ⟨C, hC⟩ := (hs.fderiv (𝕜 := ℝ)).exists_bound_of_continuous hdc
  obtain ⟨R, hR⟩ := (hs.fderiv (𝕜 := ℝ)).isCompact.isBounded.subset_ball y
  have hsupp : Function.support (fun z : Eu3 => (4 * π)⁻¹ * ‖z‖⁻¹ ^ 3 * fderiv ℝ f (y - z) z) ⊆
      Metric.ball 0 R := by
    intro z hz
    have h1 : y - z ∈ Metric.ball y R := hR (subset_tsupport _ fun h0 => hz (by simp [h0]))
    simpa [Metric.mem_ball, dist_eq_norm] using h1
  rw [← integrableOn_iff_integrable_of_support_subset hsupp]
  have hm : Measurable fun z : Eu3 => (4 * π)⁻¹ * ‖z‖⁻¹ ^ 3 * fderiv ℝ f (y - z) z := by
    have : Continuous fun z : Eu3 => fderiv ℝ f (y - z) z :=
      (hdc.comp (continuous_const.sub continuous_id)).clm_apply continuous_id
    exact (by fun_prop : Measurable fun z : Eu3 => (4 * π)⁻¹ * ‖z‖⁻¹ ^ 3).mul this.measurable
  refine ((integrableOn_kernel R).mul_const C).mono' hm.aestronglyMeasurable
    (Eventually.of_forall fun z => ?_)
  rw [norm_mul, Real.norm_of_nonneg (by positivity)]
  have h1 : ‖fderiv ℝ f (y - z) z‖ ≤ C * ‖z‖ :=
    (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr; exact hC _)
  refine (mul_le_mul_of_nonneg_left h1 (by positivity)).trans (le_of_eq ?_)
  rcases eq_or_ne z 0 with rfl | hz
  · simp
  · have : ‖z‖ ≠ 0 := norm_ne_zero_iff.2 hz
    field_simp

/-- **`f y = ∫ (4π)⁻¹ |z|⁻³ Df(y - z) z dz`** for `f` of class `C¹` with compact support. -/
theorem integral_kernel_fderiv (hf : ContDiff ℝ 1 f) (hs : HasCompactSupport f) (y : Eu3) :
    ∫ z : Eu3, (4 * π)⁻¹ * ‖z‖⁻¹ ^ 3 * fderiv ℝ f (y - z) z = f y := by
  rw [integral_polar (integrable_kernel_fderiv hf hs y)]
  have hray : ∀ ω : Metric.sphere (0 : Eu3) 1, (∫ r in Ioi (0 : ℝ), r ^ 2 *
      ((4 * π)⁻¹ * ‖r • (ω : Eu3)‖⁻¹ ^ 3 * fderiv ℝ f (y - r • (ω : Eu3)) (r • (ω : Eu3)))) =
      (4 * π)⁻¹ * f y := by
    intro ω
    have hω : ‖(ω : Eu3)‖ = 1 := by simpa using ω.2
    let h : ℝ → ℝ := fun r => f (y - r • (ω : Eu3))
    have hl : ContDiff ℝ 1 fun r : ℝ => y - r • (ω : Eu3) :=
      contDiff_const.sub (contDiff_id.smul contDiff_const)
    have hh : ContDiff ℝ 1 h := hf.comp hl
    have hhs : HasCompactSupport h := by
      refine hs.comp_isClosedEmbedding (g := fun r : ℝ => y - r • (ω : Eu3)) ?_
      refine (Isometry.isClosedEmbedding ?_)
      refine Isometry.of_dist_eq fun a b => ?_
      rw [dist_eq_norm, sub_sub_sub_cancel_left, ← sub_smul, norm_smul, hω, mul_one, ← dist_eq_norm,
        dist_comm]
    have hd : ∀ r, deriv h r = - fderiv ℝ f (y - r • (ω : Eu3)) ω := by
      intro r
      have h1 : HasDerivAt (fun r : ℝ => y - r • (ω : Eu3)) (-(ω : Eu3)) r := by
        simpa using ((hasDerivAt_id r).smul_const (ω : Eu3)).const_sub y
      have := ((hf.differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt r h1).deriv
      rw [map_neg] at this
      exact this
    have hint := hhs.integral_Ioi_deriv_eq hh 0
    have h0 : h 0 = f y := by simp [h]
    rw [h0] at hint
    rw [← neg_neg (f y), ← hint, ← integral_neg, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun r hr => ?_
    have hr0 : (0 : ℝ) < r := hr
    beta_reduce
    rw [hd, norm_smul, hω, mul_one, Real.norm_of_nonneg hr0.le, map_smul, smul_eq_mul, neg_neg]
    field_simp
  simp only [hray]
  rw [integral_const, area_sphere, smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ (by positivity),
    one_mul]

end MathlibExt.AsymptoticLinking
