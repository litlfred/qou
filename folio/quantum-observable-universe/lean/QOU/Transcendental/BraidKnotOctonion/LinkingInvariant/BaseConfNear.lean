import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.IsClosedCarrier
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 2 of 18: `baseConf_near`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `baseConf_near`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma baseConf_near (o : E3) {ε : ℝ} (hε : 0 < ε) : Near P Q ε (baseConf P Q o) :=
  ⟨fun i => by simp [baseConf, hε], fun j => by simp [baseConf, hε]⟩

/-- The five orientations that `iota p q a b c` reads are nonzero. -/
def ConeGen (p q a b c : E3) : Prop :=
  det4 a b c p ≠ 0 ∧ det4 a b c q ≠ 0 ∧ det4 p q a b ≠ 0 ∧ det4 p q b c ≠ 0 ∧ det4 p q c a ≠ 0

end QOU.MathlibExt.PL
