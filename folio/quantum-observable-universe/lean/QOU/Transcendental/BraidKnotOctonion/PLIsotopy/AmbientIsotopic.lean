import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.TrackSymm
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 6 of 10: `ambientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ambientIsotopic
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace AmbientIsotopy

end AmbientIsotopy

/-- Two oriented polygonal links are **PL ambient isotopic**: some ambient isotopy between them
has a PL track. -/
def PLAmbientIsotopic (L L' : PolygonalLink ℝ E) : Prop :=
  ∃ I : AmbientIsotopy L L', IsPL ℝ I.track

namespace PLAmbientIsotopic

/-- **A PL ambient isotopy is an ambient isotopy.** -/
theorem ambientIsotopic (h : PLAmbientIsotopic L L') : AmbientIsotopic L L' :=
  let ⟨I, _⟩ := h; ⟨I⟩
end PLAmbientIsotopic
end QOU.MathlibExt.PL
