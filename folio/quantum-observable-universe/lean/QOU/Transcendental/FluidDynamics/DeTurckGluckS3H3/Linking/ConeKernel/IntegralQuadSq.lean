import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.HasDerivAtAngle
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.TendstoAngle
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.ArctanStart

/-!
# The kernels of the linking integrals as integrals over a segment: `integral_quad_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `integral_quad_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

/-- The integral of `ρ(1-ρ) / |ρ A - (1-ρ) B|⁴` for unit vectors at the angle `α`. -/
lemma integral_quad_sq {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    ∫ ρ in (0 : ℝ)..1, ρ * (1 - ρ) / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α) ^ 2 =
      (sin α + (π - α) * cos α) / (2 * sin α ^ 3) := by
  have hs := sin_pos_of_pos_of_lt_pi h0 h1
  have hcs := cos_sq_add_sin_sq α
  have hq := fun ρ => (quad_pos hs hcs ρ).ne'
  have hr : ∀ ρ : ℝ, HasDerivAt (fun ρ => (ρ * cos α - (1 - ρ)) * (1 - ρ) / (2 * sin α ^ 2 *
      (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α))) (ρ * (1 - ρ) / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α) ^ 2 -
        cos α / (2 * sin α ^ 3) * (sin α / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α))) ρ := fun ρ => by
    have i := hasDerivAt_id ρ
    have j := i.const_sub 1
    have k := ((i.mul_const (cos α)).sub j).mul j
    have q := (((i.pow 2).add (j.pow 2)).sub (((i.const_mul 2).mul j).mul_const (cos α))).const_mul (2 * sin α ^ 2)
    refine (k.div q (mul_ne_zero (by positivity) (hq ρ))).congr_deriv ?_
    have := hq ρ
    simp only [id, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.pow_apply]
    field_simp
    have e : cos α ^ 2 = 1 - sin α ^ 2 := by linarith
    ring_nf
    simp only [e]
    ring
  have hd := fun ρ (hρ : ρ < 1) => (hr ρ).add ((hasDerivAt_angle hs hcs hρ).const_mul (cos α / (2 * sin α ^ 3)))
  simp only [sub_add_cancel] at hd
  have h2 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (zero_lt_one' ℝ) (fun ρ hρ => hd ρ hρ.2)
    (ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop) fun ρ _ => pow_ne_zero 2 (hq ρ)))
    ((hd 0 zero_lt_one).continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
    (((hr 1).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).add ((tendsto_angle hs).const_mul _))
  rw [h2]
  simp only [Pi.add_apply]
  rw [arctan_start h0 h1]
  field_simp
  ring

end QOU.FluidDynamics.S3
