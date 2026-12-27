import QOU.Transcendental.MathlibExt.KhesinClosed.Traces

/-!
# The linking number of a loop with a closed orbit: `piecewiseC1_glue`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 piecewiseC1_glue
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- A curve that is piecewise `C¹` on both sides of a time. -/
lemma piecewiseC1_glue {b : ℝ → M} {τ : ℝ} (h0 : 0 < τ) (h1 : τ < 1)
    (hb : PiecewiseC1 I (piece b 0 τ) 1) (hb' : PiecewiseC1 I (piece b τ 1) 1) :
    PiecewiseC1 I b 1 := by
  obtain ⟨S, hS⟩ := hb
  obtain ⟨S', hS'⟩ := hb'
  have h2 : 0 < 1 - τ := by linarith
  refine ⟨insert τ ((S.image fun r => r * τ) ∪ S'.image fun r => τ + r * (1 - τ)),
    fun s t hs hst ht hd => ?_⟩
  have hτ : τ ∉ Ioo s t := fun h => disjoint_left.1 hd h (Finset.mem_coe.2
    (Finset.mem_insert_self _ _))
  have m1 : ∀ r ∈ S, r * τ ∉ Ioo s t := fun r hr h => disjoint_left.1 hd h (Finset.mem_coe.2
    (Finset.mem_insert_of_mem (Finset.mem_union_left _ (Finset.mem_image.2 ⟨r, hr, rfl⟩))))
  have m2 : ∀ r ∈ S', τ + r * (1 - τ) ∉ Ioo s t := fun r hr h => disjoint_left.1 hd h
    (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_union_right _
      (Finset.mem_image.2 ⟨r, hr, rfl⟩))))
  rcases le_or_gt t τ with h | h
  · have hc : ContDiff ℝ 1 fun r : ℝ => r / τ := by fun_prop
    have h3 := (hS (s / τ) (t / τ) (by positivity) (div_lt_div_of_pos_right hst h0)
      ((div_le_one h0).2 h) (disjoint_left.2 fun r hr hrS => m1 r hrS
        ⟨(div_lt_iff₀ h0).1 hr.1, (lt_div_iff₀ h0).1 hr.2⟩)).comp (s := Icc s t)
          hc.contMDiff.contMDiffOn fun r hr =>
            ⟨div_le_div_of_nonneg_right hr.1 h0.le, div_le_div_of_nonneg_right hr.2 h0.le⟩
    refine h3.congr fun r _ => ?_
    simp only [Function.comp_apply, piece]
    congr 1; field_simp; ring
  · have h4 : τ ≤ s := by
      by_contra h5
      exact hτ ⟨not_le.1 h5, h⟩
    have hc : ContDiff ℝ 1 fun r : ℝ => (r - τ) / (1 - τ) := by fun_prop
    have h3 := (hS' ((s - τ) / (1 - τ)) ((t - τ) / (1 - τ)) (div_nonneg (by linarith) h2.le)
      (div_lt_div_of_pos_right (by linarith) h2) ((div_le_one h2).2 (by linarith))
        (disjoint_left.2 fun r hr hrS => m2 r hrS (by
          have a1 := (div_lt_iff₀ h2).1 hr.1
          have a2 := (lt_div_iff₀ h2).1 hr.2
          exact ⟨by linarith, by linarith⟩))).comp (s := Icc s t)
          hc.contMDiff.contMDiffOn fun r hr =>
            ⟨div_le_div_of_nonneg_right (by linarith [hr.1]) h2.le,
              div_le_div_of_nonneg_right (by linarith [hr.2]) h2.le⟩
    refine h3.congr fun r _ => ?_
    simp only [Function.comp_apply, piece]
    congr 1; field_simp; ring

end

end MathlibExt.KhesinClosed
