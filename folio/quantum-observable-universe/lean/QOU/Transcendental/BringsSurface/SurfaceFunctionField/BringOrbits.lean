/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsCanonicalIff
import MathlibExt.EquivariantBijection
import QOU.MathlibExt.RiemannHurwitz.BringOrbitsAndQuotients
import Mathlib.Analysis.Complex.Polynomial.Basic

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_orbits`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `bring_orbits`
-/

open Filter Topology RiemannRoch MvPolynomial MulAction BringWeierstrassPoints Equiv EquivariantBijection

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **The short orbits on the Riemann surface of Bring's curve.** Let `X` be a given Riemann surface of Bring's curve. The group of
biholomorphic maps has order 120. It has exactly three orbits of fewer than 120 points, and they have 24, 30 and 60 points.

Cited result: s40879-023-00706-0#proposition:3.1 -/
theorem bring_orbits : Nat.card (biholo X.X) = 120 ∧
    (∀ p : X.X, (orbit (biholo X.X) p).ncard ∈ ({24, 30, 60, 120} : Finset ℕ)) ∧
      ∀ n ∈ ({24, 30, 60} : Finset ℕ), ∃ p : X.X, (orbit (biholo X.X) p).ncard = n ∧
        ∀ p' : X.X, (orbit (biholo X.X) p').ncard = n → p' ∈ orbit (biholo X.X) p := by
  obtain ⟨F, z, pt, Ψ, -, -, hz, -, -, h⟩ := bring_model X hX
  obtain ⟨⟨h1, h2, h3⟩, -⟩ := hz.orbits_and_quotients
  refine ⟨(Nat.card_congr Ψ.toEquiv).trans h1, fun p => by rw [ncard_orbit_congr pt Ψ h]; exact h2 _, fun n hn => ?_⟩
  obtain ⟨ν, hν, hu⟩ := h3 n hn
  refine ⟨pt.symm ν, by rw [ncard_orbit_congr pt Ψ h, pt.apply_symm_apply, hν], fun p' hp' => ?_⟩
  rw [ncard_orbit_congr pt Ψ h] at hp'
  have := hu _ hp'
  rw [← pt.apply_symm_apply ν, ← image_orbit pt Ψ h] at this
  obtain ⟨q, hq, e⟩ := this
  rwa [← pt.injective e]

end RiemannSurfaceField
