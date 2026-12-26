import QOU.Transcendental.Knot.MilnorSmooth.AeMorse.Defs

/-!
# Almost every height function on a smooth closed curve is Morse: `periodic_deriv`

Part of `QOU.Transcendental.Knot.MilnorSmooth.AeMorse`.

Archimedean step: T3 `periodic_deriv`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

omit [InnerProductSpace ℝ V] in
lemma periodic_deriv [NormedSpace ℝ V] {v : ℝ → V} (hper : Function.Periodic v 1) :
    Function.Periodic (deriv v) 1 := fun t => by
  have : (fun s => v (s + 1)) = v := funext hper
  rw [← deriv_comp_add_const, this]

end QOU.Transcendental.Knot.MilnorSmooth
