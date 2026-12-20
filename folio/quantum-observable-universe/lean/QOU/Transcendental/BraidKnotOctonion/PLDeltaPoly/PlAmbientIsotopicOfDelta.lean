import QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly.DeltaPushProviderPL
import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PushDataOfPolyBody

/-!
# `PLDeltaPoly`, step 4 of 6: `plAmbientIsotopic_of_delta`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 plAmbientIsotopic_of_delta
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric Module
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section Body
variable [FiniteDimensional ℝ E]

/-- **A Δ-move is a PL ambient isotopy.** -/
theorem plAmbientIsotopic_of_delta (L L' : PolygonalLink ℝ E) (e : Fin L.k ≃ Fin L'.k)
    (m : Fin L.k) (c : E) (hother : ∀ i, i ≠ m → L'.comp (e i) = L.comp i)
    (hm : L'.comp (e m) = (L.comp m).subdivideLast c)
    (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
      segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0)) : PLAmbientIsotopic L L' :=
  exists_ambientIsotopy_of_delta HasPLTrack L L' e m c hother hm htri (deltaPushProvider_PL _ _ c)
end Body
end QOU.MathlibExt.PL
