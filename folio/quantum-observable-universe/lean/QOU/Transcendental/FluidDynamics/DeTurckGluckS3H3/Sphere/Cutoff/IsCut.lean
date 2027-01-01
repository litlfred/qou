import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.AbsCutLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousCutDFlux
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.CutDShrink
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.CutDZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.CutOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.CutZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.DerivStNonneg
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.HasFlowCutN
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.IntegrableOfContinuous
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.IntegralCutDFlux

/-!
# Cutoff functions at the identity of the 3-sphere: `isCut`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `isCut`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- **The cutoff functions.** -/
theorem isCut : Cut flow vol (fun a z => -im z a) flux cut cutD where
  flow := hasFlow_cut_n
  zero := cut_zero
  zero' := cutD_zero
  bound := abs_cut_le
  one _ := cut_one
  nonneg n z := by
    by_cases hz : z = 1
    · subst hz; rw [(cutD_zero n).self_of_nhds, zero_mul]
    · have h1 := one_le_J hz
      have h2 := neg_one_le_re z
      have h3 := deriv_st_nonneg (arg n z)
      have : cutD n z * flux z = ((n : ℝ) + 1) * deriv smoothTransition (arg n z) * (1 / (4 * π ^ 2) * (kJ (re z) + re z)) := by
        rw [cutD, flux]; ring
      rw [this]
      have : 0 ≤ kJ (re z) + re z := by linarith
      positivity
  int n := integrable_of_continuous (continuous_cutD_flux n)
  lim := by
    have h : Tendsto (fun n => ∫ z, cut n z ∂vol) atTop (𝓝 (∫ _z : S3, (1 : ℝ) ∂vol)) :=
      tendsto_integral_of_dominated_convergence (fun _ => 1) (fun n => (hasFlow_cut_n n).cont.aestronglyMeasurable)
        (integrable_const _) (fun n => Eventually.of_forall fun z => abs_cut_le n z)
        ((ae_ne 1).mono fun z hz => tendsto_const_nhds.congr' ((cut_one hz).mono fun n hn => hn.symm))
    have hv : ∫ _z : S3, (1 : ℝ) ∂vol = 2 * π ^ 2 := by
      rw [integral_const, smul_eq_mul, mul_one, Measure.real, vol_univ, ENNReal.toReal_ofReal (by positivity)]
    rw [hv] at h
    simp only [integral_cutD_flux]
    have := h.const_mul (1 / (2 * π ^ 2))
    rwa [one_div_mul_cancel (by positivity)] at this
  shrink _ hU := cutD_shrink hU
  crit a z h := by
    by_cases hz : z = 1
    · subst hz; fin_cases a <;> simp [im, one_v]
    · have h1 := one_le_J hz
      have h2 := neg_one_le_re z
      have h3 : kJ (re z) + re z = 0 := by
        rw [flux] at h
        exact (mul_eq_zero.1 h).resolve_left (by have := pi_pos; simp)
      have h4 := re_im z
      have h5 : re z = -1 := by linarith
      rw [h5] at h4
      rw [neg_eq_zero]
      fin_cases a <;> simp <;> nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]

end QOU.FluidDynamics.S3
