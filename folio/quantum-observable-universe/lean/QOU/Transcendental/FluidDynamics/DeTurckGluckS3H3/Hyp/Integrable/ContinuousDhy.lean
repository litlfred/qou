import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `continuous_dhy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `continuous_dhy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuous_dhy {U : H3 → T3} (hU : Continuous U) : Continuous fun x => dhy x (U x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_hy_apply 2; have h4 := continuous_t
  have u0 : Continuous fun x => U x 0 := (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 3)).continuous.comp hU
  have u1 : Continuous fun x => U x 1 := (EuclideanSpace.proj (𝕜 := ℝ) (1 : Fin 3)).continuous.comp hU
  have u2 : Continuous fun x => U x 2 := (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous.comp hU
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> first | exact u0.sub (h1.mul u2) | exact u1.sub (h2.mul u2) | exact (h4.mul (((h1.mul u0).add (h2.mul u1)).add u2)).sub (h3.mul u2))

end QOU.FluidDynamics.H3
