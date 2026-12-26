import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd

/-!
# Ideal tetrahedra as simplices: `IsHyperbolicOfFiniteVolume.of_homeomorph`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `IsHyperbolicOfFiniteVolume.of_homeomorph`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

/-- **A homeomorphism carries a complete hyperbolic structure of finite volume.** -/
theorem IsHyperbolicOfFiniteVolume.of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : IsHyperbolicOfFiniteVolume X) : IsHyperbolicOfFiniteVolume Y := by
  obtain ⟨q, hq, F, hF, hFX, hv⟩ := h
  have hcov : IsCoveringMap (e ∘ q) := by
    intro y
    obtain ⟨hI, U, hyU, hU, hqU, H, hH⟩ := hq.cov (e.symm y)
    have hpre : (e ∘ q) ⁻¹' (e.symm ⁻¹' U) = q ⁻¹' U := by ext z; simp
    let g : U ≃ₜ (e.symm ⁻¹' U : Set Y) := e.subtype fun x => by simp
    have hev : IsEvenlyCovered (e ∘ q) y (q ⁻¹' {e.symm y}) :=
      ⟨hI, e.symm ⁻¹' U, hyU, hU.preimage e.symm.continuous, by rw [hpre]; exact hqU,
        ((Homeomorph.setCongr hpre).trans H).trans (g.prodCongr (Homeomorph.refl _)), fun z =>
          congrArg e (hH (Homeomorph.setCongr hpre z))⟩
    exact hev.to_isEvenlyCovered_preimage
  refine ⟨e ∘ q, ⟨hcov, e.surjective.comp hq.surj, fun y y' h => ?_⟩, F, hF, ?_, hv⟩
  · obtain ⟨f, hf, h1, h2⟩ := hq.deck y y' (e.injective h)
    exact ⟨f, hf, fun z => congrArg e (h1 z), h2⟩
  · rw [Set.image_comp, hFX, Set.image_univ, e.surjective.range_eq]

end QOU.HyperbolicVolume
