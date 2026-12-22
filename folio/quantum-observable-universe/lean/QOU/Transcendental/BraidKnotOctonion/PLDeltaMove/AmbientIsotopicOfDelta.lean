import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove

/-!
# `PLDeltaMove`, step 10 of 12: `ambientIsotopic_of_delta`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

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
