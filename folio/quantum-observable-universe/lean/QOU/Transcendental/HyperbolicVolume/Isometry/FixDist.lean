import QOU.Transcendental.HyperbolicVolume.Isometry.FixT

/-!
# The isometries of H³: `fix_dist`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `fix_dist`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- It keeps the horizontal distance of two points. -/
theorem fix_dist {ψ : H3 → H3} (hψ : ∀ p q, dist (ψ p) (ψ q) = dist p q) (hO : ψ pO = pO)
    (hQ : ψ pQ = pQ) (p w : H3) : ‖(ψ p).z - (ψ w).z‖ = ‖p.z - w.z‖ := by
  have h1 := eq_of_dist (hψ p w)
  rw [(fix_t hψ hO hQ p).1, (fix_t hψ hO hQ w).1] at h1
  have := p.pos; have := w.pos
  have h2 := mul_right_cancel₀ (by positivity : p.t * w.t ≠ 0) h1
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (by linarith)

end QOU.HyperbolicVolume
