import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.DistanceDistribution
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# Local integrability of the kernels in hyperbolic space: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

instance : IsFiniteMeasureOnCompacts vol := ⟨fun {K} hK => by
  obtain ⟨R, hR0, hR⟩ := hK.isBounded.subset_ball_lt 0 1
  refine (measure_mono hR).trans_lt ?_
  rw [vol_ball 1 hR0]; exact ENNReal.ofReal_lt_top⟩

/-- `dhy` with values in the operators. -/
noncomputable def dhyL (x : H3) : T3 →L[ℝ] T3 := ∑ i, (EuclideanSpace.proj (𝕜 := ℝ) (i : Fin 3)).smulRight (dhy x (bas i))

/-- The kernel `ker` with values in the operators. -/
noncomputable def kerL (x : H3) : T3 →L[ℝ] T3 := kp (ch x) • (crossL (hy x)).comp (dhyL x)

/-- The kernel `v ↦ f(ch x) ⟨∇ch, v⟩`. -/
noncomputable def dotL (f : ℝ → ℝ) (x : H3) : T3 →L[ℝ] ℝ := f (ch x) • innerSL ℝ (gch x)

end QOU.FluidDynamics.H3
