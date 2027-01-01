import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.CDiffBS
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `BS_grad`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `BS_grad`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

lemma BS_grad {f : S3 → ℝ} (hc : CDiff 1 V) (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (y : S3) : BS V y = 0 := by
  rw [BS_eq]; beta_reduce; rw [conv_grad h hV hc.continuous, smul_zero]

end S3

end QOU.FluidDynamics
