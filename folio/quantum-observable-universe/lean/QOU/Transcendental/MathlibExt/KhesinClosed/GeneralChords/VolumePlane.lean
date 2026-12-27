import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.Det3ZeroRight

/-!
# Almost every chord from a point crosses a disc transversally: `volume_plane`

One step towards `critical`; see `GeneralChords.lean`.

Archimedean step: T2 volume_plane
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The image of a set of the plane is a null set of `ℝ³`. -/
lemma volume_plane {g : ℂ → R3} {S : Set ℂ} (hg : DifferentiableOn ℝ g S) :
    volume (g '' S) = 0 := by
  have e : g '' S = (fun p : ℂ × ℝ => g p.1) '' (S ×ˢ univ) := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩; exact ⟨(z, 0), ⟨hz, mem_univ _⟩, rfl⟩
    · rintro ⟨p, hp, rfl⟩; exact ⟨p.1, hp.1, rfl⟩
  rw [e]
  refine volume_critical (f' := fun p => (fderivWithin ℝ g S p.1).comp
    (ContinuousLinearMap.fst ℝ ℂ ℝ)) (fun p hp => ?_) fun p hp => ?_
  · exact (hg _ hp.1).hasFDerivWithinAt.comp p hasFDerivAt_fst.hasFDerivWithinAt fun q hq => hq.1
  · have : (fderivWithin ℝ g S p.1).comp (ContinuousLinearMap.fst ℝ ℂ ℝ) ((0 : ℂ), (1 : ℝ)) =
      0 := by
      simp
    rw [this, det3_zero_right]

end MathlibExt.KhesinClosed
