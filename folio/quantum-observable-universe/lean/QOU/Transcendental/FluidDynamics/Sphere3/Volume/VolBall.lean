import QOU.Transcendental.FluidDynamics.Sphere3.Volume.VolumeCone

/-!
# The volume of a ball in the 3-sphere: `vol_ball`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `vol_ball`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- **The volume of a ball in `S³`.** -/
theorem vol_ball (p : S3) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    vol (Metric.ball p R) = ENNReal.ofReal (2 * π * (R - sin R * cos R)) := by
  have hemb : MeasurableEmbedding toSphere := isClosedEmbedding_toSphere.measurableEmbedding
  have hcone : Ioo (0 : ℝ) 1 • ((↑) '' (toSphere '' Metric.ball p R) : Set E4) = cone p.v R := by
    ext x
    constructor
    · rintro ⟨s, hs, _, ⟨_, ⟨q, hq, rfl⟩, rfl⟩, rfl⟩
      have h1 := (mem_ball_iff p q hR hRπ).1 hq
      have h2 : ‖s • q.v‖ = s := by rw [norm_smul, q.norm_v, mul_one, Real.norm_of_nonneg hs.1.le]
      change 0 < ‖s • q.v‖ ∧ ‖s • q.v‖ < 1 ∧ cos R * ‖s • q.v‖ < ⟪p.v, s • q.v⟫
      rw [h2, inner_smul_right, mul_comm]
      exact ⟨hs.1, hs.2, mul_lt_mul_of_pos_left h1 hs.1⟩
    · rintro ⟨h1, h2, h3⟩
      have hn : ‖‖x‖⁻¹ • x‖ = 1 := by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ h1.ne']
      refine ⟨‖x‖, ⟨h1, h2⟩, ‖x‖⁻¹ • x, ⟨_, ⟨⟨‖x‖⁻¹ • x, hn⟩, ?_, rfl⟩, rfl⟩, ?_⟩
      · rw [mem_ball_iff _ _ hR hRπ, inner_smul_right, inv_mul_eq_div, lt_div_iff₀ h1]; exact h3
      · change ‖x‖ • ‖x‖⁻¹ • x = x
        rw [smul_smul, mul_inv_cancel₀ h1.ne', one_smul]
  rw [vol, hemb.comap_apply, Measure.toSphere_apply' _
    (hemb.measurableSet_image.2 Metric.isOpen_ball.measurableSet), hcone, volume_cone p.norm_v hR hRπ,
    finrank_euclideanSpace_fin, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
  congr 1
  push_cast; ring

end QOU.FluidDynamics.S3
