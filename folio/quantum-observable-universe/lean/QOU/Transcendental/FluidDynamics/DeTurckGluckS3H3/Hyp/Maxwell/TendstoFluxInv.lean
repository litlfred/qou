import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.HyOne
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.TendstoOfContinuous

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `tendsto_flux_inv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `tendsto_flux_inv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma tendsto_flux_inv : Tendsto (fun x => (flux x)⁻¹) (𝓝[≠] 1) (𝓝 0) := by
  have h := ((tendsto_of_continuous continuous_hy).norm).const_mul (4 * π)
  rw [hy_one, norm_zero, mul_zero] at h
  refine h.congr' (eventually_mem_nhdsWithin.mono fun x hx => ?_)
  beta_reduce
  rw [flux_eq hx, norm_hy, one_div, inv_inv]

end QOU.FluidDynamics.H3
