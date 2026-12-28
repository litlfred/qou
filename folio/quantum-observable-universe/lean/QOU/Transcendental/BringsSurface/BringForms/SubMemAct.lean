/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.MathlibExt.FormPrimitive.FixedPoint

/-!
# A primitive modulo a lattice is invariant under a permutation with a fixed point

Let the form with the coefficients `a` be invariant under a permutation of the coordinates that has
a fixed point on the curve. Then its primitive modulo a group `Λ` is invariant, modulo `Λ`.

Archimedean step: T2 `BringSetup.sub_mem_act`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open MathlibExt.FormPrimitive QOU.Brings.CurveChambers QOU.Brings.QuinticRoots

namespace RiemannSurfaceField

theorem BringSetup.sub_mem_act {X : CompactRiemannSurface} (B : BringSetup X) {a : Fin 5 → ℂ}
    {Λ : AddSubgroup ℂ} {u : X.X → ℂ} (hu : IsTorusMap Λ (form B.F B.r a) u) (g : Perm (Fin 5))
    (ha : ∀ i, ((Perm.sign g : ℤ) : ℂ) * a (g i) = a i) {v : Fin 5 → ℂ} (hv0 : v ≠ 0) (hv : IsB v)
    {c : ℂ} (hc : v ∘ ⇑g⁻¹ = c • v) (x : X.X) : u (B.S.act g x) - u x ∈ Λ := by
  obtain ⟨p, l, hl, hp⟩ := B.model.surj v hv0 hv
  have h1 : B.S.act g p = p := by
    obtain ⟨d, -, h2⟩ := B.S.act_spec g p
    refine B.model.inj _ _ (d * c) (h2.trans ?_)
    have h3 : B.F p p = l⁻¹ • v := by rw [hp, smul_smul, inv_mul_cancel₀ hl, one_smul]
    rw [h3, show (l⁻¹ • v) ∘ ⇑g⁻¹ = l⁻¹ • (v ∘ ⇑g⁻¹) from rfl, hc]
    module
  refine hu.sub_mem_of_fixed (B.diff g) ((B.pull g a).trans ?_) h1 x
  funext y
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  show ((Perm.sign g : ℤ) : ℂ) * (((∑ i, a (g i) * B.F y y i) * B.r y) * 1) =
    ((∑ i, a i * B.F y y i) * B.r y) * 1
  rw [← mul_assoc, ← mul_assoc, Finset.mul_sum]
  simp only [← mul_assoc, ha]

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
