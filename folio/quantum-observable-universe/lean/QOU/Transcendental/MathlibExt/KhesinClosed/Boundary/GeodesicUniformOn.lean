import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicUniform
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.ChartRadiusOn

/-!
# Shortest geodesics of bounded length on a compact set of interior points

The `_on` versions of `exists_gauge_le_len` and `geodesic_equi`, for a manifold with boundary
that need not be compact. The closed versions assume every point is interior and `M` compact.
Here the gauge bound holds at the points of a compact set `K` of interior points, and the common
modulus of continuity holds at parameters `s` with `c s ∈ K`. The proofs are the same, with
`exists_net_chart_on` and compactness of `K` in place of `exists_net_chart` and `isCompact_univ`.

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
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {G : Metric2 I M} {K : Set M}

/-- **On a compact set of interior points, every gauge is at most a constant times the length.** -/
theorem exists_gauge_le_len_on (hK : IsCompact K) (hKi : K ⊆ interiorPoints I M)
    (hG : IsMetric G) {ℓ : Gauge I M} (hℓ : IsGauge ℓ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ K, ∀ v : TangentSpace I x, ℓ x v ≤ C * len G x v := by
  obtain ⟨δ, hδ, hnet⟩ := exists_net_chart_on hK hKi one_pos
  refine hK.induction_on
    (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ A, ∀ v : TangentSpace I x, ℓ x v ≤ C * len G x v)
    ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu v => ?_⟩
    have h0 : 0 ≤ len G u v := Real.sqrt_nonneg _
    rcases hu with hu | hu
    · exact (h u hu v).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) h0)
    · exact (h' u hu v).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) h0)
  · intro x₀ hx₀
    obtain ⟨k, R, hk, ⟨y₀, hy⟩, hb, -⟩ := hnet x₀ hx₀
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
    erw [gauge_congr ℓ (k.left_inv hs)] at h2
    erw [metric_congr G (k.left_inv hs)] at h3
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

/-- **Shortest curves of bounded length are uniformly continuous with one modulus** at the
parameters where they lie in a compact set of interior points. -/
theorem geodesic_equi_on (hK : IsCompact K) (hKi : K ⊆ interiorPoints I M)
    (hG : IsMetric G) (D : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ η > 0, ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        dist s t < η → c s ∈ K → dist (c s) (c t) < ε := by
  obtain ⟨δ, hδ, hnet⟩ := exists_net_chart_on hK hKi (half_pos hε)
  refine hK.induction_on
    (p := fun A => ∃ η > 0, ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        dist s t < η → c s ∈ A → dist (c s) (c t) < ε)
    ⟨1, one_pos, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun c x y h1 h2 s hs t ht h3 h4 => h c x y h1 h2 s hs t ht h3 (hst h4)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨min C D, lt_min hC hD, fun c x y h1 h2 s hs t ht h3 h4 => ?_⟩
    rcases h4 with h4 | h4
    · exact h c x y h1 h2 s hs t ht (h3.trans_le (min_le_left _ _)) h4
    · exact h' c x y h1 h2 s hs t ht (h3.trans_le (min_le_right _ _)) h4
  · intro x₀ hx₀
    obtain ⟨k, R, hk, ⟨y₀, hy⟩, hb, hs⟩ := hnet x₀ hx₀
    obtain ⟨η, hη, h1⟩ := exists_stay hG hk hy R D
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds x₀ hδ), η, hη,
      fun c x y h h2 s hs' t ht h3 h4 => ?_⟩
    have h5 := h1 c x y h h2 s hs' t ht h3.le (hb h4)
    have h6 := Metric.mem_ball.1 (hs h5.1)
    have h7 := Metric.mem_ball.1 (hs (hb h4).1)
    have h8 := dist_triangle_right (c s) (c t) x₀
    linarith

end

end MathlibExt.KhesinClosed
