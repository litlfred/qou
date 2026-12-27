/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.CardBiholoLe
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveBringIff
import QOU.MathlibExt.RiemannHurwitz.GenusFourMaximal
import QOU.MathlibExt.BringGenus.AutomorphismGroupAnyField

set_option autoImplicit false

/-!
# The automorphism group of a compact Riemann surface of genus 4: `card_biholo_genus_four`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `card_biholo_genus_four`
-/

open Filter Topology RiemannRoch MulAction
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

namespace RiemannSurfaceField

/-- **Genus 4.** A compact Riemann surface of genus 4 has at most 120 biholomorphic maps to itself. It has 120 exactly when it is
Bring's curve, and then they form the symmetric group `S₅`. The bound is attained: `BringSurface.exists_bring_surface`.

Cited result: s40879-023-00706-0#proposition:2.11 -/
theorem card_biholo_genus_four (X : CompactRiemannSurface) (hg : genus X = 4) :
    Finite (biholo X.X) ∧ Nat.card (biholo X.X) ≤ 120 ∧ (Nat.card (biholo X.X) = 120 ↔ IsCurve X bringEqs) ∧
      (IsCurve X bringEqs → Nonempty (biholo X.X ≃* Equiv.Perm (Fin 5))) := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  have hfin := (card_biholo_le X (by omega)).1
  obtain ⟨e, -, -⟩ := exists_mero_equiv X.X
  obtain ⟨Ψ, -, -⟩ := exists_biholo_equiv X.X
  let Φ : biholo X.X ≃* (CompactSurface.Mero X.X ≃ₐ[ℂ] CompactSurface.Mero X.X) := Ψ.trans (AlgEquiv.autCongr e.symm)
  obtain ⟨_, _, _, _, _, _, _⟩ := CompactSurface.exists_functionField X.X
  haveI : Finite (CompactSurface.Mero X.X ≃ₐ[ℂ] CompactSurface.Mero X.X) := Finite.of_equiv _ Φ.toEquiv
  have hc : Nat.card (biholo X.X) = Nat.card (⊤ : Subgroup (CompactSurface.Mero X.X ≃ₐ[ℂ] CompactSurface.Mero X.X)) :=
    (Nat.card_congr Φ.toEquiv).trans Subgroup.card_top.symm
  obtain ⟨h1, h2⟩ := card_le_of_genus_four (k := ℂ) (E := CompactSurface.Mero X.X) (CompactSurface.genus_eq.symm.trans hg) ⊤
  have h5 : IsCurve X bringEqs → Nonempty (biholo X.X ≃* Equiv.Perm (Fin 5)) := fun h => by
    obtain ⟨z, hz⟩ := CompactSurface.isCurve_bring_iff.1 h
    obtain ⟨φ, -⟩ := Hyperelliptic.IsBring.autEquivPerm' hz (by norm_num)
    exact ⟨Φ.trans φ.symm⟩
  refine ⟨hfin, hc ▸ h1, ⟨fun h => ?_, fun h => ?_⟩, h5⟩
  · obtain ⟨x, t, h3⟩ := h2 (hc ▸ h)
    obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := ℂ) (by norm_num : 5 ≠ 0)
    exact CompactSurface.isCurve_bring_iff.2 ⟨_, h3.isBring hζ (by norm_num) (by norm_num) (by norm_num)⟩
  · obtain ⟨s⟩ := h5 h
    rw [Nat.card_congr s.toEquiv, Nat.card_eq_fintype_card, Fintype.card_perm]
    rfl

end RiemannSurfaceField
