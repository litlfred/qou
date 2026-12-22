import QOU.Transcendental.BraidKnotOctonion.LinkingCount.DisjointOfSep
import QOU.Transcendental.BraidKnotOctonion.LinkingCount
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

/-!
# `LinkingCount`, step 6 of 6: `disjoint_of_sep'`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 disjoint_of_sep'
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

local notation "E3" => Fin 3 → ℝ

open Finset Polygon Metric Set Filter Topology
variable (P Q : Polygon ℝ E3)


/-- The same test with the inequalities reversed. -/
theorem disjoint_of_sep' (ℓ : E3 →ₗ[ℝ] ℝ) (d : ℝ) {p q a b c : E3}
    (hp : d < ℓ p) (hq : d < ℓ q) (ha : ℓ a < d) (hb : ℓ b < d) (hc : ℓ c < d) :
    Disjoint (segment ℝ p q) (convexHull ℝ {a, b, c}) := by
  have := disjoint_of_sep (-ℓ) (-d) (by simpa using hp) (by simpa using hq)
    (by simpa using ha) (by simpa using hb) (by simpa using hc)
  exact this


end QOU.MathlibExt.PL
