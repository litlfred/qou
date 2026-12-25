import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkDeltaEquivSingleDropChain
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 10 of 13: `single_deltaEquiv_of_path`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 single_deltaEquiv_of_path
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

end general

def tri (A B C : R3) : Polygon ℝ R3 := ⟨2, le_rfl, ![A, B, C]⟩

abbrev det01 (U W : R3) : ℝ := det01R U W

theorem single_deltaEquiv_of_path {N : ℕ} (V : unitInterval → Fin (N + 3) → R3)
    (hV : Continuous V) (hs : ∀ t, (polyOf ℝ (V t)).IsSimple) (t t' : unitInterval) :
    DeltaEquiv (PolygonalLink.single _ (hs t)) (PolygonalLink.single _ (hs t')) := by
  refine PolygonalLink.deltaEquiv_of_preconnected (k := 1) (N := fun _ => N)
    (fun x _ => V x) (fun _ => hV) (fun x => ⟨PolygonalLink.single _ (hs x), rfl, fun _ => rfl⟩)
    t t' ⟨rfl, fun _ => rfl⟩ ⟨rfl, fun _ => rfl⟩
end QOU.MathlibExt.PL
