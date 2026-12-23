import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.MilnorBridge

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `milnor_bridge_three`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `milnor_bridge_three`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **Milnor's theorem in `ℝ³`**, as `prop:milnor-total-curvature-bridge` states it. -/
theorem milnor_bridge_three {L : Set (EuclideanSpace ℝ (Fin 3))} (hL : IsTame L) :
    ∃ b, IsBridgeNumber L b ∧
      IsGLB (SmoothLink.totalCurvature '' representatives L) (2 * Real.pi * b) :=
  milnor_bridge hL

end QOU.Transcendental.Knot.MilnorSmooth
