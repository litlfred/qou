import QOU.Transcendental.HyperbolicVolume.Isometry.EqOfDist

/-!
# The isometries of H³: `fix_t`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `fix_t`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- An isometry that fixes `(0, 1)` and `(0, 2)` keeps the height and the distance to the axis. -/
theorem fix_t {ψ : H3 → H3} (hψ : ∀ p q, dist (ψ p) (ψ q) = dist p q) (hO : ψ pO = pO)
    (hQ : ψ pQ = pQ) (p : H3) : (ψ p).t = p.t ∧ ‖(ψ p).z‖ = ‖p.z‖ := by
  have h1 := eq_of_dist (hψ p pO); have h2 := eq_of_dist (hψ p pQ)
  rw [hO] at h1; rw [hQ] at h2
  simp only [pO, pQ, sub_zero] at h1 h2
  have h0 := p.pos; have h0' := (ψ p).pos
  have h3 : (ψ p).t = p.t := by nlinarith
  refine ⟨h3, ?_⟩
  rw [h3] at h1
  have h4 : ‖(ψ p).z‖ ^ 2 = ‖p.z‖ ^ 2 := by
    have := mul_right_cancel₀ (by positivity : p.t * 1 ≠ 0) h1
    linarith
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h4

end QOU.HyperbolicVolume
