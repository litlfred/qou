import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.MeasurableSetInBall

/-!
# A bound for the winding number: `circleMap_along`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 circleMap_along
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

omit [T2Space M] in
/-- Near a time at which the curve is in the chart, the angle changes by the integral of Gauss's
density. -/
theorem circleMap_along {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {η : ℝ → R3}
    (hη : ClosedCurve 1 η) {a : ℝ → M} (ha : PiecewiseC1 I a 1)
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t)) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) (hsk : a s ∈ k.source) :
    ∃ u v : ℝ, Icc u v ∈ 𝓝[Icc 0 1] s ∧ Icc u v ⊆ Icc 0 1 ∧ (∀ t ∈ Icc u v, a t ∈ k.source) ∧
      IntervalIntegrable (lineDens 1 (fun t => k (a t)) η) volume u v ∧
      ∀ᶠ t in 𝓝[Icc 0 1] s, t ∈ Icc u v ∧ circleMap k 1 η (a t) = circleMap k 1 η (a s) *
        Circle.exp (∫ r in s..t, 2 * Real.pi * lineDens 1 (fun t => k (a t)) η r) := by
  have hac := continuousOn_of_piecewise ha
  obtain ⟨ε, hε, h1⟩ := Metric.mem_nhdsWithin_iff.1
    ((hac s hs).preimage_mem_nhdsWithin (k.open_source.mem_nhds hsk))
  let u := max 0 (s - ε / 2)
  let v := min 1 (s + ε / 2)
  have hu0 : 0 ≤ u := le_max_left _ _
  have hv1 : v ≤ 1 := min_le_left _ _
  have hus : u ≤ s := max_le hs.1 (by linarith)
  have hsv : s ≤ v := le_min hs.2 (by linarith)
  have huv : u < v := by
    refine max_lt (lt_min zero_lt_one (by linarith [hs.1])) (lt_min ?_ (by linarith))
    linarith [hs.2]
  have hsub : Icc u v ⊆ Icc 0 1 := Icc_subset_Icc hu0 hv1
  have hsrc : ∀ t ∈ Icc u v, a t ∈ k.source := fun t ht => h1 ⟨by
    have h2 : s - ε / 2 ≤ u := le_max_right _ _
    have h3 : v ≤ s + ε / 2 := min_le_right _ _
    rw [Real.ball_eq_Ioo]
    exact ⟨by linarith [ht.1], by linarith [ht.2]⟩, hsub ht⟩
  have hnhds : Icc u v ∈ 𝓝[Icc 0 1] s := by
    refine Metric.mem_nhdsWithin_iff.2 ⟨ε / 2, by linarith, fun t ht => ?_⟩
    have h2 := ht.1
    rw [Real.ball_eq_Ioo] at h2
    exact ⟨max_le ht.2.1 h2.1.le, le_min ht.2.2 h2.2.le⟩
  let w := v - u
  have hw : 0 < w := sub_pos.2 huv
  let b : ℝ → R3 := fun t => k (a t)
  let γ : ℝ → R3 := fun r => b (w * r + u)
  have hγe : (fun r => k (piece a u v r)) = γ := funext fun r => by
    change k (a (u + r * (v - u))) = k (a ((v - u) * r + u)); congr 2; ring
  have hm : ∀ r ∈ Icc (0 : ℝ) 1, w * r + u ∈ Icc u v := fun r hr =>
    ⟨by linarith [mul_nonneg hw.le hr.1], by
      have := mul_le_mul_of_nonneg_left hr.2 hw.le
      change (v - u) * r + u ≤ v
      change (v - u) * r ≤ (v - u) * 1 at this
      linarith⟩
  have hγ : Reg 1 γ := by
    rw [← hγe]
    refine preg_of_piecewise ha u v hu0 huv hv1 k hk fun r hr => hsrc _ ?_
    exact piece_mem huv.le hr
  have hdγ : ∀ r ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ r ≠ η t := fun r hr t ht =>
    ne_of_ne_symm (hsrc _ (hm r hr)) (hd _ (hsub (hm r hr)) t ht)
  have hdens : ∀ r, lineDens 1 γ η r = w * lineDens 1 b η (w * r + u) := fun r => by
    have h2 : deriv γ r = w • deriv b (w * r + u) := by
      have h3 := deriv_comp_mul_left w (fun x => b (x + u)) r
      rw [deriv_comp_add_const] at h3
      exact h3
    unfold lineDens
    rw [← integral_const_mul, h2]
    refine integral_congr_ae (Eventually.of_forall fun t => ?_)
    simp only [gauss, LinearMap.map_smul, LinearMap.smul_apply, dotProduct_smul, smul_eq_mul]
    rfl
  let r₀ := (s - u) / w
  have hr₀ : r₀ ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (by linarith) hw.le, (div_le_one hw).2 (by change s - u ≤ v - u; linarith)⟩
  have hback : ∀ t, w * ((t - u) / w) + u = t := fun t => by
    rw [mul_div_cancel₀ _ hw.ne']; ring
  obtain ⟨hI1, hI2⟩ := phase_along_open one_pos hγ hη hdγ hr₀
  refine ⟨u, v, hnhds, hsub, hsrc, ?_, ?_⟩
  · have h2 := (hI1.comp_mul_left (c := w⁻¹)).comp_sub_right u
    have h3 := h2.const_mul w⁻¹
    have e1 : 0 / w⁻¹ + u = u := by simp
    have e2 : 1 / w⁻¹ + u = v := by rw [one_div, inv_inv]; change v - u + u = v; ring
    rw [e1, e2] at h3
    refine h3.congr fun t _ => ?_
    beta_reduce
    rw [hdens, ← mul_assoc, inv_mul_cancel₀ hw.ne', one_mul, ← mul_assoc,
      mul_inv_cancel₀ hw.ne', one_mul, sub_add_cancel]
  · have hcont : ContinuousWithinAt (fun t => (t - u) / w) (Icc 0 1) s :=
      ((continuous_id.sub continuous_const).div_const w).continuousWithinAt
    have h2 : Tendsto (fun t => (t - u) / w) (𝓝[Icc 0 1] s) (𝓝[Icc 0 1] r₀) := by
      refine tendsto_nhdsWithin_iff.2 ⟨hcont, ?_⟩
      filter_upwards [hnhds] with t ht
      exact ⟨div_nonneg (by linarith [ht.1]) hw.le,
        (div_le_one hw).2 (by change t - u ≤ v - u; linarith [ht.2])⟩
    filter_upwards [h2.eventually hI2, hnhds] with t ht htI
    refine ⟨htI, ?_⟩
    have e1 : γ ((t - u) / w) = k (a t) := by change k (a (w * _ + u)) = _; rw [hback]
    have e2 : γ r₀ = k (a s) := by change k (a (w * _ + u)) = _; rw [hback]
    rw [e1, e2] at ht
    rw [circleMap_of_mem (hsrc t htI), circleMap_of_mem hsk, ht]
    congr 2
    have h3 := intervalIntegral.smul_integral_comp_mul_add
      (fun r => 2 * Real.pi * lineDens 1 b η r) (a := r₀) (b := (t - u) / w) w u
    rw [hback, hback] at h3
    rw [← h3, smul_eq_mul, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun r _ => ?_
    beta_reduce
    rw [hdens]; ring

end

end MathlibExt.KhesinClosed
