import QOU.Transcendental.MathlibExt.DilogReflection.TendstoLiTwoOneSubNhdsWithinLtOne
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `tendsto_log_mul_log_one_sub_nhdsWithin_lt_one`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- Boundary limit `log x · log(1-x) → 0` as `x → 1⁻`.  Reduce to `u = 1-x → 0⁺`
    and squeeze `|log(1-u)·log u| ≤ 2·|log u · u| → 0`. -/
theorem tendsto_log_mul_log_one_sub_nhdsWithin_lt_one :
    Tendsto (fun x => Real.log x * Real.log (1 - x)) (𝓝[<] (1 : ℝ)) (𝓝 0) := by
  -- the u → 0⁺ statement
  have hcomp : Tendsto (fun u : ℝ => Real.log (1 - u) * Real.log u)
      (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    have hbaseline : Tendsto (fun u : ℝ => 2 * |Real.log u * u|) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
      have h0 := tendsto_log_mul_rpow_nhdsGT_zero (r := 1) one_pos
      have h1 : Tendsto (fun u : ℝ => Real.log u * u) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
        refine h0.congr' (Filter.Eventually.of_forall (fun u => ?_))
        rw [Real.rpow_one]
      simpa using (h1.abs.const_mul 2)
    have hmem2 : Set.Ioo (0 : ℝ) (1 / 2) ∈ 𝓝[>] (0 : ℝ) := by
      have := inter_mem_nhdsWithin (Set.Ioi (0 : ℝ))
        (Iio_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))
      rwa [Set.Ioi_inter_Iio] at this
    refine squeeze_zero_norm' ?_ hbaseline
    filter_upwards [hmem2] with u hu
    obtain ⟨hu0, hu2⟩ := hu
    have h1u : (0 : ℝ) < 1 - u := by linarith
    have hlognonpos : Real.log (1 - u) ≤ 0 := Real.log_nonpos (by linarith) (by linarith)
    have h1une : (1 : ℝ) - u ≠ 0 := ne_of_gt h1u
    have heq : (1 : ℝ) - (1 - u)⁻¹ = -u / (1 - u) := by field_simp; ring
    have hle : -u / (1 - u) ≤ Real.log (1 - u) := heq ▸ Real.one_sub_inv_le_log_of_pos h1u
    have hlogbound : |Real.log (1 - u)| ≤ 2 * u := by
      rw [abs_of_nonpos hlognonpos]
      rw [neg_div] at hle
      have hstep : -Real.log (1 - u) ≤ u / (1 - u) := by linarith
      have hfrac : u / (1 - u) ≤ 2 * u := by
        rw [div_le_iff₀ h1u]; nlinarith
      linarith
    rw [Real.norm_eq_abs, abs_mul]
    calc |Real.log (1 - u)| * |Real.log u|
        ≤ (2 * u) * |Real.log u| :=
          mul_le_mul_of_nonneg_right hlogbound (abs_nonneg _)
      _ = 2 * |Real.log u * u| := by rw [abs_mul, abs_of_pos hu0]; ring
  -- transport back via x ↦ 1-x : 𝓝[<]1 → 𝓝[>]0
  have htend : Tendsto (fun x : ℝ => 1 - x) (𝓝[<] (1 : ℝ)) (𝓝[>] (0 : ℝ)) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have h : Tendsto (fun x : ℝ => 1 - x) (𝓝 (1 : ℝ)) (𝓝 0) := by
        have hcont : Continuous (fun x : ℝ => 1 - x) := continuous_const.sub continuous_id
        simpa using hcont.tendsto (1 : ℝ)
      exact h.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx
      simp only [Set.mem_Ioi]
      have : x < 1 := hx
      linarith
  have := hcomp.comp htend
  refine this.congr (fun x => ?_)
  simp only [Function.comp_apply, sub_sub_cancel]

end DilogReflection
