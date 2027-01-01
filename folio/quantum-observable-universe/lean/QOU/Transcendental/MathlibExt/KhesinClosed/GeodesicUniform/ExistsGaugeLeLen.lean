import QOU.Transcendental.MathlibExt.KhesinClosed.LinkLe

/-!
# Shortest geodesics of bounded length: uniform speed and uniform continuity: `exists_gauge_le_len`

One step towards `geodesic_equi`; see `GeodesicUniform.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  {G : Metric2 I M}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **Every gauge is at most a constant times the length.** -/
theorem exists_gauge_le_len (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hG : IsMetric G) {ℓ : Gauge I M} (hℓ : IsGauge ℓ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x : M) (v : TangentSpace I x), ℓ x v ≤ C * len G x v := by
  obtain ⟨δ, hδ, hnet⟩ := exists_net_chart hI one_pos
  have key := isCompact_univ.induction_on (X := M)
    (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ A, ∀ v : TangentSpace I x, ℓ x v ≤ C * len G x v)
    ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · obtain ⟨C, hC, h⟩ := key
    exact ⟨C, hC, fun x => h x (mem_univ x)⟩
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu v => ?_⟩
    have h0 : 0 ≤ len G u v := Real.sqrt_nonneg _
    rcases hu with hu | hu
    · exact (h u hu v).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) h0)
    · exact (h' u hu v).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) h0)
  · intro x₀ _
    obtain ⟨k, R, hk, ⟨y₀, hy⟩, hb, -⟩ := hnet x₀
    obtain ⟨C, hC, h1⟩ := hℓ.on_ball hk R
    obtain ⟨m, hm, hlow⟩ := exists_lower (contDiff_chartMetric hG hk hy).continuous
      (fun z v hv => chartMetric_pos hG hk z v hv) R
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds x₀ hδ), 3 * C / √m,
      by positivity, fun x hx v => ?_⟩
    obtain ⟨hs, hR⟩ := hb hx
    have hR' : nrm (k x) ≤ R := hR
    let w : R3 := mfderiv I 𝓘(ℝ, R3) k x v
    have h2 := h1 (k x) hR' w
    have h3 := hlow (k x) w ((norm_le_nrm _).trans hR')
    rw [chartMetric_apply] at h3
    simp only [w] at h2 h3
    rw [hk.symm_comp hs] at h2 h3
    rw [gauge_congr ℓ (k.left_inv hs)] at h2
    rw [metric_congr G (k.left_inv hs)] at h3
    have h4 : √m * ‖w‖ ≤ len G x v := by
      refine Real.le_sqrt_of_sq_le ?_
      rw [mul_pow, Real.sq_sqrt hm.le]
      exact h3
    refine h2.trans ?_
    have h5 : ‖w‖ ≤ len G x v / √m := by
      rw [le_div_iff₀ (Real.sqrt_pos.2 hm), mul_comm]; exact h4
    calc C * nrm w ≤ C * (3 * (len G x v / √m)) :=
          mul_le_mul_of_nonneg_left ((nrm_le w).trans (by linarith)) hC
      _ = 3 * C / √m * len G x v := by ring

end

end MathlibExt.KhesinClosed
