/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetupExistsIntegrals
import QOU.Transcendental.BringsSurface.BringForms.ActIntegral
import QOU.Transcendental.BringsSurface.BringForms.ExistsEllipticMaps

/-!
# The coordinate forms have primitives along each map from the triangle

A primitive of the form of `x₄` modulo a lattice lifts along a map `f` from the triangle. The
transposition of `xⱼ` and `x₄` gives the primitives of the other forms.

Archimedean step: T2 `BringSetup.sum_integrals`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

/-- The primitives of the coordinate forms that vanish at one point add up to `0`. -/
theorem BringSetup.sum_integrals {Z : Type*} [TopologicalSpace Z] [PreconnectedSpace Z] {f : Z →
    X.X}
    (hf : Continuous f) {z₀ : Z} {G : Fin 5 → Z → ℂ}
    (hG : ∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) f (G j)) (h0 : ∀ j, G j z₀ = 0) (z : Z) :
    ∑ j, G j z = 0 := by
  have h1 := IsPrimAlong.sum hG fun _ => 1
  have h2 : ∑ j : Fin 5, (1 : ℂ) • form B.F B.r (Pi.single j 1) = 0 := by
    rw [← B.form_eq_sum fun _ => 1]
    funext x
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show ((∑ i, 1 * B.F x x i) * B.r x) * 1 = 0
    simp only [one_mul]
    rw [(B.curve x).1, zero_mul, zero_mul]
  have h3 : IsPrimAlong (0 : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) f fun _ => 0 := fun z =>
    ⟨fun _ => 0, Filter.Eventually.of_forall fun x => hasMFDerivAt_const (0 : ℂ) x,
      Filter.Eventually.of_forall fun _ => rfl⟩
  rw [h2] at h1
  have h4 := h1.sub_eq hf h3 z z₀
  simpa [h0] using h4

end RiemannSurfaceField
