import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkSpec
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal
import BraidKnotOctonion.Topology.PL.HopfLink
import QOU.Core.CutLimit

/-!
# `LinkingInvariant`, step 1 of 18: `Polygon.isClosed_carrier`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `Polygon.isClosed_carrier`
-/

set_option autoImplicit false



namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

lemma Polygon.isClosed_carrier (P : Polygon ℝ E3) : IsClosed P.carrier :=
  isClosed_iUnion_of_finite fun _ => (isCompact_segment' _ _).isClosed

variable (P Q : Polygon ℝ E3)

/-- The configuration of `(P, Q)` itself, with cone point `o`. -/
def baseConf (o : E3) : Idx P.n Q.n → E3
  | none => o
  | some (.inl i) => P.v i
  | some (.inr j) => Q.v j

end QOU.MathlibExt.PL
