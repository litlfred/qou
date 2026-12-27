import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans.DblSymm

/-!
# Means over random polygons: `lineL_pieces_le`

One step towards `mean_rung`; see `PolygonMeans.lean`.

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {M : Type*} [MetricSpace M] [MeasurableSpace M] [BorelSpace M]

omit [MeasurableSpace M] [BorelSpace M] in
/-- An integral along a curve is at most the sum over its pieces. -/
lemma lineL_pieces_le {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞} (hF : Homog F) {K : ℕ}
    (hK : 0 < K) (b : ℝ → M) :
    lineL k F b ≤ ∑ j : Fin K, lineL k F (piece b (grid K j) (grid K (j + 1))) := by
  refine (lintegral_pieces_le hK _).trans (Finset.sum_le_sum fun j _ => le_of_eq ?_)
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h2 := lintegral_affine (k := k) hF b (α := 1 / K) (β := (j : ℝ) / K) (by positivity)
    (Icc ((j : ℝ) / K) (((j : ℝ) + 1) / K))
  rw [← h2]
  have h3 : (fun t : ℝ => 1 / (K : ℝ) * t + (j : ℝ) / K) ⁻¹' Icc ((j : ℝ) / K) (((j : ℝ) + 1) / K) =
      Icc 0 1 := by
    ext t
    rw [mem_preimage, mem_Icc, mem_Icc, le_add_iff_nonneg_left, add_div, add_comm ((j : ℝ) / K),
      add_le_add_iff_right, mul_nonneg_iff_of_pos_left (by positivity),
      mul_le_iff_le_one_right (by positivity)]
  have h4 : piece b (grid K j) (grid K (j + 1)) = fun t => b (1 / (K : ℝ) * t + (j : ℝ) / K) :=
    funext fun t => by
      rw [piece, grid_step hK j.2, grid_of_le hK j.2.le]; congr 1; ring
  rw [h3, h4, lineL]

end

end

end MathlibExt.KhesinClosed
