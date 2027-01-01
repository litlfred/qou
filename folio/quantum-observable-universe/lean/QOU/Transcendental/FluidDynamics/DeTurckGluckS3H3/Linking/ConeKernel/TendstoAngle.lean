import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.Defs

/-!
# The kernels of the linking integrals as integrals over a segment: `tendsto_angle`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `tendsto_angle`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

section Angle

variable {c s : ℝ} (hs : 0 < s) (hcs : c ^ 2 + s ^ 2 = 1)

include hs hcs

omit hcs in
lemma tendsto_angle : Tendsto (fun ρ => arctan ((ρ - (1 - ρ) * c) / ((1 - ρ) * s))) (𝓝[<] 1) (𝓝 (π / 2)) := by
  refine (tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atTop).comp ?_
  have h1 : Tendsto (fun ρ : ℝ => ρ - (1 - ρ) * c) (𝓝[<] 1) (𝓝 1) := by
    have : ContinuousAt (fun ρ : ℝ => ρ - (1 - ρ) * c) 1 := by fun_prop
    simpa using this.tendsto.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto (fun ρ : ℝ => (1 - ρ) * s) (𝓝[<] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun ρ : ℝ => (1 - ρ) * s) 1 := by fun_prop
      simpa using this.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with ρ hρ using mul_pos (sub_pos.2 hρ) hs
  simpa only [div_eq_mul_inv, Pi.inv_apply] using h1.pos_mul_atTop one_pos h2.inv_tendsto_nhdsGT_zero

end Angle

end QOU.FluidDynamics.S3
