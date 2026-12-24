import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingWellDefinedReal`, step 20 of 20: `lk_spec`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `lk_spec`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

theorem lk_spec (h : Disjoint P.carrier Q.carrier) :
    ∃ ε > 0, ∀ c : Idx P.n Q.n → E3, GeneralPosition c → Near P Q ε c → lk P Q = lkConeV P Q c := by
  obtain ⟨hε, hwd⟩ := (exists_lkConeV_wd P Q h).choose_spec
  refine ⟨_, hε, fun c hc nc => ?_⟩
  have hs := (exists_generic_near P Q hε).choose_spec
  rw [lk, dif_pos h]
  exact hwd _ _ hs.1 hc hs.2 nc

end QOU.MathlibExt.PL


