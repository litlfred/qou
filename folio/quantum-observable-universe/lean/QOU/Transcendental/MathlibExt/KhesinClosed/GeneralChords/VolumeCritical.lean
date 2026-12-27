import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.SplitR3Single

/-!
# Almost every chord from a point crosses a disc transversally: `volume_critical`

One step towards `critical`; see `GeneralChords.lean`.

Archimedean step: T2 volume_critical
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The critical values of a map of `ℂ × ℝ` to `ℝ³` form a null set. -/
theorem volume_critical {f : ℂ × ℝ → R3} {f' : ℂ × ℝ → ℂ × ℝ →L[ℝ] R3} {S : Set (ℂ × ℝ)}
    (hf : ∀ x ∈ S, HasFDerivWithinAt f (f' x) S x)
    (h0 : ∀ x ∈ S, det3 (f' x (1, 0)) (f' x (Complex.I, 0)) (f' x (0, 1)) = 0) :
    volume (f '' S) = 0 := by
  have e : f '' S = (fun v => f (splitR3 v)) '' (splitR3 ⁻¹' S) := by
    rw [← image_image f splitR3, image_preimage_eq S splitR3.surjective]
  rw [e]
  refine addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume
    (f' := fun v => (f' (splitR3 v)).comp (splitR3 : R3 →L[ℝ] ℂ × ℝ)) (fun v hv => ?_)
    fun v hv => ?_
  · exact (hf _ hv).comp v splitR3.hasFDerivAt.hasFDerivWithinAt (mapsTo_preimage _ _)
  · have h1 := h0 _ hv
    obtain ⟨s0, s1, s2⟩ := splitR3_single
    let A : R3 →L[ℝ] R3 := (f' (splitR3 v)).comp (splitR3 : R3 →L[ℝ] ℂ × ℝ)
    have h2 : LinearMap.det (A : R3 →ₗ[ℝ] R3) = det3 (A (Pi.single 0 1)) (A (Pi.single 1 1))
        (A (Pi.single 2 1)) := by
      rw [← LinearMap.det_toMatrix', ← Matrix.det_transpose, det3_expand, Matrix.det_fin_three]
      simp only [Matrix.transpose_apply, LinearMap.toMatrix'_apply]
      have h3 : ∀ i j : Fin 3, (A : R3 →ₗ[ℝ] R3) (fun j' => if j' = j then 1 else 0) i =
          A (Pi.single j 1) i := fun i j => by
        have h4 : (fun j' => if j' = j then (1 : ℝ) else 0) = Pi.single j 1 := by
          funext j'; simp [Pi.single_apply]
        rw [h4]; rfl
      simp only [h3]
      ring
    change LinearMap.det (A : R3 →ₗ[ℝ] R3) = 0
    rw [h2]
    change det3 (f' (splitR3 v) (splitR3 (Pi.single 0 1)))
        (f' (splitR3 v) (splitR3 (Pi.single 1 1)))
      (f' (splitR3 v) (splitR3 (Pi.single 2 1))) = 0
    rw [s0, s1, s2]; exact h1

end MathlibExt.KhesinClosed
