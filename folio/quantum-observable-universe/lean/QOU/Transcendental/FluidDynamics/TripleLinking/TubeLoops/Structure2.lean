import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.ContinuousPolarMap
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.PolarMapDeckShift
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops.Structure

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

/-- The circle of radius `ρ` around the curve. -/
noncomputable def ringPath (ρ : Ioo 0 t.r₀) : Path (t.polarMap (t.pt ρ π)) (t.polarMap (t.pt ρ π)) where
  toFun s := t.polarMap (t.pt ρ (π + 2 * π * s))
  continuous_toFun := t.continuous_polarMap.comp (Continuous.subtype_mk (by fun_prop) _)
  source' := by simp
  target' := by
    have : t.pt ρ (π + 2 * π * (1 : unitInterval)) = t.deckShift 1 (t.pt ρ π) := Subtype.ext (by simp [pt, deckShift])
    rw [this, polarMap_deckShift]

end Tube

end QOU.TripleLinking
