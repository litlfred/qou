import QOU.Transcendental.Knot.MilnorSmooth.Flatten
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.UnitInterval
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: definitions

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- `K` is carried to `K'` by a continuous family of homeomorphisms of `V` that starts at the
identity. -/
def AmbientIsotopic (K K' : Set V) : Prop :=
  ∃ H : (I × V) ≃ₜ (I × V), (∀ p, (H p).1 = p.1) ∧ (∀ x, H (0, x) = (0, x)) ∧
    (fun x => (H (1, x)).2) '' K = K'

end QOU.Transcendental.Knot.MilnorSmooth
