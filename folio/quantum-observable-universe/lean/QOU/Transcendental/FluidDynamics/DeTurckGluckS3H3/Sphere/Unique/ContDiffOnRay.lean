import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus.Defs
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `contDiffOn_ray`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `contDiffOn_ray`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma contDiffOn_ray (n : ℕ∞) : ContDiffOn ℝ n (fun x => (ray x).v) {0}ᶜ := by
  have : ContDiffOn ℝ n (fun x : E4 => ‖x‖⁻¹ • x) {0}ᶜ := fun x hx =>
    (((contDiffAt_norm ℝ hx).inv (norm_ne_zero_iff.2 hx)).smul contDiffAt_id).contDiffWithinAt
  exact this.congr fun x hx => by rw [ray, dif_neg (show ¬x = 0 from hx)]

end QOU.FluidDynamics.S3
