import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.ExistsMeasurableNear

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `rungB_mean`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 rungB_mean
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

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

end

end MathlibExt.KhesinClosed
