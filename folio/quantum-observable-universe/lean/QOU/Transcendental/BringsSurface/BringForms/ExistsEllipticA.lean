/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ExistsEllipticMaps

/-!
# The first elliptic curve of Bring's curve

The integral of `-(b/2) r` is a map to the plane modulo a lattice with `j = -25/2`.

Archimedean step: T3 `exists_elliptic_A`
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

theorem exists_elliptic_A {F : X.X → X.X → Fin 5 → ℂ} (hF : IsEmbedding F) {r : X.X → ℂ}
    (hr : ∀ p, IsResidue (F p p) (tangent F p) (r p)) (hv : ∀ x, OnCurve (F x x))
    (hω : form F r coeffA ∈ holomorphicForms X) {S : Set X.X} (hS : ∀ p, ∀ᶠ x in 𝓝[≠] p, x ∉ S)
    (hS0 : ∀ x ∉ S, F x x 4 ≠ 0 ∧ cb (F x x) ≠ 0 ∧ cy (F x x) ≠ 0) :
    ∃ τ : ℂ, 0 < τ.im ∧ jInv τ = -25 / 2 ∧ ∃ l : ℂ, l ≠ 0 ∧
      IsLattice ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
      ∃ u : X.X → ℂ, IsTorusMap ((AddMonoidHom.mulLeft l).comp (per τ)).range (form F r coeffA) u ∧
        ∀ x ∉ S, u x ∈ off ((AddMonoidHom.mulLeft l).comp (per τ)) ∧
          wp ((AddMonoidHom.mulLeft l).comp (per τ)) (u x) = (cb (F x x) / F x x 4) ^ 2 + 10 / 3 ∧
          deriv (wp ((AddMonoidHom.mulLeft l).comp (per τ))) (u x) =
              -(8 * cb (F x x) * cy (F x x)) / F x x 4 ^ 3 := by
  have hq : ∀ x ∉ S, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => cb (F x x) / F x x 4) x
      ((2 * cy (F x x) * cb (F x x) * r x / F x x 4 ^ 2) • ContinuousLinearMap.id ℂ ℂ :
          ℂ →L[ℂ] ℂ) := fun x hx => by
    obtain ⟨h4, hb, -⟩ := hS0 x hx
    have h1 := hasMFDerivAt_ratio hF cbL (LinearMap.proj 4) (p := x) h4
    refine h1.congr_mfderiv (congrArg (fun c : ℂ =>
        (c • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) ?_)
    have h2 := minor_cb (hr x)
    simp only [cbL_apply, LinearMap.proj_apply]
    field_simp
    linear_combination -h2
  have k0 : ∀ x ∉ S, -(8 * cb (F x x) * cy (F x x)) / F x x 4 ^ 3 ≠ 0 := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    simp only [ne_eq, div_eq_zero_iff, mul_eq_zero, pow_eq_zero_iff', neg_eq_zero, h4, hb, hy]
    norm_num
  have k1 : ∀ x ∉ S, ContinuousAt (fun x => -(8 * cb (F x x) * cy (F x x)) / F x x 4 ^ 3) x := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    have c : ∀ e : (Fin 5 → ℂ) →ₗ[ℂ] ℂ, ContinuousAt (fun x => e (F x x) / F x x 4) x := fun e =>
      (hasMFDerivAt_ratio hF e (LinearMap.proj 4) h4).continuousAt
    refine ((continuousAt_const (y :=
        (-8 : ℂ))).mul (((c cbL).mul (c ((LinearMap.proj 0 : (Fin 5 → ℂ) →ₗ[ℂ] ℂ) -
        LinearMap.proj 1))).mul
      (c ((LinearMap.proj 2 : (Fin 5 → ℂ) →ₗ[ℂ] ℂ) - LinearMap.proj 3)))).congr
      (Eventually.of_forall fun x => ?_)
    simp only [Pi.mul_apply, cbL_apply, LinearMap.sub_apply, LinearMap.proj_apply, cy]
    ring
  have k2 : ∀ x ∉ S, (-(8 * cb (F x x) * cy (F x x)) / F x x 4 ^ 3) ^ 2 =
      4 * ((cb (F x x) / F x x 4) ^ 2 + 10 / 3) ^ 3 - 100 / 3 *
          ((cb (F x x) / F x x 4) ^ 2 + 10 / 3) - 11800 / 27 := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    have e := genus_two (by norm_num) (hv x)
    field_simp
    linear_combination 2916 * e
  have k3 : ∀ x ∉ S, HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => (cb (F x x) / F x x 4) ^ 2 + 10 / 3) x
      ((-(8 * cb (F x x) * cy (F x x)) / F x x 4 ^ 3) • form F r coeffA x) := by
    intro x hx
    obtain ⟨h4, hb, hy⟩ := hS0 x hx
    have h7 : HasDerivAt (fun z : ℂ =>
        z ^ 2 + 10 / 3) (2 * (cb (F x x) / F x x 4)) (cb (F x x) / F x x 4) := by
      have := ((hasDerivAt_id (cb (F x x) / F x x 4)).pow 2).add_const (10 / 3 : ℂ)
      simpa [mul_assoc] using this
    refine (h7.hasFDerivAt.hasMFDerivAt.comp x (hq x hx)).congr_mfderiv ?_
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show ((2 * cy (F x x) * cb (F x x) * r x / F x x 4 ^ 2) * 1) * (2 * (cb (F x x) / F x x 4)) =
        _ * (((∑ i, coeffA i * F x x i) * r x) * 1)
    rw [Fin.sum_univ_five]
    simp only [coeffA, Matrix.cons_val, cb]
    ring
  obtain ⟨τ, h1, h2, l, h3, h4, u, h5, h6⟩ := exists_elliptic_map hω hS
    (g₂ := 100 / 3) (g₃ := 11800 / 27) (by norm_num) k0 k1 k2 k3
  exact ⟨τ, h1, by linear_combination (-1 / 5120000) * h2, l, h3, h4, u, h5, h6⟩

end RiemannSurfaceField
