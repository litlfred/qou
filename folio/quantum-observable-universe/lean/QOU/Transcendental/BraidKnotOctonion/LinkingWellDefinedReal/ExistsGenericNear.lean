import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkConeVEqOfJoint

/-!
# `LinkingWellDefinedReal`, step 18 of 20: `exists_generic_near`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal`. Names and namespaces are unchanged.

Archimedean step: `exists_generic_near`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma exists_generic_near {ε : ℝ} (hε : 0 < ε) :
    ∃ c : Idx P.n Q.n → E3, GeneralPosition c ∧ Near P Q ε c := by
  let X : Idx P.n Q.n → E3 := fun a => match a with
    | none => 0
    | some (.inl i) => P.v i
    | some (.inr j) => Q.v j
  have hX : Near P Q ε X := ⟨fun i => by simp [X, hε], fun j => by simp [X, hε]⟩
  obtain ⟨c, hc1, hc2⟩ :=
    mem_closure_iff_nhds.1 (dense_generalPosition X) _ ((isOpen_near P Q ε).mem_nhds hX)
  exact ⟨c, hc2, hc1⟩

end QOU.MathlibExt.PL
