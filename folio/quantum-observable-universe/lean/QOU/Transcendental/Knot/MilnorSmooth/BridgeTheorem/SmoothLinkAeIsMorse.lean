import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.ContDiffDeriv

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `SmoothLink.ae_isMorse`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `SmoothLink.ae_isMorse`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

lemma SmoothLink.ae_isMorse (K : SmoothLink V) : ∀ᵐ u ∂(volume : Measure V), K.IsMorse u :=
  ae_all_iff.2 fun c => ae_morse (K.contDiff_deriv c) (periodic_deriv (K.periodic c)) (K.regular c)

end QOU.Transcendental.Knot.MilnorSmooth
