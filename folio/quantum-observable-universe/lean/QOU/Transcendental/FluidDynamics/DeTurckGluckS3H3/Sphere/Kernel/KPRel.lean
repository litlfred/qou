import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.HasDerivAtKJ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.HasDerivAtKP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.KPRelOpen

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `kP_rel`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `kP_rel`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

/-- **The first relation.** -/
lemma kP_rel {c : ℝ} (h0 : -1 ≤ c) (h1 : c < 1) : kP c * (1 - c ^ 2) = c * kJ c + 1 := by
  have hcl : closure (Ioo (-1 : ℝ) 1) = Icc (-1) 1 := closure_Ioo (by norm_num)
  have hc : ∀ x < 1, ContinuousAt (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1)) x := fun x hx =>
    ((hasDerivAt_kP hx).continuousAt.mul (by fun_prop)).sub ((continuousAt_id.mul (hasDerivAt_kJ hx).continuousAt).add continuousAt_const)
  rcases h0.eq_or_lt with rfl | h0
  · have hn : (𝓝[Ioo (-1 : ℝ) 1] (-1)).NeBot := mem_closure_iff_nhdsWithin_neBot.1 (by rw [hcl]; norm_num)
    have t1 := (hc (-1) h1).tendsto.mono_left (nhdsWithin_le_nhds (s := Ioo (-1 : ℝ) 1))
    have t2 : Tendsto (fun c => kP c * (1 - c ^ 2) - (c * kJ c + 1)) (𝓝[Ioo (-1 : ℝ) 1] (-1)) (𝓝 0) :=
      tendsto_const_nhds.congr' (eventually_of_mem self_mem_nhdsWithin fun x hx => (sub_eq_zero.2 (kP_rel_open hx.1 hx.2)).symm)
    exact sub_eq_zero.1 (tendsto_nhds_unique t1 t2)
  · exact kP_rel_open h0 h1

end QOU.FluidDynamics.S3
