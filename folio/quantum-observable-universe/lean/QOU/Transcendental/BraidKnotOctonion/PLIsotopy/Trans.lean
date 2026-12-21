import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.AmbientIsotopic
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.Refl
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 8 of 10: `trans`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 trans
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace PLAmbientIsotopic

theorem trans (h : PLAmbientIsotopic L L') (h' : PLAmbientIsotopic L' L'') :
    PLAmbientIsotopic L L'' := by
  obtain ⟨I, hI⟩ := h
  obtain ⟨J, hJ⟩ := h'
  refine ⟨I.trans J, ?_⟩
  have : (I.trans J).track = J.track ∘ (fun p => (p.1, I.track p)) :=
    funext (AmbientIsotopy.track_trans I J)
  rw [this]
  exact hJ.comp ((IsPL.fst ℝ).prodMk hI)
end PLAmbientIsotopic
end QOU.MathlibExt.PL
