/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringTheta

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_unique_theta`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `bring_unique_theta`
-/

open Filter Topology RiemannRoch MvPolynomial MulAction BringWeierstrassPoints Equiv EquivariantBijection

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **The unique invariant theta characteristic on the Riemann surface of Bring's curve.** Let `X` be a given Riemann surface of
Bring's curve. There is a divisor class `Θ` with `2 Θ` canonical that all biholomorphic maps leave invariant. For each subgroup `H`
of index at most 2 in the group of biholomorphic maps, every theta characteristic that `H` leaves invariant is equivalent to `Θ`.
The choice of the canonical divisor `K` does not matter, by `IsCanonical.isPrincipal_sub`.

Cited result: s40879-023-00706-0#corollary:5.10 -/
theorem bring_unique_theta : ∃ K Θ : X.X →₀ ℤ, IsCanonical 4 K ∧ IsPrincipal ((2 : ℤ) • Θ - K) ∧
    (∀ φ : biholo X.X, IsPrincipal (Θ.mapDomain (φ • ·) - Θ)) ∧
    ∀ H : Subgroup (biholo X.X), H = ⊤ ∨ H.index = 2 → ∀ D : X.X →₀ ℤ, IsPrincipal ((2 : ℤ) • D - K) →
      (∀ φ ∈ H, IsPrincipal (D.mapDomain (φ • ·) - D)) → IsPrincipal (D - Θ) := by
  obtain ⟨σ, _, _, _, _, _, _, _, _, _, _, K, Θ, hσ, -, -, -, -, -, -, -, -, -, -, -, -, -, hK, -, -, -, h2, hinv, huniq⟩ :=
    bring_theta X hX
  refine ⟨K, Θ, hK, h2, hinv, fun H hH D hD hτ => huniq D hD (hτ σ ?_)⟩
  rcases hH with rfl | hH
  · exact Subgroup.mem_top σ
  · have h1 : σ = (σ ^ 2) ^ 3 := by
      have h5 : σ ^ 5 = 1 := hσ ▸ pow_orderOf_eq_one σ
      rw [← pow_mul, show 2 * 3 = 5 + 1 from rfl, pow_succ, h5, one_mul]
    rw [h1]
    exact H.pow_mem (Subgroup.sq_mem_of_index_two hH σ) 3

end RiemannSurfaceField
