import QOU.Core.TripleLinking.FrameCoordinates
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift
import QOU.Transcendental.FluidDynamics.TripleLinking.PathHom

/-!
# Small loops around a curve: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeLoops`.

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- A closed set `K` is near `x₀` the graph of `g`, in the coordinates of the vectors `T`, `N`, `M`. -/
structure Tube (K : Set E3) (x₀ : E3) where
  T : E3
  N : E3
  M : E3
  det : det3 T N M ≠ 0
  g : ℝ → E3
  κ : ℝ
  κ_pos : 0 < κ
  r₀ : ℝ
  r₀_pos : 0 < r₀
  cont : ContinuousOn g (Ioo (-κ) κ)
  g_zero : g 0 = x₀
  height : ∀ σ ∈ Ioo (-κ) κ, det3 (g σ - x₀) N M = σ * det3 T N M
  mem : ∀ σ ∈ Ioo (-κ) κ, g σ ∈ K
  off : ∀ σ ∈ Ioo (-κ) κ, ∀ z : ℂ, z ≠ 0 → ‖z‖ < r₀ → g σ + z.re • N + z.im • M ∉ K

end QOU.TripleLinking

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

namespace Tube

variable {K : Set E3} {x₀ : E3} (t : Tube K x₀)

/-- The domain of the polar coordinates. -/
def Q : Set (ℝ × ℝ × ℝ) := Ioo (-t.κ) t.κ ×ˢ (Ioo 0 t.r₀ ×ˢ univ)

/-- The polar coordinates. -/
noncomputable def polarPt (q : ℝ × ℝ × ℝ) : E3 := t.g q.1 + (q.2.1 * cos q.2.2) • t.N + (q.2.1 * sin q.2.2) • t.M

end Tube

end QOU.TripleLinking
