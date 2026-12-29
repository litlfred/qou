/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsBiholoEquiv
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsProjection
import QOU.MathlibExt.RiemannHurwitz.QuotientByGroup

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

/-!
# Quotients of Riemann surfaces: `riemann_hurwitz_quotient`

Archimedean step: T3 `riemann_hurwitz_quotient`
-/

open Filter Topology RiemannSurfaceField MulAction RiemannRoch Polynomial
open QOU.BringsSurface.ReyesCaroccaWeierstrass
open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

/-- **The formula of Riemann and Hurwitz for the quotient of a compact Riemann surface by a finite group.** Let `H` be a finite group of
biholomorphic maps of any compact Riemann surface `X`. The quotient is a compact Riemann surface `Y` with a holomorphic projection `π`
whose fibres are the orbits, and `2 g(X) - 2 = |H| (2 g(Y) - 2) + ∑ (|Stab p| - 1)`. Here `g` is the dimension of the space of
holomorphic differentials, and `T` contains the finitely many points with a non-trivial stabiliser. -/
theorem riemann_hurwitz_quotient (X : CompactRiemannSurface) (H : Subgroup (biholo X.X)) [Finite H] :
    ∃ (Y : CompactRiemannSurface) (π : X.X → Y.X) (T : Finset X.X),
      MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π ∧ Function.Surjective π ∧ (∀ p p', π p = π p' ↔ p ∈ orbit H p') ∧
      (∀ p ∉ T, stabilizer H p = ⊥) ∧
      (2 * QOU.BringsSurface.ReyesCaroccaCorrected.genus X - 2 : ℤ) =
        Nat.card H * (2 * QOU.BringsSurface.ReyesCaroccaCorrected.genus Y - 2) + ∑ p ∈ T, (Nat.card (stabilizer H p) - 1 : ℕ) := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨Y, π, Θ, h1, h2, h3, h4, h5⟩ := exists_projection X H
  haveI : IsManifold 𝓘(ℂ) 1 Y.X := Y.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨eX, -, heX⟩ := exists_mero_equiv X.X
  obtain ⟨eY, -, heY⟩ := exists_mero_equiv Y.X
  obtain ⟨Ψ, -, hord⟩ := exists_biholo_equiv X.X
  let Ψ' : biholo X.X ≃* (CompactSurface.Mero X.X ≃ₐ[ℂ] CompactSurface.Mero X.X) := Ψ.trans (AlgEquiv.autCongr eX.symm)
  have hΨ' : ∀ φ F, Ψ' φ F = eX.symm (Ψ φ (eX F)) := fun _ _ => rfl
  let Θ' : CompactSurface.Mero Y.X →ₐ[ℂ] CompactSurface.Mero X.X := (eX.symm : MeroFun X.X →ₐ[ℂ] CompactSurface.Mero X.X).comp (Θ.comp eY)
  have hΘ' : ∀ F, Θ' F = eX.symm (Θ (eY F)) := fun _ => rfl
  obtain ⟨_, _, _, _, _, _, _⟩ := CompactSurface.exists_functionField X.X
  letI : Algebra (CompactSurface.Mero Y.X) (CompactSurface.Mero X.X) := Θ'.toRingHom.toAlgebra
  haveI : IsScalarTower ℂ (CompactSurface.Mero Y.X) (CompactSurface.Mero X.X) := IsScalarTower.of_algebraMap_eq fun c => (Θ'.commutes c).symm
  haveI : Finite (H.map Ψ'.toMonoidHom) := Finite.of_equiv H (H.equivMapOfInjective Ψ'.toMonoidHom Ψ'.injective).toEquiv
  have hrange : ∀ F, F ∈ Set.range Θ' ↔ ∀ φ ∈ H, Ψ' φ F = F := fun F => by
    have h6 : F ∈ Set.range Θ' ↔ eX F ∈ Set.range Θ := by
      constructor
      · rintro ⟨G, rfl⟩
        exact ⟨eY G, by rw [hΘ', eX.apply_symm_apply]⟩
      · rintro ⟨G, hG⟩
        exact ⟨eY.symm G, by rw [hΘ', eY.apply_symm_apply, hG, eX.symm_apply_apply]⟩
    refine h6.trans ((h4 _).trans (forall₂_congr fun φ _ => ?_))
    rw [← fixes_iff φ (Ψ φ) (hord φ), hΨ', AlgEquiv.symm_apply_eq]
  obtain ⟨_, _, _, _, _, _, _, hq, -⟩ := exists_quotient_field (F := CompactSurface.Mero Y.X) (H.map Ψ'.toMonoidHom) fun f => by
    refine (hrange f).trans ⟨fun h σ hσ => ?_, fun h φ hφ => h _ ⟨φ, hφ, rfl⟩⟩
    obtain ⟨φ, hφ, rfl⟩ := hσ
    exact h φ hφ
  let pt := CompactSurface.pointEquiv X.X
  have hΨ : ∀ (φ : biholo X.X) p, pt (φ • p) = Ψ' φ • pt p := fun φ p => Subtype.ext (funext fun F => by
    change CompactSurface.ord (φ • p) F = CompactSurface.ord p ((Ψ' φ).symm F)
    obtain ⟨G, rfl⟩ := (Ψ' φ).surjective F
    rw [AlgEquiv.symm_apply_apply, ← heX, ← heX, hΨ', eX.apply_symm_apply, hord])
  let r : ∀ p, stabilizer H p ≃ stabilizer (H.map Ψ'.toMonoidHom) (pt p) := fun p =>
    (H.equivMapOfInjective Ψ'.toMonoidHom Ψ'.injective).toEquiv.subtypeEquiv fun φ => by
      rw [mem_stabilizer_iff, mem_stabilizer_iff]
      exact ⟨fun h => (hΨ φ.1 p).symm.trans (congrArg pt h), fun h => pt.injective ((hΨ φ.1 p).trans h)⟩
  obtain ⟨T, hT, hg⟩ := hq.hurwitz
  refine ⟨Y, π, T.map pt.symm.toEmbedding, h1, h2, h3, fun p hp => ?_, ?_⟩
  · have h7 : pt p ∉ T := fun h => hp (Finset.mem_map.2 ⟨pt p, h, pt.symm_apply_apply p⟩)
    have h8 := hT _ h7
    refine Subgroup.eq_bot_of_card_eq _ ((Nat.card_congr (r p)).trans ?_)
    rw [h8]; exact Subgroup.card_bot
  · rw [CompactSurface.genus_eq, CompactSurface.genus_eq, hg, Finset.sum_map, Subgroup.card_map_of_injective Ψ'.injective]
    refine congrArg _ (congrArg _ (Finset.sum_congr rfl fun ν _ => ?_))
    obtain ⟨p, rfl⟩ := pt.surjective ν
    change _ = Nat.card (stabilizer H (pt.symm (pt p))) - 1
    rw [pt.symm_apply_apply, Nat.card_congr (r p)]

end RiemannSurfaceQuotient
