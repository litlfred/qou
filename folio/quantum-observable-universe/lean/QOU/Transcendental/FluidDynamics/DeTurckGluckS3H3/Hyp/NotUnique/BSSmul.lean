import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `BS_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `BS_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma BS_smul (r : ℝ) (V : H3 → T3) : BS (r • V) = r • BS V := by
  funext y
  rw [Pi.smul_apply, BS_eq, BS_eq]
  beta_reduce
  simp only [conv, Pi.smul_apply, map_smul, integral_smul]
  rw [smul_comm]

end QOU.FluidDynamics.H3
