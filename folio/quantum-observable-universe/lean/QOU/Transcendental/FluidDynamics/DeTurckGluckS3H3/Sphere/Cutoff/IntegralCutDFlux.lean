import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousCutDFlux
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousImApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousOnKP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousOnKPPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousOnKQ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.CutDZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.CutZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.HasFlowCutN
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.IntegrableOfContinuous

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Cutoff functions at the identity of the 3-sphere: `integral_cutD_flux`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `integral_cutD_flux`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

/-- The integral of the flux. -/
lemma integral_cutD_flux (n : ℕ) : ∫ z, cutD n z * flux z ∂vol = 1 / (2 * π ^ 2) * ∫ z, cut n z ∂vol := by
  let F : Fin 3 → S3 → ℝ := fun a z => kQ (re z) * im z a
  let F' : Fin 3 → S3 → ℝ := fun a z => (2 * kP (re z) + re z * kP' (re z)) * -im z a * im z a + kQ (re z) * im' a z a
  have cF : ∀ a, ContinuousOn (F a) {1}ᶜ := fun a => continuousOn_kQ.mul (continuous_im_apply a).continuousOn
  have cF' : ∀ a, ContinuousOn (F' a) {1}ᶜ := fun a => by
    have h1 := (continuous_im_apply a).continuousOn (s := {1}ᶜ)
    have h2 : Continuous fun z => im' a z a := by
      have := continuous_im_apply 0; have := continuous_im_apply 1; have := continuous_im_apply 2; have := continuous_re
      simp only [im', PiLp.add_apply, PiLp.smul_apply, cross_eq]
      fin_cases a <;> simp <;> fun_prop
    exact ((((continuousOn_const.mul continuousOn_kP).add (continuous_re.continuousOn.mul continuousOn_kP')).mul h1.neg).mul h1).add
      (continuousOn_kQ.mul h2.continuousOn)
  have dF : ∀ a z, z ≠ 1 → HasDerivAt (fun s => F a (flow a s * z)) (F' a z) 0 := fun a z hz => by
    refine ((hasDerivAt_comp_re a (hasDerivAt_kQ (re_lt hz))).mul (hasDerivAt_coord' (hasDerivAt_im a z) a)).congr_deriv ?_
    simp only [flow_zero, F']
  have h := fun a => hasFlow_cut flows a (hasFlow_cut_n n) (cut_zero n) (cutD_zero n) (cF a) (cF' a) (dF a)
  have h0 := fun a => integral_flow (μ := vol) ⟨fun _ => flows.add a, fun _ => flows.cont a⟩ (h a) (HasCompactSupport.of_compactSpace _) ()
  have h1 : ∑ a, ∫ z, (cut n z • F' a z + (cutD n z * -im z a) • F a z) ∂vol = 0 := Finset.sum_eq_zero fun a _ => h0 a
  rw [← integral_finset_sum _ fun a _ => integrable_of_continuous ((h a).cont' ())] at h1
  have e : ∀ z, ∑ a, (cut n z • F' a z + (cutD n z * -im z a) • F a z) = -2 * cut n z + 4 * π ^ 2 * (cutD n z * flux z) := fun z => by
    by_cases hz : z = 1
    · subst hz
      simp [(cut_zero n).self_of_nhds, (cutD_zero n).self_of_nhds]
    · have r1 := rel_p hz
      have r2 := rel_p' hz
      have r3 := re_im z
      have e1 : ∑ a, F' a z = -2 := by
        simp only [F', Fin.sum_univ_three, im', kQ, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply]
        generalize kP' (re z) = p' at *
        generalize kP (re z) = p at *
        generalize kJ (re z) = j at *
        generalize re z = c at *
        generalize im z = Z at *
        simp
        grind
      have e2 : ∑ a, im z a * F a z = kJ (re z) + re z := by
        rw [← Q_mul hz, norm_im_sq, ← r3, Fin.sum_univ_three]; simp only [F]; ring
      have e3 : 4 * π ^ 2 * flux z = -(kJ (re z) + re z) := by rw [flux]; field_simp
      have e4 : ∑ a, (cut n z • F' a z + (cutD n z * -im z a) • F a z) = cut n z * ∑ a, F' a z - cutD n z * ∑ a, im z a * F a z := by
        simp only [Fin.sum_univ_three, smul_eq_mul]; ring
      rw [e4, e1, e2]; linear_combination cutD n z * -e3
  simp only [e] at h1
  rw [integral_add ((integrable_of_continuous (hasFlow_cut_n n).cont).const_mul _)
    ((integrable_of_continuous (continuous_cutD_flux n)).const_mul _), integral_const_mul, integral_const_mul] at h1
  have hp := pi_ne_zero
  field_simp
  linarith

end QOU.FluidDynamics.S3
