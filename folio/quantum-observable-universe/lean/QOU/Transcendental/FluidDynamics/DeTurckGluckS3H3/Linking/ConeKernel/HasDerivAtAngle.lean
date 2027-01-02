import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.Defs

/-!
# The kernels of the linking integrals as integrals over a segment: `hasDerivAt_angle`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `hasDerivAt_angle`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

section Angle

variable {c s : ℝ} (hs : 0 < s) (hcs : c ^ 2 + s ^ 2 = 1)

include hs hcs

lemma hasDerivAt_angle {ρ : ℝ} (hρ : ρ < 1) : HasDerivAt (fun ρ => arctan ((ρ - (1 - ρ) * c) / ((1 - ρ) * s)))
    (s / (ρ ^ 2 + (1 - ρ) ^ 2 - 2 * ρ * (1 - ρ) * c)) ρ := by
  have h1 : (1 - ρ) ≠ 0 := (sub_pos.2 hρ).ne'
  have h2 := (hasDerivAt_id ρ).const_sub 1
  have h3 := ((hasDerivAt_id ρ).sub (h2.mul_const c)).div (h2.mul_const s) (mul_ne_zero h1 hs.ne')
  refine h3.arctan.congr_deriv ?_
  have h4 := (quad_pos hs hcs ρ).ne'
  rw [quad_eq hcs] at h4 ⊢
  have h5 : 1 + ((ρ - (1 - ρ) * c) / ((1 - ρ) * s)) ^ 2 = ((ρ - (1 - ρ) * c) ^ 2 + ((1 - ρ) * s) ^ 2) / ((1 - ρ) * s) ^ 2 := by
    rw [div_pow, add_comm, add_div, div_self (pow_ne_zero 2 (mul_ne_zero h1 hs.ne'))]
  simp only [id, Pi.sub_apply, Pi.div_apply]
  rw [h5]
  field_simp
  ring

end Angle

end QOU.FluidDynamics.S3
