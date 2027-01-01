import QOU.Transcendental.MathlibExt.HelicityManifold.MfderivSymmComp

/-!
# The helicity of a field on a three-manifold, and its invariance: `isHelicity_of_related`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `isHelicity_of_related`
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

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- The integral of the pulled-back form on the field. -/
lemma isHelicity_of_related [LindelofSpace M] {μ : ThreeForm I M} {ν : Measure M} {ξ : Field I M}
    {μ' : ThreeForm J N} {ν' : Measure N} {ξ' : Field J N} (hν : IsVolumeMeasure μ ν)
    (hν' : IsVolumeMeasure μ' ν') (φ : M ≃ₘ^2⟮I, J⟯ N) (hμ : IsPullThree φ μ μ')
    (hξ : ∀ x, ξ' (φ x) = mfderiv I J φ x (ξ x)) {h : ℝ} (hh : IsHelicity μ' ν' ξ' h) :
    IsHelicity μ ν ξ h := by
  obtain ⟨α, h1, h2, h3⟩ := hh
  have e : ∀ x, pullOne (I := I) φ α x (ξ x) = α (φ x) (ξ' (φ x)) := fun x => by rw [hξ]; rfl
  have hm := map_volume hν hν' φ hμ
  have hme : MeasurableEmbedding φ := φ.toHomeomorph.measurableEmbedding
  refine ⟨pullOne φ α, isPotential_pullOne φ.contMDiff hμ hξ h1, ?_, ?_⟩
  · simp only [e]
    rw [← hm] at h2
    exact (hme.integrable_map_iff).1 h2
  · simp only [e]
    rw [← h3, ← hm, hme.integral_map]

end

end MathlibExt.HelicityManifold
