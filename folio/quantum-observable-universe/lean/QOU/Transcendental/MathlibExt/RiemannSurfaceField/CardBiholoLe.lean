/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsBiholoEquiv
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.MathlibExt.RiemannHurwitz.SimpleWeights

set_option autoImplicit false

/-!
# The automorphism group of a compact Riemann surface: `card_biholo_le`

Archimedean step: T3 `card_biholo_le`
-/

open Filter Topology RiemannRoch MulAction
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

namespace RiemannSurfaceField

/-- **Hurwitz.** The group of biholomorphic maps of a compact Riemann surface of genus `g ≥ 2` is finite, and it has at most
`84 (g - 1)` elements. Here `g` is the dimension of the space of holomorphic differentials. -/
theorem card_biholo_le (X : CompactRiemannSurface) (hg : 2 ≤ genus X) :
    Finite (biholo X.X) ∧ Nat.card (biholo X.X) ≤ 84 * (genus X - 1) := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨e, -, -⟩ := exists_mero_equiv X.X
  obtain ⟨Ψ, -, -⟩ := exists_biholo_equiv X.X
  let Φ : biholo X.X ≃* (CompactSurface.Mero X.X ≃ₐ[ℂ] CompactSurface.Mero X.X) := Ψ.trans (AlgEquiv.autCongr e.symm)
  obtain ⟨_, _, _, _, _, _, _⟩ := CompactSurface.exists_functionField X.X
  rw [CompactSurface.genus_eq] at hg ⊢
  obtain ⟨h1, h2⟩ := card_autEquiv_le (k := ℂ) (F := CompactSurface.Mero X.X) hg
  exact ⟨Finite.of_equiv _ Φ.symm.toEquiv, (Nat.card_congr Φ.toEquiv).trans_le h2⟩

end RiemannSurfaceField
