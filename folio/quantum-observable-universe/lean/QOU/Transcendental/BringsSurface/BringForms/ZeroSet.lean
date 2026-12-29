/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.BringsSurface.BringForms.EventuallyLinearNe

/-!
# The zeros of a linear form on Bring's curve

A linear form `Σ aᵢ xᵢ` whose coefficients are not all equal is nonzero near every point of the
curve, except perhaps at the point itself.

Archimedean step: T3 `BringSetup.eventually_lin_ne`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

namespace RiemannSurfaceField

/-- The linear form with the coefficients `a`. -/
noncomputable def lin (a : Fin 5 → ℂ) : (Fin 5 → ℂ) →ₗ[ℂ] ℂ where
  toFun v := ∑ i, a i * v i
  map_add' v w := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum, mul_left_comm]

theorem BringSetup.eventually_lin_ne {X : CompactRiemannSurface} (B : BringSetup X) {a : Fin 5 → ℂ}
    (ha : ¬ ∀ i j, a i = a j) (q : X.X) : ∀ᶠ x in 𝓝[≠] q, ∑ i, a i * B.F x x i ≠ 0 := by
  obtain ⟨p, hp⟩ : ∃ p, lin a (B.F p p) ≠ 0 := by
    by_contra h
    push_neg at h
    exact ha (B.nz a h)
  exact eventually_linear_ne B.emb (lin a) hp q

end RiemannSurfaceField
