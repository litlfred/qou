import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkLEq
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 14 of 18: `exists_other`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `exists_other`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma exists_other {L : PolygonalLink ℝ E3} (h : L.k = 2) (m : Fin L.k) : ∃ m' : Fin L.k, m' ≠ m :=
  ⟨⟨1 - m.val, by omega⟩, fun e => by
    have := congrArg Fin.val e
    simp only at this
    have := m.2
    omega⟩

end QOU.MathlibExt.PL
