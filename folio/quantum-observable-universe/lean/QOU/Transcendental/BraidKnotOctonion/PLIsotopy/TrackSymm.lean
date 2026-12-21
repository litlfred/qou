import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.Clamp01OneSub
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.IsPLTrackInv
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.TrackTrans
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 5 of 10: `track_symm`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 track_symm
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace AmbientIsotopy

lemma track_symm (I : AmbientIsotopy L L') (p : ℝ × E) :
    I.symm.track p = I.track (1 - p.1, I.trackInv (1, p.2)) := by
  simp only [track, trackInv, AmbientIsotopy.symm, Homeomorph.trans_apply, clamp01_one_sub]
  have : clamp01 1 = 1 := Subtype.ext (by simp [clamp01])
  rw [this]
end AmbientIsotopy
end QOU.MathlibExt.PL
