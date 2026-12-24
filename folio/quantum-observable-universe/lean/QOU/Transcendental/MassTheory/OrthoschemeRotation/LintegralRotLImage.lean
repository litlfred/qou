import QOU.Transcendental.MassTheory.OrthoschemeRotation.RotLNormSq

/-!
# `OrthoschemeRotation`, step 8 of 16: `lintegral_rotL_image`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T3 lintegral_rotL_image
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **Rotation invariance of the base integral.**

The hypothesis `hg` is where the integrand's own rotation-invariance is
required; measure-preservation alone would not suffice. -/
theorem lintegral_rotL_image {T : Set (ℝ × ℝ)} (θ : ℝ) {g : ℝ × ℝ → ENNReal}
    (hg : ∀ w, g (rotL θ w) = g w) :
    ∫⁻ w in rotL θ '' T, g w = ∫⁻ w in T, g w := by
  have h := (measurePreserving_rotE θ).setLIntegral_comp_preimage_emb
    (rotE θ).measurableEmbedding g (rotL θ '' T)
  have hpre : (rotE θ) ⁻¹' (rotL θ '' T) = T :=
    Set.preimage_image_eq T (rotE_injective θ)
  rw [hpre] at h
  rw [← h]
  simp only [rotE_apply]
  exact lintegral_congr fun w => hg w

end QOU.Archimedean.HyperbolicVolume
