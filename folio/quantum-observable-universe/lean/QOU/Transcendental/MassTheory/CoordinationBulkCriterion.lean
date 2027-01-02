import QOU.Transcendental.MassTheory.CoordinationBulkCriterion.AffineNeSurfaceLaw

/-!

The earlier steps of this file are a chain of modules under `CoordinationBulkCriterion/`, one
archimedean step each (issue #12834).

Archimedean step: T3 powerSurface_hasBulk
-/

set_option autoImplicit false
namespace QOU.Mass.CoordinationBulkCriterion
open QOU.Mass.SurfaceExponentIsDimension

/-- **A sublinear power surface count has a bulk** — the compact-packing case, where the
`θ = 2/3` of `CoordinationSurfaceDeficit` lives (proved directly via explicit thresholds, zero
`Filter`/`Tendsto`). -/
theorem powerSurface_hasBulk (c θ : ℝ) (hc : 0 < c) (hθ0 : 0 < θ) (hθ1 : θ < 1) :
    HasBulk (fun A => c * A ^ θ) := by
  constructor
  · intro M
    let B : ℝ := max (M / c) 1
    have hB1 : (1 : ℝ) ≤ B := le_max_right _ _
    have hB_pos : 0 < B := lt_of_lt_of_le zero_lt_one hB1
    let A₀ : ℝ := B ^ (1 / θ)
    have hA₀_pos : 0 < A₀ := Real.rpow_pos_of_pos hB_pos _
    refine ⟨A₀, fun A hA => ?_⟩
    have hA_pos : 0 < A := lt_of_lt_of_le hA₀_pos hA
    have hpow_le : A₀ ^ θ ≤ A ^ θ := Real.rpow_le_rpow hA₀_pos.le hA hθ0.le
    have hA₀_θ : A₀ ^ θ = B := by
      dsimp only [A₀]
      rw [← Real.rpow_mul hB_pos.le, one_div_mul_cancel hθ0.ne', Real.rpow_one]
    rw [hA₀_θ] at hpow_le
    have hMc : M / c ≤ A ^ θ := le_trans (le_max_left _ _) hpow_le
    have hM : M ≤ c * A ^ θ := by
      have := mul_le_mul_of_nonneg_left hMc hc.le
      rwa [mul_div_cancel₀ M hc.ne'] at this
    exact hM
  · intro ε hε
    have hy : 0 < 1 - θ := sub_pos.mpr hθ1
    let δ : ℝ := ε / (2 * c)
    have hδ_pos : 0 < δ := div_pos hε (by positivity)
    let A₀ : ℝ := max 1 ((δ⁻¹) ^ (1 / (1 - θ)))
    have hA₀_1 : (1 : ℝ) ≤ A₀ := le_max_left _ _
    have hA₀_pos : 0 < A₀ := lt_of_lt_of_le zero_lt_one hA₀_1
    refine ⟨A₀, hA₀_pos, fun A hA => ?_⟩
    have hA_pos : 0 < A := lt_of_lt_of_le hA₀_pos hA
    have hA_ge : (δ⁻¹) ^ (1 / (1 - θ)) ≤ A := le_trans (le_max_right _ _) hA
    have hbase_pos : 0 < (δ⁻¹) ^ (1 / (1 - θ)) := Real.rpow_pos_of_pos (inv_pos.mpr hδ_pos) _
    have hpow_ge : ((δ⁻¹) ^ (1 / (1 - θ))) ^ (1 - θ) ≤ A ^ (1 - θ) :=
      Real.rpow_le_rpow hbase_pos.le hA_ge hy.le
    rw [← Real.rpow_mul (inv_pos.mpr hδ_pos).le, one_div_mul_cancel hy.ne', Real.rpow_one] at hpow_ge
    have hA_rpow_pos : 0 < A ^ (1 - θ) := Real.rpow_pos_of_pos hA_pos _
    have hinv_le : (A ^ (1 - θ))⁻¹ ≤ δ := by
      have := inv_anti₀ (inv_pos.mpr hδ_pos) hpow_ge
      rwa [inv_inv] at this
    have hrew : c * A ^ θ / A = c * (A ^ (1 - θ))⁻¹ := by
      rw [← Real.rpow_neg hA_pos.le, show -(1 - θ) = θ - 1 by ring, Real.rpow_sub hA_pos,
        Real.rpow_one]
      ring
    have hval_pos : 0 < c * A ^ θ / A := by
      have : 0 < A ^ θ := Real.rpow_pos_of_pos hA_pos _
      positivity
    dsimp only
    rw [Ring.inverse_eq_inv', ← div_eq_mul_inv, abs_of_pos hval_pos, hrew]
    calc c * (A ^ (1 - θ))⁻¹
        ≤ c * δ := mul_le_mul_of_nonneg_left hinv_le hc.le
      _ = ε / 2 := by
          dsimp only [δ]
          field_simp
      _ < ε := half_lt_self hε

end QOU.Mass.CoordinationBulkCriterion
