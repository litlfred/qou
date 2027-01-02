/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetupSubMemAct
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.MathlibExt.FormPrimitive.FixedPoint

/-!
# A primitive modulo a lattice is invariant under a permutation with a fixed point

Let the form with the coefficients `a` be invariant under a permutation of the coordinates that has
a fixed point on the curve. Then its primitive modulo a group `Λ` is invariant, modulo `Λ`.

Archimedean step: T2 `BringSetup.sub_mem_of_comp`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open MathlibExt.FormPrimitive QOU.Brings.CurveChambers QOU.Brings.QuinticRoots

namespace RiemannSurfaceField

/-- Two points whose coordinates, scaled to `x₄ = -1`, agree up to a permutation. -/
theorem BringSetup.sub_mem_of_comp {X : CompactRiemannSurface} (B : BringSetup X) {Λ :
    AddSubgroup ℂ}
    {u : X.X → ℂ} {σ : Perm (Fin 5)} (h : ∀ x, u (B.S.act σ⁻¹ x) - u x ∈ Λ) {x y : X.X}
    (x4 : B.F x x 4 ≠ 0)
    (e : -(B.F y y 4)⁻¹ • B.F y y = (-(B.F x x 4)⁻¹ • B.F x x) ∘ ⇑σ) : u x - u y ∈ Λ := by
  have h1 : B.S.act σ⁻¹ x = y := by
    obtain ⟨c, -, h2⟩ := B.S.act_spec σ⁻¹ x
    rw [inv_inv] at h2
    refine B.model.inj _ _ (c * (B.F x x 4 * (B.F y y 4)⁻¹)) (h2.trans ?_)
    funext i
    have h3 := congrFun e i
    simp only [Pi.smul_apply, Function.comp_apply, smul_eq_mul] at h3 ⊢
    have h4 : B.F x x (σ i) = B.F x x 4 * ((B.F y y 4)⁻¹ * B.F y y i) := by
      rw [show (B.F y y 4)⁻¹ * B.F y y i = (B.F x x 4)⁻¹ * B.F x x (σ i) by linear_combination -h3,
        mul_inv_cancel_left₀ x4]
    rw [h4]
    ring
  rw [← h1, ← neg_sub]
  exact Λ.neg_mem (h x)

end RiemannSurfaceField
