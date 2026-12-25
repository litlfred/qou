import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.PolarPtMem

/-!
# Small loops around a curve: structure

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

/-- The polar coordinates as a continuous map into the complement of `K`. -/
noncomputable def polarMap (q : t.Q) : (Kᶜ : Set E3) := ⟨t.polarPt q, t.polarPt_mem q⟩

/-- The rotation of the angle by `2 π n`. -/
noncomputable def deckShift (n : ℤ) (q : t.Q) : t.Q := ⟨(q.1.1, q.1.2.1, q.1.2.2 + n * (2 * π)), q.2.1, q.2.2.1, mem_univ _⟩

/-- The point on the circle of radius `ρ`. -/
noncomputable def pt (ρ : Ioo 0 t.r₀) (θ : ℝ) : t.Q := ⟨(0, ρ, θ), ⟨by linarith [t.κ_pos], t.κ_pos⟩, ρ.2, mem_univ _⟩

end Tube

end QOU.TripleLinking
