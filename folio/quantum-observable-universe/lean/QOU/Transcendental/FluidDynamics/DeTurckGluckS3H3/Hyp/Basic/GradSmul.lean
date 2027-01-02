import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.DConstSmul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `grad_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `grad_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma grad_smul {f : H3 → ℝ} (hf : CDiff 1 f) (r : ℝ) (y : H3) : grad (fun y => r • f y) y = r • grad f y := by
  simp only [grad, D_const_smul hf, Finset.smul_sum, smul_assoc]

end QOU.FluidDynamics.H3
