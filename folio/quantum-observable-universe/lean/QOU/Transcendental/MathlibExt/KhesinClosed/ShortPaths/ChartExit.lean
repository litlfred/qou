import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.ChartLength
import QOU.Transcendental.MathlibExt.KhesinClosed.GaussInCharts.IsCompactChartCBall
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.NrmLe

/-!
# Leaving a chart ball costs a fixed length

A piecewise `C¹` curve that starts in the chart ball of radius `ρ` and leaves the ball of radius
`ρ + 1` has length at least a constant (`ofReal_le_curveLength_of_exit`): up to the first time it
reaches the sphere of radius `ρ + 1` it stays in the ball, and its chart displacement is at least
`1/3` there. With `ofReal_chart_dist_le_curveLength` this gives, for every path from a point of the
ball of radius `ρ` to a point of the ball of radius `ρ + 1`, a length of at least a constant times
the smaller of `1` and the chart distance (`ofReal_min_le_curveLength`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma nrm_le_add_nrm_sub (a b : R3) : nrm a ≤ nrm b + 3 * ‖a - b‖ := by
  have h : nrm a ≤ nrm b + nrm (a - b) := by
    simp only [nrm]
    rw [WithLp.toLp_sub]
    exact norm_le_norm_add_norm_sub' _ _
  linarith [nrm_le (a - b)]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}

/-- **Leaving a chart ball costs a fixed length.** -/
lemma ofReal_le_curveLength_of_exit (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (ρ : ℝ) : ∃ c : ℝ, 0 < c ∧ ∀ b : ℝ → M, PiecewiseC1 I b 1 →
      b 0 ∈ chartCBall k ρ → (∃ t ∈ Icc (0 : ℝ) 1, b t ∉ chartCBall k (ρ + 1)) →
        ENNReal.ofReal c ≤ curveLength G b := by
  obtain ⟨m, hm, hB⟩ := ofReal_chart_dist_le_curveLength hG hk hx (ρ + 1)
  refine ⟨m / 3, by positivity, fun b hb h0 ⟨t₁, ht₁, hout⟩ => ?_⟩
  have hbc := continuousOn_of_piecewise hb
  set U : Set M := k.source ∩ k ⁻¹' {z | nrm z < ρ + 1} with hU
  have hUo : IsOpen U := k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  have hUB : U ⊆ chartCBall k (ρ + 1) := fun x hx => ⟨hx.1, show nrm (k x) ≤ ρ + 1 from le_of_lt hx.2⟩
  set S : Set ℝ := Icc 0 1 ∩ b ⁻¹' Uᶜ with hS
  have hSc : IsClosed S := hbc.preimage_isClosed_of_isClosed isClosed_Icc hUo.isClosed_compl
  have hSk : IsCompact S := isCompact_Icc.of_isClosed_subset hSc inter_subset_left
  have hSne : S.Nonempty := ⟨t₁, ht₁, fun h => hout (hUB h)⟩
  have hτS := hSk.sInf_mem hSne
  set τ := sInf S with hτ
  have hbdd : BddBelow S := ⟨0, fun t ht => ht.1.1⟩
  have h0U : b 0 ∈ U := ⟨h0.1, by have := h0.2; simp only [mem_preimage, mem_setOf_eq] at this ⊢; linarith⟩
  have hτpos : 0 < τ := by
    rcases hτS.1.1.lt_or_eq with h | h
    · exact h
    · exact absurd (h ▸ hτS.2) (not_not.2 h0U)
  have hbefore : ∀ t ∈ Ico 0 τ, b t ∈ U := fun t ht => by
    by_contra hn
    exact absurd (csInf_le hbdd ⟨⟨ht.1, ht.2.le.trans hτS.1.2⟩, hn⟩) (not_le.2 ht.2)
  have hτB : b τ ∈ chartCBall k (ρ + 1) := by
    have hcl := (isCompact_chartCBall hk (ρ + 1)).isClosed
    haveI : (𝓝[Ico 0 τ] τ).NeBot := right_nhdsWithin_Ico_neBot hτpos
    have ht : Tendsto b (𝓝[Ico 0 τ] τ) (𝓝 (b τ)) :=
      ((hbc τ hτS.1).mono fun t ht => ⟨ht.1, ht.2.le.trans hτS.1.2⟩).tendsto
    exact hcl.mem_of_tendsto ht (eventually_nhdsWithin_of_forall fun t ht => hUB (hbefore t ht))
  have hin : ∀ t ∈ Icc 0 τ, b t ∈ chartCBall k (ρ + 1) := fun t ht => by
    rcases ht.2.lt_or_eq with h | h
    · exact hUB (hbefore t ⟨ht.1, h⟩)
    · exact h ▸ hτB
  have hge : ρ + 1 ≤ nrm (k (b τ)) := by
    by_contra hn
    exact hτS.2 ⟨hτB.1, not_le.1 hn⟩
  have h1 := hB b hb τ hτS.1 hin
  have h2 : 1 ≤ 3 * ‖k (b τ) - k (b 0)‖ := by
    have := nrm_le_add_nrm_sub (k (b τ)) (k (b 0))
    have h0' : nrm (k (b 0)) ≤ ρ := h0.2
    linarith
  refine le_trans (ENNReal.ofReal_le_ofReal ?_) h1
  nlinarith

/-- **A path from a chart ball has length at least a constant times the smaller of `1` and the
chart distance** between its ends. -/
lemma ofReal_min_le_curveLength (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (ρ : ℝ) : ∃ c : ℝ, 0 < c ∧ ∀ (b : ℝ → M) (x y : M), IsPath I b x y →
      x ∈ chartCBall k ρ → ENNReal.ofReal (c * min 1 ‖k y - k x‖) ≤ curveLength G b := by
  obtain ⟨m, hm, hB⟩ := ofReal_chart_dist_le_curveLength hG hk hx (ρ + 1)
  obtain ⟨c₀, hc₀, hE⟩ := ofReal_le_curveLength_of_exit hG hk hx ρ
  refine ⟨min m c₀, lt_min hm hc₀, fun b x y ⟨hb0, hb1, hb⟩ hxB => ?_⟩
  subst hb0 hb1
  have hd : 0 ≤ ‖k (b 1) - k (b 0)‖ := norm_nonneg _
  by_cases hall : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ chartCBall k (ρ + 1)
  · refine le_trans (ENNReal.ofReal_le_ofReal ?_) (hB b hb 1 ⟨zero_le_one, le_rfl⟩ hall)
    exact mul_le_mul (min_le_left _ _) (min_le_right _ _) (le_min zero_le_one hd) hm.le
  · push_neg at hall
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) (hE b hb hxB hall)
    calc min m c₀ * min 1 ‖k (b 1) - k (b 0)‖ ≤ c₀ * 1 :=
          mul_le_mul (min_le_right _ _) (min_le_left _ _) (le_min zero_le_one hd) hc₀.le
      _ = c₀ := mul_one _

end

end MathlibExt.KhesinClosed
