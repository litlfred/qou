import QOU.Transcendental.BraidKnotOctonion.PLScaling.NotPlIsotopicToIdTwoSmul
import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 9 of 9: `PLAmbientIsotopic.of_bounded`

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PLAmbientIsotopic.of_bounded
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section main

/-- **A PL homeomorphism at bounded distance from the identity carrying `L` onto `L'` gives a PL
ambient isotopy.** -/
theorem PLAmbientIsotopic.of_bounded [FiniteDimensional ℝ E] {L L' : PolygonalLink ℝ E}
    (h : E ≃ₜ E) (hPL : IsPL ℝ h) {B : ℝ} (hb : ∀ x, ‖h x - x‖ ≤ B) (e : Fin L.k ≃ Fin L'.k)
    (hfin : ∀ i, ∃ φ : ℝ → ℝ, OrientedReparam φ ∧
      ∀ t, h ((L.comp i).param t) = (L'.comp (e i)).param (φ t)) :
    PLAmbientIsotopic L L' :=
  PLAmbientIsotopic.of_plIsotopy (plIsotopicToId_of_bounded h hPL hb).some e hfin

end main

end QOU.MathlibExt.PL
