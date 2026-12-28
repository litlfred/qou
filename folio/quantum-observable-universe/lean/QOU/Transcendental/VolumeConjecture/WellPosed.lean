import QOU.Transcendental.VolumeConjecture.Borromean

/-!
# The two sides of the volume conjecture, and its proof for the Borromean rings

1. A link complement has at most one hyperbolic volume.
2. The hyperbolic volume and `VolumeConjectureFor` depend only on the link up to equivalence.
3. Every polygonal link that is equivalent to the closed braid `(σ₀ σ₁⁻¹)³` has a complement of the hyperbolic volume `8 G`, and the volume conjecture holds for it.

Archimedean step: T3 `volume_conjecture_wellPosed`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open QOU.HyperbolicVolume QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.Core.BorromeanComplement

/-- **The volume conjecture compares two numbers that depend only on the link, and it holds for the Borromean rings.** -/
theorem volume_conjecture_wellPosed :
    (∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (v w : ℝ), HasHyperbolicVolume (linkCompl L) v → HasHyperbolicVolume (linkCompl L) w → v = w) ∧
    (∀ (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k) (hL' : 0 < L'.k), DeltaEquiv L L' →
      (∀ v, HasHyperbolicVolume (linkCompl L) v ↔ HasHyperbolicVolume (linkCompl L') v) ∧
      (VolumeConjectureFor L hL ↔ VolumeConjectureFor L' hL')) ∧
    ∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k), DeltaEquiv L (closureLink braidWord) →
      HasHyperbolicVolume (linkCompl L) (8 * ClausenFunctionMathlibFiller.Catalan_constant) ∧ VolumeConjectureFor L hL := by
  have key : ∀ {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : 0 < L.k) (hL' : 0 < L'.k), DeltaEquiv L L' →
      VolumeConjectureFor L hL → VolumeConjectureFor L' hL' := fun hL hL' h H v hv => ((volumeConjectureFor_iff h hL hL' hv).2.2).1 H
  refine ⟨fun L v w hv hw => hv.eq_of_homeomorph hw (.refl _), fun L L' hL hL' h => ⟨fun v => ⟨fun hv => ?_, fun hv => ?_⟩, key hL hL' h, key hL' hL h.symm⟩,
    fun L hL h => volumeConjectureFor_borromean h hL⟩
  · exact (volumeConjectureFor_iff h.symm hL' hL hv).2.1
  · exact (volumeConjectureFor_iff h hL hL' hv).2.1

end QOU.VolumeConjecture
