import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.AmbientIsotopic
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.Trans
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 9 of 10: `symm`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 symm
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {L L' L'' : PolygonalLink ℝ E}
namespace PLAmbientIsotopic

theorem symm [FiniteDimensional ℝ E] (h : PLAmbientIsotopic L L') : PLAmbientIsotopic L' L := by
  obtain ⟨I, hI⟩ := h
  refine ⟨I.symm, ?_⟩
  have : I.symm.track =
      I.track ∘ (fun p : ℝ × E => (1 + -p.1, I.trackInv (1, p.2))) := by
    funext p
    rw [AmbientIsotopy.track_symm, Function.comp_apply, ← sub_eq_add_neg]
  rw [this]
  refine hI.comp (((IsPL.const ℝ 1).add (IsPL.fst ℝ).neg) |>.prodMk ?_)
  exact (I.isPL_trackInv hI).comp ((IsPL.const ℝ 1).prodMk (IsPL.snd ℝ))

end PLAmbientIsotopic

end QOU.MathlibExt.PL
