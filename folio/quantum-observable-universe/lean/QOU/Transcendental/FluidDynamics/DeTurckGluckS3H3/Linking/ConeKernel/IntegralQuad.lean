import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.HasDerivAtAngle
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.TendstoAngle
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.ArctanStart

/-!
# The kernels of the linking integrals as integrals over a segment: `integral_quad`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `integral_quad`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

/-- The integral of `1 / |ρ A - (1-ρ) B|²` for unit vectors at the angle `α`. -/
lemma integral_quad {α : ℝ} (h0 : 0 < α) (h1 : α < π) :
    ∫ ρ in (0 : ℝ)..1, (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * cos α)⁻¹ = (π - α) * (sin α)⁻¹ := by
  have hs := sin_pos_of_pos_of_lt_pi h0 h1
  have hcs := cos_sq_add_sin_sq α
  have hd := fun ρ (hρ : ρ < 1) => hasDerivAt_angle hs hcs hρ
  have hq := fun ρ => (quad_pos hs hcs ρ).ne'
  have h2 := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (zero_lt_one' ℝ) (fun ρ hρ => hd ρ hρ.2)
    (ContinuousOn.intervalIntegrable (continuousOn_const.div (by fun_prop) fun ρ _ => hq ρ))
    ((hd 0 zero_lt_one).continuousAt.tendsto.mono_left nhdsWithin_le_nhds) (tendsto_angle hs)
  rw [arctan_start h0 h1] at h2
  simp only [div_eq_mul_inv, intervalIntegral.integral_const_mul] at h2
  rw [eq_mul_inv_iff_mul_eq₀ hs.ne', mul_comm, h2]
  ring

end QOU.FluidDynamics.S3
