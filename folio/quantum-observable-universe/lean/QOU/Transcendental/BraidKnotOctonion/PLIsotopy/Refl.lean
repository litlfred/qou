import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.AmbientIsotopic
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 7 of 10: `refl`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 refl
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace PLAmbientIsotopic

theorem refl (L : PolygonalLink ℝ E) : PLAmbientIsotopic L L :=
  ⟨AmbientIsotopy.refl L, by
    have : (AmbientIsotopy.refl L).track = Prod.snd := funext (AmbientIsotopy.track_refl L)
    rw [this]
    exact IsPL.snd ℝ⟩
end PLAmbientIsotopic
end QOU.MathlibExt.PL
