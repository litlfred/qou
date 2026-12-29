import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.TendstoCutIntegral

/-!
# Cutoffs near the wall of a half space

Archimedean step: T3 `tendsto_deriv_cut_integral`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma tendsto_deriv_cut_integral {U K : Set V3} (hK : IsCompact K) (hU : MeasurableSet U)
    (hU0 : ∀ u ∈ U, 0 < u 0) (hK0 : ∀ u ∈ K, 0 ≤ u 0) {W : V3 → ℝ} (hW : ContinuousOn W K)
    (hW0 : ∀ u ∉ K, W u = 0) (hz : ∀ u ∈ K, u 0 = 0 → W u = 0) :
    Tendsto (fun n => ∫ u in U, deriv (cut n) (u 0) * W u) atTop (𝓝 0) := by
  obtain ⟨C, hC, hCn⟩ := exists_deriv_cut_le
  obtain ⟨R, hR⟩ := hK.isBounded.exists_norm_le
  let R' := max R 0
  have hR' : 0 ≤ R' := le_max_right _ _
  refine Metric.tendsto_atTop.2 fun ε hε => ?_
  let B : ℝ := C * (2 * (2 * R') ^ 2) + 1
  have hB : 0 < B := by positivity
  obtain ⟨δ, hδ, hsm⟩ := exists_small_near_wall hK (p := fun u : V3 => u 0)
    (by fun_prop : Continuous fun u : V3 => u 0).continuousOn hW hK0 hz (div_pos hε hB)
  have h1 : Tendsto (fun n : ℕ => 2 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.eventually (gt_mem_nhds hδ))
  refine ⟨N, fun n hn => ?_⟩
  rw [dist_zero_right]
  have hnp : (0 : ℝ) < n + 1 := by positivity
  let S : Set V3 := {u | ‖u‖ ≤ R' ∧ 0 ≤ u 0 ∧ u 0 ≤ 2 / (n + 1)}
  have hSm : MeasurableSet S := by
    refine IsClosed.measurableSet ?_
    have h2 : Continuous fun u : V3 => u 0 := by fun_prop
    exact (isClosed_le continuous_norm continuous_const).inter
      ((isClosed_le continuous_const h2).inter (isClosed_le h2 continuous_const))
  have hv := volume_strip_le (δ := 2 / ((n : ℝ) + 1)) hR' (by positivity)
  have hvf : volume S < ⊤ := hv.trans_lt ENNReal.ofReal_lt_top
  have hb : ∀ u ∈ U, ‖deriv (cut n) (u 0) * W u‖ ≤ S.indicator (fun _ => C * (n + 1) * (ε / B)) u :=
    fun u hu => by
    by_cases huS : u ∈ S
    · rw [indicator_of_mem huS, Real.norm_eq_abs, abs_mul]
      refine mul_le_mul (hCn n _) ?_ (abs_nonneg _) (by positivity)
      by_cases huK : u ∈ K
      · exact hsm u huK (huS.2.2.trans (hN n hn).le)
      · rw [hW0 u huK, abs_zero]; positivity
    · rw [indicator_of_notMem huS]
      by_cases huK : u ∈ K
      · have h2 : 2 / ((n : ℝ) + 1) < u 0 := not_le.1 fun h =>
          huS ⟨(hR u huK).trans (le_max_left _ _), (hU0 u hu).le, h⟩
        rw [deriv_cut_eq_zero h2, zero_mul, norm_zero]
      · rw [hW0 u huK, mul_zero, norm_zero]
  have hi : Integrable (S.indicator fun _ : V3 => C * ((n : ℝ) + 1) * (ε / B)) volume :=
    (integrable_indicator_iff hSm).2 (integrableOn_const hvf.ne)
  calc ‖∫ u in U, deriv (cut n) (u 0) * W u‖
      ≤ ∫ u in U, S.indicator (fun _ => C * (n + 1) * (ε / B)) u :=
        norm_integral_le_of_norm_le hi.integrableOn
          ((ae_restrict_iff' hU).2 (Eventually.of_forall hb))
    _ ≤ ∫ u, S.indicator (fun _ => C * (n + 1) * (ε / B)) u :=
        setIntegral_le_integral hi (Eventually.of_forall fun u =>
          indicator_nonneg (fun _ _ => by positivity) u)
    _ = volume.real S * (C * (n + 1) * (ε / B)) := by
        rw [integral_indicator hSm, setIntegral_const, smul_eq_mul]
    _ ≤ (2 / (n + 1) * (2 * R') ^ 2) * (C * (n + 1) * (ε / B)) := by
        refine mul_le_mul_of_nonneg_right ?_ (by positivity)
        exact ENNReal.toReal_le_of_le_ofReal (by positivity) hv
    _ = C * (2 * (2 * R') ^ 2) * (ε / B) := by
        rw [div_eq_mul_inv 2]
        linear_combination (2 * (2 * R') ^ 2 * C * (ε / B)) * inv_mul_cancel₀ hnp.ne'
    _ < B * (ε / B) := mul_lt_mul_of_pos_right (by simp only [B]; linarith) (by positivity)
    _ = ε := mul_div_cancel₀ ε hB.ne'

end MathlibExt.HelicityManifold
