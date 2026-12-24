import QOU.Transcendental.HyperbolicVolume.Geometry

/-!
# Points of `H³` at bounded distance

A point at distance at most `C` from `(z₀, t₀)` has height at most `2 t₀ cosh C`, and its projection to
`ℂ` is at most that far from `z₀`.

Archimedean step: T3 near
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex QOU.FluidDynamics

/-- The coordinates of a point within `C` of `q`. -/
theorem near {p q : H3} {C : ℝ} (h : dist p q ≤ C) :
    p.t ≤ 2 * Real.cosh C * q.t ∧ ‖p.z - q.z‖ ≤ 2 * Real.cosh C * q.t := by
  have hp := p.pos
  have hq := q.pos
  have hc : Real.cosh (dist p q) ≤ Real.cosh C :=
    Real.cosh_le_cosh.2 (by rwa [abs_of_nonneg dist_nonneg, abs_of_nonneg (dist_nonneg.trans h)])
  have e : ‖p.z - q.z‖ ^ 2 + p.t ^ 2 + q.t ^ 2 ≤ 2 * Real.cosh C * q.t * p.t := by
    have h1 : ‖p.z - q.z‖ ^ 2 + p.t ^ 2 + q.t ^ 2 = 2 * Real.cosh (dist p q) * q.t * p.t := by
      rw [H3.cosh_dist]; field_simp; ring
    rw [h1]
    gcongr
  have h1 : p.t ≤ 2 * Real.cosh C * q.t :=
    le_of_mul_le_mul_right (by nlinarith [sq_nonneg ‖p.z - q.z‖]) hp
  refine ⟨h1, ?_⟩
  have h2 : ‖p.z - q.z‖ ^ 2 ≤ (2 * Real.cosh C * q.t) ^ 2 := by nlinarith
  exact (abs_le_of_sq_le_sq' h2 (hp.le.trans h1)).2

end QOU.HyperbolicVolume
