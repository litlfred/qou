import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.IsPLTrackInv
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 3 of 10: `track_refl`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 track_refl
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace AmbientIsotopy

lemma track_refl (L : PolygonalLink ℝ E) (p : ℝ × E) : (AmbientIsotopy.refl L).track p = p.2 :=
  rfl
end AmbientIsotopy
end QOU.MathlibExt.PL
