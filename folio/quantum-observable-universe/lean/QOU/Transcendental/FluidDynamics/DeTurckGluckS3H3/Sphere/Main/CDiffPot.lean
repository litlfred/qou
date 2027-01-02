import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main.PotFun

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly: `pot`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main`.

Archimedean step: T3 `pot`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {V : S3 → T3}

lemma CDiff.pot {n : ℕ∞} (h : CDiff n V) (hn : 1 ≤ n) : CDiff n (pot V) := by
  rw [pot_fun (h.mono hn)]
  exact (h.conv integrable_Q).clm (-(1 / (4 * π ^ 2)) • ContinuousLinearMap.id ℝ ℝ)

end S3

end QOU.FluidDynamics
