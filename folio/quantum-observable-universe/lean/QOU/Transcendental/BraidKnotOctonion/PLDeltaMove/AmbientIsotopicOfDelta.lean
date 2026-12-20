import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaPushProviderBall
import QOU.Transcendental.BraidKnotOctonion.PLDeltaIsotopy
import QOU.Core.PL.PolygonIndex
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `PLDeltaMove`, step 4 of 6: `ambientIsotopic_of_delta`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ambientIsotopic_of_delta
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-- **A Δ-move is realized by an ambient isotopy** of `E`, supported in a convex body around
the triangle. -/
theorem ambientIsotopic_of_delta (L L' : PolygonalLink ℝ E) (e : Fin L.k ≃ Fin L'.k)
    (m : Fin L.k) (c : E) (hother : ∀ i, i ≠ m → L'.comp (e i) = L.comp i)
    (hm : L'.comp (e m) = (L.comp m).subdivideLast c)
    (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
      segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0)) : AmbientIsotopic L L' :=
  let ⟨I, _⟩ := exists_ambientIsotopy_of_delta _ L L' e m c hother hm htri
    (deltaPushProvider_ball _ _ c)
  ⟨I⟩

end QOU.MathlibExt.PL
