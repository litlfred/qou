import QOU.Transcendental.MathlibExt.HelicityManifold.HasHelicityOfSimplyConnected

/-!
# The helicity of a field on a three-manifold, and its invariance: `pushField_apply`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `pushField_apply`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N]

/-- The push-forward `φ_*ξ`. -/
def pushField (φ : M ≃ₘ^2⟮I, J⟯ N) (ξ : Field I M) : Field J N := fun y =>
  (mfderiv I J φ (φ.symm y) (ξ (φ.symm y)) : E3)

omit [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N] in
lemma pushField_apply (φ : M ≃ₘ^2⟮I, J⟯ N) (ξ : Field I M) (x : M) :
    pushField φ ξ (φ x) = mfderiv I J φ x (ξ x) := by
  have h : ∀ z, z = x → (mfderiv I J φ z (ξ z) : E3) = mfderiv I J φ x (ξ x) := by
    rintro z rfl; rfl
  exact h _ (φ.symm_apply_apply x)

end

end MathlibExt.HelicityManifold
