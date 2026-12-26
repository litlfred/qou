import QOU.Transcendental.MathlibExt.PrimitiveGrowth.GrowthConstForm

/-!
# The growth of the invariant primitive, step 2 of 5: `growth_constTotal`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveGrowth`.

Archimedean step: T3 `SmoothForms.growth_constTotal`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

theorem growth_constTotal (ho : o ∈ U) (hH : ∀ x, 1 ≤ H x) (y : F) (n : ℕ) :
    Growth a ha o H 0 (constTotal U y n) :=
  match n with
  | 0 => growth_constForm ho hH y
  | _ + 1 => Growth.zero

end MathlibExt.SmoothForms
