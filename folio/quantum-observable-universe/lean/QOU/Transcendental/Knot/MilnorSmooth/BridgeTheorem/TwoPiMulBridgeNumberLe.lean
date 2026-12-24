import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.ContDiffDeriv
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Representatives

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number

`two_pi_mul_bridgeNumber_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `two_pi_mul_bridgeNumber_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **Milnor's lower bound**: every smooth representative has total curvature at least `2π b(L)`. -/
theorem two_pi_mul_bridgeNumber_le {L : Set V} {b : ℕ} (hb : IsBridgeNumber L b) {K : SmoothLink V}
    (hK : K ∈ representatives L) : 2 * Real.pi * b ≤ K.totalCurvature :=
  mul_le_sum_curv K.contDiff_deriv (fun c => periodic_deriv (K.periodic c)) K.regular _
    (Eventually.of_forall fun u hu => hb.2 ⟨K, hK, u, hu, rfl⟩)

end QOU.Transcendental.Knot.MilnorSmooth
