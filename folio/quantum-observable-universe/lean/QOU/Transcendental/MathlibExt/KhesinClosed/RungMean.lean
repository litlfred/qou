import QOU.Transcendental.MathlibExt.KhesinClosed.GaussInCharts
import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths
import QOU.Transcendental.MathlibExt.KhesinClosed.Legs
import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# The mean of the absolute Gauss integral of a curve and a random segment

The absolute Gauss integral of a curve `a` and the segment from `q` to `m` of the chart `k` is at
most `C (1 + rungB)`, in either order (`rung_right`, `rung_left`). The mean of `rungB` over `m` is
at most a constant times the integral `swing`, which measures how `a` turns around `q`
(`rungB_mean`).

Archimedean step: T2 rung_right
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*} [TopologicalSpace M]

/-- The bound for Gauss's density of the curve `a` and the segment from `q` to `m`. -/
def rungB (k : OpenPartialHomeomorph M R3) (r : ℝ) (a : ℝ → M) (q m : R3) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, (chartCBall k (r + 1)).indicator (fun x =>
    ∫⁻ t in Icc (0 : ℝ) 1, rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)

/-- How much the curve `a` turns around the point `q` of the chart. -/
def swing (k : OpenPartialHomeomorph M R3) (r : ℝ) (a : ℝ → M) (q : R3) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, (chartCBall k (r + 1)).indicator (fun x =>
    turnJ (k x - q) (deriv (fun t => k (a t)) s)) (a s)

end defs

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

