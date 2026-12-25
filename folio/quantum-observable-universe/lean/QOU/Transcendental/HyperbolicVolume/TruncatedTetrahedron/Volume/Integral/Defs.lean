import QOU.Core.HyperbolicVolume.TruncatedRel
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Reflect

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles: definitions

Definitions for `Integral.lean`.
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

/-- `f` is integrable with integral `a`. -/
def HasInt (f : H3 → ℝ) (a : ℝ) : Prop := Integrable f H3.vol ∧ ∫ p, f p ∂H3.vol = a

end QOU.HyperbolicVolume.TruncatedTetrahedron
