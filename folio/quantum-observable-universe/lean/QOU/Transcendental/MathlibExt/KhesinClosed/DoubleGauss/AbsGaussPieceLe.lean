import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGSymm

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `absGauss_piece_le`

One step towards `dG_geodesics`; see `DoubleGauss.lean`.

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {M : Type*} [MetricSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

/-- The integrals with a piece of a curve in the ball. -/
lemma absGauss_piece_le (a b : ℝ → M) {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1)
    (hin : ∀ t ∈ Icc (0 : ℝ) 1, piece b u v t ∈ chartBall k R) :
    absGauss k R a (piece b u v) ≤ dG k R a b := by
  have hw : 0 < v - u := sub_pos.2 huv
  refine lineL_mono (fun x w => ?_) a
  by_cases hx : x ∈ chartBall k R
  · rw [indicator_of_mem hx, gaussL_piece huv]
    refine le_trans ?_ (lintegral_mono' (Measure.restrict_mono (Icc_subset_Icc hu hv) le_rfl)
      le_rfl)
    refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
    have h1 := hin ((t - u) / (v - u)) ⟨div_nonneg (sub_nonneg.2 ht.1) hw.le,
      (div_le_one hw).2 (by linarith [ht.2])⟩
    rw [piece, div_mul_cancel₀ _ hw.ne', add_sub_cancel] at h1
    rw [gD_of_mem hx h1]
  · rw [indicator_of_notMem hx]; exact zero_le _

end

end

end MathlibExt.KhesinClosed
