import QOU.Transcendental.BraidKnotOctonion.PLIsotopy.Clamp01OneSub
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicOfRelabel

/-!
# `PLIsotopy`, step 2 of 10: `isPL_trackInv`

Split from `QOU.Transcendental.BraidKnotOctonion.PLIsotopy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isPL_trackInv
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {L L' L'' : PolygonalLink ℝ E}

namespace AmbientIsotopy

/-- The track `(t, x) ↦ H (clamp t) x` on `ℝ × E`. -/
noncomputable def track (I : AmbientIsotopy L L') (p : ℝ × E) : E := I.H (clamp01 p.1) p.2

/-- The inverse track `(t, y) ↦ (H (clamp t))⁻¹ y`. -/
noncomputable def trackInv (I : AmbientIsotopy L L') (p : ℝ × E) : E :=
  (I.H (clamp01 p.1)).symm p.2

/-- **The inverse track of a PL isotopy is PL** (finite dimension). -/
theorem isPL_trackInv [FiniteDimensional ℝ E] (I : AmbientIsotopy L L') (h : IsPL ℝ I.track) :
    IsPL ℝ I.trackInv := by
  have hΦ : IsPL ℝ (fun p : ℝ × E => (p.1, I.track p)) := (IsPL.fst ℝ).prodMk h
  have hΨ : IsPL ℝ (fun p : ℝ × E => (p.1, I.trackInv p)) := by
    refine IsPL.of_leftInverse hΦ (fun p => ?_) (fun p => ?_)
    · simp [track, trackInv]
    · simp [track, trackInv]
  have := (IsPL.snd ℝ).comp hΨ
  simpa [Function.comp_def] using this
end AmbientIsotopy
end QOU.MathlibExt.PL
