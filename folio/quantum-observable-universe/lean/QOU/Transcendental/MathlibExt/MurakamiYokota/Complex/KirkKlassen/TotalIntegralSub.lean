/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtTotal
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.KirkKlassen.EventuallyHasDerivAt

/-!
# The Chern–Simons integral over the exterior of the figure-eight knot

Archimedean step: T3 `exists_totalIntegral_sub`
-/

set_option autoImplicit false

open Complex Filter Topology MathlibExt.ChernSimonsForm

namespace MathlibExt.MurakamiYokota

/-- **The Chern–Simons integral along a path of flat connections over the knot exterior.** Let the
connections be in normal form on the boundary torus, where the meridian has the holonomy `u` and the
longitude has the holonomy `v`: the connection is `(u dx + v dy)/4πi · H` with `τ (H²) = -8π²`, as
for the trace and `H = 2πi diag (1, -1)`. Then for small `u` the integral of
`τ (A ∧ dA + 2/3 A ∧ A ∧ A)` over the exterior and `2 CS_u = 2 (S(u) - πiu - uv/4)` differ by a
constant. -/
theorem exists_totalIntegral_sub : ∃ ε : ℝ, 0 < ε ∧
    ∀ {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸] {ι : Type*} [Fintype ι] [DecidableEq ι]
      (τ : 𝔸 →L[ℂ] ℂ) (M : CubedManifold ι) (a : ι → ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (H : 𝔸)
      (u : ℝ → ℂ), (∀ x y, τ (x * y) = τ (y * x)) → τ (H * H) = -8 * Real.pi ^ 2 →
      Differentiable ℝ u → (∀ t, ‖u t‖ < ε) →
      NormalPath M a H (fun t => u t / (4 * Real.pi * I))
        (fun t => longitudeC (u t) / (4 * Real.pi * I)) →
      ∀ s t, totalIntegral τ a t - totalIntegral τ a s =
        2 * chernSimonsCS (u t) - 2 * chernSimonsCS (u s) := by
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1 eventually_hasDerivAt
  refine ⟨ε, hε, fun τ M a H u hτ hH hu hs h s t => ?_⟩
  have hp : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  have hd : ∀ r, HasDerivAt (fun r => totalIntegral τ a r - 2 * chernSimonsCS (u r)) 0 r := by
    intro r
    obtain ⟨h1, -, h3⟩ := hb (u r) (mem_ball_zero_iff.2 (hs r))
    have hur := (hu r).hasDerivAt
    have hv : HasDerivAt (fun r => longitudeC (u r)) (deriv longitudeC (u r) * deriv u r) r :=
      h1.hasDerivAt.comp r hur
    have hW := hasDerivAt_totalIntegral τ hτ h (hur.div_const (4 * Real.pi * I))
      (hv.div_const (4 * Real.pi * I))
    refine (hW.sub ((h3.comp r hur).const_mul 2)).congr_deriv ?_
    rw [hH]
    have h2 : (4 * Real.pi * I : ℂ) ^ 2 = -(16 * Real.pi ^ 2) := by
      rw [mul_pow, I_sq]
      ring
    set v' := deriv longitudeC (u r) * deriv u r with hv'
    have h4 : deriv u r / (4 * Real.pi * I) * (longitudeC (u r) / (4 * Real.pi * I)) -
        u r / (4 * Real.pi * I) * (v' / (4 * Real.pi * I)) =
        (deriv u r * longitudeC (u r) - u r * v') / (4 * Real.pi * I) ^ 2 := by ring
    rw [h4, h2]
    field_simp
    rw [hv']
    ring
  have hc := is_const_of_deriv_eq_zero (fun r => (hd r).differentiableAt)
    (fun r => (hd r).deriv) t s
  beta_reduce at hc
  linear_combination hc

end MathlibExt.MurakamiYokota
