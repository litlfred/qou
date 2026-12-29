import QOU.Transcendental.MathlibExt.KillingRigidity.EqZeroOfNormFderivLe

/-!
# Step 2 of 8: `exists_lower_bound`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.exists_lower_bound`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- A positive definite form is bounded below on nearby forms too. -/
theorem exists_lower_bound [FiniteDimensional ℝ E] (hC : 0 < C)
    (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖) {g : E → H} {o : E}
    (hg : ContinuousAt g o) (hpos : ∀ v, v ≠ 0 → 0 < T (g o) v v) :
    ∃ c > 0, ∀ᶠ u in 𝓝 o, ∀ w, c * ‖w‖ ^ 2 ≤ T (g u) w w := by
  obtain ⟨c, hc, h⟩ : ∃ c > 0, ∀ w, c * ‖w‖ ^ 2 ≤ T (g o) w w := by
    rcases (sphere (0 : E) 1).eq_empty_or_nonempty with h | h
    · refine ⟨1, one_pos, fun w => ?_⟩
      have : w = 0 := by
        by_contra hw
        have : ‖w‖⁻¹ • w ∈ sphere (0 : E) 1 := by
          rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
            inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw)]
        rw [h] at this
        exact this
      simp [this]
    · obtain ⟨x, hx, hmin⟩ := (isCompact_sphere (0 : E) 1).exists_isMinOn h
        (f := fun w => T (g o) w w) (by fun_prop)
      have hx0 : x ≠ 0 := by
        rintro rfl
        simp at hx
      refine ⟨T (g o) x x, hpos x hx0, fun w => ?_⟩
      by_cases hw : w = 0
      · simp [hw]
      have hn := norm_ne_zero_iff.mpr hw
      have h1 : T (g o) x x ≤ T (g o) (‖w‖⁻¹ • w) (‖w‖⁻¹ • w) := hmin (by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn])
      rw [map_smul, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at h1
      calc _ ≤ (‖w‖⁻¹ * (‖w‖⁻¹ * T (g o) w w)) * ‖w‖ ^ 2 :=
            mul_le_mul_of_nonneg_right h1 (sq_nonneg _)
        _ = (‖w‖⁻¹ * ‖w‖) ^ 2 * T (g o) w w := by ring
        _ = _ := by rw [inv_mul_cancel₀ hn, one_pow, one_mul]
  refine ⟨c / 2, half_pos hc, ?_⟩
  filter_upwards [hg.eventually (ball_mem_nhds (g o) (show 0 < c / 2 / C by positivity))]
    with u hu w
  replace hu := (lt_div_iff₀ hC).mp ((dist_eq_norm (g u) (g o)).symm.trans_lt hu)
  have h1 : |T (g u - g o) w w| ≤ c / 2 * ‖w‖ ^ 2 := by
    calc _ ≤ C * ‖g u - g o‖ * ‖w‖ * ‖w‖ := hT _ _ _
      _ = ‖g u - g o‖ * C * ‖w‖ ^ 2 := by ring
      _ ≤ _ := by gcongr
  rw [map_sub, ContinuousLinearMap.sub_apply, ContinuousLinearMap.sub_apply] at h1
  linarith [h w, (abs_le.mp h1).1]

end MathlibExt.LocalAction
