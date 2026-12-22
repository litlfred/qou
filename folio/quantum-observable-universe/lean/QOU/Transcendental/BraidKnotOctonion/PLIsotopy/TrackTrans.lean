import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.TrackRefl
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 4 of 10: `track_trans`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 track_trans
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace AmbientIsotopy

lemma track_trans (I : AmbientIsotopy L L') (J : AmbientIsotopy L' L'') (p : ℝ × E) :
    (I.trans J).track p = J.track (p.1, I.track p) :=
  rfl
end AmbientIsotopy
end QOU.MathlibExt.PL
