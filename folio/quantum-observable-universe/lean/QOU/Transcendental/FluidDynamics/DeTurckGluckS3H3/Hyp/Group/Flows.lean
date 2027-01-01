import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.Structure2

/-!
# Hyperbolic 3-space as a group: `flows`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

Archimedean step: T2 `flows`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

lemma flows : Flows flow where
  add a s t := by
    fin_cases a <;> refine H3.ext ?_ ?_ <;> simp [flow, mul_z, mul_t, exp_add] <;> apply Complex.ext <;> simp
  cont a := isOpenEmbedding_coords.isEmbedding.continuous_iff.2 (by
    have : (coords ∘ flow a) = fun s => (((if a = 0 then s else 0 : ℝ) : ℂ) + ((if a = 1 then s else 0 : ℝ) : ℂ) * Complex.I,
        if a = 2 then exp s else 1) := funext fun s => by
      refine Prod.ext (Complex.ext ?_ ?_) rfl <;> simp [coords, flow]
    rw [this]
    refine Continuous.prodMk ?_ ?_ <;> fin_cases a <;> simp <;> fun_prop)

end QOU.FluidDynamics.H3
