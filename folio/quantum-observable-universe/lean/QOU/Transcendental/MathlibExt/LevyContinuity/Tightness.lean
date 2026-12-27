/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.IntegralCharFun
import Mathlib.MeasureTheory.Measure.Tight

/-!
# Convergence of characteristic functions gives tightness

If the characteristic functions of probability measures `μₙ` on `ℝ` converge pointwise to the
characteristic function of a probability measure, then the family `μₙ` is tight.

The mass of `|x| > r` is at most `(r/2) |∫_{-2/r}^{2/r} (1 - φₙ)|`. For fixed `r` this converges to
the same expression in `φ`, which is small for large `r` because `φ` is continuous and `φ(0) = 1`.

Archimedean step: T3 `isTightMeasureSet_of_tendsto_charFun`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace MeasureTheory

/-- **Tightness from pointwise convergence of characteristic functions.** -/
theorem isTightMeasureSet_of_tendsto_charFun {μs : ℕ → Measure ℝ}
    [∀ n, IsProbabilityMeasure (μs n)] {ν : Measure ℝ} [IsProbabilityMeasure ν]
    (h : ∀ t : ℝ, Tendsto (fun n => charFun (μs n) t) atTop (𝓝 (charFun ν t))) :
    IsTightMeasureSet (range μs) := by
  rw [IsTightMeasureSet_iff_exists_isCompact_measure_compl_le]
  intro ε hε
  obtain ⟨δ, hδ, hδε⟩ : ∃ δ : ℝ, 0 < δ ∧ ENNReal.ofReal δ ≤ ε := by
    rcases eq_or_ne ε ⊤ with rfl | he
    · exact ⟨1, one_pos, le_top⟩
    · exact ⟨ε.toReal, ENNReal.toReal_pos hε.ne' he, ENNReal.ofReal_toReal_le⟩
  have hcont : Continuous (charFun ν) := by
    simp only [funext (charFun_apply_real (μ := ν))]
    refine continuous_of_dominated (bound := fun _ => 1) (fun t => by fun_prop)
      (fun t => Eventually.of_forall fun x => ?_) (integrable_const _)
      (Eventually.of_forall fun x => by fun_prop)
    rw [← Complex.ofReal_mul, Complex.norm_exp_ofReal_mul_I]
  have hc : Tendsto (charFun ν) (𝓝 0) (𝓝 1) := by
    have := hcont.tendsto 0
    simpa using this
  obtain ⟨η, hη, hη'⟩ := Metric.tendsto_nhds_nhds.mp hc (δ / 4) (by positivity)
  set r : ℝ := 4 / η with hr
  have hr0 : 0 < r := by positivity
  have hre : 2 * r⁻¹ = η / 2 := by rw [hr]; field_simp; norm_num
  have hlim : ‖∫ t in (-2 * r⁻¹)..(2 * r⁻¹), 1 - charFun ν t‖ ≤ δ / 4 * |2 * r⁻¹ - -2 * r⁻¹| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun t ht => ?_
    rw [uIoc_of_le (by nlinarith [inv_pos.mpr hr0]), neg_mul, hre] at ht
    have hd : dist t 0 < η := by
      rw [Real.dist_eq, sub_zero, abs_lt]; constructor <;> linarith [ht.1, ht.2]
    have := hη' hd
    rw [dist_comm, dist_eq_norm] at this
    exact this.le
  have hlim' : 2⁻¹ * r * ‖∫ t in (-2 * r⁻¹)..(2 * r⁻¹), 1 - charFun ν t‖ < δ := by
    have e : |2 * r⁻¹ - -2 * r⁻¹| = 4 * r⁻¹ := by
      rw [abs_of_pos (by nlinarith [inv_pos.mpr hr0])]; ring
    rw [e] at hlim
    calc _ ≤ 2⁻¹ * r * (δ / 4 * (4 * r⁻¹)) := mul_le_mul_of_nonneg_left hlim (by positivity)
      _ = δ / 2 := by field_simp
      _ < δ := by linarith
  have hconv : Tendsto (fun n => 2⁻¹ * r * ‖∫ t in (-2 * r⁻¹)..(2 * r⁻¹), 1 - charFun (μs n) t‖)
      atTop (𝓝 (2⁻¹ * r * ‖∫ t in (-2 * r⁻¹)..(2 * r⁻¹), 1 - charFun ν t‖)) := by
    refine (Tendsto.norm ?_).const_mul _
    refine intervalIntegral.tendsto_integral_filter_of_dominated_convergence (fun _ => (2 : ℝ))
      ?_ ?_ intervalIntegrable_const ?_
    · exact Eventually.of_forall fun n =>
        (measurable_const.sub measurable_charFun).aestronglyMeasurable
    · refine Eventually.of_forall fun n => Eventually.of_forall fun t _ => ?_
      exact (norm_sub_le _ _).trans (by rw [norm_one]; linarith [norm_charFun_le_one (μ := μs n) t])
    · exact Eventually.of_forall fun t _ => (h t).const_sub 1
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hconv.eventually_lt_const hlim')
  have hsingle : ∀ n, ∃ K : Set ℝ, IsCompact K ∧ μs n Kᶜ ≤ ε := fun n => by
    obtain ⟨K, hK, hK'⟩ := IsTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp
      (isTightMeasureSet_singleton (μ := μs n)) ε hε
    exact ⟨K, hK, hK' _ rfl⟩
  choose K hK hK' using hsingle
  refine ⟨Icc (-r) r ∪ ⋃ n ∈ Finset.range N, K n,
    isCompact_Icc.union ((Finset.range N).isCompact_biUnion fun n _ => hK n), ?_⟩
  rintro _ ⟨n, rfl⟩
  rcases lt_or_ge n N with hn | hn
  · refine (measure_mono (compl_subset_compl.mpr ?_)).trans (hK' n)
    exact (subset_biUnion_of_mem (u := K) (Finset.mem_coe.mpr (Finset.mem_range.mpr hn))).trans
      subset_union_right
  · refine (measure_mono (t := {x : ℝ | r < |x|}) fun x hx => ?_).trans ?_
    · by_contra hx'
      exact hx (Or.inl (abs_le.mp (not_lt.mp hx')))
    · rw [← ofReal_measureReal]
      exact (ENNReal.ofReal_le_ofReal
        ((measureReal_abs_gt_le_integral_charFun hr0).trans (hN n hn).le)).trans hδε

end MeasureTheory
