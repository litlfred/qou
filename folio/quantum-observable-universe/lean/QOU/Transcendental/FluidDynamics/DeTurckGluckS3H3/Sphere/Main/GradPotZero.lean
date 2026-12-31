import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffPot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `grad_pot_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `grad_pot_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

lemma grad_pot_zero (h : ∀ x, div V x = 0) (y : S3) : grad (pot V) y = 0 := by
  have : pot V = fun _ => 0 := funext fun y => by simp [pot, h]
  rw [this]; simp [grad, D]

end S3

end QOU.FluidDynamics
