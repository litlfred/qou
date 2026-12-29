import QOU.Transcendental.MathlibExt.KhesinClosed.SurfaceNull.Proj2Surjective

/-!
# The image of a surface in a 3-manifold is a null set: `volume_image_eq_zero`

One step towards `measure_image_eq_zero`; see `SurfaceNull.lean`.

Archimedean step: T2 volume_image_eq_zero
-/

set_option autoImplicit false
open MeasureTheory Set
open scoped Manifold

namespace MathlibExt.KhesinClosed

/-- In `ℝ³` the image of a set of the plane under a differentiable map is a null set. -/
lemma volume_image_eq_zero {f : E2 → E3} {s : Set E2} (hf : DifferentiableOn ℝ f s) :
    volume (f '' s) = 0 := by
  have e : f '' s = (f ∘ proj2) '' (proj2 ⁻¹' s) := by
    rw [image_comp, image_preimage_eq s proj2_surjective]
  rw [e]
  refine addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume
    (f' := fun x => (fderivWithin ℝ f s (proj2 x)).comp proj2) (fun x hx => ?_) fun x _ => ?_
  · exact (hf (proj2 x) hx).hasFDerivWithinAt.comp x proj2.hasFDerivAt.hasFDerivWithinAt
      (mapsTo_preimage _ _)
  · by_contra h
    have h1 := LinearMap.bot_lt_ker_of_det_eq_zero (f := (((fderivWithin ℝ f s (proj2 x)).comp
      proj2 : E3 →L[ℝ] E3) : E3 →ₗ[ℝ] E3))
    have h2 : Module.finrank ℝ E3 ≤ Module.finrank ℝ E2 := by
      refine LinearMap.finrank_le_finrank_of_injective (f := (proj2 : E3 →ₗ[ℝ] E2)) ?_
      have h3 := (LinearMap.equivOfDetNeZero _ h).injective
      exact Function.Injective.of_comp (f := (fderivWithin ℝ f s (proj2 x))) h3
    simp at h2

end MathlibExt.KhesinClosed
