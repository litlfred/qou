/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ExistsEllipticMaps

/-!
# The second elliptic curve of Bring's curve

The integral of `(x₄/2) r` is a map to the plane modulo a lattice with `j = -5 · 29³ / 2⁵`.

Archimedean step: T3 `exists_elliptic_B`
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

theorem exists_elliptic_B {F : X.X → X.X → Fin 5 → ℂ} (hF : IsEmbedding F) {r : X.X → ℂ}
    (hr : ∀ p, IsResidue (F p p) (tangent F p) (r p)) (hv : ∀ x, OnCurve (F x x))
    (hω : form F r coeffB ∈ holomorphicForms X) {S : Set X.X} (hS : ∀ p, ∀ᶠ x in 𝓝[≠] p, x ∉ S)
    (hS0 : ∀ x ∉ S, F x x 4 ≠ 0 ∧ cb (F x x) ≠ 0 ∧ cy (F x x) ≠ 0) :
    ∃ τ : ℂ, 0 < τ.im ∧ jInv τ = -5 * 29 ^ 3 / 2 ^ 5 ∧ ∃ l : ℂ, l ≠ 0 ∧
      IsLattice ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
      ∃ u : X.X → ℂ, IsTorusMap ((AddMonoidHom.mulLeft l).comp (per τ)).range (form F r coeffB) u ∧
        ∀ x ∉ S, u x ∈ off ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
          wp ((AddMonoidHom.mulLeft l).comp (per τ)) (u x) = -100 * (F x x 4 / cb (F x x)) ^ 2 +
              25 / 3 ∧
          deriv (wp ((AddMonoidHom.mulLeft l).comp (per τ))) (u x) = 800 *
              cy (F x x) / cb (F x x) ^ 2 := by
  have hq : ∀ x ∉ S, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => F x x 4 / cb (F x x)) x
      ((-(2 * cy (F x x) * r x) / cb (F x x)) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) :=
          fun x hx => by
    obtain ⟨h4, hb, -⟩ := hS0 x hx
    have h1 := hasMFDerivAt_ratio hF (LinearMap.proj 4) cbL (p := x) hb
    refine h1.congr_mfderiv (congrArg (fun c : ℂ =>
        (c • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) ?_)
    have h2 := minor_cb (hr x)
    simp only [cbL_apply, LinearMap.proj_apply]
    field_simp
    linear_combination h2
  have k0 : ∀ x ∉ S, 800 * cy (F x x) / cb (F x x) ^ 2 ≠ 0 := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    simp only [ne_eq, div_eq_zero_iff, mul_eq_zero, pow_eq_zero_iff', hb, hy]
    norm_num
  have k1 : ∀ x ∉ S, ContinuousAt (fun x => 800 * cy (F x x) / cb (F x x) ^ 2) x := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    have c : ∀ e : (Fin 5 → ℂ) →ₗ[ℂ] ℂ, ContinuousAt (fun x => e (F x x) / cb (F x x)) x := fun e =>
      (hasMFDerivAt_ratio hF e cbL hb).continuousAt
    refine ((continuousAt_const (y := (800 : ℂ))).mul
        ((c ((LinearMap.proj 0 : (Fin 5 → ℂ) →ₗ[ℂ] ℂ) - LinearMap.proj 1)).mul
      (c ((LinearMap.proj 2 : (Fin 5 → ℂ) →ₗ[ℂ] ℂ) - LinearMap.proj 3)))).congr
      (Eventually.of_forall fun x => ?_)
    simp only [Pi.mul_apply, LinearMap.sub_apply, LinearMap.proj_apply, cy]
    ring
  have k2 : ∀ x ∉ S, (800 * cy (F x x) / cb (F x x) ^ 2) ^ 2 =
      4 * (-100 * (F x x 4 / cb (F x x)) ^ 2 + 25 / 3) ^ 3 - 14500 / 3 *
          (-100 * (F x x 4 / cb (F x x)) ^ 2 + 25 / 3) - -2105000 / 27 := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    have e := genus_two (by norm_num) (hv x)
    field_simp
    linear_combination 29160000 * e
  have k3 : ∀ x ∉ S, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => -100 * (F x x 4 / cb (F x x)) ^ 2 + 25 / 3) x
      ((800 * cy (F x x) / cb (F x x) ^ 2) • form F r coeffB x) := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    have h7 : HasDerivAt (fun z : ℂ => -100 * z ^ 2 + 25 / 3) (-100 * (2 * (F x x 4 / cb (F x x))))
        (F x x 4 / cb (F x x)) := by
      have := ((hasDerivAt_id (F x x 4 / cb (F x x))).pow 2).const_mul (-100 :
          ℂ) |>.add_const (25 / 3 : ℂ)
      simpa [mul_assoc] using this
    refine (h7.hasFDerivAt.hasMFDerivAt.comp x (hq x hx)).congr_mfderiv ?_
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show ((-(2 * cy (F x x) * r x) / cb (F x x)) * 1) * (-100 * (2 * (F x x 4 / cb (F x x)))) = _ *
        (((∑ i, coeffB i * F x x i) * r x) * 1)
    rw [Fin.sum_univ_five]
    simp only [coeffB, Matrix.cons_val]
    ring
  obtain ⟨τ, h1, h2, l, h3, h4, u, h5, h6⟩ := exists_elliptic_map hω hS
    (g₂ := 14500 / 3) (g₃ := -2105000 / 27) (by norm_num) k0 k1 k2 k3
  exact ⟨τ, h1, by linear_combination (-1 / 51200000000) * h2, l, h3, h4, u, h5, h6⟩

end RiemannSurfaceField
