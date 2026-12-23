/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightFaithful
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoFaithful

/-!
# The side and cycle relations of an ideal gluing

Content sibling of `prop:ideal-gluing-presentation`: the presentation part of Poincaré's theorem
for placed ideal gluings, and the injectivity of Riley's representations of the groups of `4₁`
and `5₂`.

Archimedean step: T3 ideal_gluing_presentation
Ref: [ratcliffe] §11.2; [riley1975]
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyKnotGroups
open QOU.Core.RileyParabolicRepresentation
open QOU.Core.GeodesicHermitianMobius QOU.Core.QuaternionPoincare
open QOU.Archimedean.KnotComplementVolume
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep

universe u

/-- **`prop:ideal-gluing-presentation`.** Closed walks, side and cycle relations give an isomorphism onto
the group of the gluing; Riley's representations of `4₁` and `5₂` are injective. -/
theorem ideal_gluing_presentation :
    (∀ (n : ℕ) [NeZero n] (D : PlacedIdealGluing n), D.Conditions →
      ∀ (H : Type u) [Group H] (φ : H →* SL2C) (p : Fin n → Fin 4 → H),
      (∀ i k, φ (p i k) = D.pair i k) →
      (∀ i k, p (D.partner i k).1 (D.partner i k).2 = (p i k)⁻¹) →
      (∀ f : Flag n, f.2.1 ≠ f.2.2 → ∃ N, 0 < N ∧ D.toGluing.next^[N] f = f ∧
        (∀ m, 0 < m → m < N → D.toGluing.next^[m] f ≠ f) ∧
          cycleHol D.toGluing (fun x => p x.1 x.2) f N = 1) →
      (∀ h : H, Reach D.toGluing p 0 0 h) → Function.Injective φ ∧ φ.range = D.pairGroup) ∧
    Function.Injective (rileyHolonomy₄₁Of omega_sq_add) ∧
    Function.Injective (rileyHolonomy₅₂ hu₀) :=
  ⟨fun _ _ D hC _ _ φ p h1 h2 h3 h4 => placed_presentation_injective D hC φ p h1 h2 h3 h4,
    rileyHolonomy₄₁_injective_free.1, rileyHolonomy₅₂_injective_free.1⟩

end QOU.Archimedean.KnotComplementPoincare
