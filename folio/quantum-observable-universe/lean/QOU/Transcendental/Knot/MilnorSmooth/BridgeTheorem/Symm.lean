import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `symm`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `symm`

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

lemma symm {K K' : Set V} (h : AmbientIsotopic K K') : AmbientIsotopic K' K := by
  obtain ⟨H, h1, h2, rfl⟩ := h
  have h1' : ∀ p, (H.symm p).1 = p.1 := fun p => by
    have := h1 (H.symm p); rw [H.apply_symm_apply] at this; exact this.symm
  refine ⟨H.symm, h1', fun x => H.symm_apply_eq.2 (h2 x).symm, ?_⟩
  rw [Set.image_image]
  have : ∀ x, (H.symm (1, (H (1, x)).2)).2 = x := fun x => by
    have e : ((1 : I), (H (1, x)).2) = H (1, x) := Prod.ext (h1 (1, x)).symm rfl
    rw [e, H.symm_apply_apply]
  simp only [this, Set.image_id']

end AmbientIsotopic

end QOU.Transcendental.Knot.MilnorSmooth
