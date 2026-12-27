import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies
import MathlibExt.CurvePieces.Grid

/-!
# Closed polygons and ladders with equal steps: `piecewiseC1_of_pieces`

One step towards `ladder_le`; see `Polygon.lean`.

Archimedean step: T1 the integer part of a real number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
  MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- **A curve with piecewise `C¹` pieces.** -/
lemma piecewiseC1_of_pieces {K : ℕ} (hK : 0 < K) {b : ℝ → M}
    (h : ∀ j < K, PiecewiseC1 I (piece b (grid K j) (grid K (j + 1))) 1) : PiecewiseC1 I b 1 := by
  choose S hS using fun j : Fin K => h j j.2
  refine ⟨(Finset.range (K + 1)).image (grid K) ∪ Finset.univ.biUnion fun j : Fin K =>
    (S j).image fun r => grid K j + r * (grid K (j + 1) - grid K j), fun s t hs hst ht hd => ?_⟩
  obtain ⟨j, hj, h1, h2⟩ := exists_step hK hs (hst.trans_le ht)
  have h3 : t ≤ grid K (j + 1) := by
    by_contra h4
    exact disjoint_left.1 hd ⟨h2, not_le.1 h4⟩ (Finset.mem_coe.2 (Finset.mem_union_left _
      (Finset.mem_image.2 ⟨j + 1, Finset.mem_range.2 (by omega), rfl⟩)))
  have hw : 0 < grid K (j + 1) - grid K j := sub_pos.2 (grid_lt hK hj)
  set u := grid K j
  set w := grid K (j + 1) - u with hwd
  have hc : ContDiff ℝ 1 fun r : ℝ => (r - u) / w := by fun_prop
  have h5 := (hS ⟨j, hj⟩ ((s - u) / w) ((t - u) / w) (div_nonneg (by linarith) hw.le)
    (div_lt_div_of_pos_right (by linarith) hw) ((div_le_one hw).2 (by linarith))
      (disjoint_left.2 fun r hr hrS => by
        have a1 := (div_lt_iff₀ hw).1 hr.1
        have a2 := (lt_div_iff₀ hw).1 hr.2
        have a3 : u + r * w ∈ Ioo s t := ⟨by linarith, by linarith⟩
        exact disjoint_left.1 hd a3 (Finset.mem_coe.2
          (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨⟨j, hj⟩, Finset.mem_univ _,
            Finset.mem_image.2 ⟨r, hrS, rfl⟩⟩))))).comp (s := Icc s t)
        hc.contMDiff.contMDiffOn fun r hr =>
          ⟨div_le_div_of_nonneg_right (by linarith [hr.1]) hw.le,
            div_le_div_of_nonneg_right (by linarith [hr.2]) hw.le⟩
  refine h5.congr fun r _ => ?_
  simp only [Function.comp_apply, piece]
  rw [← hwd, div_mul_cancel₀ _ hw.ne']
  congr 1; ring

end

end MathlibExt.KhesinClosed
