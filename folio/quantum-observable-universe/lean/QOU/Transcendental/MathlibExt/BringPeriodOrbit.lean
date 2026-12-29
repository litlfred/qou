/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.GammaIff
import MathlibExt.BringHalfPlane
import QOU.Transcendental.MathlibExt.BringPeriodStabilizer
import QOU.Transcendental.MathlibExt.BringPeriodUnique
import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvOfRange

/-!
# All Riemann matrices of Bring's curve in Bring's half-plane

The Riemann matrices of a curve are the orbit of one of them under `Sp(8, ℤ)`: another symplectic
basis of the homology changes the matrix by an element of this group. Let `τ₀ P` have the values
`j(τ₀) = -5 · 29³ / 2⁵` and `j(5 τ₀) = -25/2`, as the period matrix of Bring's curve. Then all
matrices `τ₁ P` in its orbit have the same two values, and each element of `Sp(8, ℤ)` that maps such
a matrix into Bring's half-plane stabilizes the half-plane.

Archimedean step: T2 `riemann_matrix_values`
-/

set_option autoImplicit false

open Complex (I)

open scoped ComplexOrder

open SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine BringLineStabilizer

open MathlibExt.SingularModuli (jInv)

open MathlibExt.ModularInvariantOrbits

namespace MathlibExt.BringPeriodStabilizer

/-- **All Riemann matrices of Bring's curve in Bring's half-plane** have the same two values of `j`,
and Theorem 1 of Riera and Rodríguez holds for each of them. -/
theorem riemann_matrix_values {τ₀ τ₁ : ℂ} (h0 : 0 < τ₀.im) (hj : jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5)
    (hj5 : jInv (5 * τ₀) = -25 / 2) {N : Blocks E} (hN : IsSymplecticFor stdS N)
    (e : act (bc N) (τ₀ • polEnd) = τ₁ • (polEnd : Module.End ℂ (Fin 4 → ℂ))) (h1 : 0 < τ₁.im) :
    jInv τ₁ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ₁) = -25 / 2 ∧
      ∀ M : Blocks E, IsSymplecticFor stdS M → act (bc M) (τ₁ • polEnd) ∈ halfPlane I →
        (∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧ M = sE σ * gE a b c d) ∧
          ∀ Z ∈ halfPlane I, act (bc M) Z ∈ halfPlane I := by
  have h2 := smul_polEnd_mem_halfPlane_iff.2 h0
  obtain ⟨⟨σ, a, b, c, d, hdet, rfl⟩, -⟩ := mem_of_act_period h2 hj hN
    (e ▸ smul_polEnd_mem_halfPlane_iff.2 h1)
  have hdet' : (a : ℂ) * d - 5 * b * c = 1 := by exact_mod_cast hdet
  have hu : (5 * c * τ₀ + d : ℂ) ≠ 0 := fun h3 => by
    have h4 := congrArg Complex.im h3
    simp at h4
    rcases h4 with h4 | h4
    · subst h4
      simp at h3
      rw [h3] at hdet
      simp at hdet
    · exact h0.ne' h4
  rw [act_line σ a b c d τ₀ hu.isUnit, Ring.inverse_eq_inv'] at e
  have h5 : (a * τ₀ + b) * (5 * c * τ₀ + d : ℂ)⁻¹ = τ₁ := by
    have h6 := congrFun (LinearMap.congr_fun e eOne) 0
    have h7 : (polEnd (eOne : Fin 4 → ℂ)) 0 = 1 := by
      simp [polEnd, polC, eOne]; norm_num
    simpa [h7] using h6
  have h6 : τ₁ * (5 * c * τ₀ + d) = a * τ₀ + b := by rw [← h5, inv_mul_cancel_right₀ hu]
  obtain ⟨k1, k2⟩ := (gamma_iff h0 hj hj5 h1).1 ⟨a, b, c, d, hdet, h6⟩
  exact ⟨k1, k2, fun M hM hZ => mem_of_act_period (smul_polEnd_mem_halfPlane_iff.2 h1) k1 hM hZ⟩

end MathlibExt.BringPeriodStabilizer
