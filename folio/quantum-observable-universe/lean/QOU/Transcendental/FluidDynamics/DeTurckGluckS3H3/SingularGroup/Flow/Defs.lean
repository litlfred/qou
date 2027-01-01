import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.MeasureTheory.Group.Integral

/-!
# Differentiation along left translations on a locally compact group: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7 (the integrations by parts; the reduction to one point by translation is ours).
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G]
variable {ι : Type*} {E F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

/-- One-parameter subgroups. -/
structure Flows (g : ι → ℝ → G) : Prop where
  add : ∀ a s t, g a (s + t) = g a s * g a t
  cont : ∀ a, Continuous (g a)

/-- `V` is continuous with the continuous derivative `V' a` along the flow of `g a`. -/
structure HasFlow (g : ι → ℝ → G) (V : G → E) (V' : ι → G → E) : Prop where
  cont : Continuous V
  cont' : ∀ a, Continuous (V' a)
  deriv : ∀ a x, HasDerivAt (fun s => V (g a s * x)) (V' a x) 0

end QOU.FluidDynamics.SingularGroup
