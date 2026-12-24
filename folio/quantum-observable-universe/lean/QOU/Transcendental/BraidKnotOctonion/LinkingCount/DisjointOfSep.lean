import QOU.Transcendental.BraidKnotOctonion.LinkingCount.LkEqLkConeOfStable
import QOU.Transcendental.BraidKnotOctonion.LinkingCount
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

/-!
# `LinkingCount`, step 5 of 6: `disjoint_of_sep`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 disjoint_of_sep
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

local notation "E3" => Fin 3 → ℝ

open Finset Polygon Metric Set Filter Topology
variable (P Q : Polygon ℝ E3)


/-- **A separation test for the disjoint case.** If an affine function `ℓ x + d` is negative
at both ends of the edge and positive at the three corners of the triangle, they are
disjoint. -/
theorem disjoint_of_sep (ℓ : E3 →ₗ[ℝ] ℝ) (d : ℝ) {p q a b c : E3}
    (hp : ℓ p < d) (hq : ℓ q < d) (ha : d < ℓ a) (hb : d < ℓ b) (hc : d < ℓ c) :
    Disjoint (segment ℝ p q) (convexHull ℝ {a, b, c}) := by
  have lo : segment ℝ p q ⊆ {x | ℓ x < d} :=
    (convex_halfSpace_lt ℓ.isLinear d).segment_subset hp hq
  have hi : convexHull ℝ {a, b, c} ⊆ {x | d < ℓ x} :=
    convexHull_min (triple_sub ha hb hc) (convex_halfSpace_gt ℓ.isLinear d)
  refine Set.disjoint_left.2 fun x h1 h2 => ?_
  have e1 : ℓ x < d := lo h1
  have e2 : d < ℓ x := hi h2
  linarith


end QOU.MathlibExt.PL
