/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# The derivative of a symmetry at a fixed point

Let an even permutation `g` fix the point `p` of Bring's curve, and let it multiply the coordinates
of `p` by `l`. Then the derivative of the symmetry at `p` is the multiplication by `l`.

**Why.** The symmetry permutes the coordinate forms, so it multiplies the values of all forms at `p`
by `l`, and some form is not zero at `p`.

Archimedean step: T2 `BringSetup.hasMFDerivAt_act`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.hasMFDerivAt_act {g : Perm (Fin 5)} (hg : Perm.sign g = 1) {p : X.X}
    (hp : B.S.act g p = p) {l : ℂ} (hl : ∀ i, B.F p p (g⁻¹ i) = l * B.F p p i) :
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (B.S.act g) p (l • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
  obtain ⟨j, hj⟩ : ∃ j, B.F p p j ≠ 0 := by
    by_contra h
    push Not at h
    exact B.model.ne p (funext h)
  have h1 := (B.diff g p).hasMFDerivAt
  refine h1.congr_mfderiv ?_
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  have h2 := congrArg (fun ω : TangentSpace 𝓘(ℂ) p →L[ℂ] ℂ => ω (1 : ℂ))
    (congrFun (B.pull g (Pi.single j 1)) p)
  set m : ℂ := (mfderiv 𝓘(ℂ) 𝓘(ℂ) (B.S.act g) p : ℂ →L[ℂ] ℂ) (1 : ℂ) with hm
  have h3 : (((∑ i, (Pi.single j 1 : Fin 5 → ℂ) i * B.F (B.S.act g p) (B.S.act g p) i) *
      B.r (B.S.act g p)) * m) =
      ((Perm.sign g : ℤ) : ℂ) *
        (((∑ i, (Pi.single j 1 : Fin 5 → ℂ) (g i) * B.F p p i) * B.r p) * 1) := h2
  have h4 : ∑ i, (Pi.single j 1 : Fin 5 → ℂ) (g i) * B.F p p i = l * B.F p p j := by
    rw [← hl, ← Equiv.sum_comp g⁻¹]
    simp [Pi.single_apply]
  rw [hp, hg, h4] at h3
  simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
      ite_true,
    Units.val_one, Int.cast_one, mul_one] at h3
  show m = l * 1
  refine mul_left_cancel₀ (mul_ne_zero hj (B.rnz p)) ?_
  linear_combination h3

end RiemannSurfaceField
