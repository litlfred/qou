import QOU.Transcendental.HyperbolicVolume.FourVertex.ExistsAngleMod

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `norm_sub_circumcenter`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `norm_sub_circumcenter`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- The circumcentre of a positively oriented triangle. -/
noncomputable def circumcenter (u1 u2 u3 : ℂ) : ℂ :=
  u1 + ⟨(‖u2 - u1‖ ^ 2 * (u3 - u1).im - ‖u3 - u1‖ ^ 2 * (u2 - u1).im) / (2 * cross (u2 - u1) (u3 - u1)),
    ((u2 - u1).re * ‖u3 - u1‖ ^ 2 - (u3 - u1).re * ‖u2 - u1‖ ^ 2) / (2 * cross (u2 - u1) (u3 - u1))⟩

theorem norm_sub_circumcenter {u1 u2 u3 : ℂ} (hκ : cross (u2 - u1) (u3 - u1) ≠ 0) :
    ‖u2 - circumcenter u1 u2 u3‖ = ‖u1 - circumcenter u1 u2 u3‖ ∧
    ‖u3 - circumcenter u1 u2 u3‖ = ‖u1 - circumcenter u1 u2 u3‖ := by
  rw [cross_eq] at hκ
  simp only [sub_re, sub_im] at hκ
  have h2 : ‖u2 - circumcenter u1 u2 u3‖ ^ 2 = ‖u1 - circumcenter u1 u2 u3‖ ^ 2 := by
    simp only [circumcenter, sq_norm_eq, cross_eq, sub_re, sub_im, add_re, add_im]
    field_simp
    ring
  have h3 : ‖u3 - circumcenter u1 u2 u3‖ ^ 2 = ‖u1 - circumcenter u1 u2 u3‖ ^ 2 := by
    simp only [circumcenter, sq_norm_eq, cross_eq, sub_re, sub_im, add_re, add_im]
    field_simp
    ring
  exact ⟨(sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h2,
    (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h3⟩

end QOU.HyperbolicVolume
