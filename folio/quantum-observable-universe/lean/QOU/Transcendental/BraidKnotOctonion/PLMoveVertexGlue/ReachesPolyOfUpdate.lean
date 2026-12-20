import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.CarrierPolyOfRotFn
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 7 of 11: `reaches_polyOf_update`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reaches_polyOf_update
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}

namespace PolygonalLink


/-- **Moving the last vertex of a component, vertex-function form.** -/
theorem reaches_polyOf_update (L : PolygonalLink ℝ E) (m : Fin L.k) (V : Fin (N + 3) → E)
    (hm : L.comp m = polyOf V) {w p q : E}
    (hc : MoveConds (coreSet V ∪ L.rest m) (V (iA N)) (V 0) (V (Fin.last (N + 2))) w p q) :
    L.Reaches m (polyOf (Function.update V (Fin.last (N + 2)) w)) := by
  have hm' : L.comp m = Polygon.ofList (V 0 :: (midList V ++ [V (iA N), V (Fin.last (N + 2))]))
      (by simp) := by
    rw [hm, polyOf_eq_ofList]; exact Polygon.ofList_congr _ (ofFn_split V)
  have hcore := pathCarrier_path V
  have r := reaches_moveLast L m (V 0) (V (iA N)) (V (Fin.last (N + 2))) w p q (midList V)
    (by simp) hm' hc.hp hc.hq (by rw [hcore]; exact hc.hcut) hc.hwq hc.hwp hc.hwseg
    (by rw [hcore]; exact hc.hins) (by rw [hcore]; exact hc.hdq) (by rw [hcore]; exact hc.hdp)
  set V' := Function.update V (Fin.last (N + 2)) w
  have e : V 0 :: (midList V ++ [V (iA N), w]) = List.ofFn V' := by
    rw [ofFn_split]
    have h0 : V' 0 = V 0 := Function.update_of_ne (by simp [Fin.ext_iff]) _ _
    have hA : V' (iA N) = V (iA N) := Function.update_of_ne iA_ne_last _ _
    have hL : V' (Fin.last (N + 2)) = w := Function.update_self _ _ _
    have hmid : midList V' = midList V := by
      simp only [midList]
      congr 1; funext k
      exact Function.update_of_ne (by simp [Fin.ext_iff]; omega) _ _
    rw [h0, hA, hL, hmid]
  rw [polyOf_eq_ofList]
  exact r.congr e


end PolygonalLink
end QOU.MathlibExt.PL