lemma measurableSet_inCBall {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (r : ℝ)
    {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) :
    MeasurableSet (Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r) :=
  (ha.preimage_isClosed_of_isClosed isClosed_Icc (isCompact_chartCBall hk r).isClosed).measurableSet

omit [T2Space M] in
/-- A curve in the chart, as a measurable function. -/
lemma lintegral_near {k : OpenPartialHomeomorph M R3} {r : ℝ} {a : ℝ → M}
    (hm : MeasurableSet (Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r)) (F : ℝ → M → ℝ≥0∞) :
    ∫⁻ s in Icc (0 : ℝ) 1, (chartCBall k r).indicator (F s) (a s) =
      ∫⁻ s in Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r, F s (a s) := by
  have h1 : ∀ s, (chartCBall k r).indicator (F s) (a s) =
      (a ⁻¹' chartCBall k r).indicator (fun s => F s (a s)) s := fun s => rfl
  simp_rw [h1]
  have h2 : ∫⁻ s in Icc (0 : ℝ) 1, (a ⁻¹' chartCBall k r).indicator (fun s => F s (a s)) s =
      ∫⁻ s in Icc (0 : ℝ) 1,
        (Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r).indicator (fun s => F s (a s)) s :=
    setLIntegral_congr_fun measurableSet_Icc fun s hs => by
      by_cases h : s ∈ a ⁻¹' chartCBall k r
      · rw [indicator_of_mem h]
        exact (indicator_of_mem (s := Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r) ⟨hs, h⟩
          fun s => F s (a s)).symm
      · rw [indicator_of_notMem h, indicator_of_notMem fun h' => h h'.2]
  rw [h2, lintegral_indicator hm, Measure.restrict_restrict hm,
    inter_eq_left.2 inter_subset_left]

omit [ChartedSpace H M] [T2Space M] in
/-- The curve in the chart, replaced by a measurable function of all times. -/
lemma exists_measurable_near {k : OpenPartialHomeomorph M R3} (r : ℝ)
    {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) : ∃ E : ℝ → R3, Measurable E ∧
      ∀ s ∈ Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r, E s = k (a s) := by
  letI : MeasurableSpace M := borel M
  haveI : BorelSpace M := ⟨rfl⟩
  have hc : Continuous fun s => a (cut s) := ha.comp_continuous
    (by unfold cut; fun_prop) cut_mem
  refine ⟨fun s => (chartCBall k r).indicator k (a (cut s)),
    (measurable_indicator_chart k r).comp hc.measurable, fun s hs => ?_⟩
  beta_reduce
  rw [cut_eq hs.1]
  exact indicator_of_mem (s := chartCBall k r) hs.2 _

/-- **The mean over the end point.** -/
theorem rungB_mean {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {r : ℝ} (hr : 1 ≤ r) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, ContinuousOn a (Icc 0 1) → ∀ q : R3, ‖q‖ ≤ r →
      (∀ s ∈ Icc (0 : ℝ) 1, a s ≠ k.symm q) → Measurable (rungB k r a q) ∧
        ∫⁻ m in Metric.closedBall (0 : R3) r, rungB k r a q m ≤ C * swing k r a q := by
  obtain ⟨C, hC, h⟩ := random_rung hr
  refine ⟨C, hC, fun a ha q hq hne => ?_⟩
  have hm := measurableSet_inCBall hk (r + 1) ha
  obtain ⟨κ, hκ, hκa⟩ := exists_measurable_near (r + 1) ha
  set S := Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k (r + 1)
  let v : ℝ → R3 := deriv fun t => k (a t)
  have hv : Measurable v := measurable_deriv _
  have e1 : ∀ m, rungB k r a q m = ∫⁻ s in S, ∫⁻ t in Icc (0 : ℝ) 1,
      rungU (κ s - q) (v s) (m - q) t := fun m => by
    rw [rungB, lintegral_near hm]
    exact setLIntegral_congr_fun hm fun s hs => by rw [hκa s hs]
  have e2 : swing k r a q = ∫⁻ s in S, turnJ (κ s - q) (v s) := by
    rw [swing, lintegral_near hm]
    exact setLIntegral_congr_fun hm fun s hs => by rw [hκa s hs]
  constructor
  · have hU : Measurable fun p : (R3 × ℝ) × ℝ => rungU (κ p.1.2 - q) (v p.1.2) (p.1.1 - q) p.2 :=
      measurable_rungU ((hκ.comp (measurable_snd.comp measurable_fst)).sub_const q)
        (hv.comp (measurable_snd.comp measurable_fst))
          ((measurable_fst.comp measurable_fst).sub_const q) measurable_snd
    have hG : Measurable fun p : R3 × ℝ =>
        ∫⁻ t in Icc (0 : ℝ) 1, rungU (κ p.2 - q) (v p.2) (p.1 - q) t := hU.lintegral_prod_right'
    rw [show rungB k r a q = _ from funext e1]
    exact hG.lintegral_prod_right'
  · simp_rw [e1]
    rw [e2]
    refine h (volume.restrict S) (fun s => κ s - q) v (hκ.sub_const q) hv ?_ q hq
    refine (ae_restrict_iff' hm).2 (Eventually.of_forall fun s hs h0 => hne s hs.1 ?_)
    beta_reduce at h0
    rw [hκa s hs, sub_eq_zero] at h0
    rw [← h0, k.left_inv hs.2.1]

omit [ChartedSpace H M] [T2Space M] in
lemma gauss_self (x u v : R3) : gauss x x u v = 0 := by
  rw [gauss, sub_self, bsK, smul_zero, zero_dotProduct]

variable [IsManifold I ∞ M]

/-- The density at one pair of times. -/
lemma exists_rung_point {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
      ∀ A : ℝ, ∀ s, MDifferentiableAt 𝓘(ℝ, ℝ) I a s → a s ∈ chartCBall l R →
        ‖deriv (fun t => l (a t)) s‖ ≤ A → ∀ t ∈ Icc (0 : ℝ) 1, cseg k q m t ∈ chartCBall l R →
          ‖gauss (l (a s)) (l (cseg k q m t)) (deriv (fun t => l (a t)) s)
            (deriv (fun t => l (cseg k q m t)) t)‖ₑ ≤ C * (ENNReal.ofReal A +
              (chartCBall k (r + 1)).indicator (fun x =>
                rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)) := by
  obtain ⟨C, hC, h⟩ := exists_gauss_rung hk hl hkx hlx r R
  refine ⟨ENNReal.ofReal (C * (2 * r + 1)), ENNReal.ofReal_ne_top,
    fun a q m hq hm A s hs hsl hA t ht htl => ?_⟩
  have hA0 : 0 ≤ A := (norm_nonneg _).trans hA
  set X := a s
  set V := deriv (fun t => l (a t)) s
  set v := deriv (fun t => k (a t)) s with hv
  have hη : k (cseg k q m t) = q + t • (m - q) := chart_cseg hk.target q m t
  have hsrc : cseg k q m t ∈ k.source := hk.symm_mem _
  have hw : deriv (fun t => l (cseg k q m t)) t =
      fderiv ℝ (fun z => l (k.symm z)) (q + t • (m - q)) (m - q) := by
    rw [deriv_change hk hl ((contMDiff_cseg hk q m t).mdifferentiableAt le_rfl) hsrc htl.1,
      hη, deriv_cseg hk.target]
  rw [hw]
  change ‖gauss (l X) (l (k.symm (q + t • (m - q)))) V _‖ₑ ≤ _
  rcases eq_or_ne X (k.symm (q + t • (m - q))) with h0 | h0
  · rw [h0, gauss_self]; simp
  have h1 := h X hsl V v (fun hX => deriv_change hk hl hs hX.1 hsl.1) (q + t • (m - q)) (m - q)
    (nrm_segment_le hq hm ht) htl h0
  have hwr : ‖m - q‖ ≤ 2 * r := (norm_sub_le _ _).trans (by
    linarith [(norm_le_nrm m).trans hm, (norm_le_nrm q).trans hq])
  have h2 : ∀ x : M, k x - (q + t • (m - q)) = k x - q - t • (m - q) := fun x => by abel
  rw [Real.enorm_eq_ofReal_abs]
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  by_cases hXk : X ∈ chartCBall k (r + 1)
  · rw [indicator_of_mem hXk, indicator_of_mem hXk, rungU, h2, ← ENNReal.ofReal_mul (norm_nonneg _),
      ← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_add hA0
        (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hC
    set D := k X - q - t • (m - q)
    have e1 : ‖V‖ * ‖m - q‖ ≤ (2 * r) * A := by
      rw [mul_comm]; exact mul_le_mul hwr hA (norm_nonneg _) (by linarith)
    have e2 : ‖v‖ * ‖m - q‖ / ‖D‖ ≤ (2 * r) * (‖v‖ * ‖D‖⁻¹) := by
      rw [div_eq_mul_inv, mul_comm ‖v‖, mul_assoc]
      exact mul_le_mul_of_nonneg_right hwr (by positivity)
    have e3 : 0 ≤ |det3 D v (m - q)| / ‖D‖ ^ 3 := by positivity
    have e4 : 0 ≤ ‖v‖ * ‖D‖⁻¹ := by positivity
    nlinarith
  · rw [indicator_of_notMem hXk, indicator_of_notMem hXk, add_zero, add_zero,
      ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hC
    have := mul_le_mul hA hwr (norm_nonneg _) hA0
    linarith

omit [T2Space M] in
/-- The bound, from the bound for the density. -/
lemma rungB_int (k : OpenPartialHomeomorph M R3) (r A : ℝ) (a : ℝ → M) (q m : R3) (C : ℝ≥0∞)
    (hC : C ≠ ⊤) : ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, C * (ENNReal.ofReal A +
      (chartCBall k (r + 1)).indicator (fun x =>
        rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)) =
          C * (ENNReal.ofReal A + rungB k r a q m) := by
  simp_rw [lintegral_const_mul' _ _ hC]
  congr 1
  simp_rw [lintegral_add_left measurable_const]
  simp only [lintegral_const, Measure.restrict_apply_univ, Real.volume_Icc, sub_zero,
    ENNReal.ofReal_one, mul_one]
  congr 1
  refine lintegral_congr fun s => ?_
  by_cases h : a s ∈ chartCBall k (r + 1)
  · simp only [indicator_of_mem h]
  · simp only [indicator_of_notMem h, lintegral_zero]

/-- **The absolute Gauss integral of a curve and a segment.** -/
theorem rung_right {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 → ∀ A : ℝ,
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ chartCBall l R →
        ‖deriv (fun t => l (a t)) s‖ ≤ A) → ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
          (∀ t ∈ Icc (0 : ℝ) 1, cseg k q m t ∈ chartCBall l R) →
            absGauss l R a (cseg k q m) ≤ C * (ENNReal.ofReal A + rungB k r a q m) := by
  obtain ⟨C, hC, h⟩ := exists_rung_point hk hl hkx hlx hr R
  refine ⟨C, hC, fun a ha A hA q m hq hm hin => ?_⟩
  rw [← rungB_int k r A a q m C hC]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hA, ae_mdifferentiableAt_of_piecewise ha] with s h1 h2 hs
  by_cases hsl : a s ∈ chartBall l R
  · rw [indicator_of_mem hsl]
    have hsl' : a s ∈ chartCBall l R := ⟨hsl.1, (show nrm (l (a s)) < R from hsl.2).le⟩
    exact setLIntegral_mono' measurableSet_Icc fun t ht =>
      h a q m hq hm A s (h2 hs) hsl' (h1 hs hsl') t ht (hin t ht)
  · rw [indicator_of_notMem hsl]; exact zero_le _

/-- **The absolute Gauss integral of a segment and a curve.** -/
theorem rung_left {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 → ∀ A : ℝ,
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → ‖deriv (fun t => l (a t)) s‖ ≤ A) →
        (∀ s ∈ Icc (0 : ℝ) 1, a s ∈ chartCBall l R) → ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
          absGauss l R (cseg k q m) a ≤ C * (ENNReal.ofReal A + rungB k r a q m) := by
  obtain ⟨C, hC, h⟩ := exists_rung_point hk hl hkx hlx hr R
  refine ⟨C, hC, fun a ha A hA hin q m hq hm => ?_⟩
  have hac := continuousOn_of_piecewise ha
  have hS := measurableSet_inCBall hk (r + 1) hac
  obtain ⟨κ, hκ, hκa⟩ := exists_measurable_near (r + 1) hac
  set S := Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k (r + 1)
  let v : ℝ → R3 := deriv fun t => k (a t)
  have hv : Measurable v := measurable_deriv _
  let U : ℝ → ℝ → ℝ≥0∞ := fun s t => C * (ENNReal.ofReal A +
    S.indicator (fun s => rungU (κ s - q) (v s) (m - q) t) s)
  have hU : Measurable fun p : ℝ × ℝ => U p.1 p.2 := by
    have h1 : Measurable fun p : ℝ × ℝ => rungU (κ p.1 - q) (v p.1) (m - q) p.2 :=
      measurable_rungU ((hκ.comp measurable_fst).sub_const q) (hv.comp measurable_fst)
        measurable_const measurable_snd
    exact ((h1.indicator (measurable_fst hS)).const_add _).const_mul _
  have hUe : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t, U s t = C * (ENNReal.ofReal A +
      (chartCBall k (r + 1)).indicator (fun x =>
        rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)) := fun s hs t => by
    by_cases h1 : a s ∈ chartCBall k (r + 1)
    · have h2 : s ∈ S := ⟨hs, h1⟩
      simp only [U]; rw [indicator_of_mem h1, indicator_of_mem h2, hκa s h2]
    · have h2 : s ∉ S := fun h => h1 h.2
      simp only [U]; rw [indicator_of_notMem h1, indicator_of_notMem h2]
  calc absGauss l R (cseg k q m) a
      ≤ ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ s in Icc (0 : ℝ) 1, U s t := by
        refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
        by_cases htl : cseg k q m t ∈ chartBall l R
        · beta_reduce
          rw [indicator_of_mem htl]
          have htl' : cseg k q m t ∈ chartCBall l R :=
            ⟨htl.1, (show nrm (l (cseg k q m t)) < R from htl.2).le⟩
          refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
          filter_upwards [hA, ae_mdifferentiableAt_of_piecewise ha] with s h1 h2 hs
          rw [hUe s hs, gauss_symm]
          exact h a q m hq hm A s (h2 hs) (hin s hs) (h1 hs) t ht htl'
        · beta_reduce
          rw [indicator_of_notMem htl]; exact zero_le _
    _ = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, U s t :=
        lintegral_lintegral_swap (hU.comp measurable_swap).aemeasurable
    _ = _ := by
        rw [← rungB_int k r A a q m C hC]
        exact setLIntegral_congr_fun measurableSet_Icc fun s hs => lintegral_congr fun t =>
          hUe s hs t

end

end MathlibExt.KhesinClosed
