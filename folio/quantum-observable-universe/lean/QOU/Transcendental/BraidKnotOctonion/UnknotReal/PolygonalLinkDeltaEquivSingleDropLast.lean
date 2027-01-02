import QOU.Transcendental.BraidKnotOctonion.UnknotReal.SegmentSubsetUnionOfMem
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 6 of 13: `PolygonalLink.deltaEquiv_single_dropLast`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.deltaEquiv_single_dropLast
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

theorem PolygonalLink.deltaEquiv_single_dropLast (M : Polygon ℝ E) (c : E)
    (hQ : (M.subdivideLast c).IsSimple)
    (hT : convexHull ℝ {M.v (Fin.last M.n), M.v 0, c} ∩ (M.subdivideLast c).carrier ⊆
      segment ℝ (M.v (Fin.last M.n)) c ∪ segment ℝ c (M.v 0)) :
    ∃ hM : M.IsSimple, DeltaEquiv (PolygonalLink.single _ hQ) (PolygonalLink.single M hM) := by
  set L := PolygonalLink.single (M.subdivideLast c) hQ
  have hT' : convexHull ℝ {M.v (Fin.last M.n), M.v 0, c} ∩ L.carrier ⊆
      segment ℝ (M.v (Fin.last M.n)) c ∪ segment ℝ c (M.v 0) := by
    have : L.carrier = (M.subdivideLast c).carrier := by
      simp [L, PolygonalLink.carrier, PolygonalLink.single, Set.iUnion_const]
    rw [this]; exact hT
  have h0 : L.comp (0 : Fin 1) = M.subdivideLast c := rfl
  set L' := L.dropLast (0 : Fin 1) M c h0 hT'
  have hk : L'.k = 1 := rfl
  have hm : L'.comp (Fin.cast hk.symm 0) = M := by
    simp only [L', PolygonalLink.dropLast]
    exact (congrArg _ (Fin.ext rfl)).trans (Function.update_self _ _ _)
  refine ⟨hm ▸ L'.simple _, ?_⟩
  have := L.deltaEquiv_dropLast (0 : Fin 1) M c h0 hT'
  change DeltaEquiv L L' at this
  rw [L'.eq_single hk] at this
  convert this using 2
  try exact hm.symm
end general
end QOU.MathlibExt.PL
