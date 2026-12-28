/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringCurveDerivatives
import QOU.Transcendental.BringsSurface.BringForms.ExistsIsPrim
import QOU.Transcendental.BringsSurface.BringForms.FormMem
import QOU.Transcendental.BringsSurface.BringForms.HasMFDerivAtRatio
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsLattice
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsTorusMap

/-!
# The integrals of two differentials of Bring's curve are maps to elliptic curves

Let `x₀, …, x₄` be homogeneous coordinates of Bring's curve with residue `r`, and let
`b = x₀ + x₁ - x₂ - x₃` and `y = (x₀ - x₁)(x₂ - x₃)`. The integral of `-(b/2) r` is a map to a
plane modulo a lattice with `j = -25/2`, and the integral of `(x₄/2) r` is a map to a plane modulo
a lattice with `j = -5 · 29³ / 2⁵`.

**Why.** With `X = b²/x₄²` and `Y = -4by/x₄³` the point `(X, Y)` lies on
`Y² = X³ + 10X² + 25X - 100`, and `dX / 2Y = -(b/2) r`. The curve is the plane modulo a lattice,
with `℘ = X + 10/3` and `℘' = 2Y`. The second curve is `Y² = X³ + 25X² - 1000X + 10000`, with
`X = -100x₄²/b²` and `Y = 400y/b²`.

Archimedean step: T3 `exists_elliptic_map`
-/

set_option autoImplicit false

open Filter Topology MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open MathlibExt.ModularInvariantOrbits MathlibExt.FormPrimitive BringEllipticQuotients

open MathlibExt.SingularModuli (jInv)

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The coordinate `b` as a linear form. -/
def cbL : (Fin 5 → ℂ) →ₗ[ℂ] ℂ where
  toFun := cb
  map_add' v w := by simp only [cb, Pi.add_apply]; ring
  map_smul' c v := by simp only [cb, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem cbL_apply (v : Fin 5 → ℂ) : cbL v = cb v := rfl

/-- The coefficients of the form of the first elliptic curve. -/
noncomputable def coeffA : Fin 5 → ℂ := ![-1 / 2, -1 / 2, 1 / 2, 1 / 2, 0]

/-- The coefficients of the form of the second elliptic curve. -/
noncomputable def coeffB : Fin 5 → ℂ := ![0, 0, 0, 0, 1 / 2]

/-- A function with the derivative `B ω` on a curve `B² = 4A³ - g₂A - g₃` gives a map to the plane
modulo a lattice with the invariants `g₂`, `g₃`. -/
theorem exists_elliptic_map {ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} (hω : ω ∈
    holomorphicForms X)
    {S : Set X.X} (hS : ∀ p, ∀ᶠ x in 𝓝[≠] p, x ∉ S) {g₂ g₃ : ℂ} (hg : g₂ ^ 3 - 27 * g₃ ^ 2 ≠ 0)
    {A B : X.X → ℂ} (hB0 : ∀ x ∉ S, B x ≠ 0) (hB : ∀ x ∉ S, ContinuousAt B x)
    (hAB : ∀ x ∉ S, B x ^ 2 = 4 * A x ^ 3 - g₂ * A x - g₃)
    (hA : ∀ x ∉ S, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) A x (B x • ω x)) :
    ∃ τ : ℂ, 0 < τ.im ∧ jInv τ * (g₂ ^ 3 - 27 * g₃ ^ 2) = 1728 * g₂ ^ 3 ∧ ∃ l : ℂ, l ≠ 0 ∧
      IsLattice ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
      ∃ u : X.X → ℂ, IsTorusMap ((AddMonoidHom.mulLeft l).comp (per τ)).range ω u ∧
        ∀ x ∉ S, u x ∈ off ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
          wp ((AddMonoidHom.mulLeft l).comp (per τ)) (u x) = A x ∧
          deriv (wp ((AddMonoidHom.mulLeft l).comp (per τ))) (u x) = B x := by
  obtain ⟨τ, h1, h2, l, h3, h4, h5, h6⟩ := exists_lattice hg
  exact ⟨τ, h1, h2, l, h3, h4, exists_isTorusMap h4 (exists_isPrim hω) hS hB0 hB
    (fun x hx => by rw [h5, h6]; exact hAB x hx) hA⟩

end RiemannSurfaceField
