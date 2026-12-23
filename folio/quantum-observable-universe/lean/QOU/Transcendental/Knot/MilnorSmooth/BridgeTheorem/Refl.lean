import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `refl`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `refl`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace AmbientIsotopic

omit [InnerProductSpace ℝ V]

lemma refl (K : Set V) : AmbientIsotopic K K :=
  ⟨Homeomorph.refl _, fun _ => rfl, fun _ => rfl, by simp⟩

end AmbientIsotopic

end QOU.Transcendental.Knot.MilnorSmooth
