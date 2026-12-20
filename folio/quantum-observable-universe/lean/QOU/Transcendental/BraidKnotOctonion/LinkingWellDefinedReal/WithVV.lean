import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.WithVPrev

/-!
# `LinkingWellDefinedReal`, step 3 of 20: `Polygon.withV_v`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `Polygon.withV_v`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ

@[simp] lemma Polygon.withV_v (P : Polygon ℝ E3) (w : Fin (P.n + 1) → E3) :
    (P.withV w).v = w := rfl

variable (P Q : Polygon ℝ E3)

/-- The cone count of a configuration. -/
noncomputable def lkConeV (c : Idx P.n Q.n → E3) : ℤ :=
  lkCone (c none) (P.withV fun i => c (some (.inl i))) (Q.withV fun j => c (some (.inr j)))

end QOU.MathlibExt.PL
