import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd

/-!
# Hyperbolic coverings and homeomorphisms

Archimedean step: T3 `IsHyperbolicCover.of_homeomorph`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **A hyperbolic covering followed by a homeomorphism is one.** -/
theorem IsHyperbolicCover.of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    {q : H3 → X} (hq : IsHyperbolicCover q) : IsHyperbolicCover (e ∘ q) := by
  refine ⟨fun y => ?_, e.surjective.comp hq.surj, fun y y' h => ?_⟩
  · obtain ⟨hI, U, hyU, hU, hqU, H, hH⟩ := hq.cov (e.symm y)
    have hpre : (e ∘ q) ⁻¹' (e.symm ⁻¹' U) = q ⁻¹' U := by ext z; simp
    let g : U ≃ₜ (e.symm ⁻¹' U : Set Y) := e.subtype fun x => by simp
    have hev : IsEvenlyCovered (e ∘ q) y (q ⁻¹' {e.symm y}) :=
      ⟨hI, e.symm ⁻¹' U, hyU, hU.preimage e.symm.continuous, by rw [hpre]; exact hqU,
        ((Homeomorph.setCongr hpre).trans H).trans (g.prodCongr (Homeomorph.refl _)), fun z =>
          congrArg e (hH (Homeomorph.setCongr hpre z))⟩
    exact hev.to_isEvenlyCovered_preimage
  · obtain ⟨f, hf, h1, h2⟩ := hq.deck y y' (e.injective h)
    exact ⟨f, hf, fun z => congrArg e (h1 z), h2⟩

end QOU.HyperbolicVolume
