import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Symm

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `trans`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `trans`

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

lemma trans {K K' K'' : Set V} (h : AmbientIsotopic K K') (h' : AmbientIsotopic K' K'') :
    AmbientIsotopic K K'' := by
  obtain ⟨H, h1, h2, rfl⟩ := h
  obtain ⟨H', h1', h2', rfl⟩ := h'
  refine ⟨H.trans H', fun p => (h1' _).trans (h1 p), fun x => ?_, ?_⟩
  · rw [Homeomorph.trans_apply, h2, h2']
  · rw [Set.image_image]
    refine Set.image_congr fun x _ => ?_
    have e : ((1 : I), (H (1, x)).2) = H (1, x) := Prod.ext (h1 (1, x)).symm rfl
    rw [Homeomorph.trans_apply, e]

end AmbientIsotopic

end QOU.Transcendental.Knot.MilnorSmooth
