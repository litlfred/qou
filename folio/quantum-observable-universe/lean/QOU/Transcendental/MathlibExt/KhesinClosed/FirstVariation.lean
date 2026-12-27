import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The first variation of an integral, and the lemma of du Bois-Reymond

If the integral of `Φ(x)` is smallest among all `Φ(x + s y)`, then the integral of `DΦ(x)(y)`
vanishes (`first_variation`). If the integral of `A H + p h` vanishes for all continuous `h` with
integral zero and their primitives `H`, then `p` is a primitive of `A`, up to a constant
(`du_bois_reymond`).

Archimedean step: T3 du_bois_reymond
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral

/-- The first variation at a minimum vanishes. -/
theorem first_variation {T V : Type*} [MeasurableSpace T] {μ : Measure T} [IsFiniteMeasure μ]
    [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V] {Φ : V → ℝ}
    (hΦ : ContDiff ℝ 1 Φ) {x y : T → V} (hx : AEStronglyMeasurable x μ)
    (hy : AEStronglyMeasurable y μ) {B : ℝ} (hxB : ∀ᵐ t ∂μ, ‖x t‖ ≤ B) (hyB : ∀ᵐ t ∂μ, ‖y t‖ ≤ B)
    (hmin : ∀ s : ℝ, ∫ t, Φ (x t) ∂μ ≤ ∫ t, Φ (x t + s • y t) ∂μ) :
    Integrable (fun t => fderiv ℝ Φ (x t) (y t)) μ ∧ ∫ t, fderiv ℝ Φ (x t) (y t) ∂μ = 0 := by
  have hd := hΦ.differentiable le_rfl
  have hdc : Continuous (fderiv ℝ Φ) := hΦ.continuous_fderiv le_rfl
  have hK : IsCompact (Metric.closedBall (0 : V) (B + B)) := isCompact_closedBall _ _
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hdc.continuousOn
  obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn hΦ.continuous.continuousOn
  have hball : ∀ᵐ t ∂μ, ∀ s ∈ Metric.ball (0 : ℝ) 1,
      x t + s • y t ∈ Metric.closedBall (0 : V) (B + B) := by
    filter_upwards [hxB, hyB] with t h1 h2 s hs
    rw [mem_closedBall_zero_iff]
    rw [mem_ball_zero_iff, Real.norm_eq_abs] at hs
    calc _ ≤ ‖x t‖ + |s| * ‖y t‖ := by
          rw [← Real.norm_eq_abs, ← norm_smul]; exact norm_add_le _ _
      _ ≤ B + 1 * B := by gcongr
      _ = _ := by ring
  have h0 : (0 : ℝ) ∈ Metric.ball (0 : ℝ) 1 := Metric.mem_ball_self one_pos
  have key := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ) (𝕜 := ℝ) (ε := 1)
    (x₀ := (0 : ℝ)) (F := fun s t => Φ (x t + s • y t))
    (F' := fun s t => fderiv ℝ Φ (x t + s • y t) (y t)) (bound := fun _ => C * B) one_pos
    (Eventually.of_forall fun s => hΦ.continuous.comp_aestronglyMeasurable
        (hx.add (hy.const_smul s)))
    ?_ ?_ ?_ (integrable_const _) ?_
  · have h1 : IsLocalMin (fun s : ℝ => ∫ t, Φ (x t + s • y t) ∂μ) 0 :=
      Eventually.of_forall fun s => by simpa using hmin s
    have h2 := h1.hasDerivAt_eq_zero key.2
    refine ⟨by simpa using key.1, by simpa using h2⟩
  · refine Integrable.of_bound (hΦ.continuous.comp_aestronglyMeasurable
      (hx.add (hy.const_smul 0))) D ?_
    filter_upwards [hball] with t ht using hD _ (ht 0 h0)
  · exact ((hdc.comp_aestronglyMeasurable (hx.add (hy.const_smul 0))).prodMk hy)
      |> (isBoundedBilinearMap_apply.continuous.comp_aestronglyMeasurable ·)
  · filter_upwards [hball, hyB] with t h1 h2 s hs
    exact (ContinuousLinearMap.le_opNorm _ _).trans (mul_le_mul (hC _ (h1 s hs)) h2
      (norm_nonneg _) ((norm_nonneg _).trans (hC _ (h1 s hs))))
  · filter_upwards with t s hs
    have h1 : HasDerivAt (fun s : ℝ => x t + s • y t) (y t) s := by
      simpa using ((hasDerivAt_id s).smul_const (y t)).const_add (x t)
    exact ((hd _).hasFDerivAt.comp_hasDerivAt s h1)

/-- **The lemma of du Bois-Reymond**, for coefficients with finitely many jumps. -/
theorem du_bois_reymond {a b : ℝ} (hab : a < b) {A p : ℝ → ℝ} {S : Set ℝ} (hS : S.Countable)
    (hA : IntervalIntegrable A volume a b) (hp : IntervalIntegrable p volume a b)
    (hAc : ∀ t ∈ Ioo a b \ S, ContinuousAt A t)
    (h : ∀ h : ℝ → ℝ, Continuous h → ∫ t in a..b, h t = 0 →
      ∫ t in a..b, (A t * (∫ r in a..t, h r) + p t * h t) = 0) :
    ∃ c : ℝ, ∀ᵐ t : ℝ, t ∈ Ioo a b → p t = (∫ r in a..t, A r) + c := by
  let R : ℝ → ℝ := fun t => ∫ r in a..t, A r
  have hR : ContinuousOn R (Icc a b) := by
    have := intervalIntegral.continuousOn_primitive_interval' hA left_mem_uIcc
    rwa [uIcc_of_le hab.le] at this
  have hRi : IntervalIntegrable R volume a b :=
    ContinuousOn.intervalIntegrable (by rwa [uIcc_of_le hab.le])
  have hsub : ∀ {t}, t ∈ Icc a b → uIcc a t ⊆ uIcc a b := fun {t} ht =>
    uIcc_subset_uIcc left_mem_uIcc (by rwa [uIcc_of_le hab.le])
  -- integration by parts
  have parts : ∀ h : ℝ → ℝ, Continuous h → ∫ t in a..b, h t = 0 →
      ∫ t in a..b, (p t - R t) * h t = 0 := fun k hk hk0 => by
    let Hh : ℝ → ℝ := fun t => ∫ r in a..t, k r
    have hH : ∀ t, HasDerivAt Hh (k t) t := fun t =>
      intervalIntegral.integral_hasDerivAt_right (hk.intervalIntegrable _ _)
        (hk.stronglyMeasurableAtFilter _ _) hk.continuousAt
    have hHc : Continuous Hh := continuous_iff_continuousAt.2 fun t => (hH t).continuousAt
    have i1 : IntervalIntegrable (fun t => A t * Hh t) volume a b := hA.mul_continuousOn
      hHc.continuousOn
    have i2 : IntervalIntegrable (fun t => R t * k t) volume a b := hRi.mul_continuousOn
      hk.continuousOn
    have i3 : IntervalIntegrable (fun t => p t * k t) volume a b := hp.mul_continuousOn
      hk.continuousOn
    have e1 := integral_eq_of_hasDerivAt_off_countable_of_le (fun t => R t * Hh t)
      (fun t => A t * Hh t + R t * k t) hab.le hS (hR.mul hHc.continuousOn) (fun t ht => by
        have h1 : HasDerivAt R (A t) t := intervalIntegral.integral_hasDerivAt_right
          (hA.mono_set (hsub (Ioo_subset_Icc_self ht.1))) ?_ (hAc t ht)
        · exact h1.mul (hH t)
        · have h2 : AEStronglyMeasurable A (volume.restrict (Ioo a b)) :=
            ((intervalIntegrable_iff_integrableOn_Ioo_of_le hab.le).1 hA).aestronglyMeasurable
          exact ⟨Ioo a b, Ioo_mem_nhds ht.1.1 ht.1.2, h2⟩) (i1.add i2)
    have e2 : Hh b = 0 := hk0
    have e3 : R a = 0 := intervalIntegral.integral_same
    beta_reduce at e1
    rw [e2, e3, mul_zero, zero_mul, sub_zero, intervalIntegral.integral_add i1 i2] at e1
    have e4 := h k hk hk0
    rw [intervalIntegral.integral_add i1 i3] at e4
    have e5 : ∫ t in a..b, (p t - R t) * k t =
        (∫ t in a..b, p t * k t) - ∫ t in a..b, R t * k t := by
      rw [← intervalIntegral.integral_sub i3 i2]
      exact intervalIntegral.integral_congr fun t _ => by ring
    rw [e5]; linarith
  -- subtract the mean value
  let f : ℝ → ℝ := fun t => p t - R t
  have hf : IntervalIntegrable f volume a b := hp.sub hRi
  let c : ℝ := (b - a)⁻¹ * ∫ t in a..b, f t
  have hba : b - a ≠ 0 := (sub_pos.2 hab).ne'
  have hc : ∫ t in a..b, (f t - c) = 0 := by
    rw [intervalIntegral.integral_sub hf (by simp), intervalIntegral.integral_const, smul_eq_mul]
    simp only [c]; field_simp; ring
  have hall : ∀ k : ℝ → ℝ, Continuous k → ∫ t in a..b, (f t - c) * k t = 0 := fun k hk => by
    let m : ℝ := (b - a)⁻¹ * ∫ t in a..b, k t
    have h1 : ∫ t in a..b, (k t - m) = 0 := by
      rw [intervalIntegral.integral_sub (hk.intervalIntegrable _ _) (by simp),
        intervalIntegral.integral_const, smul_eq_mul]
      simp only [m]; field_simp; ring
    have h2 := parts (fun t => k t - m) (by fun_prop) h1
    have j1 : IntervalIntegrable (fun t => (f t - c) * m) volume a b :=
      (hf.sub (by simp)).mul_const m
    have j2 : IntervalIntegrable (fun t => f t * (k t - m)) volume a b :=
      hf.mul_continuousOn (by fun_prop)
    have j3 : IntervalIntegrable (fun t => c * (k t - m)) volume a b :=
      Continuous.intervalIntegrable (by fun_prop) _ _
    have e : ∀ t, (f t - c) * k t = f t * (k t - m) - c * (k t - m) + (f t - c) * m := fun t => by
      ring
    simp_rw [e]
    rw [intervalIntegral.integral_add (j2.sub j3) j1, intervalIntegral.integral_sub j2 j3,
      intervalIntegral.integral_mul_const, hc, intervalIntegral.integral_const_mul, h1]
    simp only [mul_zero, sub_zero, zero_mul, add_zero]
    exact h2
  refine ⟨c, ?_⟩
  have hloc : LocallyIntegrableOn (fun t => f t - c) (Ioo a b) volume :=
    ((intervalIntegrable_iff_integrableOn_Ioo_of_le hab.le).1
        (hf.sub (by simp))).locallyIntegrableOn
  have := isOpen_Ioo.ae_eq_zero_of_integral_contDiff_smul_eq_zero hloc fun k hk _ hks => by
    have h1 := hall k hk.continuous
    rw [intervalIntegral.integral_of_le hab.le, integral_Ioc_eq_integral_Ioo] at h1
    rw [← h1, ← MeasureTheory.integral_indicator measurableSet_Ioo]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    by_cases ht : t ∈ Ioo a b
    · simp only [indicator_of_mem ht, smul_eq_mul]; ring
    · have : k t = 0 := by
        by_contra h0; exact ht (hks (subset_tsupport _ h0))
      simp only [indicator_of_notMem ht, this, zero_smul]
  filter_upwards [this] with t h1 ht
  have h2 := h1 ht
  simp only [f] at h2
  change p t = R t + c
  linarith

end MathlibExt.KhesinClosed
