import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkSingleComp
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 3 of 13: `PolygonalLink.eq_single`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.eq_single
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

lemma PolygonalLink.eq_single (L : PolygonalLink ℝ E) (hk : L.k = 1) :
    L = PolygonalLink.single (L.comp (Fin.cast hk.symm 0)) (L.simple _) := by
  cases L with
  | mk k comp s d =>
    simp only at hk
    subst hk
    simp only [PolygonalLink.single, PolygonalLink.mk.injEq, heq_eq_eq, true_and]
    funext i
    rw [Subsingleton.elim i (Fin.cast rfl 0)]
end general
end QOU.MathlibExt.PL
